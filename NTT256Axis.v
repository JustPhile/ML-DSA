`timescale 1ns/1ps
`default_nettype none

// One 32-bit AXI4-Stream beat per coefficient, one polynomial per frame.
module NTT256Axis (
    input  wire        aclk,
    input  wire        aresetn,
    input  wire [31:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,
    output wire [31:0] m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready,
    output wire        m_axis_tlast
);
    localparam [2:0] RECEIVE = 3'd0,
                     START   = 3'd1,
                     COMPUTE = 3'd2,
                     SEND    = 3'd3,
                     DISCARD = 3'd4;

    reg [2:0] state;
    reg [7:0] coeff_index;
    wire [5887:0] core_input;
    wire [5887:0] core_result;
    wire [22:0] result_coeff [0:255];
    wire core_done;
    wire core_start = state == START;
    wire input_transfer = s_axis_tvalid && s_axis_tready;
    wire output_transfer = m_axis_tvalid && m_axis_tready;
    wire last_coeff = coeff_index == 8'd255;

    assign s_axis_tready = aresetn && (state == RECEIVE || state == DISCARD);
    assign m_axis_tvalid = aresetn && state == SEND;
    assign m_axis_tlast  = m_axis_tvalid && last_coeff;
    assign m_axis_tdata  = {9'b0, result_coeff[coeff_index]};

    // Clash packs Vec element 0 at the most significant end of the bus.
    genvar i;
    generate
        for (i = 0; i < 256; i = i + 1) begin : coefficients
            localparam [7:0] INDEX = i;
            reg [22:0] input_coeff;

            // A well-formed frame fills every coefficient before START.
            always @(posedge aclk) begin
                if (input_transfer && state == RECEIVE && coeff_index == INDEX)
                    input_coeff <= s_axis_tdata[22:0];
            end

            assign core_input[5887 - 23*i -: 23] = input_coeff;
            assign result_coeff[i] = core_result[5887 - 23*i -: 23];
        end
    endgenerate

    NTT256 core (
        .clk(aclk),
        .rst(!aresetn),
        .en(1'b1),
        .start(core_start),
        .poly(core_input),
        .done(core_done),
        .result(core_result)
    );

    // NTT256 holds its result after done until a new start. A single
    // index selects the same output coefficient for the duration of a stall.
    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            state <= RECEIVE;
            coeff_index <= 8'd0;
        end else begin
            case (state)
                RECEIVE: if (input_transfer) begin
                    if (s_axis_tlast || last_coeff)
                        coeff_index <= 8'd0;
                    else
                        coeff_index <= coeff_index + 8'd1;

                    if (last_coeff)
                        state <= s_axis_tlast ? START : DISCARD;
                end
                START: state <= COMPUTE;
                COMPUTE: if (core_done)
                    state <= SEND;
                SEND: if (output_transfer) begin
                    if (last_coeff) begin
                        coeff_index <= 8'd0;
                        state <= RECEIVE;
                    end else begin
                        coeff_index <= coeff_index + 8'd1;
                    end
                end
                DISCARD: if (input_transfer && s_axis_tlast)
                    state <= RECEIVE;
                default: begin
                    state <= RECEIVE;
                    coeff_index <= 8'd0;
                end
            endcase
        end
    end
endmodule

`default_nettype wire