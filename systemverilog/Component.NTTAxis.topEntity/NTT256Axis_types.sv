package NTT256Axis_types;
  typedef struct packed {
    logic Tuple4_sel0;
    logic [31:0] Tuple4_sel1;
    logic Tuple4_sel2;
    logic Tuple4_sel3;
  } Tuple4;
  typedef logic [22:0] array_of_256_logic_vector_23 [0:255];
  typedef struct packed {
    logic [2:0] State_sel0;
    logic [7:0] State_sel1;
    logic[0:255][22:0] State_sel2;
  } State;
  typedef struct packed {
    logic Tuple2_sel0;
    logic[0:255][22:0] Tuple2_sel1;
  } Tuple2;
  function automatic logic [0:255][22:0] array_of_256_logic_vector_23_to_lv(array_of_256_logic_vector_23 i);
    for (int n = 0; n < 256; n=n+1)
      array_of_256_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_256_logic_vector_23 array_of_256_logic_vector_23_from_lv(logic [0:255][22:0] i);
    for (int n = 0; n < 256; n=n+1)
      array_of_256_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_256_logic_vector_23 array_of_256_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:254]);
    array_of_256_logic_vector_23_cons[0] = x;
    array_of_256_logic_vector_23_cons[1:255] = xs;
  endfunction
endpackage : NTT256Axis_types

