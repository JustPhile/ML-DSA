package NTT256_types;
  typedef struct packed {
    logic [22:0] Mont2_sel0;
    logic [21:0] Mont2_sel1;
    logic [23:0] Mont2_sel2;
    logic [25:0] Mont2_sel3;
    logic [23:0] Mont2_sel4;
  } Mont2;
  typedef struct packed {
    logic [22:0] MulPartial1_sel0;
    logic [25:0] MulPartial1_sel1;
    logic [25:0] MulPartial1_sel2;
    logic [25:0] MulPartial1_sel3;
    logic [25:0] MulPartial1_sel4;
    logic [25:0] MulPartial1_sel5;
    logic [25:0] MulPartial1_sel6;
    logic [25:0] MulPartial1_sel7;
    logic [24:0] MulPartial1_sel8;
  } MulPartial1;
  typedef logic [22:0] array_of_16_logic_vector_23 [0:15];
  typedef struct packed {
    logic [22:0] Mont3_sel0;
    logic [24:0] Mont3_sel1;
  } Mont3;
  typedef struct packed {
    logic [22:0] MulPartial2_sel0;
    logic [28:0] MulPartial2_sel1;
    logic [28:0] MulPartial2_sel2;
    logic [28:0] MulPartial2_sel3;
    logic [27:0] MulPartial2_sel4;
  } MulPartial2;
  typedef logic [22:0] array_of_12_logic_vector_23 [0:11];
  typedef struct packed {
    logic [22:0] MulPartial3_sel0;
    logic [34:0] MulPartial3_sel1;
    logic [33:0] MulPartial3_sel2;
  } MulPartial3;
  typedef struct packed {
    logic Tuple2_1_sel0;
    logic [2:0] Tuple2_1_sel1;
  } Tuple2_1;
  typedef struct packed {
    logic [22:0] Tuple2_2_sel0;
    logic [22:0] Tuple2_2_sel1;
  } Tuple2_2;
  typedef struct packed {
    logic [23:0] Tuple2_4_sel0;
    logic [23:0] Tuple2_4_sel1;
  } Tuple2_4;
  typedef struct packed {
    logic[0:15][22:0] Tuple2_0_sel0;
    logic[0:15][22:0] Tuple2_0_sel1;
  } Tuple2_0;
  typedef logic [27:0] array_of_32_logic_vector_28 [0:31];
  typedef logic [22:0] array_of_8_logic_vector_23 [0:7];
  typedef logic [0:7][22:0] array_of_4_array_of_8_logic_vector_23 [0:3];
  typedef logic [3:0] array_of_32_logic_vector_4 [0:31];
  typedef struct packed {
    logic CoeffControl_sel0;
    logic [2:0] CoeffControl_sel1;
    logic [3:0] CoeffControl_sel2;
    logic[0:31][3:0] CoeffControl_sel3;
    logic CoeffControl_sel4;
    logic CoeffControl_sel5;
    logic [3:0] CoeffControl_sel6;
    logic CoeffControl_sel7;
  } CoeffControl;
  typedef struct packed {
    logic [22:0] Tuple3_sel0;
    logic [22:0] Tuple3_sel1;
    logic [22:0] Tuple3_sel2;
  } Tuple3;
  typedef Tuple3  array_of_8_Tuple3 [0:7];
  typedef Tuple2_2  array_of_8_Tuple2_2 [0:7];
  typedef struct packed {
    logic [3:0] Tuple2_sel0;
    logic [22:0] Tuple2_sel1;
  } Tuple2;
  typedef logic [7:0] array_of_8_logic_vector_8 [0:7];
  typedef logic signed [63:0] array_of_8_signed_64 [0:7];
  typedef logic [22:0] array_of_256_logic_vector_23 [0:255];
  typedef struct packed {
    logic Tuple2_3_sel0;
    logic[0:255][22:0] Tuple2_3_sel1;
  } Tuple2_3;
  typedef struct packed {
    logic [22:0] Tuple2_5_sel0;
    logic [45:0] Tuple2_5_sel1;
  } Tuple2_5;
  typedef struct packed {
    logic [22:0] Mont1_sel0;
    logic [45:0] Mont1_sel1;
    logic [23:0] Mont1_sel2;
  } Mont1;
  typedef struct packed {
    logic [22:0] Mont3Low_sel0;
    logic [24:0] Mont3Low_sel1;
    logic [1:0] Mont3Low_sel2;
  } Mont3Low;
  typedef logic [22:0] array_of_32_logic_vector_23 [0:31];
  typedef logic [22:0] array_of_128_logic_vector_23 [0:127];
  typedef logic [0:15][22:0] array_of_8_array_of_16_logic_vector_23 [0:7];
  typedef struct packed {
    logic [2:0] Tuple10_sel0;
    logic Tuple10_sel1;
    logic [2:0] Tuple10_sel2;
    logic [3:0] Tuple10_sel3;
    logic [5:0] Tuple10_sel4;
    logic [2:0] Tuple10_sel5;
    logic [2:0] Tuple10_sel6;
    logic[0:255][22:0] Tuple10_sel7;
    logic[0:7][0:15][22:0] Tuple10_sel8;
    logic[0:7][0:15][22:0] Tuple10_sel9;
  } Tuple10;
  typedef struct packed {
    logic [2:0] NTTState_sel0;
    logic NTTState_sel1;
    logic [2:0] NTTState_sel2;
    logic [3:0] NTTState_sel3;
    logic [5:0] NTTState_sel4;
    logic [2:0] NTTState_sel5;
    logic [2:0] NTTState_sel6;
    logic[0:255][22:0] NTTState_sel7;
    logic[0:7][0:15][22:0] NTTState_sel8;
    logic[0:7][0:15][22:0] NTTState_sel9;
  } NTTState;
  function automatic logic [0:15][22:0] array_of_16_logic_vector_23_to_lv(array_of_16_logic_vector_23 i);
    for (int n = 0; n < 16; n=n+1)
      array_of_16_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_16_logic_vector_23 array_of_16_logic_vector_23_from_lv(logic [0:15][22:0] i);
    for (int n = 0; n < 16; n=n+1)
      array_of_16_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_16_logic_vector_23 array_of_16_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:14]);
    array_of_16_logic_vector_23_cons[0] = x;
    array_of_16_logic_vector_23_cons[1:15] = xs;
  endfunction
  function automatic logic [0:11][22:0] array_of_12_logic_vector_23_to_lv(array_of_12_logic_vector_23 i);
    for (int n = 0; n < 12; n=n+1)
      array_of_12_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_12_logic_vector_23 array_of_12_logic_vector_23_from_lv(logic [0:11][22:0] i);
    for (int n = 0; n < 12; n=n+1)
      array_of_12_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_12_logic_vector_23 array_of_12_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:10]);
    array_of_12_logic_vector_23_cons[0] = x;
    array_of_12_logic_vector_23_cons[1:11] = xs;
  endfunction
  function automatic logic [0:31][27:0] array_of_32_logic_vector_28_to_lv(array_of_32_logic_vector_28 i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_28_to_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_28 array_of_32_logic_vector_28_from_lv(logic [0:31][27:0] i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_28_from_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_28 array_of_32_logic_vector_28_cons(logic [27:0] x,logic [27:0] xs [0:30]);
    array_of_32_logic_vector_28_cons[0] = x;
    array_of_32_logic_vector_28_cons[1:31] = xs;
  endfunction
  function automatic logic [0:7][22:0] array_of_8_logic_vector_23_to_lv(array_of_8_logic_vector_23 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_logic_vector_23 array_of_8_logic_vector_23_from_lv(logic [0:7][22:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_logic_vector_23 array_of_8_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:6]);
    array_of_8_logic_vector_23_cons[0] = x;
    array_of_8_logic_vector_23_cons[1:7] = xs;
  endfunction
  function automatic logic [0:3][183:0] array_of_4_array_of_8_logic_vector_23_to_lv(array_of_4_array_of_8_logic_vector_23 i);
    for (int n = 0; n < 4; n=n+1)
      array_of_4_array_of_8_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_4_array_of_8_logic_vector_23 array_of_4_array_of_8_logic_vector_23_from_lv(logic [0:3][183:0] i);
    for (int n = 0; n < 4; n=n+1)
      array_of_4_array_of_8_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_4_array_of_8_logic_vector_23 array_of_4_array_of_8_logic_vector_23_cons(array_of_8_logic_vector_23 x,logic [0:7][22:0] xs [0:2]);
    array_of_4_array_of_8_logic_vector_23_cons[0] = {array_of_8_logic_vector_23_to_lv(x)};
    array_of_4_array_of_8_logic_vector_23_cons[1:3] = xs;
  endfunction
  function automatic logic [0:31][3:0] array_of_32_logic_vector_4_to_lv(array_of_32_logic_vector_4 i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_4_to_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_4 array_of_32_logic_vector_4_from_lv(logic [0:31][3:0] i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_4_from_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_4 array_of_32_logic_vector_4_cons(logic [3:0] x,logic [3:0] xs [0:30]);
    array_of_32_logic_vector_4_cons[0] = x;
    array_of_32_logic_vector_4_cons[1:31] = xs;
  endfunction
  function automatic logic [0:7][68:0] array_of_8_Tuple3_to_lv(array_of_8_Tuple3 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_Tuple3_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_Tuple3 array_of_8_Tuple3_from_lv(logic [0:7][68:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_Tuple3_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_Tuple3 array_of_8_Tuple3_cons(Tuple3 x,Tuple3  xs [0:6]);
    array_of_8_Tuple3_cons[0] = x;
    array_of_8_Tuple3_cons[1:7] = xs;
  endfunction
  function automatic logic [0:7][45:0] array_of_8_Tuple2_2_to_lv(array_of_8_Tuple2_2 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_Tuple2_2_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_Tuple2_2 array_of_8_Tuple2_2_from_lv(logic [0:7][45:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_Tuple2_2_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_Tuple2_2 array_of_8_Tuple2_2_cons(Tuple2_2 x,Tuple2_2  xs [0:6]);
    array_of_8_Tuple2_2_cons[0] = x;
    array_of_8_Tuple2_2_cons[1:7] = xs;
  endfunction
  function automatic logic [0:7][7:0] array_of_8_logic_vector_8_to_lv(array_of_8_logic_vector_8 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_logic_vector_8_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_logic_vector_8 array_of_8_logic_vector_8_from_lv(logic [0:7][7:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_logic_vector_8_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_logic_vector_8 array_of_8_logic_vector_8_cons(logic [7:0] x,logic [7:0] xs [0:6]);
    array_of_8_logic_vector_8_cons[0] = x;
    array_of_8_logic_vector_8_cons[1:7] = xs;
  endfunction
  function automatic logic [0:7][63:0] array_of_8_signed_64_to_lv(array_of_8_signed_64 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_signed_64_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_signed_64 array_of_8_signed_64_from_lv(logic [0:7][63:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_signed_64_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_signed_64 array_of_8_signed_64_cons(logic signed [63:0] x,logic signed [63:0] xs [0:6]);
    array_of_8_signed_64_cons[0] = x;
    array_of_8_signed_64_cons[1:7] = xs;
  endfunction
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
  function automatic logic [0:31][22:0] array_of_32_logic_vector_23_to_lv(array_of_32_logic_vector_23 i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_23 array_of_32_logic_vector_23_from_lv(logic [0:31][22:0] i);
    for (int n = 0; n < 32; n=n+1)
      array_of_32_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_32_logic_vector_23 array_of_32_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:30]);
    array_of_32_logic_vector_23_cons[0] = x;
    array_of_32_logic_vector_23_cons[1:31] = xs;
  endfunction
  function automatic logic [0:127][22:0] array_of_128_logic_vector_23_to_lv(array_of_128_logic_vector_23 i);
    for (int n = 0; n < 128; n=n+1)
      array_of_128_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_128_logic_vector_23 array_of_128_logic_vector_23_from_lv(logic [0:127][22:0] i);
    for (int n = 0; n < 128; n=n+1)
      array_of_128_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_128_logic_vector_23 array_of_128_logic_vector_23_cons(logic [22:0] x,logic [22:0] xs [0:126]);
    array_of_128_logic_vector_23_cons[0] = x;
    array_of_128_logic_vector_23_cons[1:127] = xs;
  endfunction
  function automatic logic [0:7][367:0] array_of_8_array_of_16_logic_vector_23_to_lv(array_of_8_array_of_16_logic_vector_23 i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_array_of_16_logic_vector_23_to_lv[n] = i[n];
  endfunction
  function automatic array_of_8_array_of_16_logic_vector_23 array_of_8_array_of_16_logic_vector_23_from_lv(logic [0:7][367:0] i);
    for (int n = 0; n < 8; n=n+1)
      array_of_8_array_of_16_logic_vector_23_from_lv[n] = i[n];
  endfunction
  function automatic array_of_8_array_of_16_logic_vector_23 array_of_8_array_of_16_logic_vector_23_cons(array_of_16_logic_vector_23 x,logic [0:15][22:0] xs [0:6]);
    array_of_8_array_of_16_logic_vector_23_cons[0] = {array_of_16_logic_vector_23_to_lv(x)};
    array_of_8_array_of_16_logic_vector_23_cons[1:7] = xs;
  endfunction
endpackage : NTT256_types

