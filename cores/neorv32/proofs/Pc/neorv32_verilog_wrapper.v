module neorv32_cpu_cp_shifter_bf8b4530d8d246dd74ac53a13471bba17941dff7
  (input  clk_i,
   input  rstn_i,
   input  ctrl_i_rf_wb_en,
   input  [4:0] ctrl_i_rf_rs1,
   input  [4:0] ctrl_i_rf_rs2,
   input  [4:0] ctrl_i_rf_rd,
   input  ctrl_i_rf_zero_we,
   input  [2:0] ctrl_i_alu_op,
   input  ctrl_i_alu_sub,
   input  ctrl_i_alu_opa_mux,
   input  ctrl_i_alu_opb_mux,
   input  ctrl_i_alu_unsigned,
   input  ctrl_i_alu_cp_alu,
   input  ctrl_i_alu_cp_cfu,
   input  ctrl_i_alu_cp_fpu,
   input  ctrl_i_lsu_req,
   input  ctrl_i_lsu_rw,
   input  ctrl_i_lsu_mo_we,
   input  ctrl_i_lsu_fence,
   input  ctrl_i_lsu_priv,
   input  [2:0] ctrl_i_ir_funct3,
   input  [11:0] ctrl_i_ir_funct12,
   input  [6:0] ctrl_i_ir_opcode,
   input  ctrl_i_cpu_priv,
   input  ctrl_i_cpu_sleep,
   input  ctrl_i_cpu_trap,
   input  ctrl_i_cpu_debug,
   input  [31:0] rs1_i,
   input  [4:0] shamt_i,
   output [31:0] res_o,
   output valid_o);
  wire [57:0] n7903_o;
  wire valid_cmd;
  wire [191:0] bs_level;
  wire bs_sign;
  wire [31:0] bs_result;
  wire n7907_o;
  wire [2:0] n7908_o;
  wire n7910_o;
  wire [6:0] n7911_o;
  wire n7913_o;
  wire n7914_o;
  wire [2:0] n7915_o;
  wire n7917_o;
  wire [6:0] n7918_o;
  wire n7920_o;
  wire n7921_o;
  wire n7922_o;
  wire [2:0] n7923_o;
  wire n7925_o;
  wire [6:0] n7926_o;
  wire n7928_o;
  wire n7929_o;
  wire n7930_o;
  wire n7931_o;
  wire n7932_o;
  wire n7935_o;
  wire [31:0] n7936_o;
  wire n7945_o;
  wire n7948_o;
  wire n7950_o;
  wire n7952_o;
  wire n7954_o;
  wire n7956_o;
  wire n7958_o;
  wire n7960_o;
  wire n7962_o;
  wire n7964_o;
  wire n7966_o;
  wire n7968_o;
  wire n7970_o;
  wire n7972_o;
  wire n7974_o;
  wire n7976_o;
  wire n7978_o;
  wire n7980_o;
  wire n7982_o;
  wire n7984_o;
  wire n7986_o;
  wire n7988_o;
  wire n7990_o;
  wire n7992_o;
  wire n7994_o;
  wire n7996_o;
  wire n7998_o;
  wire n8000_o;
  wire n8002_o;
  wire n8004_o;
  wire n8006_o;
  wire n8008_o;
  wire [31:0] n8009_o;
  wire n8010_o;
  wire n8011_o;
  wire [31:0] n8012_o;
  wire n8013_o;
  wire n8014_o;
  wire n8015_o;
  wire n8016_o;
  wire n8017_o;
  wire n8018_o;
  wire n8019_o;
  wire [30:0] n8020_o;
  wire n8021_o;
  wire [30:0] n8022_o;
  wire [30:0] n8023_o;
  wire [1:0] n8024_o;
  wire n8025_o;
  wire [1:0] n8026_o;
  wire [1:0] n8027_o;
  wire [29:0] n8028_o;
  wire n8029_o;
  wire [29:0] n8030_o;
  wire [29:0] n8031_o;
  wire [3:0] n8032_o;
  wire n8033_o;
  wire [3:0] n8034_o;
  wire [3:0] n8035_o;
  wire [27:0] n8036_o;
  wire n8037_o;
  wire [27:0] n8038_o;
  wire [27:0] n8039_o;
  wire [3:0] n8040_o;
  wire [3:0] n8041_o;
  wire [7:0] n8042_o;
  wire n8043_o;
  wire [7:0] n8044_o;
  wire [7:0] n8045_o;
  wire [23:0] n8046_o;
  wire n8047_o;
  wire [23:0] n8048_o;
  wire [23:0] n8049_o;
  wire [3:0] n8050_o;
  wire [3:0] n8051_o;
  wire [3:0] n8052_o;
  wire [3:0] n8053_o;
  wire [15:0] n8054_o;
  wire n8055_o;
  wire [15:0] n8056_o;
  wire [15:0] n8057_o;
  wire [15:0] n8058_o;
  wire n8059_o;
  wire [15:0] n8060_o;
  wire [15:0] n8061_o;
  wire n8063_o;
  wire [31:0] n8066_o;
  wire n8079_o;
  wire n8082_o;
  wire n8084_o;
  wire n8086_o;
  wire n8088_o;
  wire n8090_o;
  wire n8092_o;
  wire n8094_o;
  wire n8096_o;
  wire n8098_o;
  wire n8100_o;
  wire n8102_o;
  wire n8104_o;
  wire n8106_o;
  wire n8108_o;
  wire n8110_o;
  wire n8112_o;
  wire n8114_o;
  wire n8116_o;
  wire n8118_o;
  wire n8120_o;
  wire n8122_o;
  wire n8124_o;
  wire n8126_o;
  wire n8128_o;
  wire n8130_o;
  wire n8132_o;
  wire n8134_o;
  wire n8136_o;
  wire n8138_o;
  wire n8140_o;
  wire n8142_o;
  wire [31:0] n8143_o;
  wire n8144_o;
  wire n8145_o;
  wire [31:0] n8146_o;
  wire [191:0] n8148_o;
  reg [31:0] n8149_q;
  assign res_o = n8146_o;
  assign valid_o = valid_cmd;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:175:9  */
  assign n7903_o = {ctrl_i_cpu_debug, ctrl_i_cpu_trap, ctrl_i_cpu_sleep, ctrl_i_cpu_priv, ctrl_i_ir_opcode, ctrl_i_ir_funct12, ctrl_i_ir_funct3, ctrl_i_lsu_priv, ctrl_i_lsu_fence, ctrl_i_lsu_mo_we, ctrl_i_lsu_rw, ctrl_i_lsu_req, ctrl_i_alu_cp_fpu, ctrl_i_alu_cp_cfu, ctrl_i_alu_cp_alu, ctrl_i_alu_unsigned, ctrl_i_alu_opb_mux, ctrl_i_alu_opa_mux, ctrl_i_alu_sub, ctrl_i_alu_op, ctrl_i_rf_zero_we, ctrl_i_rf_rd, ctrl_i_rf_rs2, ctrl_i_rf_rs1, ctrl_i_rf_wb_en};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:42:10  */
  assign valid_cmd = n7932_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:57:10  */
  assign bs_level = n8148_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:58:10  */
  assign bs_sign = n8016_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:59:10  */
  assign bs_result = n8149_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:65:33  */
  assign n7907_o = n7903_o[24];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:35  */
  assign n7908_o = n7903_o[34:32];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:45  */
  assign n7910_o = n7908_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:83  */
  assign n7911_o = n7903_o[46:40];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:97  */
  assign n7913_o = n7911_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:61  */
  assign n7914_o = n7913_o & n7910_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:35  */
  assign n7915_o = n7903_o[34:32];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:45  */
  assign n7917_o = n7915_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:83  */
  assign n7918_o = n7903_o[46:40];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:97  */
  assign n7920_o = n7918_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:61  */
  assign n7921_o = n7920_o & n7917_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:66:111  */
  assign n7922_o = n7914_o | n7921_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:68:35  */
  assign n7923_o = n7903_o[34:32];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:68:45  */
  assign n7925_o = n7923_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:68:83  */
  assign n7926_o = n7903_o[46:40];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:68:97  */
  assign n7928_o = n7926_o == 7'b0100000;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:68:61  */
  assign n7929_o = n7928_o & n7925_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:67:111  */
  assign n7930_o = n7922_o | n7929_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:65:51  */
  assign n7931_o = n7930_o & n7907_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:65:20  */
  assign n7932_o = n7931_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:122:52  */
  assign n7935_o = ~valid_cmd;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:122:36  */
  assign n7936_o = n7935_o ? 32'b00000000000000000000000000000000 : n8012_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7945_o = rs1_i[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7948_o = rs1_i[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7950_o = rs1_i[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7952_o = rs1_i[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7954_o = rs1_i[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7956_o = rs1_i[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7958_o = rs1_i[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7960_o = rs1_i[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7962_o = rs1_i[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7964_o = rs1_i[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7966_o = rs1_i[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7968_o = rs1_i[11];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7970_o = rs1_i[12];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7972_o = rs1_i[13];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7974_o = rs1_i[14];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7976_o = rs1_i[15];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7978_o = rs1_i[16];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7980_o = rs1_i[17];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7982_o = rs1_i[18];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7984_o = rs1_i[19];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7986_o = rs1_i[20];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7988_o = rs1_i[21];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7990_o = rs1_i[22];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7992_o = rs1_i[23];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7994_o = rs1_i[24];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7996_o = rs1_i[25];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n7998_o = rs1_i[26];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8000_o = rs1_i[27];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8002_o = rs1_i[28];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8004_o = rs1_i[29];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8006_o = rs1_i[30];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8008_o = rs1_i[31];
  assign n8009_o = {n7945_o, n7948_o, n7950_o, n7952_o, n7954_o, n7956_o, n7958_o, n7960_o, n7962_o, n7964_o, n7966_o, n7968_o, n7970_o, n7972_o, n7974_o, n7976_o, n7978_o, n7980_o, n7982_o, n7984_o, n7986_o, n7988_o, n7990_o, n7992_o, n7994_o, n7996_o, n7998_o, n8000_o, n8002_o, n8004_o, n8006_o, n8008_o};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:122:103  */
  assign n8010_o = n7903_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:122:107  */
  assign n8011_o = ~n8010_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:122:59  */
  assign n8012_o = n8011_o ? n8009_o : rs1_i;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:123:21  */
  assign n8013_o = rs1_i[31];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:123:51  */
  assign n8014_o = n7903_o[45];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:123:30  */
  assign n8015_o = n8013_o & n8014_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:123:56  */
  assign n8016_o = n8015_o & valid_cmd;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:96  */
  assign n8017_o = shamt_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:83  */
  assign n8018_o = n8017_o ? bs_sign : n8019_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:123  */
  assign n8019_o = bs_level[31];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:62  */
  assign n8020_o = bs_level[31:1];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:96  */
  assign n8021_o = shamt_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:83  */
  assign n8022_o = n8021_o ? n8020_o : n8023_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:123  */
  assign n8023_o = bs_level[30:0];
  assign n8024_o = {bs_sign, bs_sign};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:96  */
  assign n8025_o = shamt_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:83  */
  assign n8026_o = n8025_o ? n8024_o : n8027_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:123  */
  assign n8027_o = bs_level[63:62];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:62  */
  assign n8028_o = bs_level[63:34];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:96  */
  assign n8029_o = shamt_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:83  */
  assign n8030_o = n8029_o ? n8028_o : n8031_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:123  */
  assign n8031_o = bs_level[61:32];
  assign n8032_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:96  */
  assign n8033_o = shamt_i[2];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:83  */
  assign n8034_o = n8033_o ? n8032_o : n8035_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:123  */
  assign n8035_o = bs_level[95:92];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:62  */
  assign n8036_o = bs_level[95:68];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:96  */
  assign n8037_o = shamt_i[2];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:83  */
  assign n8038_o = n8037_o ? n8036_o : n8039_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:123  */
  assign n8039_o = bs_level[91:64];
  assign n8040_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8041_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8042_o = {n8040_o, n8041_o};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:96  */
  assign n8043_o = shamt_i[3];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:83  */
  assign n8044_o = n8043_o ? n8042_o : n8045_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:123  */
  assign n8045_o = bs_level[127:120];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:62  */
  assign n8046_o = bs_level[127:104];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:96  */
  assign n8047_o = shamt_i[3];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:83  */
  assign n8048_o = n8047_o ? n8046_o : n8049_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:123  */
  assign n8049_o = bs_level[119:96];
  assign n8050_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8051_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8052_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8053_o = {bs_sign, bs_sign, bs_sign, bs_sign};
  assign n8054_o = {n8050_o, n8051_o, n8052_o, n8053_o};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:96  */
  assign n8055_o = shamt_i[4];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:83  */
  assign n8056_o = n8055_o ? n8054_o : n8057_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:128:123  */
  assign n8057_o = bs_level[159:144];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:62  */
  assign n8058_o = bs_level[159:144];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:96  */
  assign n8059_o = shamt_i[4];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:83  */
  assign n8060_o = n8059_o ? n8058_o : n8061_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:129:123  */
  assign n8061_o = bs_level[143:128];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:135:18  */
  assign n8063_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:138:30  */
  assign n8066_o = bs_level[191:160];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8079_o = bs_result[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8082_o = bs_result[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8084_o = bs_result[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8086_o = bs_result[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8088_o = bs_result[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8090_o = bs_result[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8092_o = bs_result[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8094_o = bs_result[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8096_o = bs_result[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8098_o = bs_result[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8100_o = bs_result[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8102_o = bs_result[11];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8104_o = bs_result[12];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8106_o = bs_result[13];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8108_o = bs_result[14];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8110_o = bs_result[15];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8112_o = bs_result[16];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8114_o = bs_result[17];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8116_o = bs_result[18];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8118_o = bs_result[19];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8120_o = bs_result[20];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8122_o = bs_result[21];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8124_o = bs_result[22];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8126_o = bs_result[23];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8128_o = bs_result[24];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8130_o = bs_result[25];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8132_o = bs_result[26];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8134_o = bs_result[27];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8136_o = bs_result[28];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8138_o = bs_result[29];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8140_o = bs_result[30];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1111:44  */
  assign n8142_o = bs_result[31];
  assign n8143_o = {n8079_o, n8082_o, n8084_o, n8086_o, n8088_o, n8090_o, n8092_o, n8094_o, n8096_o, n8098_o, n8100_o, n8102_o, n8104_o, n8106_o, n8108_o, n8110_o, n8112_o, n8114_o, n8116_o, n8118_o, n8120_o, n8122_o, n8124_o, n8126_o, n8128_o, n8130_o, n8132_o, n8134_o, n8136_o, n8138_o, n8140_o, n8142_o};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:143:59  */
  assign n8144_o = n7903_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:143:63  */
  assign n8145_o = ~n8144_o;
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:143:37  */
  assign n8146_o = n8145_o ? n8143_o : bs_result;
  assign n8148_o = {n8056_o, n8060_o, n8044_o, n8048_o, n8034_o, n8038_o, n8026_o, n8030_o, n8018_o, n8022_o, n7936_o};
  /* ../neorv32/rtl/core/neorv32_cpu_cp_shifter.vhd:137:7  */
  always @(posedge clk_i or posedge n8063_o)
    if (n8063_o)
      n8149_q <= 32'b00000000000000000000000000000000;
    else
      n8149_q <= n8066_o;
endmodule

module neorv32_fifo_2_17_29e2dcfbb16f63bb0254df7585a15bb6fb5e927d
  (input  clk_i,
   input  rstn_i,
   input  clear_i,
   input  [16:0] wdata_i,
   input  we_i,
   input  re_i,
   output half_o,
   output free_o,
   output [16:0] rdata_o,
   output avail_o);
  wire we;
  wire re;
  wire match;
  wire empty;
  wire full;
  wire half;
  wire free;
  wire avail;
  wire [1:0] w_pnt;
  wire [1:0] w_nxt;
  wire [1:0] r_pnt;
  wire [1:0] r_nxt;
  wire [1:0] r_pnt_ff;
  wire [1:0] diff;
  wire n7824_o;
  wire n7825_o;
  wire n7827_o;
  wire n7828_o;
  wire n7830_o;
  wire [1:0] n7840_o;
  wire [1:0] n7842_o;
  wire [1:0] n7843_o;
  wire [1:0] n7845_o;
  wire [1:0] n7847_o;
  wire [1:0] n7848_o;
  wire n7850_o;
  wire n7851_o;
  wire n7852_o;
  wire n7853_o;
  wire n7856_o;
  wire n7857_o;
  wire n7858_o;
  wire n7859_o;
  wire n7860_o;
  wire n7863_o;
  wire n7864_o;
  wire n7865_o;
  wire n7866_o;
  wire n7867_o;
  wire [1:0] n7869_o;
  wire n7870_o;
  wire n7871_o;
  wire n7872_o;
  wire n7873_o;
  wire n7876_o;
  wire n7889_o;
  reg [1:0] n7898_q;
  reg [1:0] n7899_q;
  reg [1:0] n7900_q;
  wire [16:0] n7901_data; // mem_rd
  assign half_o = half;
  assign free_o = free;
  assign rdata_o = n7901_data;
  assign avail_o = avail;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:10  */
  assign we = n7827_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:14  */
  assign re = n7824_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:18  */
  assign match = n7853_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:25  */
  assign empty = n7867_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:32  */
  assign full = n7860_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:38  */
  assign half = n7871_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:44  */
  assign free = n7872_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:54:50  */
  assign avail = n7873_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:57:10  */
  assign w_pnt = n7898_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:57:17  */
  assign w_nxt = n7840_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:57:24  */
  assign r_pnt = n7899_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:57:31  */
  assign r_nxt = n7845_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:57:38  */
  assign r_pnt_ff = n7900_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:60:10  */
  assign diff = n7869_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:66:14  */
  assign n7824_o = 1'b1 ? re_i : n7825_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:66:50  */
  assign n7825_o = re_i & avail;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:67:14  */
  assign n7827_o = 1'b1 ? we_i : n7828_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:67:50  */
  assign n7828_o = we_i & free;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:74:16  */
  assign n7830_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:84:28  */
  assign n7840_o = clear_i ? 2'b00 : n7843_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:84:88  */
  assign n7842_o = w_pnt + 2'b01;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:84:49  */
  assign n7843_o = we ? n7842_o : w_pnt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:85:28  */
  assign n7845_o = clear_i ? 2'b00 : n7848_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:85:88  */
  assign n7847_o = r_pnt + 2'b01;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:85:49  */
  assign n7848_o = re ? n7847_o : r_pnt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:94:29  */
  assign n7850_o = r_pnt[0];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:94:60  */
  assign n7851_o = w_pnt[0];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:94:53  */
  assign n7852_o = n7850_o == n7851_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:94:18  */
  assign n7853_o = n7852_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:95:29  */
  assign n7856_o = r_pnt[1];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:95:50  */
  assign n7857_o = w_pnt[1];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:95:42  */
  assign n7858_o = n7856_o != n7857_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:95:64  */
  assign n7859_o = match & n7858_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:95:18  */
  assign n7860_o = n7859_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:96:29  */
  assign n7863_o = r_pnt[1];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:96:50  */
  assign n7864_o = w_pnt[1];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:96:43  */
  assign n7865_o = n7863_o == n7864_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:96:64  */
  assign n7866_o = match & n7865_o;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:96:18  */
  assign n7867_o = n7866_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:97:48  */
  assign n7869_o = w_pnt - r_pnt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:98:18  */
  assign n7870_o = diff[0];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:98:32  */
  assign n7871_o = n7870_o | full;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:110:12  */
  assign n7872_o = ~full;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:111:12  */
  assign n7873_o = ~empty;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:177:47  */
  assign n7876_o = w_pnt[0];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:206:55  */
  assign n7889_o = r_pnt_ff[0];
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:77:5  */
  always @(posedge clk_i or posedge n7830_o)
    if (n7830_o)
      n7898_q <= 2'b00;
    else
      n7898_q <= w_nxt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:77:5  */
  always @(posedge clk_i or posedge n7830_o)
    if (n7830_o)
      n7899_q <= 2'b00;
    else
      n7899_q <= r_nxt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:202:9  */
  always @(posedge clk_i)
    n7900_q <= r_nxt;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:206:27  */
  reg [16:0] fifo_mem[1:0] ; // memory
  assign n7901_data = fifo_mem[n7889_o];
  always @(posedge clk_i)
    if (we)
      fifo_mem[n7876_o] <= wdata_i;
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:206:27  */
  /* ../neorv32/rtl/core/neorv32_fifo.vhd:177:22  */
endmodule

module neorv32_bus_reg_9159cb8bcee7fcb95582f140960cdae72788d326
  (input  clk_i,
   input  rstn_i,
   input  [31:0] host_req_i_addr,
   input  [31:0] host_req_i_data,
   input  [3:0] host_req_i_ben,
   input  host_req_i_stb,
   input  host_req_i_rw,
   input  host_req_i_src,
   input  host_req_i_priv,
   input  host_req_i_amo,
   input  [3:0] host_req_i_amoop,
   input  host_req_i_fence,
   input  host_req_i_sleep,
   input  host_req_i_debug,
   input  [31:0] device_rsp_i_data,
   input  device_rsp_i_ack,
   input  device_rsp_i_err,
   output [31:0] host_rsp_o_data,
   output host_rsp_o_ack,
   output host_rsp_o_err,
   output [31:0] device_req_o_addr,
   output [31:0] device_req_o_data,
   output [3:0] device_req_o_ben,
   output device_req_o_stb,
   output device_req_o_rw,
   output device_req_o_src,
   output device_req_o_priv,
   output device_req_o_amo,
   output [3:0] device_req_o_amoop,
   output device_req_o_fence,
   output device_req_o_sleep,
   output device_req_o_debug);
  wire [79:0] n7774_o;
  wire [31:0] n7776_o;
  wire n7777_o;
  wire n7778_o;
  wire [31:0] n7780_o;
  wire [31:0] n7781_o;
  wire [3:0] n7782_o;
  wire n7783_o;
  wire n7784_o;
  wire n7785_o;
  wire n7786_o;
  wire n7787_o;
  wire [3:0] n7788_o;
  wire n7789_o;
  wire n7790_o;
  wire n7791_o;
  wire [33:0] n7792_o;
  wire n7794_o;
  wire n7796_o;
  wire n7798_o;
  wire [10:0] n7799_o;
  wire [10:0] n7800_o;
  wire [10:0] n7801_o;
  wire [67:0] n7802_o;
  wire [67:0] n7803_o;
  wire [67:0] n7804_o;
  wire [79:0] n7805_o;
  wire n7811_o;
  reg [33:0] n7817_q;
  reg [79:0] n7818_q;
  assign host_rsp_o_data = n7776_o;
  assign host_rsp_o_ack = n7777_o;
  assign host_rsp_o_err = n7778_o;
  assign device_req_o_addr = n7780_o;
  assign device_req_o_data = n7781_o;
  assign device_req_o_ben = n7782_o;
  assign device_req_o_stb = n7783_o;
  assign device_req_o_rw = n7784_o;
  assign device_req_o_src = n7785_o;
  assign device_req_o_priv = n7786_o;
  assign device_req_o_amo = n7787_o;
  assign device_req_o_amoop = n7788_o;
  assign device_req_o_fence = n7789_o;
  assign device_req_o_sleep = n7790_o;
  assign device_req_o_debug = n7791_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:32  */
  assign n7774_o = {host_req_i_debug, host_req_i_sleep, host_req_i_fence, host_req_i_amoop, host_req_i_amo, host_req_i_priv, host_req_i_src, host_req_i_rw, host_req_i_stb, host_req_i_ben, host_req_i_data, host_req_i_addr};
  assign n7776_o = n7817_q[31:0];
  assign n7777_o = n7817_q[32];
  assign n7778_o = n7817_q[33];
  assign n7780_o = n7818_q[31:0];
  assign n7781_o = n7818_q[63:32];
  assign n7782_o = n7818_q[67:64];
  assign n7783_o = n7818_q[68];
  assign n7784_o = n7818_q[69];
  assign n7785_o = n7818_q[70];
  assign n7786_o = n7818_q[71];
  assign n7787_o = n7818_q[72];
  assign n7788_o = n7818_q[76:73];
  assign n7789_o = n7818_q[77];
  assign n7790_o = n7818_q[78];
  assign n7791_o = n7818_q[79];
  assign n7792_o = {device_rsp_i_err, device_rsp_i_ack, device_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:252:18  */
  assign n7794_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:255:24  */
  assign n7796_o = n7774_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:258:40  */
  assign n7798_o = n7774_o[68];
  assign n7799_o = n7774_o[79:69];
  assign n7800_o = n7818_q[79:69];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:255:9  */
  assign n7801_o = n7796_o ? n7799_o : n7800_o;
  assign n7802_o = n7774_o[67:0];
  assign n7803_o = n7818_q[67:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:255:9  */
  assign n7804_o = n7796_o ? n7802_o : n7803_o;
  assign n7805_o = {n7801_o, n7798_o, n7804_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:275:18  */
  assign n7811_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:277:7  */
  always @(posedge clk_i or posedge n7811_o)
    if (n7811_o)
      n7817_q <= 34'b0000000000000000000000000000000000;
    else
      n7817_q <= n7792_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:254:7  */
  always @(posedge clk_i or posedge n7794_o)
    if (n7794_o)
      n7818_q <= 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n7818_q <= n7805_o;
endmodule

module neorv32_cpu_pmp_2_64_9159cb8bcee7fcb95582f140960cdae72788d326
  (input  clk_i,
   input  rstn_i,
   input  ctrl_i_rf_wb_en,
   input  [4:0] ctrl_i_rf_rs1,
   input  [4:0] ctrl_i_rf_rs2,
   input  [4:0] ctrl_i_rf_rd,
   input  ctrl_i_rf_zero_we,
   input  [2:0] ctrl_i_alu_op,
   input  ctrl_i_alu_sub,
   input  ctrl_i_alu_opa_mux,
   input  ctrl_i_alu_opb_mux,
   input  ctrl_i_alu_unsigned,
   input  ctrl_i_alu_cp_alu,
   input  ctrl_i_alu_cp_cfu,
   input  ctrl_i_alu_cp_fpu,
   input  ctrl_i_lsu_req,
   input  ctrl_i_lsu_rw,
   input  ctrl_i_lsu_mo_we,
   input  ctrl_i_lsu_fence,
   input  ctrl_i_lsu_priv,
   input  [2:0] ctrl_i_ir_funct3,
   input  [11:0] ctrl_i_ir_funct12,
   input  [6:0] ctrl_i_ir_opcode,
   input  ctrl_i_cpu_priv,
   input  ctrl_i_cpu_sleep,
   input  ctrl_i_cpu_trap,
   input  ctrl_i_cpu_debug,
   input  csr_we_i,
   input  [11:0] csr_addr_i,
   input  [31:0] csr_wdata_i,
   input  [31:0] addr_if_i,
   input  [31:0] addr_ls_i,
   output [31:0] csr_rdata_o,
   output fault_o);
  wire [57:0] n6966_o;
  wire [15:0] pmpcfg;
  wire [3:0] pmpcfg_we;
  wire [63:0] pmpaddr;
  wire [15:0] pmpaddr_we;
  wire [127:0] cfg_rd;
  wire [127:0] cfg_rd32;
  wire [511:0] addr_rd;
  wire [31:0] acc_addr;
  wire acc_priv;
  wire [51:0] addr_mask_napot;
  wire [51:0] addr_mask;
  wire [1:0] cmp_na;
  wire [1:0] cmp_ge;
  wire [1:0] cmp_lt;
  wire [1:0] match;
  wire [1:0] allow;
  wire [2:0] fail;
  wire [9:0] n6970_o;
  wire n6972_o;
  wire n6973_o;
  wire [1:0] n6974_o;
  localparam [3:0] n6977_o = 4'b0000;
  wire [3:0] n6981_o;
  wire n6986_o;
  wire n6989_o;
  wire n6990_o;
  wire n6991_o;
  wire n6992_o;
  wire n6993_o;
  wire n6994_o;
  wire n6995_o;
  wire [1:0] n6996_o;
  wire n7004_o;
  wire n7006_o;
  wire n7008_o;
  wire [1:0] n7010_o;
  wire n7012_o;
  wire [7:0] n7013_o;
  wire n7029_o;
  wire n7032_o;
  wire n7033_o;
  wire n7034_o;
  wire n7035_o;
  wire n7036_o;
  wire n7037_o;
  wire n7038_o;
  wire [1:0] n7039_o;
  wire n7047_o;
  wire n7049_o;
  wire n7051_o;
  wire [1:0] n7052_o;
  wire n7054_o;
  wire [7:0] n7055_o;
  wire [7:0] n7070_o;
  wire n7072_o;
  wire n7073_o;
  wire [3:0] n7074_o;
  localparam [15:0] n7077_o = 16'b0000000000000000;
  wire [15:0] n7081_o;
  wire n7085_o;
  wire n7088_o;
  wire n7089_o;
  wire n7090_o;
  wire n7091_o;
  wire n7092_o;
  wire n7093_o;
  wire [1:0] n7094_o;
  wire n7096_o;
  wire n7097_o;
  wire [29:0] n7098_o;
  wire [31:0] n7100_o;
  wire n7104_o;
  wire n7110_o;
  wire n7113_o;
  wire n7114_o;
  wire n7115_o;
  wire n7116_o;
  wire [29:0] n7117_o;
  wire [31:0] n7119_o;
  wire [6:0] n7127_o;
  wire n7129_o;
  wire n7130_o;
  wire n7131_o;
  wire [1:0] n7132_o;
  wire [1:0] n7135_o;
  wire [3:0] n7138_o;
  wire [3:0] n7141_o;
  wire [31:0] n7144_o;
  wire [31:0] n7146_o;
  wire [7:0] n7148_o;
  localparam [31:0] n7150_o = 32'b00000000000000000000000000000000;
  wire [1:0] n7152_o;
  wire n7156_o;
  wire n7157_o;
  wire n7159_o;
  wire [5:0] n7160_o;
  wire [5:0] n7161_o;
  wire [23:0] n7162_o;
  wire [7:0] n7164_o;
  localparam [31:0] n7166_o = 32'b00000000000000000000000000000000;
  wire [1:0] n7168_o;
  wire n7172_o;
  wire n7173_o;
  wire n7175_o;
  wire [5:0] n7176_o;
  wire [5:0] n7177_o;
  wire [23:0] n7178_o;
  wire [7:0] n7208_o;
  wire [7:0] n7209_o;
  wire [15:0] n7210_o;
  wire [7:0] n7211_o;
  wire [23:0] n7212_o;
  wire [7:0] n7213_o;
  wire [31:0] n7214_o;
  wire [7:0] n7215_o;
  wire [7:0] n7216_o;
  wire [15:0] n7217_o;
  wire [7:0] n7218_o;
  wire [23:0] n7219_o;
  wire [7:0] n7220_o;
  wire [31:0] n7221_o;
  wire [7:0] n7222_o;
  wire [7:0] n7223_o;
  wire [15:0] n7224_o;
  wire [7:0] n7225_o;
  wire [23:0] n7226_o;
  wire [7:0] n7227_o;
  wire [31:0] n7228_o;
  wire [7:0] n7229_o;
  wire [7:0] n7230_o;
  wire [15:0] n7231_o;
  wire [7:0] n7232_o;
  wire [23:0] n7233_o;
  wire [7:0] n7234_o;
  wire [31:0] n7235_o;
  wire n7236_o;
  wire n7237_o;
  wire [31:0] n7238_o;
  wire n7239_o;
  wire n7240_o;
  wire n7241_o;
  wire n7242_o;
  wire n7243_o;
  wire n7245_o;
  wire n7246_o;
  wire n7247_o;
  wire n7248_o;
  wire n7249_o;
  wire n7250_o;
  wire n7251_o;
  wire n7252_o;
  wire n7253_o;
  wire n7254_o;
  wire n7255_o;
  wire n7256_o;
  wire n7257_o;
  wire n7258_o;
  wire n7259_o;
  wire n7260_o;
  wire n7261_o;
  wire n7262_o;
  wire n7263_o;
  wire n7264_o;
  wire n7265_o;
  wire n7266_o;
  wire n7267_o;
  wire n7268_o;
  wire n7269_o;
  wire n7270_o;
  wire n7271_o;
  wire n7272_o;
  wire n7273_o;
  wire n7274_o;
  wire n7275_o;
  wire n7276_o;
  wire n7277_o;
  wire n7278_o;
  wire n7279_o;
  wire n7280_o;
  wire n7281_o;
  wire n7282_o;
  wire n7283_o;
  wire n7284_o;
  wire n7285_o;
  wire n7286_o;
  wire n7287_o;
  wire n7288_o;
  wire n7289_o;
  wire n7290_o;
  wire n7291_o;
  wire n7292_o;
  wire n7293_o;
  wire n7294_o;
  wire n7295_o;
  wire n7296_o;
  wire n7297_o;
  wire n7298_o;
  wire n7299_o;
  wire n7300_o;
  wire n7301_o;
  wire n7302_o;
  wire n7303_o;
  wire n7304_o;
  wire n7305_o;
  wire n7306_o;
  wire n7307_o;
  wire n7308_o;
  wire n7309_o;
  wire n7310_o;
  wire n7311_o;
  wire n7312_o;
  wire n7313_o;
  wire n7314_o;
  wire n7315_o;
  wire n7316_o;
  wire n7317_o;
  wire n7318_o;
  wire n7319_o;
  wire n7320_o;
  wire n7321_o;
  wire n7322_o;
  wire n7323_o;
  wire n7324_o;
  wire n7325_o;
  wire n7326_o;
  wire n7327_o;
  wire n7328_o;
  wire n7329_o;
  wire n7330_o;
  wire n7331_o;
  wire n7332_o;
  wire n7333_o;
  wire n7334_o;
  wire n7335_o;
  wire n7336_o;
  wire n7337_o;
  wire n7338_o;
  wire n7339_o;
  wire n7340_o;
  wire n7341_o;
  wire n7342_o;
  wire n7343_o;
  wire n7344_o;
  wire n7346_o;
  wire n7349_o;
  wire [25:0] n7350_o;
  wire [25:0] n7352_o;
  wire [25:0] n7358_o;
  wire [25:0] n7359_o;
  wire [25:0] n7360_o;
  wire [25:0] n7361_o;
  wire [25:0] n7362_o;
  wire [25:0] n7363_o;
  wire n7364_o;
  wire n7366_o;
  wire n7367_o;
  wire n7371_o;
  wire [1:0] n7375_o;
  wire n7377_o;
  wire n7379_o;
  wire n7380_o;
  wire n7381_o;
  wire n7382_o;
  wire n7383_o;
  wire n7384_o;
  wire n7386_o;
  wire n7387_o;
  wire n7389_o;
  wire n7390_o;
  wire n7393_o;
  wire n7394_o;
  wire n7395_o;
  wire n7396_o;
  wire n7397_o;
  wire n7398_o;
  wire n7399_o;
  wire n7400_o;
  wire n7401_o;
  wire n7402_o;
  wire n7403_o;
  wire n7404_o;
  wire n7405_o;
  wire n7406_o;
  wire n7407_o;
  wire n7408_o;
  wire n7409_o;
  wire n7410_o;
  wire n7411_o;
  wire n7412_o;
  wire n7413_o;
  wire n7414_o;
  wire n7415_o;
  wire n7416_o;
  wire n7419_o;
  wire n7420_o;
  wire n7421_o;
  wire n7422_o;
  wire n7423_o;
  wire n7424_o;
  wire n7425_o;
  wire n7426_o;
  wire n7427_o;
  wire n7428_o;
  wire n7429_o;
  wire n7430_o;
  wire n7431_o;
  wire n7432_o;
  wire n7433_o;
  wire n7434_o;
  wire n7435_o;
  wire n7436_o;
  wire n7437_o;
  wire n7438_o;
  wire n7439_o;
  wire n7440_o;
  wire n7441_o;
  wire n7442_o;
  wire n7443_o;
  wire n7444_o;
  wire n7445_o;
  wire n7446_o;
  wire n7447_o;
  wire n7448_o;
  wire n7449_o;
  wire n7450_o;
  wire n7451_o;
  wire n7452_o;
  wire n7453_o;
  wire n7454_o;
  wire n7455_o;
  wire n7456_o;
  wire n7457_o;
  wire n7458_o;
  wire n7459_o;
  wire n7460_o;
  wire n7461_o;
  wire n7462_o;
  wire n7463_o;
  wire n7464_o;
  wire n7465_o;
  wire n7466_o;
  wire n7467_o;
  wire n7468_o;
  wire n7469_o;
  wire n7470_o;
  wire n7471_o;
  wire n7472_o;
  wire n7473_o;
  wire n7474_o;
  wire n7475_o;
  wire n7476_o;
  wire n7477_o;
  wire n7478_o;
  wire n7479_o;
  wire n7480_o;
  wire n7481_o;
  wire n7482_o;
  wire n7483_o;
  wire n7484_o;
  wire n7485_o;
  wire n7486_o;
  wire n7487_o;
  wire n7488_o;
  wire n7489_o;
  wire n7490_o;
  wire n7491_o;
  wire n7492_o;
  wire n7493_o;
  wire n7494_o;
  wire n7495_o;
  wire n7496_o;
  wire n7497_o;
  wire n7498_o;
  wire n7499_o;
  wire n7500_o;
  wire n7501_o;
  wire n7502_o;
  wire n7503_o;
  wire n7504_o;
  wire n7505_o;
  wire n7506_o;
  wire n7507_o;
  wire n7508_o;
  wire n7509_o;
  wire n7510_o;
  wire n7511_o;
  wire n7512_o;
  wire n7513_o;
  wire n7514_o;
  wire n7515_o;
  wire n7516_o;
  wire n7517_o;
  wire n7518_o;
  wire n7520_o;
  wire n7523_o;
  wire [25:0] n7524_o;
  wire [25:0] n7526_o;
  wire [25:0] n7532_o;
  wire [25:0] n7533_o;
  wire [25:0] n7534_o;
  wire [25:0] n7535_o;
  wire [25:0] n7536_o;
  wire [25:0] n7537_o;
  wire n7538_o;
  wire n7540_o;
  wire n7541_o;
  wire [25:0] n7544_o;
  wire [25:0] n7545_o;
  wire n7546_o;
  wire n7548_o;
  wire n7549_o;
  wire [25:0] n7552_o;
  wire [25:0] n7553_o;
  wire n7554_o;
  wire n7556_o;
  wire n7557_o;
  wire [1:0] n7560_o;
  wire n7562_o;
  wire n7564_o;
  wire n7565_o;
  wire n7566_o;
  wire n7567_o;
  wire n7568_o;
  wire n7570_o;
  wire n7571_o;
  wire n7573_o;
  wire n7574_o;
  wire n7577_o;
  wire n7578_o;
  wire n7579_o;
  wire n7580_o;
  wire n7581_o;
  wire n7582_o;
  wire n7583_o;
  wire n7584_o;
  wire n7585_o;
  wire n7586_o;
  wire n7587_o;
  wire n7588_o;
  wire n7589_o;
  wire n7590_o;
  wire n7591_o;
  wire n7592_o;
  wire n7593_o;
  wire n7594_o;
  wire n7595_o;
  wire n7596_o;
  wire n7597_o;
  wire n7598_o;
  wire n7599_o;
  wire n7600_o;
  wire n7604_o;
  wire n7605_o;
  wire n7607_o;
  wire n7608_o;
  wire n7609_o;
  wire n7610_o;
  wire n7611_o;
  wire n7612_o;
  wire n7613_o;
  wire n7614_o;
  wire n7615_o;
  wire n7616_o;
  wire n7618_o;
  wire n7620_o;
  wire n7621_o;
  wire n7622_o;
  wire n7623_o;
  wire [7:0] n7628_o;
  wire [7:0] n7629_o;
  reg [7:0] n7630_q;
  wire [7:0] n7631_o;
  wire [7:0] n7632_o;
  reg [7:0] n7633_q;
  wire [15:0] n7634_o;
  wire [31:0] n7635_o;
  wire [31:0] n7636_o;
  reg [31:0] n7637_q;
  wire [31:0] n7638_o;
  wire [31:0] n7639_o;
  reg [31:0] n7640_q;
  wire [63:0] n7641_o;
  wire [127:0] n7642_o;
  wire [127:0] n7643_o;
  wire [511:0] n7644_o;
  wire [51:0] n7645_o;
  reg [25:0] n7646_q;
  reg [25:0] n7647_q;
  wire [51:0] n7648_o;
  wire [1:0] n7649_o;
  wire [1:0] n7650_o;
  wire [1:0] n7651_o;
  wire [1:0] n7652_o;
  wire [1:0] n7653_o;
  wire [2:0] n7654_o;
  reg n7655_q;
  wire n7656_o;
  wire n7657_o;
  wire n7658_o;
  wire n7659_o;
  wire n7660_o;
  wire n7661_o;
  wire n7662_o;
  wire n7663_o;
  wire n7664_o;
  wire n7665_o;
  wire n7666_o;
  wire n7667_o;
  wire n7668_o;
  wire n7669_o;
  wire n7670_o;
  wire n7671_o;
  wire [3:0] n7672_o;
  wire n7673_o;
  wire n7674_o;
  wire n7675_o;
  wire n7676_o;
  wire n7677_o;
  wire n7678_o;
  wire n7679_o;
  wire n7680_o;
  wire n7681_o;
  wire n7682_o;
  wire n7683_o;
  wire n7684_o;
  wire n7685_o;
  wire n7686_o;
  wire n7687_o;
  wire n7688_o;
  wire n7689_o;
  wire n7690_o;
  wire n7691_o;
  wire n7692_o;
  wire n7693_o;
  wire n7694_o;
  wire n7695_o;
  wire n7696_o;
  wire n7697_o;
  wire n7698_o;
  wire n7699_o;
  wire n7700_o;
  wire n7701_o;
  wire n7702_o;
  wire n7703_o;
  wire n7704_o;
  wire n7705_o;
  wire n7706_o;
  wire n7707_o;
  wire n7708_o;
  wire n7709_o;
  wire n7710_o;
  wire n7711_o;
  wire n7712_o;
  wire n7713_o;
  wire n7714_o;
  wire n7715_o;
  wire n7716_o;
  wire n7717_o;
  wire n7718_o;
  wire n7719_o;
  wire n7720_o;
  wire n7721_o;
  wire n7722_o;
  wire n7723_o;
  wire n7724_o;
  wire n7725_o;
  wire n7726_o;
  wire n7727_o;
  wire n7728_o;
  wire n7729_o;
  wire n7730_o;
  wire n7731_o;
  wire n7732_o;
  wire n7733_o;
  wire n7734_o;
  wire n7735_o;
  wire n7736_o;
  wire n7737_o;
  wire n7738_o;
  wire n7739_o;
  wire n7740_o;
  wire [15:0] n7741_o;
  wire [31:0] n7742_o;
  wire [31:0] n7743_o;
  wire [31:0] n7744_o;
  wire [31:0] n7745_o;
  wire [1:0] n7746_o;
  reg [31:0] n7747_o;
  wire [31:0] n7748_o;
  wire [31:0] n7749_o;
  wire [31:0] n7750_o;
  wire [31:0] n7751_o;
  wire [31:0] n7752_o;
  wire [31:0] n7753_o;
  wire [31:0] n7754_o;
  wire [31:0] n7755_o;
  wire [31:0] n7756_o;
  wire [31:0] n7757_o;
  wire [31:0] n7758_o;
  wire [31:0] n7759_o;
  wire [31:0] n7760_o;
  wire [31:0] n7761_o;
  wire [31:0] n7762_o;
  wire [31:0] n7763_o;
  wire [1:0] n7764_o;
  reg [31:0] n7765_o;
  wire [1:0] n7766_o;
  reg [31:0] n7767_o;
  wire [1:0] n7768_o;
  reg [31:0] n7769_o;
  wire [1:0] n7770_o;
  reg [31:0] n7771_o;
  wire [1:0] n7772_o;
  reg [31:0] n7773_o;
  assign csr_rdata_o = n7146_o;
  assign fault_o = n7655_q;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:32:5  */
  assign n6966_o = {ctrl_i_cpu_debug, ctrl_i_cpu_trap, ctrl_i_cpu_sleep, ctrl_i_cpu_priv, ctrl_i_ir_opcode, ctrl_i_ir_funct12, ctrl_i_ir_funct3, ctrl_i_lsu_priv, ctrl_i_lsu_fence, ctrl_i_lsu_mo_we, ctrl_i_lsu_rw, ctrl_i_lsu_req, ctrl_i_alu_cp_fpu, ctrl_i_alu_cp_cfu, ctrl_i_alu_cp_alu, ctrl_i_alu_unsigned, ctrl_i_alu_opb_mux, ctrl_i_alu_opa_mux, ctrl_i_alu_sub, ctrl_i_alu_op, ctrl_i_rf_zero_we, ctrl_i_rf_rd, ctrl_i_rf_rs2, ctrl_i_rf_rs1, ctrl_i_rf_wb_en};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:72:10  */
  assign pmpcfg = n7634_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:73:10  */
  assign pmpcfg_we = n6981_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:77:10  */
  assign pmpaddr = n7641_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:78:10  */
  assign pmpaddr_we = n7081_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:84:10  */
  assign cfg_rd = n7642_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:85:10  */
  assign cfg_rd32 = n7643_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:86:10  */
  assign addr_rd = n7644_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:89:10  */
  assign acc_addr = n7238_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:90:10  */
  assign acc_priv = n7242_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:94:10  */
  assign addr_mask_napot = n7645_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:94:27  */
  assign addr_mask = n7648_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:97:10  */
  assign cmp_na = n7649_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:97:18  */
  assign cmp_ge = n7650_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:97:26  */
  assign cmp_lt = n7651_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:100:10  */
  assign match = n7652_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:101:10  */
  assign allow = n7653_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:102:10  */
  assign fail = n7654_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:117:19  */
  assign n6970_o = csr_addr_i[11:2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:117:33  */
  assign n6972_o = n6970_o == 10'b0011101000;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:117:63  */
  assign n6973_o = csr_we_i & n6972_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:47  */
  assign n6974_o = csr_addr_i[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:117:5  */
  assign n6981_o = n6973_o ? n7672_o : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:128:18  */
  assign n6986_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:22  */
  assign n6989_o = pmpcfg_we[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:49  */
  assign n6990_o = pmpcfg[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:59  */
  assign n6991_o = ~n6990_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:35  */
  assign n6992_o = n6991_o & n6989_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:133:44  */
  assign n6993_o = csr_wdata_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:134:44  */
  assign n6994_o = csr_wdata_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:135:44  */
  assign n6995_o = csr_wdata_i[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:137:32  */
  assign n6996_o = csr_wdata_i[4:3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:141:23  */
  assign n7004_o = n6996_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:141:39  */
  assign n7006_o = 1'b1 & n7004_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:140:57  */
  assign n7008_o = 1'b0 | n7006_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:138:11  */
  assign n7010_o = n7008_o ? 2'b00 : n6996_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:149:45  */
  assign n7012_o = csr_wdata_i[7];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  assign n7013_o = {n7012_o, 2'b00, n7010_o, n6995_o, n6994_o, n6993_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:128:18  */
  assign n7029_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:22  */
  assign n7032_o = pmpcfg_we[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:49  */
  assign n7033_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:59  */
  assign n7034_o = ~n7033_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:131:35  */
  assign n7035_o = n7034_o & n7032_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:133:44  */
  assign n7036_o = csr_wdata_i[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:134:44  */
  assign n7037_o = csr_wdata_i[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:135:44  */
  assign n7038_o = csr_wdata_i[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:137:32  */
  assign n7039_o = csr_wdata_i[12:11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:141:23  */
  assign n7047_o = n7039_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:141:39  */
  assign n7049_o = 1'b1 & n7047_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:140:57  */
  assign n7051_o = 1'b0 | n7049_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:138:11  */
  assign n7052_o = n7051_o ? 2'b00 : n7039_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:149:45  */
  assign n7054_o = csr_wdata_i[15];
  assign n7055_o = {n7054_o, 2'b00, n7052_o, n7038_o, n7037_o, n7036_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:161:19  */
  assign n7070_o = csr_addr_i[11:4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:161:33  */
  assign n7072_o = n7070_o == 8'b00111011;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:161:64  */
  assign n7073_o = csr_we_i & n7072_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:48  */
  assign n7074_o = csr_addr_i[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:161:5  */
  assign n7081_o = n7073_o ? n7741_o : 16'b0000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:171:18  */
  assign n7085_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:23  */
  assign n7088_o = pmpaddr_we[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:48  */
  assign n7089_o = pmpcfg[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:58  */
  assign n7090_o = ~n7089_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:34  */
  assign n7091_o = n7090_o & n7088_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:176:28  */
  assign n7092_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:176:38  */
  assign n7093_o = ~n7092_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:176:60  */
  assign n7094_o = pmpcfg[4:3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:176:87  */
  assign n7096_o = n7094_o != 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:176:45  */
  assign n7097_o = n7093_o | n7096_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:177:47  */
  assign n7098_o = csr_wdata_i[29:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:177:34  */
  assign n7100_o = {2'b00, n7098_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:9  */
  assign n7104_o = n7097_o & n7091_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:171:18  */
  assign n7110_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:23  */
  assign n7113_o = pmpaddr_we[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:48  */
  assign n7114_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:58  */
  assign n7115_o = ~n7114_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:174:34  */
  assign n7116_o = n7115_o & n7113_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:180:45  */
  assign n7117_o = csr_wdata_i[29:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:180:32  */
  assign n7119_o = {2'b00, n7117_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:192:19  */
  assign n7127_o = csr_addr_i[11:5];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:192:33  */
  assign n7129_o = n7127_o == 7'b0011101;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:193:21  */
  assign n7130_o = csr_addr_i[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:193:25  */
  assign n7131_o = ~n7130_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:63  */
  assign n7132_o = csr_addr_i[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:33  */
  assign n7135_o = 2'b11 - n7132_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:62  */
  assign n7138_o = csr_addr_i[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:32  */
  assign n7141_o = 4'b1111 - n7138_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:193:7  */
  assign n7144_o = n7131_o ? n7747_o : n7773_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:192:5  */
  assign n7146_o = n7129_o ? n7144_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:207:24  */
  assign n7148_o = pmpcfg[15:8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1971:27  */
  assign n7152_o = n7150_o[31:30];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:24  */
  assign n7156_o = pmpcfg[12];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:35  */
  assign n7157_o = ~n7156_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1966:34  */
  assign n7159_o = pmpaddr[37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1964:28  */
  assign n7160_o = {n7159_o, 5'b11111};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:11  */
  assign n7161_o = n7157_o ? 6'b000000 : n7160_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1963:34  */
  assign n7162_o = pmpaddr[61:38];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:207:24  */
  assign n7164_o = pmpcfg[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1962:40  */
  assign n7168_o = n7166_o[31:30];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:24  */
  assign n7172_o = pmpcfg[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:35  */
  assign n7173_o = ~n7172_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1953:5  */
  assign n7175_o = pmpaddr[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1981:63  */
  assign n7176_o = {n7175_o, 5'b11111};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:222:11  */
  assign n7177_o = n7173_o ? 6'b000000 : n7176_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1981:81  */
  assign n7178_o = pmpaddr[29:6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:26  */
  assign n7208_o = cfg_rd[103:96];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:42  */
  assign n7209_o = cfg_rd[111:104];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:34  */
  assign n7210_o = {n7208_o, n7209_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:58  */
  assign n7211_o = cfg_rd[119:112];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:50  */
  assign n7212_o = {n7210_o, n7211_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:74  */
  assign n7213_o = cfg_rd[127:120];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:66  */
  assign n7214_o = {n7212_o, n7213_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:26  */
  assign n7215_o = cfg_rd[71:64];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:42  */
  assign n7216_o = cfg_rd[79:72];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:34  */
  assign n7217_o = {n7215_o, n7216_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:58  */
  assign n7218_o = cfg_rd[87:80];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:50  */
  assign n7219_o = {n7217_o, n7218_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:74  */
  assign n7220_o = cfg_rd[95:88];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:66  */
  assign n7221_o = {n7219_o, n7220_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:26  */
  assign n7222_o = cfg_rd[39:32];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:42  */
  assign n7223_o = cfg_rd[47:40];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:34  */
  assign n7224_o = {n7222_o, n7223_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:58  */
  assign n7225_o = cfg_rd[55:48];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:50  */
  assign n7226_o = {n7224_o, n7225_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:74  */
  assign n7227_o = cfg_rd[63:56];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:66  */
  assign n7228_o = {n7226_o, n7227_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:26  */
  assign n7229_o = cfg_rd[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:42  */
  assign n7230_o = cfg_rd[15:8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:34  */
  assign n7231_o = {n7229_o, n7230_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:58  */
  assign n7232_o = cfg_rd[23:16];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:50  */
  assign n7233_o = {n7231_o, n7232_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:74  */
  assign n7234_o = cfg_rd[31:24];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:240:66  */
  assign n7235_o = {n7233_o, n7234_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:248:44  */
  assign n7236_o = n6966_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:248:54  */
  assign n7237_o = ~n7236_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:248:31  */
  assign n7238_o = n7237_o ? addr_if_i : addr_ls_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:249:22  */
  assign n7239_o = n6966_o[54];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:249:44  */
  assign n7240_o = n6966_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:249:54  */
  assign n7241_o = ~n7240_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:249:31  */
  assign n7242_o = n7241_o ? n7239_o : n7243_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:249:73  */
  assign n7243_o = n6966_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7245_o = addr_mask_napot[26];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7246_o = pmpaddr[36];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7247_o = ~n7246_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7248_o = n7245_o | n7247_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7249_o = addr_mask_napot[27];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7250_o = pmpaddr[37];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7251_o = ~n7250_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7252_o = n7249_o | n7251_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7253_o = addr_mask_napot[28];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7254_o = pmpaddr[38];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7255_o = ~n7254_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7256_o = n7253_o | n7255_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7257_o = addr_mask_napot[29];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7258_o = pmpaddr[39];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7259_o = ~n7258_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7260_o = n7257_o | n7259_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7261_o = addr_mask_napot[30];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7262_o = pmpaddr[40];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7263_o = ~n7262_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7264_o = n7261_o | n7263_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7265_o = addr_mask_napot[31];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7266_o = pmpaddr[41];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7267_o = ~n7266_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7268_o = n7265_o | n7267_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7269_o = addr_mask_napot[32];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7270_o = pmpaddr[42];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7271_o = ~n7270_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7272_o = n7269_o | n7271_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7273_o = addr_mask_napot[33];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7274_o = pmpaddr[43];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7275_o = ~n7274_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7276_o = n7273_o | n7275_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7277_o = addr_mask_napot[34];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7278_o = pmpaddr[44];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7279_o = ~n7278_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7280_o = n7277_o | n7279_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7281_o = addr_mask_napot[35];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7282_o = pmpaddr[45];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7283_o = ~n7282_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7284_o = n7281_o | n7283_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7285_o = addr_mask_napot[36];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7286_o = pmpaddr[46];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7287_o = ~n7286_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7288_o = n7285_o | n7287_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7289_o = addr_mask_napot[37];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7290_o = pmpaddr[47];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7291_o = ~n7290_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7292_o = n7289_o | n7291_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7293_o = addr_mask_napot[38];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7294_o = pmpaddr[48];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7295_o = ~n7294_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7296_o = n7293_o | n7295_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7297_o = addr_mask_napot[39];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7298_o = pmpaddr[49];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7299_o = ~n7298_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7300_o = n7297_o | n7299_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7301_o = addr_mask_napot[40];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7302_o = pmpaddr[50];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7303_o = ~n7302_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7304_o = n7301_o | n7303_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7305_o = addr_mask_napot[41];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7306_o = pmpaddr[51];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7307_o = ~n7306_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7308_o = n7305_o | n7307_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7309_o = addr_mask_napot[42];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7310_o = pmpaddr[52];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7311_o = ~n7310_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7312_o = n7309_o | n7311_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7313_o = addr_mask_napot[43];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7314_o = pmpaddr[53];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7315_o = ~n7314_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7316_o = n7313_o | n7315_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7317_o = addr_mask_napot[44];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7318_o = pmpaddr[54];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7319_o = ~n7318_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7320_o = n7317_o | n7319_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7321_o = addr_mask_napot[45];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7322_o = pmpaddr[55];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7323_o = ~n7322_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7324_o = n7321_o | n7323_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7325_o = addr_mask_napot[46];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7326_o = pmpaddr[56];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7327_o = ~n7326_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7328_o = n7325_o | n7327_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7329_o = addr_mask_napot[47];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7330_o = pmpaddr[57];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7331_o = ~n7330_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7332_o = n7329_o | n7331_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7333_o = addr_mask_napot[48];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7334_o = pmpaddr[58];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7335_o = ~n7334_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7336_o = n7333_o | n7335_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7337_o = addr_mask_napot[49];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7338_o = pmpaddr[59];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7339_o = ~n7338_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7340_o = n7337_o | n7339_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7341_o = addr_mask_napot[50];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7342_o = pmpaddr[60];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7343_o = ~n7342_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7344_o = n7341_o | n7343_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:267:20  */
  assign n7346_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:270:24  */
  assign n7349_o = pmpcfg[11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:271:44  */
  assign n7350_o = addr_mask_napot[51:26];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:270:11  */
  assign n7352_o = n7349_o ? n7350_o : 26'b11111111111111111111111111;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:37  */
  assign n7358_o = acc_addr[31:6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:76  */
  assign n7359_o = addr_mask[51:26];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:63  */
  assign n7360_o = n7358_o & n7359_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:94  */
  assign n7361_o = pmpaddr[61:36];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:135  */
  assign n7362_o = addr_mask[51:26];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:122  */
  assign n7363_o = n7361_o & n7362_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:81  */
  assign n7364_o = n7360_o == n7363_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:141  */
  assign n7366_o = 1'b1 & n7364_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:22  */
  assign n7367_o = n7366_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:293:24  */
  assign n7371_o = 1'b1 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:20  */
  assign n7375_o = pmpcfg[12:11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:47  */
  assign n7377_o = n7375_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:61  */
  assign n7379_o = 1'b1 & n7377_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:311:29  */
  assign n7380_o = cmp_ge[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:311:48  */
  assign n7381_o = cmp_ge[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:311:38  */
  assign n7382_o = ~n7381_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:311:33  */
  assign n7383_o = n7380_o & n7382_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:23  */
  assign n7384_o = pmpcfg[12];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:53  */
  assign n7386_o = 1'b1 & n7384_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:314:27  */
  assign n7387_o = cmp_na[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:7  */
  assign n7389_o = n7386_o ? n7387_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:7  */
  assign n7390_o = n7379_o ? n7383_o : n7389_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:18  */
  assign n7393_o = n6966_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:28  */
  assign n7394_o = ~n7393_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:32  */
  assign n7395_o = pmpcfg[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:59  */
  assign n7396_o = pmpcfg[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:46  */
  assign n7397_o = ~n7396_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:42  */
  assign n7398_o = n7395_o | n7397_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:329:32  */
  assign n7399_o = pmpcfg[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:326:9  */
  assign n7400_o = acc_priv ? n7398_o : n7399_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:21  */
  assign n7401_o = n6966_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:28  */
  assign n7402_o = ~n7401_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:32  */
  assign n7403_o = pmpcfg[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:59  */
  assign n7404_o = pmpcfg[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:46  */
  assign n7405_o = ~n7404_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:42  */
  assign n7406_o = n7403_o | n7405_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:336:32  */
  assign n7407_o = pmpcfg[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:333:9  */
  assign n7408_o = acc_priv ? n7406_o : n7407_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:32  */
  assign n7409_o = pmpcfg[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:59  */
  assign n7410_o = pmpcfg[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:46  */
  assign n7411_o = ~n7410_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:42  */
  assign n7412_o = n7409_o | n7411_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:343:32  */
  assign n7413_o = pmpcfg[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:340:9  */
  assign n7414_o = acc_priv ? n7412_o : n7413_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:7  */
  assign n7415_o = n7402_o ? n7408_o : n7414_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:7  */
  assign n7416_o = n7394_o ? n7400_o : n7415_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7419_o = addr_mask_napot[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7420_o = pmpaddr[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7421_o = ~n7420_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7422_o = n7419_o | n7421_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7423_o = addr_mask_napot[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7424_o = pmpaddr[5];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7425_o = ~n7424_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7426_o = n7423_o | n7425_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7427_o = addr_mask_napot[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7428_o = pmpaddr[6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7429_o = ~n7428_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7430_o = n7427_o | n7429_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7431_o = addr_mask_napot[3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7432_o = pmpaddr[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7433_o = ~n7432_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7434_o = n7431_o | n7433_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7435_o = addr_mask_napot[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7436_o = pmpaddr[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7437_o = ~n7436_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7438_o = n7435_o | n7437_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7439_o = addr_mask_napot[5];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7440_o = pmpaddr[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7441_o = ~n7440_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7442_o = n7439_o | n7441_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7443_o = addr_mask_napot[6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7444_o = pmpaddr[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7445_o = ~n7444_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7446_o = n7443_o | n7445_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7447_o = addr_mask_napot[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7448_o = pmpaddr[11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7449_o = ~n7448_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7450_o = n7447_o | n7449_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7451_o = addr_mask_napot[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7452_o = pmpaddr[12];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7453_o = ~n7452_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7454_o = n7451_o | n7453_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7455_o = addr_mask_napot[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7456_o = pmpaddr[13];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7457_o = ~n7456_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7458_o = n7455_o | n7457_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7459_o = addr_mask_napot[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7460_o = pmpaddr[14];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7461_o = ~n7460_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7462_o = n7459_o | n7461_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7463_o = addr_mask_napot[11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7464_o = pmpaddr[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7465_o = ~n7464_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7466_o = n7463_o | n7465_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7467_o = addr_mask_napot[12];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7468_o = pmpaddr[16];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7469_o = ~n7468_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7470_o = n7467_o | n7469_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7471_o = addr_mask_napot[13];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7472_o = pmpaddr[17];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7473_o = ~n7472_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7474_o = n7471_o | n7473_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7475_o = addr_mask_napot[14];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7476_o = pmpaddr[18];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7477_o = ~n7476_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7478_o = n7475_o | n7477_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7479_o = addr_mask_napot[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7480_o = pmpaddr[19];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7481_o = ~n7480_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7482_o = n7479_o | n7481_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7483_o = addr_mask_napot[16];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7484_o = pmpaddr[20];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7485_o = ~n7484_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7486_o = n7483_o | n7485_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7487_o = addr_mask_napot[17];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7488_o = pmpaddr[21];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7489_o = ~n7488_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7490_o = n7487_o | n7489_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7491_o = addr_mask_napot[18];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7492_o = pmpaddr[22];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7493_o = ~n7492_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7494_o = n7491_o | n7493_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7495_o = addr_mask_napot[19];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7496_o = pmpaddr[23];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7497_o = ~n7496_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7498_o = n7495_o | n7497_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7499_o = addr_mask_napot[20];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7500_o = pmpaddr[24];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7501_o = ~n7500_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7502_o = n7499_o | n7501_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7503_o = addr_mask_napot[21];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7504_o = pmpaddr[25];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7505_o = ~n7504_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7506_o = n7503_o | n7505_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7507_o = addr_mask_napot[22];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7508_o = pmpaddr[26];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7509_o = ~n7508_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7510_o = n7507_o | n7509_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7511_o = addr_mask_napot[23];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7512_o = pmpaddr[27];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7513_o = ~n7512_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7514_o = n7511_o | n7513_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:52  */
  assign n7515_o = addr_mask_napot[24];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:76  */
  assign n7516_o = pmpaddr[28];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:62  */
  assign n7517_o = ~n7516_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:261:58  */
  assign n7518_o = n7515_o | n7517_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:267:20  */
  assign n7520_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:270:24  */
  assign n7523_o = pmpcfg[3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:271:44  */
  assign n7524_o = addr_mask_napot[25:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:270:11  */
  assign n7526_o = n7523_o ? n7524_o : 26'b11111111111111111111111111;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:37  */
  assign n7532_o = acc_addr[31:6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:76  */
  assign n7533_o = addr_mask[25:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:63  */
  assign n7534_o = n7532_o & n7533_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:94  */
  assign n7535_o = pmpaddr[29:4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:135  */
  assign n7536_o = addr_mask[25:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:122  */
  assign n7537_o = n7535_o & n7536_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:81  */
  assign n7538_o = n7534_o == n7537_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:141  */
  assign n7540_o = 1'b1 & n7538_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:289:22  */
  assign n7541_o = n7540_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:299:47  */
  assign n7544_o = acc_addr[31:6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:299:98  */
  assign n7545_o = pmpaddr[61:36];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:299:74  */
  assign n7546_o = $unsigned(n7544_o) >= $unsigned(n7545_o);
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:299:128  */
  assign n7548_o = 1'b1 & n7546_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:299:24  */
  assign n7549_o = n7548_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:300:47  */
  assign n7552_o = acc_addr[31:6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:300:98  */
  assign n7553_o = pmpaddr[29:4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:300:74  */
  assign n7554_o = $unsigned(n7552_o) < $unsigned(n7553_o);
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:300:128  */
  assign n7556_o = 1'b1 & n7554_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:300:24  */
  assign n7557_o = n7556_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:20  */
  assign n7560_o = pmpcfg[4:3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:47  */
  assign n7562_o = n7560_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:61  */
  assign n7564_o = 1'b1 & n7562_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:309:29  */
  assign n7565_o = cmp_ge[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:309:43  */
  assign n7566_o = cmp_lt[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:309:33  */
  assign n7567_o = n7565_o & n7566_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:23  */
  assign n7568_o = pmpcfg[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:53  */
  assign n7570_o = 1'b1 & n7568_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:314:27  */
  assign n7571_o = cmp_na[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:313:7  */
  assign n7573_o = n7570_o ? n7571_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:307:7  */
  assign n7574_o = n7564_o ? n7567_o : n7573_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:18  */
  assign n7577_o = n6966_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:28  */
  assign n7578_o = ~n7577_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:32  */
  assign n7579_o = pmpcfg[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:59  */
  assign n7580_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:46  */
  assign n7581_o = ~n7580_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:327:42  */
  assign n7582_o = n7579_o | n7581_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:329:32  */
  assign n7583_o = pmpcfg[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:326:9  */
  assign n7584_o = acc_priv ? n7582_o : n7583_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:21  */
  assign n7585_o = n6966_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:28  */
  assign n7586_o = ~n7585_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:32  */
  assign n7587_o = pmpcfg[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:59  */
  assign n7588_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:46  */
  assign n7589_o = ~n7588_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:334:42  */
  assign n7590_o = n7587_o | n7589_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:336:32  */
  assign n7591_o = pmpcfg[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:333:9  */
  assign n7592_o = acc_priv ? n7590_o : n7591_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:32  */
  assign n7593_o = pmpcfg[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:59  */
  assign n7594_o = pmpcfg[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:46  */
  assign n7595_o = ~n7594_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:341:42  */
  assign n7596_o = n7593_o | n7595_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:343:32  */
  assign n7597_o = pmpcfg[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:340:9  */
  assign n7598_o = acc_priv ? n7596_o : n7597_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:332:7  */
  assign n7599_o = n7586_o ? n7592_o : n7598_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:325:7  */
  assign n7600_o = n7578_o ? n7584_o : n7599_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:355:43  */
  assign n7604_o = acc_priv != 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:355:28  */
  assign n7605_o = n7604_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:25  */
  assign n7607_o = allow[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:16  */
  assign n7608_o = ~n7607_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:40  */
  assign n7609_o = match[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:29  */
  assign n7610_o = n7609_o ? n7608_o : n7611_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:60  */
  assign n7611_o = fail[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:25  */
  assign n7612_o = allow[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:16  */
  assign n7613_o = ~n7612_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:40  */
  assign n7614_o = match[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:29  */
  assign n7615_o = n7614_o ? n7613_o : n7616_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:358:60  */
  assign n7616_o = fail[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:364:16  */
  assign n7618_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:367:30  */
  assign n7620_o = n6966_o[57];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:367:19  */
  assign n7621_o = ~n7620_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:367:49  */
  assign n7622_o = fail[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:367:41  */
  assign n7623_o = n7621_o & n7622_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7628_o = pmpcfg[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7629_o = n7035_o ? n7055_o : n7628_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  always @(posedge clk_i or posedge n7029_o)
    if (n7029_o)
      n7630_q <= 8'b00000000;
    else
      n7630_q <= n7629_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7631_o = pmpcfg[15:8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7632_o = n6992_o ? n7013_o : n7631_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  always @(posedge clk_i or posedge n6986_o)
    if (n6986_o)
      n7633_q <= 8'b00000000;
    else
      n7633_q <= n7632_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:128:7  */
  assign n7634_o = {n7633_q, n7630_q};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  assign n7635_o = pmpaddr[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  assign n7636_o = n7116_o ? n7119_o : n7635_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  always @(posedge clk_i or posedge n7110_o)
    if (n7110_o)
      n7637_q <= 32'b00000000000000000000000000000000;
    else
      n7637_q <= n7636_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  assign n7638_o = pmpaddr[63:32];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  assign n7639_o = n7104_o ? n7100_o : n7638_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:173:7  */
  always @(posedge clk_i or posedge n7085_o)
    if (n7085_o)
      n7640_q <= 32'b00000000000000000000000000000000;
    else
      n7640_q <= n7639_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:171:7  */
  assign n7641_o = {n7640_q, n7637_q};
  assign n7642_o = {n7148_o, n7164_o, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  assign n7643_o = {n7214_o, n7221_o, n7228_o, n7235_o};
  assign n7644_o = {n7152_o, n7162_o, n7161_o, n7168_o, n7178_o, n7177_o, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000};
  assign n7645_o = {n7344_o, n7340_o, n7336_o, n7332_o, n7328_o, n7324_o, n7320_o, n7316_o, n7312_o, n7308_o, n7304_o, n7300_o, n7296_o, n7292_o, n7288_o, n7284_o, n7280_o, n7276_o, n7272_o, n7268_o, n7264_o, n7260_o, n7256_o, n7252_o, n7248_o, 1'b0, n7518_o, n7514_o, n7510_o, n7506_o, n7502_o, n7498_o, n7494_o, n7490_o, n7486_o, n7482_o, n7478_o, n7474_o, n7470_o, n7466_o, n7462_o, n7458_o, n7454_o, n7450_o, n7446_o, n7442_o, n7438_o, n7434_o, n7430_o, n7426_o, n7422_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:269:9  */
  always @(posedge clk_i or posedge n7520_o)
    if (n7520_o)
      n7646_q <= 26'b00000000000000000000000000;
    else
      n7646_q <= n7526_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:269:9  */
  always @(posedge clk_i or posedge n7346_o)
    if (n7346_o)
      n7647_q <= 26'b00000000000000000000000000;
    else
      n7647_q <= n7352_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:267:9  */
  assign n7648_o = {n7647_q, n7646_q};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:267:9  */
  assign n7649_o = {n7541_o, n7367_o};
  assign n7650_o = {n7549_o, n7371_o};
  assign n7651_o = {n7557_o, 1'b0};
  assign n7652_o = {n7574_o, n7390_o};
  assign n7653_o = {n7600_o, n7416_o};
  assign n7654_o = {n7605_o, n7610_o, n7615_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:366:5  */
  always @(posedge clk_i or posedge n7618_o)
    if (n7618_o)
      n7655_q <= 1'b0;
    else
      n7655_q <= n7623_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7656_o = n6974_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7657_o = ~n7656_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7658_o = n6974_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7659_o = ~n7658_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7660_o = n7657_o & n7659_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7661_o = n7657_o & n7658_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7662_o = n7656_o & n7659_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7663_o = n7656_o & n7658_o;
  assign n7664_o = n6977_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7665_o = n7660_o ? 1'b1 : n7664_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:265:7  */
  assign n7666_o = n6977_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7667_o = n7661_o ? 1'b1 : n7666_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:322:5  */
  assign n7668_o = n6977_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7669_o = n7662_o ? 1'b1 : n7668_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:305:5  */
  assign n7670_o = n6977_o[3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:7  */
  assign n7671_o = n7663_o ? 1'b1 : n7670_o;
  assign n7672_o = {n7671_o, n7669_o, n7667_o, n7665_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7673_o = n7074_o[3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7674_o = ~n7673_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7675_o = n7074_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7676_o = ~n7675_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7677_o = n7674_o & n7676_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7678_o = n7674_o & n7675_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7679_o = n7673_o & n7676_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7680_o = n7673_o & n7675_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7681_o = n7074_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7682_o = ~n7681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7683_o = n7677_o & n7682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7684_o = n7677_o & n7681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7685_o = n7678_o & n7682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7686_o = n7678_o & n7681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7687_o = n7679_o & n7682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7688_o = n7679_o & n7681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7689_o = n7680_o & n7682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7690_o = n7680_o & n7681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7691_o = n7074_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7692_o = ~n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7693_o = n7683_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7694_o = n7683_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7695_o = n7684_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7696_o = n7684_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7697_o = n7685_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7698_o = n7685_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7699_o = n7686_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7700_o = n7686_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7701_o = n7687_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7702_o = n7687_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7703_o = n7688_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7704_o = n7688_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7705_o = n7689_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7706_o = n7689_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7707_o = n7690_o & n7692_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7708_o = n7690_o & n7691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:73  */
  assign n7709_o = n7077_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7710_o = n7693_o ? 1'b1 : n7709_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7711_o = n7077_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7712_o = n7694_o ? 1'b1 : n7711_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7713_o = n7077_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7714_o = n7695_o ? 1'b1 : n7713_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7715_o = n7077_o[3];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7716_o = n7696_o ? 1'b1 : n7715_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7717_o = n7077_o[4];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7718_o = n7697_o ? 1'b1 : n7717_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7719_o = n7077_o[5];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7720_o = n7698_o ? 1'b1 : n7719_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:126:16  */
  assign n7721_o = n7077_o[6];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7722_o = n7699_o ? 1'b1 : n7721_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7723_o = n7077_o[7];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7724_o = n7700_o ? 1'b1 : n7723_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:125:5  */
  assign n7725_o = n7077_o[8];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7726_o = n7701_o ? 1'b1 : n7725_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:57  */
  assign n7727_o = n7077_o[9];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7728_o = n7702_o ? 1'b1 : n7727_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:130:7  */
  assign n7729_o = n7077_o[10];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7730_o = n7703_o ? 1'b1 : n7729_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  assign n7731_o = n7077_o[11];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7732_o = n7704_o ? 1'b1 : n7731_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7733_o = n7077_o[12];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7734_o = n7705_o ? 1'b1 : n7733_o;
  assign n7735_o = n7077_o[13];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7736_o = n7706_o ? 1'b1 : n7735_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:752:12  */
  assign n7737_o = n7077_o[14];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7738_o = n7707_o ? 1'b1 : n7737_o;
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:126:16  */
  assign n7739_o = n7077_o[15];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7740_o = n7708_o ? 1'b1 : n7739_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n7741_o = {n7740_o, n7738_o, n7736_o, n7734_o, n7732_o, n7730_o, n7728_o, n7726_o, n7724_o, n7722_o, n7720_o, n7718_o, n7716_o, n7714_o, n7712_o, n7710_o};
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:18  */
  assign n7742_o = cfg_rd32[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:162:7  */
  assign n7743_o = cfg_rd32[63:32];
  /* ../neorv32/rtl/core/neorv32_package.vhd:752:12  */
  assign n7744_o = cfg_rd32[95:64];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:118:17  */
  assign n7745_o = cfg_rd32[127:96];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:32  */
  assign n7746_o = n7135_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:32  */
  always @*
    case (n7746_o)
      2'b00: n7747_o = n7742_o;
      2'b01: n7747_o = n7743_o;
      2'b10: n7747_o = n7744_o;
      2'b11: n7747_o = n7745_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:32  */
  assign n7748_o = addr_rd[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:194:33  */
  assign n7749_o = addr_rd[63:32];
  assign n7750_o = addr_rd[95:64];
  assign n7751_o = addr_rd[127:96];
  assign n7752_o = addr_rd[159:128];
  assign n7753_o = addr_rd[191:160];
  assign n7754_o = addr_rd[223:192];
  assign n7755_o = addr_rd[255:224];
  assign n7756_o = addr_rd[287:256];
  assign n7757_o = addr_rd[319:288];
  assign n7758_o = addr_rd[351:320];
  assign n7759_o = addr_rd[383:352];
  assign n7760_o = addr_rd[415:384];
  assign n7761_o = addr_rd[447:416];
  assign n7762_o = addr_rd[479:448];
  assign n7763_o = addr_rd[511:480];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  assign n7764_o = n7141_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  always @*
    case (n7764_o)
      2'b00: n7765_o = n7748_o;
      2'b01: n7765_o = n7749_o;
      2'b10: n7765_o = n7750_o;
      2'b11: n7765_o = n7751_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  assign n7766_o = n7141_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  always @*
    case (n7766_o)
      2'b00: n7767_o = n7752_o;
      2'b01: n7767_o = n7753_o;
      2'b10: n7767_o = n7754_o;
      2'b11: n7767_o = n7755_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  assign n7768_o = n7141_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  always @*
    case (n7768_o)
      2'b00: n7769_o = n7756_o;
      2'b01: n7769_o = n7757_o;
      2'b10: n7769_o = n7758_o;
      2'b11: n7769_o = n7759_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  assign n7770_o = n7141_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  always @*
    case (n7770_o)
      2'b00: n7771_o = n7760_o;
      2'b01: n7771_o = n7761_o;
      2'b10: n7771_o = n7762_o;
      2'b11: n7771_o = n7763_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  assign n7772_o = n7141_o[3:2];
  /* ../neorv32/rtl/core/neorv32_cpu_pmp.vhd:196:31  */
  always @*
    case (n7772_o)
      2'b00: n7773_o = n7765_o;
      2'b01: n7773_o = n7767_o;
      2'b10: n7773_o = n7769_o;
      2'b11: n7773_o = n7771_o;
    endcase
endmodule

module neorv32_cpu_lsu_5ba93c9db0cff93f52b521d7420e43f6eda2784f
  (input  clk_i,
   input  rstn_i,
   input  ctrl_i_rf_wb_en,
   input  [4:0] ctrl_i_rf_rs1,
   input  [4:0] ctrl_i_rf_rs2,
   input  [4:0] ctrl_i_rf_rd,
   input  ctrl_i_rf_zero_we,
   input  [2:0] ctrl_i_alu_op,
   input  ctrl_i_alu_sub,
   input  ctrl_i_alu_opa_mux,
   input  ctrl_i_alu_opb_mux,
   input  ctrl_i_alu_unsigned,
   input  ctrl_i_alu_cp_alu,
   input  ctrl_i_alu_cp_cfu,
   input  ctrl_i_alu_cp_fpu,
   input  ctrl_i_lsu_req,
   input  ctrl_i_lsu_rw,
   input  ctrl_i_lsu_mo_we,
   input  ctrl_i_lsu_fence,
   input  ctrl_i_lsu_priv,
   input  [2:0] ctrl_i_ir_funct3,
   input  [11:0] ctrl_i_ir_funct12,
   input  [6:0] ctrl_i_ir_opcode,
   input  ctrl_i_cpu_priv,
   input  ctrl_i_cpu_sleep,
   input  ctrl_i_cpu_trap,
   input  ctrl_i_cpu_debug,
   input  [31:0] addr_i,
   input  [31:0] wdata_i,
   input  pmp_fault_i,
   input  [31:0] dbus_rsp_i_data,
   input  dbus_rsp_i_ack,
   input  dbus_rsp_i_err,
   output [31:0] rdata_o,
   output [31:0] mar_o,
   output wait_o,
   output [3:0] err_o,
   output [31:0] dbus_req_o_addr,
   output [31:0] dbus_req_o_data,
   output [3:0] dbus_req_o_ben,
   output dbus_req_o_stb,
   output dbus_req_o_rw,
   output dbus_req_o_src,
   output dbus_req_o_priv,
   output dbus_req_o_amo,
   output [3:0] dbus_req_o_amoop,
   output dbus_req_o_fence,
   output dbus_req_o_sleep,
   output dbus_req_o_debug);
  wire [57:0] n6611_o;
  wire [31:0] n6617_o;
  wire [31:0] n6618_o;
  wire [3:0] n6619_o;
  wire n6620_o;
  wire n6621_o;
  wire n6622_o;
  wire n6623_o;
  wire n6624_o;
  wire [3:0] n6625_o;
  wire n6626_o;
  wire n6627_o;
  wire n6628_o;
  wire [33:0] n6629_o;
  wire [31:0] mar;
  wire misaligned;
  wire arbiter_req;
  wire arbiter_err;
  wire [3:0] amo_cmd;
  wire n6631_o;
  wire n6633_o;
  wire [1:0] n6634_o;
  wire n6636_o;
  wire n6637_o;
  wire n6639_o;
  wire n6640_o;
  wire n6641_o;
  wire n6642_o;
  wire [1:0] n6643_o;
  reg n6645_o;
  wire n6656_o;
  wire n6664_o;
  wire n6665_o;
  wire n6666_o;
  wire n6668_o;
  wire n6670_o;
  wire [1:0] n6671_o;
  wire [7:0] n6672_o;
  wire [7:0] n6673_o;
  wire [15:0] n6674_o;
  wire [7:0] n6675_o;
  wire [23:0] n6676_o;
  wire [7:0] n6677_o;
  wire [31:0] n6678_o;
  wire n6679_o;
  wire n6680_o;
  wire n6681_o;
  wire n6682_o;
  wire n6683_o;
  wire n6684_o;
  wire n6685_o;
  wire n6686_o;
  wire n6687_o;
  wire n6688_o;
  wire n6689_o;
  wire n6690_o;
  wire n6691_o;
  wire n6692_o;
  wire n6693_o;
  wire n6694_o;
  wire n6696_o;
  wire [15:0] n6697_o;
  wire [15:0] n6698_o;
  wire [31:0] n6699_o;
  wire n6700_o;
  wire n6701_o;
  wire [1:0] n6702_o;
  wire n6703_o;
  wire n6704_o;
  wire [2:0] n6705_o;
  wire n6706_o;
  wire n6707_o;
  wire [3:0] n6708_o;
  wire n6710_o;
  localparam [3:0] n6711_o = 4'b1111;
  wire [1:0] n6712_o;
  reg [31:0] n6713_o;
  wire n6714_o;
  wire n6715_o;
  reg n6716_o;
  wire n6717_o;
  wire n6718_o;
  reg n6719_o;
  wire n6720_o;
  wire n6721_o;
  reg n6722_o;
  wire n6723_o;
  wire n6724_o;
  reg n6725_o;
  wire [35:0] n6726_o;
  wire [5:0] n6727_o;
  wire [35:0] n6740_o;
  wire [5:0] n6741_o;
  wire n6747_o;
  wire n6748_o;
  wire n6749_o;
  wire n6754_o;
  wire [1:0] n6756_o;
  wire [1:0] n6757_o;
  wire n6759_o;
  wire n6760_o;
  wire n6761_o;
  wire n6762_o;
  wire [3:0] n6768_o;
  wire [3:0] n6769_o;
  wire [3:0] n6770_o;
  wire [3:0] n6771_o;
  wire [3:0] n6772_o;
  wire [3:0] n6773_o;
  wire [15:0] n6774_o;
  wire [7:0] n6775_o;
  wire [23:0] n6776_o;
  wire [7:0] n6778_o;
  wire [31:0] n6779_o;
  wire n6781_o;
  wire n6783_o;
  wire n6784_o;
  wire n6785_o;
  wire n6786_o;
  wire [3:0] n6792_o;
  wire [3:0] n6793_o;
  wire [3:0] n6794_o;
  wire [3:0] n6795_o;
  wire [3:0] n6796_o;
  wire [3:0] n6797_o;
  wire [15:0] n6798_o;
  wire [7:0] n6799_o;
  wire [23:0] n6800_o;
  wire [7:0] n6802_o;
  wire [31:0] n6803_o;
  wire n6805_o;
  wire n6807_o;
  wire n6808_o;
  wire n6809_o;
  wire n6810_o;
  wire [3:0] n6816_o;
  wire [3:0] n6817_o;
  wire [3:0] n6818_o;
  wire [3:0] n6819_o;
  wire [3:0] n6820_o;
  wire [3:0] n6821_o;
  wire [15:0] n6822_o;
  wire [7:0] n6823_o;
  wire [23:0] n6824_o;
  wire [7:0] n6826_o;
  wire [31:0] n6827_o;
  wire n6829_o;
  wire n6831_o;
  wire n6832_o;
  wire n6833_o;
  wire n6834_o;
  wire [3:0] n6840_o;
  wire [3:0] n6841_o;
  wire [3:0] n6842_o;
  wire [3:0] n6843_o;
  wire [3:0] n6844_o;
  wire [3:0] n6845_o;
  wire [15:0] n6846_o;
  wire [7:0] n6847_o;
  wire [23:0] n6848_o;
  wire [7:0] n6850_o;
  wire [31:0] n6851_o;
  wire [2:0] n6852_o;
  reg [31:0] n6853_o;
  wire n6855_o;
  wire n6856_o;
  wire n6857_o;
  wire n6859_o;
  wire n6860_o;
  wire n6861_o;
  wire n6862_o;
  wire [3:0] n6868_o;
  wire [3:0] n6869_o;
  wire [3:0] n6870_o;
  wire [3:0] n6871_o;
  wire [15:0] n6872_o;
  wire [15:0] n6874_o;
  wire [31:0] n6875_o;
  wire n6877_o;
  wire n6878_o;
  wire n6879_o;
  wire n6880_o;
  wire [3:0] n6886_o;
  wire [3:0] n6887_o;
  wire [3:0] n6888_o;
  wire [3:0] n6889_o;
  wire [15:0] n6890_o;
  wire [15:0] n6892_o;
  wire [31:0] n6893_o;
  wire [31:0] n6894_o;
  wire n6896_o;
  wire [31:0] n6897_o;
  wire [1:0] n6898_o;
  reg [31:0] n6899_o;
  wire [31:0] n6901_o;
  wire n6908_o;
  wire n6910_o;
  wire n6911_o;
  wire n6912_o;
  wire n6913_o;
  wire n6914_o;
  wire n6915_o;
  wire n6916_o;
  wire n6918_o;
  wire n6919_o;
  wire n6927_o;
  wire n6928_o;
  wire n6929_o;
  wire n6930_o;
  wire n6931_o;
  wire n6932_o;
  wire n6933_o;
  wire n6934_o;
  wire n6935_o;
  wire n6936_o;
  wire n6937_o;
  wire n6938_o;
  wire n6939_o;
  wire n6940_o;
  wire n6941_o;
  wire n6942_o;
  wire n6943_o;
  wire n6944_o;
  wire n6945_o;
  wire n6946_o;
  wire n6947_o;
  wire [31:0] n6948_o;
  reg [31:0] n6949_q;
  wire n6950_o;
  reg n6951_q;
  reg n6952_q;
  reg n6953_q;
  reg [31:0] n6954_q;
  wire [3:0] n6955_o;
  wire [5:0] n6956_o;
  wire [5:0] n6957_o;
  reg [5:0] n6958_q;
  wire n6959_o;
  wire n6960_o;
  reg n6961_q;
  wire [35:0] n6962_o;
  wire [35:0] n6963_o;
  reg [35:0] n6964_q;
  wire [79:0] n6965_o;
  assign rdata_o = n6954_q;
  assign mar_o = mar;
  assign wait_o = n6928_o;
  assign err_o = n6955_o;
  assign dbus_req_o_addr = n6617_o;
  assign dbus_req_o_data = n6618_o;
  assign dbus_req_o_ben = n6619_o;
  assign dbus_req_o_stb = n6620_o;
  assign dbus_req_o_rw = n6621_o;
  assign dbus_req_o_src = n6622_o;
  assign dbus_req_o_priv = n6623_o;
  assign dbus_req_o_amo = n6624_o;
  assign dbus_req_o_amoop = n6625_o;
  assign dbus_req_o_fence = n6626_o;
  assign dbus_req_o_sleep = n6627_o;
  assign dbus_req_o_debug = n6628_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:182:16  */
  assign n6611_o = {ctrl_i_cpu_debug, ctrl_i_cpu_trap, ctrl_i_cpu_sleep, ctrl_i_cpu_priv, ctrl_i_ir_opcode, ctrl_i_ir_funct12, ctrl_i_ir_funct3, ctrl_i_lsu_priv, ctrl_i_lsu_fence, ctrl_i_lsu_mo_we, ctrl_i_lsu_rw, ctrl_i_lsu_req, ctrl_i_alu_cp_fpu, ctrl_i_alu_cp_cfu, ctrl_i_alu_cp_alu, ctrl_i_alu_unsigned, ctrl_i_alu_opb_mux, ctrl_i_alu_opa_mux, ctrl_i_alu_sub, ctrl_i_alu_op, ctrl_i_rf_zero_we, ctrl_i_rf_rd, ctrl_i_rf_rs2, ctrl_i_rf_rs1, ctrl_i_rf_wb_en};
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6617_o = n6965_o[31:0];
  assign n6618_o = n6965_o[63:32];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6619_o = n6965_o[67:64];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6620_o = n6965_o[68];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6621_o = n6965_o[69];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6622_o = n6965_o[70];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6623_o = n6965_o[71];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6624_o = n6965_o[72];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6625_o = n6965_o[76:73];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6626_o = n6965_o[77];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6627_o = n6965_o[78];
  assign n6628_o = n6965_o[79];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n6629_o = {dbus_rsp_i_err, dbus_rsp_i_ack, dbus_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:42:10  */
  assign mar = n6949_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:43:10  */
  assign misaligned = n6951_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:44:10  */
  assign arbiter_req = n6952_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:45:10  */
  assign arbiter_err = n6953_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:46:10  */
  assign amo_cmd = 4'b0000; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:54:16  */
  assign n6631_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:58:18  */
  assign n6633_o = n6611_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:60:30  */
  assign n6634_o = n6611_o[33:32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:61:11  */
  assign n6636_o = n6634_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:62:46  */
  assign n6637_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:62:11  */
  assign n6639_o = n6634_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:63:46  */
  assign n6640_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:63:59  */
  assign n6641_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:63:50  */
  assign n6642_o = n6640_o | n6641_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6643_o = {n6639_o, n6636_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:60:9  */
  always @*
    case (n6643_o)
      2'b10: n6645_o = n6637_o;
      2'b01: n6645_o = 1'b0;
      default: n6645_o = n6642_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:78:16  */
  assign n6656_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:86:18  */
  assign n6664_o = n6611_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:88:36  */
  assign n6665_o = n6611_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:89:36  */
  assign n6666_o = n6611_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:90:74  */
  assign n6668_o = n6611_o[49];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:90:54  */
  assign n6670_o = 1'b0 & n6668_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:30  */
  assign n6671_o = n6611_o[33:32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:41  */
  assign n6672_o = wdata_i[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:63  */
  assign n6673_o = wdata_i[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:54  */
  assign n6674_o = {n6672_o, n6673_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:85  */
  assign n6675_o = wdata_i[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:76  */
  assign n6676_o = {n6674_o, n6675_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:107  */
  assign n6677_o = wdata_i[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:95:98  */
  assign n6678_o = {n6676_o, n6677_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:96:45  */
  assign n6679_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:96:35  */
  assign n6680_o = ~n6679_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:96:65  */
  assign n6681_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:96:55  */
  assign n6682_o = ~n6681_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:96:50  */
  assign n6683_o = n6680_o & n6682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:97:45  */
  assign n6684_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:97:35  */
  assign n6685_o = ~n6684_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:97:65  */
  assign n6686_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:97:50  */
  assign n6687_o = n6685_o & n6686_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:98:45  */
  assign n6688_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:98:65  */
  assign n6689_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:98:55  */
  assign n6690_o = ~n6689_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:98:50  */
  assign n6691_o = n6688_o & n6690_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:99:45  */
  assign n6692_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:99:65  */
  assign n6693_o = addr_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:99:50  */
  assign n6694_o = n6692_o & n6693_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:94:11  */
  assign n6696_o = n6671_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:101:39  */
  assign n6697_o = wdata_i[15:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:101:62  */
  assign n6698_o = wdata_i[15:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:101:53  */
  assign n6699_o = {n6697_o, n6698_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:38  */
  assign n6700_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:50  */
  assign n6701_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:42  */
  assign n6702_o = {n6700_o, n6701_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:67  */
  assign n6703_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:57  */
  assign n6704_o = ~n6703_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:54  */
  assign n6705_o = {n6702_o, n6704_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:85  */
  assign n6706_o = addr_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:75  */
  assign n6707_o = ~n6706_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:102:72  */
  assign n6708_o = {n6705_o, n6707_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:100:11  */
  assign n6710_o = n6671_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6712_o = {n6710_o, n6696_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:9  */
  always @*
    case (n6712_o)
      2'b10: n6713_o = n6699_o;
      2'b01: n6713_o = n6678_o;
      default: n6713_o = wdata_i;
    endcase
  assign n6714_o = n6708_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6715_o = n6711_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:9  */
  always @*
    case (n6712_o)
      2'b10: n6716_o = n6714_o;
      2'b01: n6716_o = n6683_o;
      default: n6716_o = n6715_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:73  */
  assign n6717_o = n6708_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:109  */
  assign n6718_o = n6711_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:9  */
  always @*
    case (n6712_o)
      2'b10: n6719_o = n6717_o;
      2'b01: n6719_o = n6687_o;
      default: n6719_o = n6718_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:129  */
  assign n6720_o = n6708_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:78  */
  assign n6721_o = n6711_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:9  */
  always @*
    case (n6712_o)
      2'b10: n6722_o = n6720_o;
      2'b01: n6722_o = n6691_o;
      default: n6722_o = n6721_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:104  */
  assign n6723_o = n6708_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6724_o = n6711_o[3];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:93:9  */
  always @*
    case (n6712_o)
      2'b10: n6725_o = n6723_o;
      2'b01: n6725_o = n6694_o;
      default: n6725_o = n6724_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6726_o = {n6725_o, n6722_o, n6719_o, n6716_o, n6713_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6727_o = {amo_cmd, n6670_o, n6666_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6740_o = {4'b0000, 32'b00000000000000000000000000000000};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6741_o = {4'b0000, 1'b0, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:112:30  */
  assign n6747_o = n6611_o[30];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:113:30  */
  assign n6748_o = n6611_o[55];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:114:30  */
  assign n6749_o = n6611_o[57];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:142:16  */
  assign n6754_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:147:30  */
  assign n6756_o = n6611_o[33:32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:149:21  */
  assign n6757_o = mar[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:74  */
  assign n6759_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:54  */
  assign n6760_o = ~n6759_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:98  */
  assign n6761_o = n6629_o[7];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:79  */
  assign n6762_o = n6760_o & n6761_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6768_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6769_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6770_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6771_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6772_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6773_o = {n6762_o, n6762_o, n6762_o, n6762_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6774_o = {n6768_o, n6769_o, n6770_o, n6771_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6775_o = {n6772_o, n6773_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6776_o = {n6774_o, n6775_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:125  */
  assign n6778_o = n6629_o[7:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:108  */
  assign n6779_o = {n6776_o, n6778_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:150:15  */
  assign n6781_o = n6757_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:74  */
  assign n6783_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:54  */
  assign n6784_o = ~n6783_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:98  */
  assign n6785_o = n6629_o[15];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:79  */
  assign n6786_o = n6784_o & n6785_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6792_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6793_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  assign n6794_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6795_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:57  */
  assign n6796_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:73  */
  assign n6797_o = {n6786_o, n6786_o, n6786_o, n6786_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:109  */
  assign n6798_o = {n6792_o, n6793_o, n6794_o, n6795_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:114  */
  assign n6799_o = {n6796_o, n6797_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:129  */
  assign n6800_o = {n6798_o, n6799_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:125  */
  assign n6802_o = n6629_o[15:8];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:108  */
  assign n6803_o = {n6800_o, n6802_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:151:15  */
  assign n6805_o = n6757_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:74  */
  assign n6807_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:54  */
  assign n6808_o = ~n6807_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:98  */
  assign n6809_o = n6629_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:79  */
  assign n6810_o = n6808_o & n6809_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6816_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6817_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6818_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6819_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6820_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6821_o = {n6810_o, n6810_o, n6810_o, n6810_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6822_o = {n6816_o, n6817_o, n6818_o, n6819_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6823_o = {n6820_o, n6821_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6824_o = {n6822_o, n6823_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:125  */
  assign n6826_o = n6629_o[23:16];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:108  */
  assign n6827_o = {n6824_o, n6826_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:152:15  */
  assign n6829_o = n6757_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:74  */
  assign n6831_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:54  */
  assign n6832_o = ~n6831_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:98  */
  assign n6833_o = n6629_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:79  */
  assign n6834_o = n6832_o & n6833_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:129  */
  assign n6840_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:78  */
  assign n6841_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:83  */
  assign n6842_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:104  */
  assign n6843_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6844_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6845_o = {n6834_o, n6834_o, n6834_o, n6834_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6846_o = {n6840_o, n6841_o, n6842_o, n6843_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6847_o = {n6844_o, n6845_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6848_o = {n6846_o, n6847_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:125  */
  assign n6850_o = n6629_o[31:24];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:153:108  */
  assign n6851_o = {n6848_o, n6850_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6852_o = {n6829_o, n6805_o, n6781_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:149:13  */
  always @*
    case (n6852_o)
      3'b100: n6853_o = n6827_o;
      3'b010: n6853_o = n6803_o;
      3'b001: n6853_o = n6779_o;
      default: n6853_o = n6851_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:148:11  */
  assign n6855_o = n6756_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:156:20  */
  assign n6856_o = mar[1];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:156:24  */
  assign n6857_o = ~n6856_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:59  */
  assign n6859_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:39  */
  assign n6860_o = ~n6859_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:83  */
  assign n6861_o = n6629_o[15];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:64  */
  assign n6862_o = n6860_o & n6861_o;
  assign n6868_o = {n6862_o, n6862_o, n6862_o, n6862_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6869_o = {n6862_o, n6862_o, n6862_o, n6862_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n6870_o = {n6862_o, n6862_o, n6862_o, n6862_o};
  assign n6871_o = {n6862_o, n6862_o, n6862_o, n6862_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6872_o = {n6868_o, n6869_o, n6870_o, n6871_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:110  */
  assign n6874_o = n6629_o[15:0];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:157:93  */
  assign n6875_o = {n6872_o, n6874_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:59  */
  assign n6877_o = n6611_o[34];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:39  */
  assign n6878_o = ~n6877_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:83  */
  assign n6879_o = n6629_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:64  */
  assign n6880_o = n6878_o & n6879_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6886_o = {n6880_o, n6880_o, n6880_o, n6880_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6887_o = {n6880_o, n6880_o, n6880_o, n6880_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6888_o = {n6880_o, n6880_o, n6880_o, n6880_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6889_o = {n6880_o, n6880_o, n6880_o, n6880_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6890_o = {n6886_o, n6887_o, n6888_o, n6889_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:110  */
  assign n6892_o = n6629_o[31:16];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:159:93  */
  assign n6893_o = {n6890_o, n6892_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:156:13  */
  assign n6894_o = n6857_o ? n6875_o : n6893_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:155:11  */
  assign n6896_o = n6756_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:162:35  */
  assign n6897_o = n6629_o[31:0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6898_o = {n6896_o, n6855_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:147:9  */
  always @*
    case (n6898_o)
      2'b10: n6899_o = n6894_o;
      2'b01: n6899_o = n6853_o;
      default: n6899_o = n6897_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:146:7  */
  assign n6901_o = arbiter_req ? n6899_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:173:16  */
  assign n6908_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:177:33  */
  assign n6910_o = n6629_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:177:37  */
  assign n6911_o = n6910_o | pmp_fault_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:178:23  */
  assign n6912_o = ~arbiter_req;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:179:31  */
  assign n6913_o = n6611_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:180:25  */
  assign n6914_o = n6629_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:180:47  */
  assign n6915_o = n6611_o[56];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:180:36  */
  assign n6916_o = n6914_o | n6915_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:180:7  */
  assign n6918_o = n6916_o ? 1'b0 : arbiter_req;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:178:7  */
  assign n6919_o = n6912_o ? n6913_o : n6918_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:187:28  */
  assign n6927_o = n6629_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:187:13  */
  assign n6928_o = ~n6927_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:190:43  */
  assign n6929_o = n6611_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:190:32  */
  assign n6930_o = ~n6929_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:190:27  */
  assign n6931_o = arbiter_req & n6930_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:190:51  */
  assign n6932_o = n6931_o & misaligned;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:191:43  */
  assign n6933_o = n6611_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:191:32  */
  assign n6934_o = ~n6933_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:191:27  */
  assign n6935_o = arbiter_req & n6934_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:191:51  */
  assign n6936_o = n6935_o & arbiter_err;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:192:43  */
  assign n6937_o = n6611_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:192:27  */
  assign n6938_o = arbiter_req & n6937_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:192:51  */
  assign n6939_o = n6938_o & misaligned;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:193:43  */
  assign n6940_o = n6611_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:193:27  */
  assign n6941_o = arbiter_req & n6940_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:193:51  */
  assign n6942_o = n6941_o & arbiter_err;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:196:28  */
  assign n6943_o = n6611_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:196:41  */
  assign n6944_o = ~misaligned;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:196:36  */
  assign n6945_o = n6943_o & n6944_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:196:62  */
  assign n6946_o = ~pmp_fault_i;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:196:57  */
  assign n6947_o = n6945_o & n6946_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  assign n6948_o = n6633_o ? addr_i : mar;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  always @(posedge clk_i or posedge n6631_o)
    if (n6631_o)
      n6949_q <= 32'b00000000000000000000000000000000;
    else
      n6949_q <= n6948_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  assign n6950_o = n6633_o ? n6645_o : misaligned;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:57:5  */
  always @(posedge clk_i or posedge n6631_o)
    if (n6631_o)
      n6951_q <= 1'b0;
    else
      n6951_q <= n6950_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:176:5  */
  always @(posedge clk_i or posedge n6908_o)
    if (n6908_o)
      n6952_q <= 1'b0;
    else
      n6952_q <= n6919_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:176:5  */
  always @(posedge clk_i or posedge n6908_o)
    if (n6908_o)
      n6953_q <= 1'b0;
    else
      n6953_q <= n6911_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:144:5  */
  always @(posedge clk_i or posedge n6754_o)
    if (n6754_o)
      n6954_q <= 32'b00000000000000000000000000000000;
    else
      n6954_q <= n6901_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:142:5  */
  assign n6955_o = {n6942_o, n6939_o, n6936_o, n6932_o};
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6956_o = n6965_o[76:71];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6957_o = n6664_o ? n6727_o : n6956_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  always @(posedge clk_i or posedge n6656_o)
    if (n6656_o)
      n6958_q <= n6741_o;
    else
      n6958_q <= n6957_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6959_o = n6965_o[69];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6960_o = n6664_o ? n6665_o : n6959_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  always @(posedge clk_i or posedge n6656_o)
    if (n6656_o)
      n6961_q <= 1'b0;
    else
      n6961_q <= n6960_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6962_o = n6965_o[67:32];
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  assign n6963_o = n6664_o ? n6726_o : n6962_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:85:5  */
  always @(posedge clk_i or posedge n6656_o)
    if (n6656_o)
      n6964_q <= n6740_o;
    else
      n6964_q <= n6963_o;
  /* ../neorv32/rtl/core/neorv32_cpu_lsu.vhd:78:5  */
  assign n6965_o = {n6749_o, n6748_o, n6747_o, n6958_q, 1'b0, n6961_q, n6947_o, n6964_q, mar};
endmodule

module neorv32_cpu_alu_1406c769ae97e111cbd2718456f3d6a02c099cd2
  (input  clk_i,
   input  rstn_i,
   input  ctrl_i_rf_wb_en,
   input  [4:0] ctrl_i_rf_rs1,
   input  [4:0] ctrl_i_rf_rs2,
   input  [4:0] ctrl_i_rf_rd,
   input  ctrl_i_rf_zero_we,
   input  [2:0] ctrl_i_alu_op,
   input  ctrl_i_alu_sub,
   input  ctrl_i_alu_opa_mux,
   input  ctrl_i_alu_opb_mux,
   input  ctrl_i_alu_unsigned,
   input  ctrl_i_alu_cp_alu,
   input  ctrl_i_alu_cp_cfu,
   input  ctrl_i_alu_cp_fpu,
   input  ctrl_i_lsu_req,
   input  ctrl_i_lsu_rw,
   input  ctrl_i_lsu_mo_we,
   input  ctrl_i_lsu_fence,
   input  ctrl_i_lsu_priv,
   input  [2:0] ctrl_i_ir_funct3,
   input  [11:0] ctrl_i_ir_funct12,
   input  [6:0] ctrl_i_ir_opcode,
   input  ctrl_i_cpu_priv,
   input  ctrl_i_cpu_sleep,
   input  ctrl_i_cpu_trap,
   input  ctrl_i_cpu_debug,
   input  csr_we_i,
   input  [11:0] csr_addr_i,
   input  [31:0] csr_wdata_i,
   input  [31:0] rs1_i,
   input  [31:0] rs2_i,
   input  [31:0] rs3_i,
   input  [31:0] pc_i,
   input  [31:0] imm_i,
   output [31:0] csr_rdata_o,
   output [1:0] cmp_o,
   output [31:0] res_o,
   output [31:0] add_o,
   output cp_done_o);
  wire [57:0] n6438_o;
  wire [32:0] cmp_rs1;
  wire [32:0] cmp_rs2;
  wire [1:0] cmp;
  wire [31:0] opa;
  wire [31:0] opb;
  wire [32:0] opa_x;
  wire [32:0] opb_x;
  wire [32:0] addsub_res;
  wire [31:0] cp_res;
  wire [223:0] cp_result;
  wire [6:0] cp_valid;
  wire [4:0] cp_shamt;
  wire [31:0] csr_rdata_fpu;
  wire [31:0] csr_rdata_cfu;
  wire n6444_o;
  wire n6445_o;
  wire n6446_o;
  wire n6447_o;
  wire [32:0] n6448_o;
  wire n6449_o;
  wire n6450_o;
  wire n6451_o;
  wire n6452_o;
  wire [32:0] n6453_o;
  wire n6455_o;
  wire n6456_o;
  wire n6459_o;
  wire n6460_o;
  wire n6462_o;
  wire [31:0] n6463_o;
  wire n6464_o;
  wire [31:0] n6465_o;
  wire n6466_o;
  wire n6467_o;
  wire n6468_o;
  wire n6469_o;
  wire [32:0] n6470_o;
  wire n6471_o;
  wire n6472_o;
  wire n6473_o;
  wire n6474_o;
  wire [32:0] n6475_o;
  wire [32:0] n6476_o;
  wire n6477_o;
  wire [32:0] n6478_o;
  wire [32:0] n6479_o;
  wire [31:0] n6480_o;
  wire [2:0] n6482_o;
  wire n6484_o;
  wire [31:0] n6485_o;
  wire n6487_o;
  wire n6489_o;
  wire n6490_o;
  wire n6492_o;
  wire n6494_o;
  wire [31:0] n6495_o;
  wire n6497_o;
  wire [31:0] n6498_o;
  wire n6500_o;
  wire [31:0] n6501_o;
  wire n6503_o;
  wire [7:0] n6504_o;
  wire n6506_o;
  wire n6507_o;
  wire n6508_o;
  wire n6509_o;
  wire n6510_o;
  wire n6511_o;
  reg n6513_o;
  wire [30:0] n6515_o;
  wire [30:0] n6516_o;
  wire [30:0] n6517_o;
  wire [30:0] n6518_o;
  wire [30:0] n6519_o;
  wire [30:0] n6520_o;
  reg [30:0] n6523_o;
  wire n6527_o;
  wire n6528_o;
  wire n6529_o;
  wire n6530_o;
  wire n6531_o;
  wire n6532_o;
  wire n6533_o;
  wire n6534_o;
  wire n6535_o;
  wire n6536_o;
  wire n6537_o;
  wire n6538_o;
  wire n6539_o;
  wire [31:0] n6540_o;
  wire [31:0] n6541_o;
  wire [31:0] n6542_o;
  wire [31:0] n6543_o;
  wire [31:0] n6544_o;
  wire [31:0] n6545_o;
  wire [31:0] n6546_o;
  wire [31:0] n6547_o;
  wire [31:0] n6548_o;
  wire [31:0] n6549_o;
  wire [31:0] n6550_o;
  wire [31:0] n6551_o;
  wire [31:0] n6552_o;
  wire [31:0] n6553_o;
  wire [4:0] n6555_o;
  wire [31:0] neorv32_cpu_cp_shifter_inst_res_o;
  wire neorv32_cpu_cp_shifter_inst_valid_o;
  wire n6556_o;
  wire [4:0] n6557_o;
  wire [4:0] n6558_o;
  wire [4:0] n6559_o;
  wire n6560_o;
  wire [2:0] n6561_o;
  wire n6562_o;
  wire n6563_o;
  wire n6564_o;
  wire n6565_o;
  wire n6566_o;
  wire n6567_o;
  wire n6568_o;
  wire n6569_o;
  wire n6570_o;
  wire n6571_o;
  wire n6572_o;
  wire n6573_o;
  wire [2:0] n6574_o;
  wire [11:0] n6575_o;
  wire [6:0] n6576_o;
  wire n6577_o;
  wire n6578_o;
  wire n6579_o;
  wire n6580_o;
  wire [1:0] n6603_o;
  wire [223:0] n6604_o;
  wire [6:0] n6605_o;
  wire [31:0] n6610_o;
  assign csr_rdata_o = n6553_o;
  assign cmp_o = cmp;
  assign res_o = n6610_o;
  assign add_o = n6480_o;
  assign cp_done_o = n6539_o;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:87:7  */
  assign n6438_o = {ctrl_i_cpu_debug, ctrl_i_cpu_trap, ctrl_i_cpu_sleep, ctrl_i_cpu_priv, ctrl_i_ir_opcode, ctrl_i_ir_funct12, ctrl_i_ir_funct3, ctrl_i_lsu_priv, ctrl_i_lsu_fence, ctrl_i_lsu_mo_we, ctrl_i_lsu_rw, ctrl_i_lsu_req, ctrl_i_alu_cp_fpu, ctrl_i_alu_cp_cfu, ctrl_i_alu_cp_alu, ctrl_i_alu_unsigned, ctrl_i_alu_opb_mux, ctrl_i_alu_opa_mux, ctrl_i_alu_sub, ctrl_i_alu_op, ctrl_i_rf_zero_we, ctrl_i_rf_rd, ctrl_i_rf_rs2, ctrl_i_rf_rs1, ctrl_i_rf_wb_en};
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:69:10  */
  assign cmp_rs1 = n6448_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:70:10  */
  assign cmp_rs2 = n6453_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:71:10  */
  assign cmp = n6603_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:74:10  */
  assign opa = n6463_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:74:17  */
  assign opb = n6465_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:75:10  */
  assign opa_x = n6470_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:75:17  */
  assign opb_x = n6475_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:78:10  */
  assign addsub_res = n6478_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:79:10  */
  assign cp_res = n6552_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:83:10  */
  assign cp_result = n6604_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:84:10  */
  assign cp_valid = n6605_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:85:10  */
  assign cp_shamt = n6555_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:97:10  */
  assign csr_rdata_fpu = 32'b00000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:97:25  */
  assign csr_rdata_cfu = 32'b00000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:103:20  */
  assign n6444_o = rs1_i[31];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:103:49  */
  assign n6445_o = n6438_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:103:38  */
  assign n6446_o = ~n6445_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:103:33  */
  assign n6447_o = n6444_o & n6446_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:103:64  */
  assign n6448_o = {n6447_o, rs1_i};
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:104:20  */
  assign n6449_o = rs2_i[31];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:104:49  */
  assign n6450_o = n6438_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:104:38  */
  assign n6451_o = ~n6450_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:104:33  */
  assign n6452_o = n6449_o & n6451_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:104:64  */
  assign n6453_o = {n6452_o, rs2_i};
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:106:39  */
  assign n6455_o = rs1_i == rs2_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:106:27  */
  assign n6456_o = n6455_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:107:49  */
  assign n6459_o = $signed(cmp_rs1) < $signed(cmp_rs2);
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:107:27  */
  assign n6460_o = n6459_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:113:29  */
  assign n6462_o = n6438_o[21];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:113:16  */
  assign n6463_o = n6462_o ? pc_i : rs1_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:114:29  */
  assign n6464_o = n6438_o[22];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:114:16  */
  assign n6465_o = n6464_o ? imm_i : rs2_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:119:16  */
  assign n6466_o = opa[31];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:119:43  */
  assign n6467_o = n6438_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:119:32  */
  assign n6468_o = ~n6467_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:119:27  */
  assign n6469_o = n6466_o & n6468_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:119:58  */
  assign n6470_o = {n6469_o, opa};
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:120:16  */
  assign n6471_o = opb[31];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:120:43  */
  assign n6472_o = n6438_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:120:32  */
  assign n6473_o = ~n6472_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:120:27  */
  assign n6474_o = n6471_o & n6473_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:120:58  */
  assign n6475_o = {n6474_o, opb};
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:122:51  */
  assign n6476_o = opa_x - opb_x;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:122:83  */
  assign n6477_o = n6438_o[20];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:122:70  */
  assign n6478_o = n6477_o ? n6476_o : n6479_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:123:51  */
  assign n6479_o = opa_x + opb_x;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:125:22  */
  assign n6480_o = addsub_res[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:133:17  */
  assign n6482_o = n6438_o[19:17];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:134:7  */
  assign n6484_o = n6482_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:135:48  */
  assign n6485_o = addsub_res[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:135:7  */
  assign n6487_o = n6482_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:136:7  */
  assign n6489_o = n6482_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:137:51  */
  assign n6490_o = addsub_res[32];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:137:7  */
  assign n6492_o = n6482_o == 3'b011;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:138:7  */
  assign n6494_o = n6482_o == 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:139:42  */
  assign n6495_o = opb ^ rs1_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:139:7  */
  assign n6497_o = n6482_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:140:42  */
  assign n6498_o = opb | rs1_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:140:7  */
  assign n6500_o = n6482_o == 3'b110;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:141:42  */
  assign n6501_o = opb & rs1_i;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:141:7  */
  assign n6503_o = n6482_o == 3'b111;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6504_o = {n6503_o, n6500_o, n6497_o, n6494_o, n6492_o, n6489_o, n6487_o, n6484_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6506_o = n6485_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6507_o = cp_res[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6508_o = opb[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6509_o = n6495_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6510_o = n6498_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6511_o = n6501_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:133:5  */
  always @*
    case (n6504_o)
      8'b10000000: n6513_o = n6511_o;
      8'b01000000: n6513_o = n6510_o;
      8'b00100000: n6513_o = n6509_o;
      8'b00010000: n6513_o = n6508_o;
      8'b00001000: n6513_o = n6490_o;
      8'b00000100: n6513_o = n6507_o;
      8'b00000010: n6513_o = n6506_o;
      8'b00000001: n6513_o = 1'b0;
      default: n6513_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6515_o = n6485_o[31:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6516_o = cp_res[31:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6517_o = opb[31:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6518_o = n6495_o[31:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6519_o = n6498_o[31:1];
  assign n6520_o = n6501_o[31:1];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:133:5  */
  always @*
    case (n6504_o)
      8'b10000000: n6523_o = n6520_o;
      8'b01000000: n6523_o = n6519_o;
      8'b00100000: n6523_o = n6518_o;
      8'b00010000: n6523_o = n6517_o;
      8'b00001000: n6523_o = 31'b0000000000000000000000000000000;
      8'b00000100: n6523_o = n6516_o;
      8'b00000010: n6523_o = n6515_o;
      8'b00000001: n6523_o = 31'b0000000000000000000000000000000;
      default: n6523_o = 31'b0000000000000000000000000000000;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:24  */
  assign n6527_o = cp_valid[0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:39  */
  assign n6528_o = cp_valid[1];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:28  */
  assign n6529_o = n6527_o | n6528_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:54  */
  assign n6530_o = cp_valid[2];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:43  */
  assign n6531_o = n6529_o | n6530_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:69  */
  assign n6532_o = cp_valid[3];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:58  */
  assign n6533_o = n6531_o | n6532_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:84  */
  assign n6534_o = cp_valid[4];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:73  */
  assign n6535_o = n6533_o | n6534_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:99  */
  assign n6536_o = cp_valid[5];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:88  */
  assign n6537_o = n6535_o | n6536_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:114  */
  assign n6538_o = cp_valid[6];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:153:103  */
  assign n6539_o = n6537_o | n6538_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:22  */
  assign n6540_o = cp_result[223:192];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:38  */
  assign n6541_o = cp_result[191:160];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:26  */
  assign n6542_o = n6540_o | n6541_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:54  */
  assign n6543_o = cp_result[159:128];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:42  */
  assign n6544_o = n6542_o | n6543_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:70  */
  assign n6545_o = cp_result[127:96];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:58  */
  assign n6546_o = n6544_o | n6545_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:86  */
  assign n6547_o = cp_result[95:64];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:74  */
  assign n6548_o = n6546_o | n6547_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:102  */
  assign n6549_o = cp_result[63:32];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:90  */
  assign n6550_o = n6548_o | n6549_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:118  */
  assign n6551_o = cp_result[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:157:106  */
  assign n6552_o = n6550_o | n6551_o;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:161:32  */
  assign n6553_o = csr_rdata_fpu | csr_rdata_cfu;
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:164:18  */
  assign n6555_o = opb[4:0];
  /* ../neorv32/rtl/core/neorv32_cpu_alu.vhd:169:3  */
  neorv32_cpu_cp_shifter_bf8b4530d8d246dd74ac53a13471bba17941dff7 neorv32_cpu_cp_shifter_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .ctrl_i_rf_wb_en(n6556_o),
    .ctrl_i_rf_rs1(n6557_o),
    .ctrl_i_rf_rs2(n6558_o),
    .ctrl_i_rf_rd(n6559_o),
    .ctrl_i_rf_zero_we(n6560_o),
    .ctrl_i_alu_op(n6561_o),
    .ctrl_i_alu_sub(n6562_o),
    .ctrl_i_alu_opa_mux(n6563_o),
    .ctrl_i_alu_opb_mux(n6564_o),
    .ctrl_i_alu_unsigned(n6565_o),
    .ctrl_i_alu_cp_alu(n6566_o),
    .ctrl_i_alu_cp_cfu(n6567_o),
    .ctrl_i_alu_cp_fpu(n6568_o),
    .ctrl_i_lsu_req(n6569_o),
    .ctrl_i_lsu_rw(n6570_o),
    .ctrl_i_lsu_mo_we(n6571_o),
    .ctrl_i_lsu_fence(n6572_o),
    .ctrl_i_lsu_priv(n6573_o),
    .ctrl_i_ir_funct3(n6574_o),
    .ctrl_i_ir_funct12(n6575_o),
    .ctrl_i_ir_opcode(n6576_o),
    .ctrl_i_cpu_priv(n6577_o),
    .ctrl_i_cpu_sleep(n6578_o),
    .ctrl_i_cpu_trap(n6579_o),
    .ctrl_i_cpu_debug(n6580_o),
    .rs1_i(rs1_i),
    .shamt_i(cp_shamt),
    .res_o(neorv32_cpu_cp_shifter_inst_res_o),
    .valid_o(neorv32_cpu_cp_shifter_inst_valid_o));
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6556_o = n6438_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6557_o = n6438_o[5:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6558_o = n6438_o[10:6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6559_o = n6438_o[15:11];
  assign n6560_o = n6438_o[16];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6561_o = n6438_o[19:17];
  assign n6562_o = n6438_o[20];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6563_o = n6438_o[21];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n6564_o = n6438_o[22];
  assign n6565_o = n6438_o[23];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6566_o = n6438_o[24];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6567_o = n6438_o[25];
  assign n6568_o = n6438_o[26];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n6569_o = n6438_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:57  */
  assign n6570_o = n6438_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:73  */
  assign n6571_o = n6438_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:109  */
  assign n6572_o = n6438_o[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:114  */
  assign n6573_o = n6438_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:129  */
  assign n6574_o = n6438_o[34:32];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:78  */
  assign n6575_o = n6438_o[46:35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:83  */
  assign n6576_o = n6438_o[53:47];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:104  */
  assign n6577_o = n6438_o[54];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6578_o = n6438_o[55];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6579_o = n6438_o[56];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n6580_o = n6438_o[57];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n6603_o = {n6460_o, n6456_o};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n6604_o = {neorv32_cpu_cp_shifter_inst_res_o, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000};
  assign n6605_o = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, neorv32_cpu_cp_shifter_inst_valid_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2067:57  */
  assign n6610_o = {n6523_o, n6513_o};
endmodule

module neorv32_cpu_regfile_29e2dcfbb16f63bb0254df7585a15bb6fb5e927d
  (input  clk_i,
   input  rstn_i,
   input  ctrl_i_rf_wb_en,
   input  [4:0] ctrl_i_rf_rs1,
   input  [4:0] ctrl_i_rf_rs2,
   input  [4:0] ctrl_i_rf_rd,
   input  ctrl_i_rf_zero_we,
   input  [2:0] ctrl_i_alu_op,
   input  ctrl_i_alu_sub,
   input  ctrl_i_alu_opa_mux,
   input  ctrl_i_alu_opb_mux,
   input  ctrl_i_alu_unsigned,
   input  ctrl_i_alu_cp_alu,
   input  ctrl_i_alu_cp_cfu,
   input  ctrl_i_alu_cp_fpu,
   input  ctrl_i_lsu_req,
   input  ctrl_i_lsu_rw,
   input  ctrl_i_lsu_mo_we,
   input  ctrl_i_lsu_fence,
   input  ctrl_i_lsu_priv,
   input  [2:0] ctrl_i_ir_funct3,
   input  [11:0] ctrl_i_ir_funct12,
   input  [6:0] ctrl_i_ir_opcode,
   input  ctrl_i_cpu_priv,
   input  ctrl_i_cpu_sleep,
   input  ctrl_i_cpu_trap,
   input  ctrl_i_cpu_debug,
   input  [31:0] rd_i,
   output [31:0] rs1_o,
   output [31:0] rs2_o,
   output [31:0] rs3_o);
  wire [57:0] n6388_o;
  wire rf_we;
  wire rd_zero;
  wire [4:0] opa_addr;
  wire [4:0] n6393_o;
  wire n6395_o;
  wire n6396_o;
  wire n6398_o;
  wire n6399_o;
  wire n6400_o;
  wire n6401_o;
  wire n6402_o;
  wire n6404_o;
  wire [4:0] n6405_o;
  wire [4:0] n6406_o;
  wire n6407_o;
  wire [4:0] n6408_o;
  wire [4:0] n6409_o;
  wire [4:0] n6419_o;
  localparam [31:0] n6427_o = 32'b00000000000000000000000000000000;
  reg [31:0] n6434_data; // mem_rd
  reg [31:0] n6436_data; // mem_rd
  assign rs1_o = n6436_data;
  assign rs2_o = n6434_data;
  assign rs3_o = n6427_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:459:18  */
  assign n6388_o = {ctrl_i_cpu_debug, ctrl_i_cpu_trap, ctrl_i_cpu_sleep, ctrl_i_cpu_priv, ctrl_i_ir_opcode, ctrl_i_ir_funct12, ctrl_i_ir_funct3, ctrl_i_lsu_priv, ctrl_i_lsu_fence, ctrl_i_lsu_mo_we, ctrl_i_lsu_rw, ctrl_i_lsu_req, ctrl_i_alu_cp_fpu, ctrl_i_alu_cp_cfu, ctrl_i_alu_cp_alu, ctrl_i_alu_unsigned, ctrl_i_alu_opb_mux, ctrl_i_alu_opa_mux, ctrl_i_alu_sub, ctrl_i_alu_op, ctrl_i_rf_zero_we, ctrl_i_rf_rd, ctrl_i_rf_rs2, ctrl_i_rf_rs1, ctrl_i_rf_wb_en};
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:62:10  */
  assign rf_we = n6402_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:63:10  */
  assign rd_zero = n6396_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:64:10  */
  assign opa_addr = n6405_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:79:34  */
  assign n6393_o = n6388_o[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:79:40  */
  assign n6395_o = n6393_o == 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:79:21  */
  assign n6396_o = n6395_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:80:25  */
  assign n6398_o = n6388_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:80:39  */
  assign n6399_o = ~rd_zero;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:80:34  */
  assign n6400_o = n6398_o & n6399_o;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:80:63  */
  assign n6401_o = n6388_o[16];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:80:53  */
  assign n6402_o = n6400_o | n6401_o;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:81:38  */
  assign n6404_o = n6388_o[16];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:81:25  */
  assign n6405_o = n6404_o ? 5'b00000 : n6408_o;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:82:24  */
  assign n6406_o = n6388_o[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:82:43  */
  assign n6407_o = n6388_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:81:56  */
  assign n6408_o = n6407_o ? n6406_o : n6409_o;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:83:24  */
  assign n6409_o = n6388_o[5:1];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:92:60  */
  assign n6419_o = n6388_o[10:6];
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:48:5  */
  reg [31:0] reg_file[31:0] ; // memory
  always @(posedge clk_i)
    if (1'b1)
      n6434_data <= reg_file[n6419_o];
  always @(posedge clk_i)
    if (1'b1)
      n6436_data <= reg_file[opa_addr];
  always @(posedge clk_i)
    if (rf_we)
      reg_file[opa_addr] <= rd_i;
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:47:5  */
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:92:26  */
  /* ../neorv32/rtl/core/neorv32_cpu_regfile.vhd:89:20  */
endmodule

module neorv32_cpu_control_0_6_40_2fa0f41af34c6e03db998663cb937f6fb29dd0b0
  (input  clk_i,
   input  clk_aux_i,
   input  rstn_i,
   input  [31:0] ibus_rsp_i_data,
   input  ibus_rsp_i_ack,
   input  ibus_rsp_i_err,
   input  pmp_fault_i,
   input  alu_cp_done_i,
   input  [1:0] alu_cmp_i,
   input  [31:0] alu_add_i,
   input  [31:0] rf_rs1_i,
   input  [31:0] xcsr_rdata_i,
   input  irq_dbg_i,
   input  [2:0] irq_machine_i,
   input  [15:0] irq_fast_i,
   input  lsu_wait_i,
   input  [31:0] lsu_mar_i,
   input  [3:0] lsu_err_i,
   output [31:0] fpmi_signals_fpmi_fetchedpc,
   output [1:0] fpmi_signals_fetchstate,
   output [31:0] fpmi_signals_fpmi_executedinstruction,
   output [31:0] fpmi_signals_fpmi_executedpc,
   output [3:0] fpmi_signals_executestate,
   output [3:0] fpmi_signals_executestate_next,
   output fpmi_signals_fpmi_exception,
   output [6:0] fpmi_signals_fpmi_exception_cause,
   output [31:0] fpmi_signals_fpmi_mtvec,
   output fpmi_signals_fpmi_trap,
   output ctrl_o_rf_wb_en,
   output [4:0] ctrl_o_rf_rs1,
   output [4:0] ctrl_o_rf_rs2,
   output [4:0] ctrl_o_rf_rd,
   output ctrl_o_rf_zero_we,
   output [2:0] ctrl_o_alu_op,
   output ctrl_o_alu_sub,
   output ctrl_o_alu_opa_mux,
   output ctrl_o_alu_opb_mux,
   output ctrl_o_alu_unsigned,
   output ctrl_o_alu_cp_alu,
   output ctrl_o_alu_cp_cfu,
   output ctrl_o_alu_cp_fpu,
   output ctrl_o_lsu_req,
   output ctrl_o_lsu_rw,
   output ctrl_o_lsu_mo_we,
   output ctrl_o_lsu_fence,
   output ctrl_o_lsu_priv,
   output [2:0] ctrl_o_ir_funct3,
   output [11:0] ctrl_o_ir_funct12,
   output [6:0] ctrl_o_ir_opcode,
   output ctrl_o_cpu_priv,
   output ctrl_o_cpu_sleep,
   output ctrl_o_cpu_trap,
   output ctrl_o_cpu_debug,
   output [31:0] ibus_req_o_addr,
   output [31:0] ibus_req_o_data,
   output [3:0] ibus_req_o_ben,
   output ibus_req_o_stb,
   output ibus_req_o_rw,
   output ibus_req_o_src,
   output ibus_req_o_priv,
   output ibus_req_o_amo,
   output [3:0] ibus_req_o_amoop,
   output ibus_req_o_fence,
   output ibus_req_o_sleep,
   output ibus_req_o_debug,
   output [31:0] alu_imm_o,
   output [31:0] pc_curr_o,
   output [31:0] pc_next_o,
   output [31:0] pc_ret_o,
   output [31:0] csr_rdata_o,
   output xcsr_we_o,
   output xcsr_re_o,
   output [11:0] xcsr_addr_o,
   output [31:0] xcsr_wdata_o);
  wire [31:0] n2413_o;
  wire [1:0] n2414_o;
  wire [31:0] n2415_o;
  wire [31:0] n2416_o;
  wire [3:0] n2417_o;
  wire [3:0] n2418_o;
  wire n2419_o;
  wire [6:0] n2420_o;
  wire [31:0] n2421_o;
  wire n2422_o;
  wire n2424_o;
  wire [4:0] n2425_o;
  wire [4:0] n2426_o;
  wire [4:0] n2427_o;
  wire n2428_o;
  wire [2:0] n2429_o;
  wire n2430_o;
  wire n2431_o;
  wire n2432_o;
  wire n2433_o;
  wire n2434_o;
  wire n2435_o;
  wire n2436_o;
  wire n2437_o;
  wire n2438_o;
  wire n2439_o;
  wire n2440_o;
  wire n2441_o;
  wire [2:0] n2442_o;
  wire [11:0] n2443_o;
  wire [6:0] n2444_o;
  wire n2445_o;
  wire n2446_o;
  wire n2447_o;
  wire n2448_o;
  wire [31:0] n2450_o;
  wire [31:0] n2451_o;
  wire [3:0] n2452_o;
  wire n2453_o;
  wire n2454_o;
  wire n2455_o;
  wire n2456_o;
  wire n2457_o;
  wire [3:0] n2458_o;
  wire n2459_o;
  wire n2460_o;
  wire n2461_o;
  wire [33:0] n2462_o;
  wire [37:0] fetch_engine;
  wire [75:0] ipb;
  wire [87:0] issue_engine;
  wire [132:0] exe_engine;
  wire [132:0] exe_engine_nxt;
  wire branch_taken;
  wire [6:0] opcode;
  wire [9:0] monitor_cnt;
  wire monitor_exc;
  wire sleep_mode;
  wire [106:0] trap_ctrl;
  wire [57:0] ctrl;
  wire [57:0] ctrl_nxt;
  wire [489:0] csr;
  wire [4:0] debug_ctrl;
  wire illegal_cmd;
  wire [2:0] csr_valid;
  wire hw_trigger_fired;
  wire [31:0] n2473_o;
  wire [31:0] n2474_o;
  wire [3:0] n2475_o;
  wire n2478_o;
  wire n2481_o;
  wire n2484_o;
  wire n2487_o;
  wire n2490_o;
  wire n2493_o;
  wire n2496_o;
  wire n2499_o;
  wire n2502_o;
  wire n2505_o;
  wire n2508_o;
  wire n2511_o;
  wire [11:0] n2512_o;
  reg [3:0] n2514_o;
  wire [3:0] n2515_o;
  wire n2518_o;
  wire n2521_o;
  wire n2524_o;
  wire n2527_o;
  wire n2530_o;
  wire n2533_o;
  wire n2536_o;
  wire n2539_o;
  wire n2542_o;
  wire n2545_o;
  wire n2548_o;
  wire n2551_o;
  wire [11:0] n2552_o;
  reg [3:0] n2554_o;
  wire [31:0] n2555_o;
  wire [1:0] n2556_o;
  wire n2559_o;
  wire n2562_o;
  wire n2565_o;
  wire [2:0] n2566_o;
  reg [1:0] n2568_o;
  wire n2569_o;
  wire n2570_o;
  wire [6:0] n2571_o;
  wire [31:0] n2572_o;
  wire n2575_o;
  wire [1:0] n2581_o;
  wire n2582_o;
  wire n2583_o;
  wire n2584_o;
  wire [1:0] n2585_o;
  wire n2587_o;
  wire n2589_o;
  wire n2590_o;
  wire n2591_o;
  wire [1:0] n2593_o;
  wire [1:0] n2594_o;
  wire [1:0] n2595_o;
  wire n2597_o;
  wire n2598_o;
  wire n2599_o;
  wire n2600_o;
  wire n2601_o;
  wire [31:0] n2602_o;
  wire [31:0] n2604_o;
  wire [29:0] n2606_o;
  wire n2607_o;
  wire n2608_o;
  wire n2609_o;
  wire n2610_o;
  wire [1:0] n2613_o;
  wire [31:0] n2614_o;
  wire [1:0] n2615_o;
  wire [1:0] n2616_o;
  wire [31:0] n2617_o;
  wire [31:0] n2618_o;
  wire n2620_o;
  wire [30:0] n2622_o;
  wire [31:0] n2624_o;
  wire n2625_o;
  wire [1:0] n2627_o;
  reg [1:0] n2628_o;
  reg n2629_o;
  wire [31:0] n2630_o;
  reg [31:0] n2631_o;
  wire n2632_o;
  reg n2633_o;
  wire [34:0] n2634_o;
  wire [34:0] n2639_o;
  wire [29:0] n2643_o;
  wire [31:0] n2645_o;
  wire [1:0] n2647_o;
  wire n2649_o;
  wire [1:0] n2650_o;
  wire n2652_o;
  wire n2653_o;
  wire n2654_o;
  wire n2656_o;
  wire n2657_o;
  wire n2658_o;
  wire n2659_o;
  wire [15:0] n2660_o;
  wire [16:0] n2661_o;
  wire n2662_o;
  wire [15:0] n2663_o;
  wire [16:0] n2664_o;
  wire [1:0] n2666_o;
  wire n2668_o;
  wire n2669_o;
  wire n2670_o;
  wire n2674_o;
  wire n2675_o;
  wire [1:0] n2678_o;
  wire n2680_o;
  wire n2681_o;
  wire n2682_o;
  wire n2683_o;
  wire n2685_o;
  wire n2692_o;
  wire n2693_o;
  wire prefetch_buffer_n1_prefetch_buffer_inst_half_o;
  wire prefetch_buffer_n1_prefetch_buffer_inst_free_o;
  wire [16:0] prefetch_buffer_n1_prefetch_buffer_inst_rdata_o;
  wire prefetch_buffer_n1_prefetch_buffer_inst_avail_o;
  wire n2694_o;
  wire [16:0] n2695_o;
  wire n2696_o;
  wire n2698_o;
  wire prefetch_buffer_n2_prefetch_buffer_inst_half_o;
  wire prefetch_buffer_n2_prefetch_buffer_inst_free_o;
  wire [16:0] prefetch_buffer_n2_prefetch_buffer_inst_rdata_o;
  wire prefetch_buffer_n2_prefetch_buffer_inst_avail_o;
  wire n2701_o;
  wire [16:0] n2702_o;
  wire n2703_o;
  wire n2705_o;
  wire n2713_o;
  wire n2714_o;
  wire [1:0] n2715_o;
  wire n2716_o;
  wire [1:0] n2718_o;
  wire [15:0] n2719_o;
  wire [15:0] n2720_o;
  wire [31:0] n2721_o;
  wire [33:0] n2722_o;
  wire n2723_o;
  wire n2724_o;
  wire n2725_o;
  wire n2726_o;
  wire n2727_o;
  wire n2728_o;
  wire n2730_o;
  wire [3:0] n2732_o;
  wire n2734_o;
  localparam [31:0] n2736_o = 32'b00000000000000000000000000000000;
  wire [27:0] n2737_o;
  wire n2739_o;
  wire [3:0] n2745_o;
  wire [3:0] n2746_o;
  wire [3:0] n2747_o;
  wire [3:0] n2748_o;
  wire [3:0] n2749_o;
  wire [15:0] n2750_o;
  wire [4:0] n2751_o;
  wire [20:0] n2752_o;
  wire [5:0] n2754_o;
  wire [26:0] n2755_o;
  wire [4:0] n2756_o;
  wire [31:0] n2757_o;
  wire n2759_o;
  wire n2761_o;
  wire [3:0] n2767_o;
  wire [3:0] n2768_o;
  wire [3:0] n2769_o;
  wire [3:0] n2770_o;
  wire [3:0] n2771_o;
  wire [15:0] n2772_o;
  wire [19:0] n2773_o;
  wire n2775_o;
  wire [20:0] n2776_o;
  wire [5:0] n2777_o;
  wire [26:0] n2778_o;
  wire [3:0] n2779_o;
  wire [30:0] n2780_o;
  wire [31:0] n2782_o;
  wire n2784_o;
  wire [19:0] n2785_o;
  wire [31:0] n2787_o;
  wire n2789_o;
  wire n2791_o;
  wire n2792_o;
  wire n2794_o;
  wire [3:0] n2800_o;
  wire [3:0] n2801_o;
  wire [3:0] n2802_o;
  wire [11:0] n2803_o;
  wire [7:0] n2805_o;
  wire [19:0] n2806_o;
  wire n2807_o;
  wire [20:0] n2808_o;
  wire [9:0] n2809_o;
  wire [30:0] n2810_o;
  wire [31:0] n2812_o;
  wire n2814_o;
  wire n2816_o;
  wire n2818_o;
  wire [3:0] n2824_o;
  wire [3:0] n2825_o;
  wire [3:0] n2826_o;
  wire [3:0] n2827_o;
  wire [3:0] n2828_o;
  wire [15:0] n2829_o;
  wire [4:0] n2830_o;
  wire [20:0] n2831_o;
  wire [9:0] n2833_o;
  wire [30:0] n2834_o;
  wire n2835_o;
  wire [31:0] n2836_o;
  wire [4:0] n2837_o;
  reg [31:0] n2839_o;
  wire [31:0] n2840_o;
  wire [31:0] n2841_o;
  wire n2847_o;
  wire n2848_o;
  wire n2849_o;
  wire n2850_o;
  wire n2851_o;
  wire n2852_o;
  wire n2853_o;
  wire n2854_o;
  wire n2855_o;
  wire n2856_o;
  wire n2857_o;
  wire n2859_o;
  wire n2862_o;
  wire [132:0] n2872_o;
  wire [30:0] n2877_o;
  wire [31:0] n2879_o;
  wire [30:0] n2880_o;
  wire [31:0] n2882_o;
  wire [30:0] n2883_o;
  wire [31:0] n2885_o;
  wire [4:0] n2886_o;
  wire [6:0] n2888_o;
  wire [2:0] n2892_o;
  wire [6:0] n2893_o;
  wire [3:0] n2894_o;
  wire [31:0] n2895_o;
  wire n2896_o;
  wire [31:0] n2897_o;
  wire [31:0] n2898_o;
  wire n2910_o;
  wire n2911_o;
  wire n2912_o;
  wire n2913_o;
  localparam [57:0] n2914_o = 58'b0000000000000000000000000000000000000000000000000000000000;
  wire n2919_o;
  wire n2921_o;
  wire n2922_o;
  wire n2924_o;
  wire n2925_o;
  reg n2927_o;
  wire n2932_o;
  wire n2934_o;
  wire n2935_o;
  wire n2937_o;
  wire n2938_o;
  wire n2940_o;
  wire n2941_o;
  wire n2943_o;
  wire n2944_o;
  wire n2946_o;
  wire n2947_o;
  wire n2949_o;
  wire n2950_o;
  wire n2952_o;
  wire n2953_o;
  wire n2955_o;
  wire n2956_o;
  reg n2958_o;
  wire n2959_o;
  wire [3:0] n2962_o;
  wire n2965_o;
  wire n2966_o;
  wire n2967_o;
  wire n2969_o;
  wire n2970_o;
  wire n2971_o;
  wire n2973_o;
  wire n2974_o;
  wire [31:0] n2975_o;
  wire [30:0] n2976_o;
  wire [31:0] n2978_o;
  wire n2980_o;
  wire [68:0] n2981_o;
  wire [68:0] n2982_o;
  wire [68:0] n2983_o;
  wire n2984_o;
  wire n2985_o;
  wire [3:0] n2986_o;
  wire [3:0] n2987_o;
  wire [64:0] n2988_o;
  wire [64:0] n2989_o;
  wire [64:0] n2990_o;
  wire n2991_o;
  wire n2993_o;
  wire n2996_o;
  wire n2997_o;
  wire n2998_o;
  wire [24:0] n2999_o;
  wire [4:0] n3000_o;
  wire [29:0] n3001_o;
  wire [31:0] n3003_o;
  wire [29:0] n3004_o;
  wire [31:0] n3006_o;
  wire [31:0] n3007_o;
  wire n3008_o;
  wire [3:0] n3011_o;
  wire n3012_o;
  wire n3014_o;
  wire [30:0] n3016_o;
  wire [31:0] n3018_o;
  wire n3022_o;
  wire n3028_o;
  wire [30:0] n3029_o;
  wire [31:0] n3031_o;
  wire n3034_o;
  wire n3037_o;
  wire n3039_o;
  wire n3042_o;
  wire n3045_o;
  wire n3048_o;
  wire [5:0] n3050_o;
  reg [2:0] n3051_o;
  wire [1:0] n3052_o;
  wire n3054_o;
  wire n3056_o;
  wire n3057_o;
  wire n3058_o;
  wire n3059_o;
  wire n3060_o;
  wire n3061_o;
  wire n3063_o;
  wire n3064_o;
  wire n3065_o;
  wire n3066_o;
  wire n3068_o;
  wire n3069_o;
  wire n3071_o;
  wire n3072_o;
  wire n3073_o;
  wire n3075_o;
  wire n3077_o;
  wire n3078_o;
  wire n3080_o;
  wire n3082_o;
  wire n3083_o;
  wire n3084_o;
  wire n3086_o;
  wire n3088_o;
  wire n3089_o;
  wire n3090_o;
  wire n3092_o;
  wire n3094_o;
  wire n3095_o;
  wire n3096_o;
  wire n3098_o;
  wire n3100_o;
  wire n3101_o;
  wire n3102_o;
  wire n3104_o;
  wire n3106_o;
  wire n3107_o;
  wire n3108_o;
  wire n3110_o;
  wire n3112_o;
  wire n3113_o;
  wire n3114_o;
  wire n3115_o;
  wire n3116_o;
  wire [3:0] n3121_o;
  wire n3122_o;
  wire n3123_o;
  wire n3124_o;
  wire n3125_o;
  wire n3127_o;
  wire n3129_o;
  wire n3130_o;
  wire n3135_o;
  wire n3139_o;
  wire n3142_o;
  wire n3144_o;
  wire n3145_o;
  wire n3147_o;
  wire n3148_o;
  wire n3151_o;
  wire n3153_o;
  wire n3154_o;
  wire n3156_o;
  wire n3157_o;
  wire n3161_o;
  wire n3165_o;
  wire n3169_o;
  wire n3171_o;
  wire n3172_o;
  wire [7:0] n3174_o;
  reg [3:0] n3175_o;
  wire n3176_o;
  reg n3177_o;
  wire [2:0] n3178_o;
  reg [2:0] n3179_o;
  wire n3180_o;
  reg n3181_o;
  wire n3182_o;
  reg n3183_o;
  wire n3184_o;
  reg n3185_o;
  wire n3186_o;
  reg n3187_o;
  wire n3188_o;
  reg n3189_o;
  wire n3191_o;
  wire n3193_o;
  wire n3194_o;
  wire [3:0] n3197_o;
  wire n3198_o;
  wire n3199_o;
  wire n3201_o;
  wire [30:0] n3202_o;
  wire [31:0] n3204_o;
  wire n3205_o;
  wire n3206_o;
  wire n3207_o;
  wire n3208_o;
  wire n3209_o;
  wire n3212_o;
  wire [30:0] n3214_o;
  wire [31:0] n3216_o;
  wire n3219_o;
  wire [3:0] n3220_o;
  wire [31:0] n3221_o;
  wire n3222_o;
  wire n3224_o;
  wire n3227_o;
  wire n3228_o;
  wire n3229_o;
  wire n3231_o;
  wire n3232_o;
  wire n3235_o;
  wire n3236_o;
  wire n3237_o;
  wire n3238_o;
  wire n3239_o;
  wire n3240_o;
  wire n3241_o;
  wire n3242_o;
  wire n3243_o;
  wire n3244_o;
  wire n3245_o;
  wire n3246_o;
  wire n3247_o;
  wire n3248_o;
  wire n3250_o;
  wire n3252_o;
  wire n3253_o;
  wire [3:0] n3255_o;
  wire n3257_o;
  wire n3259_o;
  wire n3260_o;
  wire [3:0] n3262_o;
  wire n3264_o;
  wire n3267_o;
  wire n3268_o;
  wire n3269_o;
  wire n3270_o;
  wire [2:0] n3271_o;
  wire n3274_o;
  wire n3277_o;
  wire n3280_o;
  wire n3283_o;
  wire [3:0] n3285_o;
  reg [3:0] n3286_o;
  reg n3287_o;
  reg n3288_o;
  wire [3:0] n3289_o;
  wire [1:0] n3290_o;
  wire [1:0] n3291_o;
  wire [1:0] n3292_o;
  wire n3294_o;
  wire n3296_o;
  wire n3297_o;
  wire [4:0] n3298_o;
  wire n3300_o;
  wire n3301_o;
  wire n3303_o;
  wire [10:0] n3305_o;
  reg n3306_o;
  reg n3307_o;
  reg [3:0] n3308_o;
  wire [64:0] n3309_o;
  reg [64:0] n3310_o;
  reg [31:0] n3311_o;
  reg [31:0] n3312_o;
  reg n3313_o;
  reg n3314_o;
  reg n3315_o;
  reg n3316_o;
  wire [1:0] n3317_o;
  reg [1:0] n3318_o;
  wire n3319_o;
  reg n3320_o;
  wire n3321_o;
  reg n3322_o;
  wire [2:0] n3323_o;
  reg [2:0] n3324_o;
  wire n3325_o;
  reg n3326_o;
  reg n3327_o;
  reg n3328_o;
  wire n3329_o;
  reg n3330_o;
  wire n3331_o;
  reg n3332_o;
  wire n3333_o;
  reg n3334_o;
  wire n3335_o;
  reg n3336_o;
  wire n3337_o;
  reg n3338_o;
  wire [14:0] n3341_o;
  wire [26:0] n3346_o;
  wire n3347_o;
  reg n3348_o;
  wire n3350_o;
  wire n3351_o;
  wire n3352_o;
  wire n3353_o;
  wire [4:0] n3354_o;
  wire [4:0] n3355_o;
  wire [4:0] n3356_o;
  wire n3357_o;
  wire [2:0] n3358_o;
  wire n3359_o;
  wire n3360_o;
  wire n3361_o;
  wire n3362_o;
  wire n3363_o;
  wire n3364_o;
  wire n3365_o;
  wire n3366_o;
  wire n3367_o;
  wire [3:0] n3369_o;
  wire n3371_o;
  wire n3372_o;
  wire n3374_o;
  wire n3375_o;
  wire n3376_o;
  wire n3377_o;
  wire n3378_o;
  wire [2:0] n3379_o;
  wire [11:0] n3380_o;
  wire n3381_o;
  wire n3382_o;
  wire n3383_o;
  wire n3385_o;
  wire [3:0] n3387_o;
  wire n3389_o;
  wire [9:0] n3391_o;
  wire [9:0] n3393_o;
  wire n3398_o;
  wire [11:0] n3401_o;
  wire n3405_o;
  wire n3407_o;
  wire n3408_o;
  wire n3410_o;
  wire n3411_o;
  wire n3413_o;
  wire n3414_o;
  wire n3418_o;
  wire n3420_o;
  wire n3421_o;
  wire n3423_o;
  wire n3424_o;
  wire n3427_o;
  wire n3429_o;
  wire n3430_o;
  wire n3432_o;
  wire n3433_o;
  wire n3435_o;
  wire n3436_o;
  wire n3438_o;
  wire n3439_o;
  wire n3441_o;
  wire n3442_o;
  wire n3444_o;
  wire n3445_o;
  wire n3447_o;
  wire n3448_o;
  wire n3450_o;
  wire n3451_o;
  wire n3453_o;
  wire n3454_o;
  wire n3456_o;
  wire n3457_o;
  wire n3459_o;
  wire n3460_o;
  wire n3462_o;
  wire n3463_o;
  wire n3465_o;
  wire n3466_o;
  wire n3468_o;
  wire n3469_o;
  wire n3471_o;
  wire n3472_o;
  wire n3474_o;
  wire n3475_o;
  wire n3477_o;
  wire n3478_o;
  wire n3482_o;
  wire n3484_o;
  wire n3485_o;
  wire n3487_o;
  wire n3488_o;
  wire n3492_o;
  wire n3494_o;
  wire n3495_o;
  wire n3497_o;
  wire n3498_o;
  wire n3500_o;
  wire n3501_o;
  wire n3503_o;
  wire n3504_o;
  wire n3506_o;
  wire n3507_o;
  wire n3509_o;
  wire n3510_o;
  wire n3512_o;
  wire n3513_o;
  wire n3515_o;
  wire n3516_o;
  wire n3518_o;
  wire n3519_o;
  wire n3521_o;
  wire n3522_o;
  wire n3524_o;
  wire n3525_o;
  wire n3527_o;
  wire n3528_o;
  wire n3530_o;
  wire n3531_o;
  wire n3533_o;
  wire n3534_o;
  wire n3536_o;
  wire n3537_o;
  wire n3539_o;
  wire n3540_o;
  wire n3542_o;
  wire n3543_o;
  wire n3545_o;
  wire n3546_o;
  wire n3548_o;
  wire n3549_o;
  wire n3553_o;
  wire n3555_o;
  wire n3556_o;
  wire n3558_o;
  wire n3559_o;
  wire n3561_o;
  wire n3562_o;
  wire n3564_o;
  wire n3565_o;
  wire n3567_o;
  wire n3568_o;
  wire n3570_o;
  wire n3571_o;
  wire n3573_o;
  wire n3574_o;
  wire n3576_o;
  wire n3577_o;
  wire n3579_o;
  wire n3580_o;
  wire n3582_o;
  wire n3583_o;
  wire n3585_o;
  wire n3586_o;
  wire n3588_o;
  wire n3589_o;
  wire n3591_o;
  wire n3592_o;
  wire n3594_o;
  wire n3595_o;
  wire n3597_o;
  wire n3598_o;
  wire n3600_o;
  wire n3601_o;
  wire n3603_o;
  wire n3604_o;
  wire n3606_o;
  wire n3607_o;
  wire n3609_o;
  wire n3610_o;
  wire n3612_o;
  wire n3613_o;
  wire n3615_o;
  wire n3616_o;
  wire n3618_o;
  wire n3619_o;
  wire n3621_o;
  wire n3622_o;
  wire n3624_o;
  wire n3625_o;
  wire n3627_o;
  wire n3628_o;
  wire n3630_o;
  wire n3631_o;
  wire n3633_o;
  wire n3634_o;
  wire n3636_o;
  wire n3637_o;
  wire n3639_o;
  wire n3640_o;
  wire n3642_o;
  wire n3643_o;
  wire n3645_o;
  wire n3646_o;
  wire n3648_o;
  wire n3649_o;
  wire n3651_o;
  wire n3652_o;
  wire n3654_o;
  wire n3655_o;
  wire n3657_o;
  wire n3658_o;
  wire n3660_o;
  wire n3661_o;
  wire n3663_o;
  wire n3664_o;
  wire n3666_o;
  wire n3667_o;
  wire n3671_o;
  wire n3673_o;
  wire n3674_o;
  wire n3676_o;
  wire n3677_o;
  wire n3679_o;
  wire n3680_o;
  wire n3682_o;
  wire n3683_o;
  wire n3685_o;
  wire n3686_o;
  wire n3688_o;
  wire n3689_o;
  wire n3691_o;
  wire n3692_o;
  wire n3696_o;
  wire n3698_o;
  wire n3699_o;
  wire n3701_o;
  wire n3702_o;
  wire n3706_o;
  wire n3708_o;
  wire n3709_o;
  wire n3711_o;
  wire n3712_o;
  wire n3714_o;
  wire n3715_o;
  wire [8:0] n3717_o;
  reg n3718_o;
  wire [1:0] n3719_o;
  wire n3721_o;
  wire [2:0] n3722_o;
  wire n3724_o;
  wire [2:0] n3725_o;
  wire n3727_o;
  wire n3728_o;
  wire [4:0] n3729_o;
  wire n3731_o;
  wire n3732_o;
  wire n3733_o;
  wire n3736_o;
  wire [1:0] n3740_o;
  wire n3742_o;
  wire n3743_o;
  wire n3744_o;
  wire n3745_o;
  wire n3748_o;
  wire [6:0] n3751_o;
  wire n3753_o;
  wire n3755_o;
  wire n3756_o;
  wire n3758_o;
  wire n3759_o;
  wire [2:0] n3760_o;
  wire n3762_o;
  wire n3765_o;
  wire n3767_o;
  wire [2:0] n3768_o;
  wire n3770_o;
  wire n3772_o;
  wire n3773_o;
  wire n3775_o;
  wire n3776_o;
  wire n3778_o;
  wire n3779_o;
  wire n3781_o;
  wire n3782_o;
  wire n3784_o;
  wire n3785_o;
  reg n3788_o;
  wire n3790_o;
  wire [2:0] n3791_o;
  wire n3793_o;
  wire n3795_o;
  wire n3796_o;
  wire n3798_o;
  wire n3799_o;
  wire n3801_o;
  wire n3802_o;
  wire n3804_o;
  wire n3805_o;
  reg n3808_o;
  wire n3810_o;
  wire [2:0] n3811_o;
  wire n3813_o;
  wire n3815_o;
  wire n3816_o;
  wire n3818_o;
  wire n3819_o;
  reg n3822_o;
  wire n3824_o;
  wire n3826_o;
  wire n3828_o;
  wire n3830_o;
  wire n3831_o;
  wire n3833_o;
  wire n3834_o;
  wire n3836_o;
  wire n3837_o;
  wire n3839_o;
  wire n3840_o;
  wire [1:0] n3841_o;
  wire n3843_o;
  wire n3846_o;
  wire n3848_o;
  wire [2:0] n3849_o;
  wire n3851_o;
  wire [4:0] n3852_o;
  wire n3854_o;
  wire [4:0] n3855_o;
  wire n3857_o;
  wire n3858_o;
  wire [11:0] n3859_o;
  wire n3861_o;
  wire n3863_o;
  wire n3864_o;
  wire n3865_o;
  wire n3866_o;
  wire n3867_o;
  wire n3869_o;
  wire n3870_o;
  wire n3871_o;
  wire n3873_o;
  wire n3874_o;
  wire n3875_o;
  wire n3876_o;
  wire n3877_o;
  wire n3879_o;
  wire [4:0] n3880_o;
  reg n3884_o;
  wire n3886_o;
  wire n3888_o;
  wire [2:0] n3889_o;
  wire n3891_o;
  wire n3892_o;
  wire n3895_o;
  wire n3896_o;
  wire n3898_o;
  wire [8:0] n3899_o;
  reg n3904_o;
  wire [3:0] n3908_o;
  wire n3910_o;
  wire [3:0] n3911_o;
  wire n3913_o;
  wire n3914_o;
  wire n3915_o;
  wire n3916_o;
  wire n3917_o;
  wire n3920_o;
  wire n3923_o;
  wire n3924_o;
  wire n3925_o;
  wire n3926_o;
  wire n3927_o;
  wire n3928_o;
  wire n3929_o;
  wire n3930_o;
  wire n3931_o;
  wire n3932_o;
  wire n3933_o;
  wire n3934_o;
  wire n3935_o;
  wire n3936_o;
  wire n3937_o;
  wire n3938_o;
  wire n3939_o;
  wire n3940_o;
  wire n3941_o;
  wire n3942_o;
  wire n3943_o;
  wire n3944_o;
  wire n3945_o;
  wire n3946_o;
  wire n3947_o;
  wire n3948_o;
  wire n3949_o;
  wire n3950_o;
  wire n3951_o;
  wire n3952_o;
  wire n3953_o;
  wire n3954_o;
  wire n3955_o;
  wire n3956_o;
  wire n3957_o;
  wire n3958_o;
  wire n3959_o;
  wire n3960_o;
  wire n3961_o;
  wire n3962_o;
  wire n3963_o;
  wire n3964_o;
  wire n3965_o;
  wire n3966_o;
  wire n3967_o;
  wire n3968_o;
  wire n3969_o;
  wire n3970_o;
  wire n3971_o;
  wire n3972_o;
  wire n3973_o;
  wire n3974_o;
  wire n3975_o;
  wire n3976_o;
  wire n3977_o;
  wire n3978_o;
  wire n3979_o;
  wire n3980_o;
  wire n3981_o;
  wire n3982_o;
  wire n3983_o;
  wire n3984_o;
  wire n3985_o;
  wire n3986_o;
  wire n3987_o;
  wire n3988_o;
  wire n3989_o;
  wire n3990_o;
  wire n3991_o;
  wire n3992_o;
  wire n3993_o;
  wire [10:0] n3994_o;
  wire n4000_o;
  wire n4004_o;
  wire n4005_o;
  wire n4006_o;
  wire n4009_o;
  wire n4010_o;
  wire n4011_o;
  wire n4012_o;
  wire n4013_o;
  wire n4014_o;
  wire n4015_o;
  wire n4016_o;
  wire n4017_o;
  wire n4018_o;
  wire n4019_o;
  wire n4020_o;
  wire n4021_o;
  wire n4022_o;
  wire n4023_o;
  wire n4024_o;
  wire n4025_o;
  wire n4026_o;
  wire n4027_o;
  wire n4028_o;
  wire n4029_o;
  wire n4030_o;
  wire n4031_o;
  wire n4032_o;
  wire n4033_o;
  wire n4034_o;
  wire n4035_o;
  wire n4036_o;
  wire n4037_o;
  wire n4038_o;
  wire n4039_o;
  wire n4040_o;
  wire n4041_o;
  wire n4042_o;
  wire n4043_o;
  wire n4044_o;
  wire n4045_o;
  wire n4046_o;
  wire n4047_o;
  wire n4048_o;
  wire n4049_o;
  wire n4050_o;
  wire n4051_o;
  wire n4052_o;
  wire n4053_o;
  wire n4054_o;
  wire n4055_o;
  wire n4056_o;
  wire n4057_o;
  wire n4058_o;
  wire n4059_o;
  wire n4060_o;
  wire n4061_o;
  wire n4062_o;
  wire n4063_o;
  wire n4064_o;
  wire n4065_o;
  wire n4066_o;
  wire n4067_o;
  wire n4068_o;
  wire n4069_o;
  wire n4070_o;
  wire n4071_o;
  wire n4072_o;
  wire n4073_o;
  wire n4074_o;
  wire n4075_o;
  wire n4076_o;
  wire n4077_o;
  wire n4078_o;
  wire n4079_o;
  wire n4080_o;
  wire n4081_o;
  wire n4082_o;
  wire n4083_o;
  wire n4084_o;
  wire n4085_o;
  wire n4086_o;
  wire n4087_o;
  wire n4088_o;
  wire n4089_o;
  wire n4090_o;
  wire n4091_o;
  wire n4092_o;
  wire n4093_o;
  wire n4094_o;
  wire n4095_o;
  wire n4096_o;
  wire n4097_o;
  wire n4098_o;
  wire n4099_o;
  wire n4100_o;
  wire n4101_o;
  wire n4102_o;
  wire n4103_o;
  wire n4104_o;
  wire n4105_o;
  wire n4106_o;
  wire n4107_o;
  wire n4108_o;
  wire n4109_o;
  wire n4110_o;
  wire n4111_o;
  wire n4112_o;
  wire n4113_o;
  wire n4114_o;
  wire n4115_o;
  wire n4116_o;
  wire n4117_o;
  wire n4118_o;
  wire n4119_o;
  wire n4120_o;
  wire n4121_o;
  wire n4122_o;
  wire n4123_o;
  wire n4124_o;
  wire n4125_o;
  wire n4126_o;
  wire n4127_o;
  wire n4128_o;
  wire n4129_o;
  wire n4130_o;
  wire n4131_o;
  wire n4132_o;
  wire n4133_o;
  wire n4134_o;
  wire n4135_o;
  wire n4136_o;
  wire n4137_o;
  wire n4138_o;
  wire n4139_o;
  wire n4140_o;
  wire n4141_o;
  wire n4142_o;
  wire n4143_o;
  wire n4144_o;
  wire n4145_o;
  wire n4146_o;
  wire n4147_o;
  wire n4148_o;
  wire n4149_o;
  wire n4150_o;
  wire n4151_o;
  wire [41:0] n4152_o;
  wire [41:0] n4155_o;
  wire n4159_o;
  wire n4163_o;
  wire n4165_o;
  wire n4167_o;
  wire n4169_o;
  wire n4171_o;
  wire [1:0] n4177_o;
  wire [6:0] n4180_o;
  wire n4181_o;
  wire n4183_o;
  wire n4185_o;
  wire n4187_o;
  wire n4189_o;
  wire n4191_o;
  wire n4193_o;
  wire n4195_o;
  wire n4197_o;
  wire n4199_o;
  wire n4201_o;
  wire n4203_o;
  wire n4205_o;
  wire n4207_o;
  wire n4209_o;
  wire n4211_o;
  wire n4213_o;
  wire n4215_o;
  wire n4217_o;
  wire n4219_o;
  wire n4221_o;
  wire n4223_o;
  wire n4225_o;
  wire n4227_o;
  wire n4229_o;
  wire n4231_o;
  wire n4233_o;
  wire n4235_o;
  wire [6:0] n4237_o;
  wire [6:0] n4238_o;
  wire [6:0] n4239_o;
  wire [6:0] n4240_o;
  wire [6:0] n4241_o;
  wire [6:0] n4242_o;
  wire [6:0] n4243_o;
  wire [6:0] n4244_o;
  wire [6:0] n4245_o;
  wire [6:0] n4246_o;
  wire [6:0] n4247_o;
  wire [6:0] n4248_o;
  wire [6:0] n4249_o;
  wire [6:0] n4250_o;
  wire [6:0] n4251_o;
  wire [6:0] n4252_o;
  wire [6:0] n4253_o;
  wire [6:0] n4254_o;
  wire [6:0] n4255_o;
  wire [6:0] n4256_o;
  wire [6:0] n4257_o;
  wire [6:0] n4258_o;
  wire [6:0] n4259_o;
  wire [6:0] n4260_o;
  wire [6:0] n4261_o;
  wire [6:0] n4262_o;
  wire [6:0] n4263_o;
  wire [6:0] n4264_o;
  wire [6:0] n4265_o;
  wire [6:0] n4266_o;
  wire [6:0] n4267_o;
  wire [6:0] n4268_o;
  wire [31:0] n4273_o;
  wire n4274_o;
  wire [31:0] n4275_o;
  wire [31:0] n4276_o;
  wire n4278_o;
  wire n4282_o;
  wire n4283_o;
  wire n4284_o;
  wire [2:0] n4286_o;
  wire n4292_o;
  wire n4294_o;
  wire n4296_o;
  wire n4297_o;
  wire n4298_o;
  wire n4299_o;
  wire n4300_o;
  wire n4302_o;
  wire n4303_o;
  wire n4304_o;
  wire n4306_o;
  wire n4307_o;
  wire n4308_o;
  wire [3:0] n4309_o;
  wire n4311_o;
  wire n4313_o;
  wire n4315_o;
  wire n4316_o;
  wire n4317_o;
  wire [10:0] n4327_o;
  wire n4333_o;
  wire n4335_o;
  wire n4337_o;
  wire n4338_o;
  wire n4339_o;
  wire n4340_o;
  wire n4341_o;
  wire n4342_o;
  wire n4343_o;
  wire n4344_o;
  wire n4345_o;
  wire n4346_o;
  wire n4347_o;
  wire n4348_o;
  wire n4349_o;
  wire n4350_o;
  wire n4351_o;
  wire n4352_o;
  wire n4353_o;
  wire n4354_o;
  wire n4355_o;
  wire n4356_o;
  wire n4357_o;
  wire [3:0] n4360_o;
  wire n4362_o;
  wire [18:0] n4364_o;
  wire n4370_o;
  wire n4372_o;
  wire n4374_o;
  wire n4375_o;
  wire n4376_o;
  wire n4377_o;
  wire n4378_o;
  wire n4379_o;
  wire n4380_o;
  wire n4381_o;
  wire n4382_o;
  wire n4383_o;
  wire n4384_o;
  wire n4385_o;
  wire n4386_o;
  wire n4387_o;
  wire n4388_o;
  wire n4389_o;
  wire n4390_o;
  wire n4391_o;
  wire n4392_o;
  wire n4393_o;
  wire n4394_o;
  wire n4395_o;
  wire n4396_o;
  wire n4397_o;
  wire n4398_o;
  wire n4399_o;
  wire n4400_o;
  wire n4401_o;
  wire n4402_o;
  wire n4403_o;
  wire n4404_o;
  wire n4405_o;
  wire n4406_o;
  wire n4407_o;
  wire n4408_o;
  wire n4409_o;
  wire n4410_o;
  wire n4411_o;
  wire n4412_o;
  wire n4413_o;
  wire n4414_o;
  wire n4415_o;
  wire n4416_o;
  wire n4417_o;
  wire n4418_o;
  wire n4419_o;
  wire n4420_o;
  wire n4421_o;
  wire n4422_o;
  wire [3:0] n4425_o;
  wire n4427_o;
  wire [3:0] n4428_o;
  wire n4430_o;
  wire n4431_o;
  wire n4432_o;
  wire n4433_o;
  wire n4434_o;
  wire [3:0] n4437_o;
  wire n4439_o;
  wire n4440_o;
  wire [3:0] n4441_o;
  wire n4443_o;
  wire n4444_o;
  wire n4445_o;
  wire n4446_o;
  wire n4447_o;
  wire n4448_o;
  wire n4451_o;
  wire [3:0] n4453_o;
  wire n4455_o;
  wire [1:0] n4456_o;
  wire n4458_o;
  wire n4459_o;
  wire n4460_o;
  wire n4461_o;
  wire n4462_o;
  wire n4465_o;
  wire [20:0] n4471_o;
  wire n4477_o;
  wire n4479_o;
  wire n4481_o;
  wire n4482_o;
  wire n4483_o;
  wire n4484_o;
  wire n4485_o;
  wire n4486_o;
  wire n4487_o;
  wire n4488_o;
  wire n4489_o;
  wire n4490_o;
  wire n4491_o;
  wire n4492_o;
  wire n4493_o;
  wire n4494_o;
  wire n4495_o;
  wire n4496_o;
  wire n4497_o;
  wire n4498_o;
  wire n4499_o;
  wire n4500_o;
  wire n4501_o;
  wire n4502_o;
  wire n4503_o;
  wire n4504_o;
  wire n4505_o;
  wire n4506_o;
  wire n4507_o;
  wire n4508_o;
  wire n4509_o;
  wire n4510_o;
  wire n4511_o;
  wire n4512_o;
  wire n4513_o;
  wire n4514_o;
  wire n4515_o;
  wire n4516_o;
  wire n4517_o;
  wire n4518_o;
  wire n4519_o;
  wire n4520_o;
  wire n4521_o;
  wire n4522_o;
  wire n4523_o;
  wire n4524_o;
  wire n4526_o;
  wire n4530_o;
  wire [11:0] n4531_o;
  wire n4538_o;
  wire n4539_o;
  wire [31:0] n4540_o;
  wire [4:0] n4541_o;
  wire [31:0] n4543_o;
  wire [1:0] n4544_o;
  wire [31:0] n4545_o;
  wire [31:0] n4546_o;
  wire [31:0] n4547_o;
  wire n4549_o;
  wire [31:0] n4550_o;
  wire [31:0] n4551_o;
  wire [31:0] n4552_o;
  wire [31:0] n4553_o;
  wire n4555_o;
  wire [31:0] n4556_o;
  wire [1:0] n4557_o;
  reg [31:0] n4558_o;
  wire n4559_o;
  wire [3:0] n4561_o;
  wire n4563_o;
  wire n4564_o;
  wire [11:0] n4566_o;
  wire [31:0] n4567_o;
  wire n4569_o;
  wire n4602_o;
  wire n4603_o;
  wire n4604_o;
  wire n4605_o;
  wire n4606_o;
  wire [11:0] n4607_o;
  wire n4609_o;
  wire n4610_o;
  wire n4611_o;
  wire [1:0] n4612_o;
  wire [1:0] n4613_o;
  wire [1:0] n4614_o;
  wire [11:0] n4615_o;
  wire n4617_o;
  wire n4618_o;
  wire n4619_o;
  wire n4620_o;
  wire [15:0] n4621_o;
  wire [18:0] n4622_o;
  wire [18:0] n4623_o;
  wire [18:0] n4624_o;
  wire [11:0] n4625_o;
  wire n4627_o;
  wire [29:0] n4628_o;
  wire [30:0] n4630_o;
  wire n4631_o;
  wire [31:0] n4632_o;
  wire [31:0] n4633_o;
  wire [31:0] n4634_o;
  wire [11:0] n4638_o;
  wire n4640_o;
  wire [31:0] n4641_o;
  wire [31:0] n4642_o;
  wire [31:0] n4643_o;
  wire [11:0] n4644_o;
  wire n4646_o;
  wire [30:0] n4647_o;
  wire [31:0] n4649_o;
  wire [29:0] n4651_o;
  wire n4652_o;
  wire [31:0] n4653_o;
  wire [31:0] n4654_o;
  wire [31:0] n4655_o;
  wire [11:0] n4656_o;
  wire n4658_o;
  wire n4659_o;
  wire [4:0] n4660_o;
  wire [5:0] n4661_o;
  wire [5:0] n4662_o;
  wire [5:0] n4663_o;
  wire n4682_o;
  wire n4683_o;
  wire [4:0] n4684_o;
  wire [5:0] n4685_o;
  wire [30:0] n4686_o;
  wire [31:0] n4688_o;
  wire n4689_o;
  wire n4690_o;
  wire n4691_o;
  wire n4692_o;
  wire [31:0] n4694_o;
  wire n4695_o;
  wire n4696_o;
  wire [31:0] n4697_o;
  wire [31:0] n4700_o;
  wire n4703_o;
  wire n4704_o;
  wire n4705_o;
  wire n4706_o;
  wire [1:0] n4708_o;
  wire [1:0] n4709_o;
  wire [1:0] n4710_o;
  wire [2:0] n4711_o;
  wire [37:0] n4712_o;
  wire [63:0] n4713_o;
  wire [1:0] n4714_o;
  wire [1:0] n4715_o;
  wire n4716_o;
  wire n4717_o;
  wire n4718_o;
  wire [37:0] n4721_o;
  wire [37:0] n4722_o;
  wire [63:0] n4723_o;
  wire [63:0] n4724_o;
  wire [2:0] n4725_o;
  wire [69:0] n4726_o;
  wire [1:0] n4727_o;
  wire [1:0] n4728_o;
  wire n4733_o;
  wire [37:0] n4736_o;
  wire [37:0] n4737_o;
  wire [31:0] n4738_o;
  wire [31:0] n4739_o;
  wire [31:0] n4740_o;
  wire [63:0] n4741_o;
  wire [63:0] n4742_o;
  wire n4744_o;
  wire [24:0] n4769_o;
  wire [190:0] n4770_o;
  wire [66:0] n4771_o;
  wire [24:0] n4782_o;
  wire [190:0] n4783_o;
  wire [66:0] n4784_o;
  wire n4792_o;
  wire n4793_o;
  wire n4794_o;
  wire n4796_o;
  localparam [31:0] n4799_o = 32'b00000000000000000000000000000000;
  wire [3:0] n4800_o;
  wire n4802_o;
  wire [11:0] n4803_o;
  wire n4805_o;
  wire n4807_o;
  wire n4808_o;
  wire n4810_o;
  wire n4811_o;
  wire n4813_o;
  wire n4815_o;
  wire n4816_o;
  wire n4818_o;
  wire n4819_o;
  wire n4821_o;
  wire n4822_o;
  wire n4823_o;
  wire n4824_o;
  wire n4825_o;
  wire n4826_o;
  wire [1:0] n4827_o;
  wire n4828_o;
  wire n4829_o;
  wire n4832_o;
  wire n4834_o;
  localparam [1:0] n4848_o = 2'b01;
  wire n4850_o;
  wire n4851_o;
  wire n4852_o;
  wire n4853_o;
  wire [15:0] n4854_o;
  wire n4856_o;
  wire [31:0] n4857_o;
  wire n4859_o;
  wire n4861_o;
  wire [31:0] n4862_o;
  wire n4864_o;
  wire [30:0] n4865_o;
  wire [31:0] n4867_o;
  wire n4869_o;
  wire n4870_o;
  wire [4:0] n4871_o;
  wire n4873_o;
  wire [31:0] n4874_o;
  wire n4876_o;
  wire n4877_o;
  wire n4878_o;
  wire n4879_o;
  wire [15:0] n4880_o;
  wire n4882_o;
  wire [31:0] n4883_o;
  wire n4885_o;
  wire n4887_o;
  wire n4889_o;
  wire n4890_o;
  wire n4892_o;
  wire n4893_o;
  wire n4895_o;
  wire n4896_o;
  wire n4898_o;
  wire n4899_o;
  wire n4901_o;
  wire n4902_o;
  wire n4904_o;
  wire n4905_o;
  wire n4907_o;
  wire n4908_o;
  wire n4910_o;
  wire n4911_o;
  wire n4913_o;
  wire n4914_o;
  wire n4916_o;
  wire n4917_o;
  wire n4919_o;
  wire n4920_o;
  wire n4922_o;
  wire n4923_o;
  wire n4925_o;
  wire n4926_o;
  wire n4928_o;
  wire n4929_o;
  wire n4931_o;
  wire n4932_o;
  wire n4934_o;
  wire n4935_o;
  wire n4937_o;
  wire n4938_o;
  wire n4940_o;
  wire n4941_o;
  wire n4943_o;
  wire n4944_o;
  wire n4946_o;
  wire n4948_o;
  wire n4950_o;
  wire n4952_o;
  wire n4954_o;
  wire n4956_o;
  wire n4958_o;
  wire n4960_o;
  wire n4962_o;
  wire n4964_o;
  wire n4966_o;
  wire n4968_o;
  wire n4970_o;
  wire n4972_o;
  wire n4974_o;
  wire n4976_o;
  wire n4977_o;
  wire n4979_o;
  wire n4981_o;
  wire n4982_o;
  wire n4984_o;
  wire n4986_o;
  wire n4988_o;
  wire n4990_o;
  wire n4992_o;
  wire n4994_o;
  wire n4996_o;
  wire n4998_o;
  wire n5000_o;
  wire n5002_o;
  wire n5004_o;
  wire n5006_o;
  wire n5008_o;
  wire n5010_o;
  wire n5012_o;
  wire n5013_o;
  wire n5015_o;
  wire n5017_o;
  wire n5018_o;
  wire n5020_o;
  wire n5022_o;
  wire n5024_o;
  wire n5026_o;
  wire n5028_o;
  wire n5030_o;
  wire n5032_o;
  wire n5034_o;
  wire n5036_o;
  wire n5038_o;
  wire n5040_o;
  wire n5042_o;
  wire n5044_o;
  localparam [31:0] n5045_o = 32'b00000000000000000000000000000000;
  wire n5047_o;
  localparam [4:0] n5048_o = 5'b10011;
  wire n5050_o;
  localparam [31:0] n5051_o = 32'b00000001000100000000100000000111;
  wire n5053_o;
  localparam [9:0] n5054_o = 10'b0000000000;
  wire n5056_o;
  wire n5058_o;
  wire n5060_o;
  wire n5062_o;
  wire n5064_o;
  wire n5066_o;
  wire n5068_o;
  wire n5132_o;
  wire [68:0] n5133_o;
  wire n5134_o;
  wire n5135_o;
  wire n5136_o;
  wire n5137_o;
  wire n5138_o;
  wire n5139_o;
  wire n5140_o;
  wire n5141_o;
  wire n5142_o;
  wire n5143_o;
  wire n5144_o;
  wire n5145_o;
  reg n5146_o;
  wire n5147_o;
  wire n5148_o;
  wire n5149_o;
  wire n5150_o;
  wire n5151_o;
  wire n5152_o;
  wire n5153_o;
  wire n5154_o;
  wire n5155_o;
  wire n5156_o;
  wire n5157_o;
  wire n5158_o;
  reg n5159_o;
  wire n5160_o;
  wire n5161_o;
  wire n5162_o;
  wire n5163_o;
  wire n5164_o;
  wire n5165_o;
  wire n5166_o;
  wire n5167_o;
  wire n5168_o;
  wire n5169_o;
  wire n5170_o;
  wire n5171_o;
  reg n5172_o;
  wire n5173_o;
  wire n5174_o;
  wire n5175_o;
  wire n5176_o;
  wire n5177_o;
  wire n5178_o;
  wire n5179_o;
  wire n5180_o;
  wire n5181_o;
  wire n5182_o;
  wire n5183_o;
  wire n5184_o;
  reg n5185_o;
  wire n5186_o;
  wire n5187_o;
  wire n5188_o;
  wire n5189_o;
  wire n5190_o;
  wire n5191_o;
  wire n5192_o;
  wire n5193_o;
  wire n5194_o;
  wire n5195_o;
  wire n5196_o;
  wire n5197_o;
  reg n5198_o;
  wire n5199_o;
  wire n5200_o;
  wire n5201_o;
  wire n5202_o;
  wire n5203_o;
  wire n5204_o;
  wire n5205_o;
  wire n5206_o;
  wire n5207_o;
  wire n5208_o;
  reg n5209_o;
  wire n5210_o;
  wire n5211_o;
  wire n5212_o;
  wire n5213_o;
  wire n5214_o;
  wire n5215_o;
  wire n5216_o;
  wire n5217_o;
  wire n5218_o;
  wire n5219_o;
  reg n5220_o;
  wire n5221_o;
  wire n5222_o;
  wire n5223_o;
  wire n5224_o;
  wire n5225_o;
  wire n5226_o;
  wire n5227_o;
  wire n5228_o;
  wire n5229_o;
  wire n5230_o;
  reg n5231_o;
  wire n5232_o;
  wire n5233_o;
  wire n5234_o;
  wire n5235_o;
  wire n5236_o;
  wire n5237_o;
  wire n5238_o;
  wire n5239_o;
  wire n5240_o;
  wire n5241_o;
  reg n5242_o;
  wire n5243_o;
  wire n5244_o;
  wire n5245_o;
  wire n5246_o;
  wire n5247_o;
  wire n5248_o;
  wire n5249_o;
  wire n5250_o;
  wire n5251_o;
  wire n5252_o;
  reg n5253_o;
  wire n5254_o;
  wire n5255_o;
  wire n5256_o;
  wire n5257_o;
  wire n5258_o;
  wire n5259_o;
  wire n5260_o;
  wire n5261_o;
  wire n5262_o;
  reg n5263_o;
  wire n5264_o;
  wire n5265_o;
  wire n5266_o;
  wire n5267_o;
  wire n5268_o;
  wire n5269_o;
  wire n5270_o;
  wire n5271_o;
  wire n5272_o;
  wire n5273_o;
  reg n5274_o;
  wire n5275_o;
  wire n5276_o;
  wire n5277_o;
  wire n5278_o;
  wire n5279_o;
  wire n5280_o;
  wire n5281_o;
  wire n5282_o;
  wire n5283_o;
  wire n5284_o;
  reg n5285_o;
  wire n5286_o;
  wire n5287_o;
  wire n5288_o;
  wire n5289_o;
  wire n5290_o;
  wire n5291_o;
  wire n5292_o;
  wire n5293_o;
  wire n5294_o;
  reg n5295_o;
  wire n5296_o;
  wire n5297_o;
  wire n5298_o;
  wire n5299_o;
  wire n5300_o;
  wire n5301_o;
  wire n5302_o;
  wire n5303_o;
  wire n5304_o;
  reg n5305_o;
  wire n5306_o;
  wire n5307_o;
  wire n5308_o;
  wire n5309_o;
  wire n5310_o;
  wire n5311_o;
  wire n5312_o;
  wire n5313_o;
  wire n5314_o;
  reg n5315_o;
  wire n5316_o;
  wire n5317_o;
  wire n5318_o;
  wire n5319_o;
  wire n5320_o;
  wire n5321_o;
  wire n5322_o;
  wire n5323_o;
  wire n5324_o;
  wire n5325_o;
  wire n5326_o;
  reg n5327_o;
  wire n5328_o;
  wire n5329_o;
  wire n5330_o;
  wire n5331_o;
  wire n5332_o;
  wire n5333_o;
  wire n5334_o;
  wire n5335_o;
  wire n5336_o;
  wire n5337_o;
  wire n5338_o;
  reg n5339_o;
  wire n5340_o;
  wire n5341_o;
  wire n5342_o;
  wire n5343_o;
  wire n5344_o;
  wire n5345_o;
  wire n5346_o;
  wire n5347_o;
  wire n5348_o;
  wire n5349_o;
  wire n5350_o;
  reg n5351_o;
  wire n5352_o;
  wire n5353_o;
  wire n5354_o;
  wire n5355_o;
  wire n5356_o;
  wire n5357_o;
  wire n5358_o;
  wire n5359_o;
  wire n5360_o;
  wire n5361_o;
  wire n5362_o;
  reg n5363_o;
  wire n5364_o;
  wire n5365_o;
  wire n5366_o;
  wire n5367_o;
  wire n5368_o;
  wire n5369_o;
  wire n5370_o;
  wire n5371_o;
  wire n5372_o;
  wire n5373_o;
  wire n5374_o;
  reg n5375_o;
  wire n5376_o;
  wire n5377_o;
  wire n5378_o;
  wire n5379_o;
  wire n5380_o;
  wire n5381_o;
  wire n5382_o;
  wire n5383_o;
  wire n5384_o;
  wire n5385_o;
  wire n5386_o;
  reg n5387_o;
  wire n5388_o;
  wire n5389_o;
  wire n5390_o;
  wire n5391_o;
  wire n5392_o;
  wire n5393_o;
  wire n5394_o;
  wire n5395_o;
  wire n5396_o;
  wire n5397_o;
  wire n5398_o;
  reg n5399_o;
  wire n5400_o;
  wire n5401_o;
  wire n5402_o;
  wire n5403_o;
  wire n5404_o;
  wire n5405_o;
  wire n5406_o;
  wire n5407_o;
  wire n5408_o;
  wire n5409_o;
  wire n5410_o;
  reg n5411_o;
  wire n5412_o;
  wire n5413_o;
  wire n5414_o;
  wire n5415_o;
  wire n5416_o;
  wire n5417_o;
  wire n5418_o;
  wire n5419_o;
  wire n5420_o;
  wire n5421_o;
  wire n5422_o;
  reg n5423_o;
  wire n5424_o;
  wire n5425_o;
  wire n5426_o;
  wire n5427_o;
  wire n5428_o;
  wire n5429_o;
  wire n5430_o;
  wire n5431_o;
  wire n5432_o;
  wire n5433_o;
  wire n5434_o;
  reg n5435_o;
  wire n5436_o;
  wire n5437_o;
  wire n5438_o;
  wire n5439_o;
  wire n5440_o;
  wire n5441_o;
  wire n5442_o;
  wire n5443_o;
  wire n5444_o;
  wire n5445_o;
  wire n5446_o;
  reg n5447_o;
  wire n5448_o;
  wire n5449_o;
  wire n5450_o;
  wire n5451_o;
  wire n5452_o;
  wire n5453_o;
  wire n5454_o;
  wire n5455_o;
  wire n5456_o;
  wire n5457_o;
  wire n5458_o;
  reg n5459_o;
  wire n5460_o;
  wire n5461_o;
  wire n5462_o;
  wire n5463_o;
  wire n5464_o;
  wire n5465_o;
  wire n5466_o;
  wire n5467_o;
  wire n5468_o;
  wire n5469_o;
  wire n5470_o;
  reg n5471_o;
  wire n5472_o;
  wire n5473_o;
  wire n5474_o;
  wire n5475_o;
  wire n5476_o;
  wire n5477_o;
  wire n5478_o;
  wire n5479_o;
  wire n5480_o;
  wire n5481_o;
  wire n5482_o;
  reg n5483_o;
  wire n5484_o;
  wire n5485_o;
  wire n5486_o;
  wire n5487_o;
  wire n5488_o;
  wire n5489_o;
  wire n5490_o;
  wire n5491_o;
  wire n5492_o;
  wire n5493_o;
  wire n5494_o;
  wire n5495_o;
  reg n5496_o;
  wire n5497_o;
  wire n5498_o;
  wire n5499_o;
  wire n5500_o;
  wire n5501_o;
  wire n5502_o;
  wire n5503_o;
  wire n5504_o;
  wire n5505_o;
  wire n5506_o;
  wire n5507_o;
  wire n5508_o;
  reg n5509_o;
  wire [31:0] n5510_o;
  wire [31:0] n5511_o;
  wire [31:0] n5516_o;
  wire n6301_o;
  wire n6304_o;
  wire n6306_o;
  wire [2:0] n6311_o;
  wire n6315_o;
  wire n6316_o;
  wire n6317_o;
  wire [1:0] n6318_o;
  wire n6322_o;
  wire n6330_o;
  wire [3:0] n6332_o;
  wire n6340_o;
  reg n6343_q;
  reg [34:0] n6344_q;
  wire [37:0] n6345_o;
  wire [75:0] n6346_o;
  wire [87:0] n6347_o;
  reg [132:0] n6348_q;
  wire [132:0] n6349_o;
  reg [9:0] n6350_q;
  reg n6351_q;
  reg n6352_q;
  reg n6353_q;
  reg [6:0] n6354_q;
  reg [41:0] n6355_q;
  reg [10:0] n6356_q;
  wire [106:0] n6357_o;
  reg [57:0] n6358_q;
  wire [57:0] n6359_o;
  reg [31:0] n6360_q;
  reg [31:0] n6361_q;
  reg [66:0] n6362_q;
  reg [190:0] n6363_q;
  reg [24:0] n6364_q;
  reg n6365_q;
  wire [11:0] n6366_o;
  wire [11:0] n6367_o;
  reg [11:0] n6368_q;
  wire [489:0] n6369_o;
  wire [4:0] n6382_o;
  wire [2:0] n6383_o;
  wire [146:0] n6384_o;
  wire [57:0] n6385_o;
  wire [79:0] n6386_o;
  reg [31:0] n6387_q;
  assign fpmi_signals_fpmi_fetchedpc = n2413_o;
  assign fpmi_signals_fetchstate = n2414_o;
  assign fpmi_signals_fpmi_executedinstruction = n2415_o;
  assign fpmi_signals_fpmi_executedpc = n2416_o;
  assign fpmi_signals_executestate = n2417_o;
  assign fpmi_signals_executestate_next = n2418_o;
  assign fpmi_signals_fpmi_exception = n2419_o;
  assign fpmi_signals_fpmi_exception_cause = n2420_o;
  assign fpmi_signals_fpmi_mtvec = n2421_o;
  assign fpmi_signals_fpmi_trap = n2422_o;
  assign ctrl_o_rf_wb_en = n2424_o;
  assign ctrl_o_rf_rs1 = n2425_o;
  assign ctrl_o_rf_rs2 = n2426_o;
  assign ctrl_o_rf_rd = n2427_o;
  assign ctrl_o_rf_zero_we = n2428_o;
  assign ctrl_o_alu_op = n2429_o;
  assign ctrl_o_alu_sub = n2430_o;
  assign ctrl_o_alu_opa_mux = n2431_o;
  assign ctrl_o_alu_opb_mux = n2432_o;
  assign ctrl_o_alu_unsigned = n2433_o;
  assign ctrl_o_alu_cp_alu = n2434_o;
  assign ctrl_o_alu_cp_cfu = n2435_o;
  assign ctrl_o_alu_cp_fpu = n2436_o;
  assign ctrl_o_lsu_req = n2437_o;
  assign ctrl_o_lsu_rw = n2438_o;
  assign ctrl_o_lsu_mo_we = n2439_o;
  assign ctrl_o_lsu_fence = n2440_o;
  assign ctrl_o_lsu_priv = n2441_o;
  assign ctrl_o_ir_funct3 = n2442_o;
  assign ctrl_o_ir_funct12 = n2443_o;
  assign ctrl_o_ir_opcode = n2444_o;
  assign ctrl_o_cpu_priv = n2445_o;
  assign ctrl_o_cpu_sleep = n2446_o;
  assign ctrl_o_cpu_trap = n2447_o;
  assign ctrl_o_cpu_debug = n2448_o;
  assign ibus_req_o_addr = n2450_o;
  assign ibus_req_o_data = n2451_o;
  assign ibus_req_o_ben = n2452_o;
  assign ibus_req_o_stb = n2453_o;
  assign ibus_req_o_rw = n2454_o;
  assign ibus_req_o_src = n2455_o;
  assign ibus_req_o_priv = n2456_o;
  assign ibus_req_o_amo = n2457_o;
  assign ibus_req_o_amoop = n2458_o;
  assign ibus_req_o_fence = n2459_o;
  assign ibus_req_o_sleep = n2460_o;
  assign ibus_req_o_debug = n2461_o;
  assign alu_imm_o = n6387_q;
  assign pc_curr_o = n2879_o;
  assign pc_next_o = n2882_o;
  assign pc_ret_o = n2885_o;
  assign csr_rdata_o = n5516_o;
  assign xcsr_we_o = n4559_o;
  assign xcsr_re_o = n4564_o;
  assign xcsr_addr_o = n4566_o;
  assign xcsr_wdata_o = n4567_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:100:5  */
  assign n2413_o = n6384_o[31:0];
  assign n2414_o = n6384_o[33:32];
  assign n2415_o = n6384_o[65:34];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:96:3  */
  assign n2416_o = n6384_o[97:66];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:165:5  */
  assign n2417_o = n6384_o[101:98];
  assign n2418_o = n6384_o[105:102];
  assign n2419_o = n6384_o[106];
  assign n2420_o = n6384_o[113:107];
  assign n2421_o = n6384_o[145:114];
  assign n2422_o = n6384_o[146];
  assign n2424_o = n6385_o[0];
  assign n2425_o = n6385_o[5:1];
  assign n2426_o = n6385_o[10:6];
  assign n2427_o = n6385_o[15:11];
  assign n2428_o = n6385_o[16];
  assign n2429_o = n6385_o[19:17];
  assign n2430_o = n6385_o[20];
  assign n2431_o = n6385_o[21];
  assign n2432_o = n6385_o[22];
  assign n2433_o = n6385_o[23];
  assign n2434_o = n6385_o[24];
  assign n2435_o = n6385_o[25];
  assign n2436_o = n6385_o[26];
  assign n2437_o = n6385_o[27];
  assign n2438_o = n6385_o[28];
  assign n2439_o = n6385_o[29];
  assign n2440_o = n6385_o[30];
  assign n2441_o = n6385_o[31];
  assign n2442_o = n6385_o[34:32];
  assign n2443_o = n6385_o[46:35];
  assign n2444_o = n6385_o[53:47];
  assign n2445_o = n6385_o[54];
  assign n2446_o = n6385_o[55];
  assign n2447_o = n6385_o[56];
  assign n2448_o = n6385_o[57];
  assign n2450_o = n6386_o[31:0];
  assign n2451_o = n6386_o[63:32];
  assign n2452_o = n6386_o[67:64];
  assign n2453_o = n6386_o[68];
  assign n2454_o = n6386_o[69];
  assign n2455_o = n6386_o[70];
  assign n2456_o = n6386_o[71];
  assign n2457_o = n6386_o[72];
  assign n2458_o = n6386_o[76:73];
  assign n2459_o = n6386_o[77];
  assign n2460_o = n6386_o[78];
  assign n2461_o = n6386_o[79];
  assign n2462_o = {ibus_rsp_i_err, ibus_rsp_i_ack, ibus_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:133:10  */
  assign fetch_engine = n6345_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:142:10  */
  assign ipb = n6346_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:155:10  */
  assign issue_engine = n6347_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:168:10  */
  assign exe_engine = n6348_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:168:22  */
  assign exe_engine_nxt = n6349_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:171:10  */
  assign branch_taken = n2859_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:174:10  */
  assign opcode = n2888_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:177:10  */
  assign monitor_cnt = n6350_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:178:10  */
  assign monitor_exc = n3398_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:181:10  */
  assign sleep_mode = n6351_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:206:10  */
  assign trap_ctrl = n6357_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:209:10  */
  assign ctrl = n6358_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:209:16  */
  assign ctrl_nxt = n6359_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:258:10  */
  assign csr = n6369_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:288:10  */
  assign debug_ctrl = n6382_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:291:10  */
  assign illegal_cmd = n3904_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:294:10  */
  assign csr_valid = n6383_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:297:28  */
  assign hw_trigger_fired = 1'b0; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:304:57  */
  assign n2473_o = exe_engine[35:4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:305:48  */
  assign n2474_o = exe_engine[68:37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:307:21  */
  assign n2475_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:308:7  */
  assign n2478_o = n2475_o == 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:309:7  */
  assign n2481_o = n2475_o == 4'b0001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:310:7  */
  assign n2484_o = n2475_o == 4'b0010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:311:7  */
  assign n2487_o = n2475_o == 4'b0011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:312:7  */
  assign n2490_o = n2475_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:313:7  */
  assign n2493_o = n2475_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:314:7  */
  assign n2496_o = n2475_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:315:7  */
  assign n2499_o = n2475_o == 4'b0111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:316:7  */
  assign n2502_o = n2475_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:317:7  */
  assign n2505_o = n2475_o == 4'b1001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:318:7  */
  assign n2508_o = n2475_o == 4'b1010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:319:7  */
  assign n2511_o = n2475_o == 4'b1011;
  assign n2512_o = {n2511_o, n2508_o, n2505_o, n2502_o, n2499_o, n2496_o, n2493_o, n2490_o, n2487_o, n2484_o, n2481_o, n2478_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:307:5  */
  always @*
    case (n2512_o)
      12'b100000000000: n2514_o = 4'b1011;
      12'b010000000000: n2514_o = 4'b1010;
      12'b001000000000: n2514_o = 4'b1001;
      12'b000100000000: n2514_o = 4'b1000;
      12'b000010000000: n2514_o = 4'b0111;
      12'b000001000000: n2514_o = 4'b0110;
      12'b000000100000: n2514_o = 4'b0101;
      12'b000000010000: n2514_o = 4'b0100;
      12'b000000001000: n2514_o = 4'b0011;
      12'b000000000100: n2514_o = 4'b0010;
      12'b000000000010: n2514_o = 4'b0001;
      12'b000000000001: n2514_o = 4'b0000;
      default: n2514_o = 4'bX;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:322:25  */
  assign n2515_o = exe_engine_nxt[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:323:7  */
  assign n2518_o = n2515_o == 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:324:7  */
  assign n2521_o = n2515_o == 4'b0001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:325:7  */
  assign n2524_o = n2515_o == 4'b0010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:326:7  */
  assign n2527_o = n2515_o == 4'b0011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:327:7  */
  assign n2530_o = n2515_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:328:7  */
  assign n2533_o = n2515_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:329:7  */
  assign n2536_o = n2515_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:330:7  */
  assign n2539_o = n2515_o == 4'b0111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:331:7  */
  assign n2542_o = n2515_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:332:7  */
  assign n2545_o = n2515_o == 4'b1001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:333:7  */
  assign n2548_o = n2515_o == 4'b1010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:334:7  */
  assign n2551_o = n2515_o == 4'b1011;
  assign n2552_o = {n2551_o, n2548_o, n2545_o, n2542_o, n2539_o, n2536_o, n2533_o, n2530_o, n2527_o, n2524_o, n2521_o, n2518_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:322:5  */
  always @*
    case (n2552_o)
      12'b100000000000: n2554_o = 4'b1011;
      12'b010000000000: n2554_o = 4'b1010;
      12'b001000000000: n2554_o = 4'b1001;
      12'b000100000000: n2554_o = 4'b1000;
      12'b000010000000: n2554_o = 4'b0111;
      12'b000001000000: n2554_o = 4'b0110;
      12'b000000100000: n2554_o = 4'b0101;
      12'b000000010000: n2554_o = 4'b0100;
      12'b000000001000: n2554_o = 4'b0011;
      12'b000000000100: n2554_o = 4'b0010;
      12'b000000000010: n2554_o = 4'b0001;
      12'b000000000001: n2554_o = 4'b0000;
      default: n2554_o = 4'bX;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:338:49  */
  assign n2555_o = fetch_engine[34:3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:340:23  */
  assign n2556_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:341:7  */
  assign n2559_o = n2556_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:342:7  */
  assign n2562_o = n2556_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:343:7  */
  assign n2565_o = n2556_o == 2'b10;
  assign n2566_o = {n2565_o, n2562_o, n2559_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:340:5  */
  always @*
    case (n2566_o)
      3'b100: n2568_o = 2'b10;
      3'b010: n2568_o = 2'b01;
      3'b001: n2568_o = 2'b00;
      default: n2568_o = 2'bX;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:346:41  */
  assign n2569_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:347:46  */
  assign n2570_o = trap_ctrl[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:348:52  */
  assign n2571_o = trap_ctrl[63:57];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:349:36  */
  assign n2572_o = csr[205:174];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:363:16  */
  assign n2575_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:369:25  */
  assign n2581_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:373:48  */
  assign n2582_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:373:72  */
  assign n2583_o = fetch_engine[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:373:56  */
  assign n2584_o = n2582_o | n2583_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:374:19  */
  assign n2585_o = ipb[73:72];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:374:24  */
  assign n2587_o = n2585_o == 2'b11;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:376:31  */
  assign n2589_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:376:63  */
  assign n2590_o = fetch_engine[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:376:46  */
  assign n2591_o = n2589_o | n2590_o;
  assign n2593_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:376:11  */
  assign n2594_o = n2591_o ? 2'b00 : n2593_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:374:11  */
  assign n2595_o = n2587_o ? 2'b10 : n2594_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:371:9  */
  assign n2597_o = n2581_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:382:48  */
  assign n2598_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:382:72  */
  assign n2599_o = fetch_engine[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:382:56  */
  assign n2600_o = n2598_o | n2599_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:383:28  */
  assign n2601_o = fetch_engine[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:384:75  */
  assign n2602_o = fetch_engine[34:3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:384:79  */
  assign n2604_o = n2602_o + 32'b00000000000000000000000000000100;
  assign n2606_o = n2604_o[31:2];
  assign n2607_o = n2604_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:386:30  */
  assign n2608_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:386:62  */
  assign n2609_o = fetch_engine[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:386:45  */
  assign n2610_o = n2608_o | n2609_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:386:13  */
  assign n2613_o = n2610_o ? 2'b00 : 2'b01;
  assign n2614_o = {n2606_o, 1'b0, n2607_o};
  assign n2615_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:383:11  */
  assign n2616_o = n2601_o ? n2613_o : n2615_o;
  assign n2617_o = fetch_engine[34:3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:383:11  */
  assign n2618_o = n2601_o ? n2614_o : n2617_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:380:9  */
  assign n2620_o = n2581_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:396:49  */
  assign n2622_o = exe_engine[100:70];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:396:67  */
  assign n2624_o = {n2622_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:397:39  */
  assign n2625_o = csr[135];
  assign n2627_o = {n2620_o, n2597_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:369:7  */
  always @*
    case (n2627_o)
      2'b10: n2628_o = n2616_o;
      2'b01: n2628_o = n2595_o;
      default: n2628_o = 2'b01;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:369:7  */
  always @*
    case (n2627_o)
      2'b10: n2629_o = n2600_o;
      2'b01: n2629_o = n2584_o;
      default: n2629_o = 1'b0;
    endcase
  assign n2630_o = fetch_engine[34:3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:369:7  */
  always @*
    case (n2627_o)
      2'b10: n2631_o = n2618_o;
      2'b01: n2631_o = n2630_o;
      default: n2631_o = n2624_o;
    endcase
  assign n2632_o = fetch_engine[37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:369:7  */
  always @*
    case (n2627_o)
      2'b10: n2633_o = n2632_o;
      2'b01: n2633_o = n2632_o;
      default: n2633_o = n2625_o;
    endcase
  assign n2634_o = {n2631_o, n2629_o, n2628_o};
  assign n2639_o = {32'b00000000000000000000000000000000, 1'b1, 2'b00};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:405:37  */
  assign n2643_o = fetch_engine[34:5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:405:55  */
  assign n2645_o = {n2643_o, 2'b00};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:44  */
  assign n2647_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:50  */
  assign n2649_o = n2647_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:73  */
  assign n2650_o = ipb[73:72];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:78  */
  assign n2652_o = n2650_o == 2'b11;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:64  */
  assign n2653_o = n2652_o & n2649_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:408:25  */
  assign n2654_o = n2653_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:411:35  */
  assign n2656_o = n2462_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:411:53  */
  assign n2657_o = n2462_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:411:39  */
  assign n2658_o = n2656_o | n2657_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:414:30  */
  assign n2659_o = n2462_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:414:51  */
  assign n2660_o = n2462_o[15:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:414:34  */
  assign n2661_o = {n2659_o, n2660_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:415:30  */
  assign n2662_o = n2462_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:415:51  */
  assign n2663_o = n2462_o[31:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:415:34  */
  assign n2664_o = {n2662_o, n2663_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:39  */
  assign n2666_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:45  */
  assign n2668_o = n2666_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:77  */
  assign n2669_o = fetch_engine[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:59  */
  assign n2670_o = n2669_o & n2668_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:89  */
  assign n2674_o = 1'b1 & n2670_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:418:20  */
  assign n2675_o = n2674_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:420:39  */
  assign n2678_o = fetch_engine[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:420:45  */
  assign n2680_o = n2678_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:420:77  */
  assign n2681_o = fetch_engine[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:420:59  */
  assign n2682_o = n2681_o & n2680_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:420:20  */
  assign n2683_o = n2682_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:423:36  */
  assign n2685_o = fetch_engine[37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:430:28  */
  assign n2692_o = ctrl[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:432:34  */
  assign n2693_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:439:5  */
  neorv32_fifo_2_17_29e2dcfbb16f63bb0254df7585a15bb6fb5e927d prefetch_buffer_n1_prefetch_buffer_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .clear_i(n2694_o),
    .wdata_i(n2695_o),
    .we_i(n2696_o),
    .re_i(n2698_o),
    .half_o(),
    .free_o(prefetch_buffer_n1_prefetch_buffer_inst_free_o),
    .rdata_o(prefetch_buffer_n1_prefetch_buffer_inst_rdata_o),
    .avail_o(prefetch_buffer_n1_prefetch_buffer_inst_avail_o));
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:451:31  */
  assign n2694_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:454:27  */
  assign n2695_o = ipb[33:17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:455:24  */
  assign n2696_o = ipb[68];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:458:24  */
  assign n2698_o = ipb[70];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:439:5  */
  neorv32_fifo_2_17_29e2dcfbb16f63bb0254df7585a15bb6fb5e927d prefetch_buffer_n2_prefetch_buffer_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .clear_i(n2701_o),
    .wdata_i(n2702_o),
    .we_i(n2703_o),
    .re_i(n2705_o),
    .half_o(),
    .free_o(prefetch_buffer_n2_prefetch_buffer_inst_free_o),
    .rdata_o(prefetch_buffer_n2_prefetch_buffer_inst_rdata_o),
    .avail_o(prefetch_buffer_n2_prefetch_buffer_inst_avail_o));
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:451:31  */
  assign n2701_o = fetch_engine[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:454:27  */
  assign n2702_o = ipb[16:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:455:24  */
  assign n2703_o = ipb[69];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:458:24  */
  assign n2705_o = ipb[71];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:539:51  */
  assign n2713_o = ipb[74];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:539:51  */
  assign n2714_o = ipb[74];
  assign n2715_o = {n2713_o, n2714_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:49  */
  assign n2716_o = ipb[67];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:35  */
  assign n2718_o = {1'b0, n2716_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:69  */
  assign n2719_o = ipb[49:34];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:97  */
  assign n2720_o = ipb[66:51];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:83  */
  assign n2721_o = {n2719_o, n2720_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:540:54  */
  assign n2722_o = {n2718_o, n2721_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:544:34  */
  assign n2723_o = issue_engine[85];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:544:55  */
  assign n2724_o = issue_engine[87];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:544:38  */
  assign n2725_o = n2723_o & n2724_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:545:34  */
  assign n2726_o = issue_engine[86];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:545:55  */
  assign n2727_o = issue_engine[87];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:545:38  */
  assign n2728_o = n2726_o & n2727_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:556:16  */
  assign n2730_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:559:22  */
  assign n2732_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:559:28  */
  assign n2734_o = n2732_o == 4'b0000;
  assign n2737_o = n2736_o[31:4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:569:51  */
  assign n2739_o = exe_engine[35];
  assign n2745_o = {n2739_o, n2739_o, n2739_o, n2739_o};
  assign n2746_o = {n2739_o, n2739_o, n2739_o, n2739_o};
  assign n2747_o = {n2739_o, n2739_o, n2739_o, n2739_o};
  assign n2748_o = {n2739_o, n2739_o, n2739_o, n2739_o};
  assign n2749_o = {n2739_o, n2739_o, n2739_o, n2739_o};
  assign n2750_o = {n2745_o, n2746_o, n2747_o, n2748_o};
  assign n2751_o = {n2749_o, n2739_o};
  assign n2752_o = {n2750_o, n2751_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:569:76  */
  assign n2754_o = exe_engine[34:29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:569:61  */
  assign n2755_o = {n2752_o, n2754_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:569:106  */
  assign n2756_o = exe_engine[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:569:91  */
  assign n2757_o = {n2755_o, n2756_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:568:11  */
  assign n2759_o = opcode == 7'b0100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:51  */
  assign n2761_o = exe_engine[35];
  assign n2767_o = {n2761_o, n2761_o, n2761_o, n2761_o};
  assign n2768_o = {n2761_o, n2761_o, n2761_o, n2761_o};
  assign n2769_o = {n2761_o, n2761_o, n2761_o, n2761_o};
  assign n2770_o = {n2761_o, n2761_o, n2761_o, n2761_o};
  assign n2771_o = {n2761_o, n2761_o, n2761_o, n2761_o};
  assign n2772_o = {n2767_o, n2768_o, n2769_o, n2770_o};
  assign n2773_o = {n2772_o, n2771_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:76  */
  assign n2775_o = exe_engine[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:61  */
  assign n2776_o = {n2773_o, n2775_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:95  */
  assign n2777_o = exe_engine[34:29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:80  */
  assign n2778_o = {n2776_o, n2777_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:125  */
  assign n2779_o = exe_engine[15:12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:110  */
  assign n2780_o = {n2778_o, n2779_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:571:139  */
  assign n2782_o = {n2780_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:570:11  */
  assign n2784_o = opcode == 7'b1100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:573:39  */
  assign n2785_o = exe_engine[35:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:573:54  */
  assign n2787_o = {n2785_o, 12'b000000000000};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:572:11  */
  assign n2789_o = opcode == 7'b0110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:572:29  */
  assign n2791_o = opcode == 7'b0010111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:572:29  */
  assign n2792_o = n2789_o | n2791_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:51  */
  assign n2794_o = exe_engine[35];
  assign n2800_o = {n2794_o, n2794_o, n2794_o, n2794_o};
  assign n2801_o = {n2794_o, n2794_o, n2794_o, n2794_o};
  assign n2802_o = {n2794_o, n2794_o, n2794_o, n2794_o};
  assign n2803_o = {n2800_o, n2801_o, n2802_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:76  */
  assign n2805_o = exe_engine[23:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:61  */
  assign n2806_o = {n2803_o, n2805_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:106  */
  assign n2807_o = exe_engine[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:91  */
  assign n2808_o = {n2806_o, n2807_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:126  */
  assign n2809_o = exe_engine[34:25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:111  */
  assign n2810_o = {n2808_o, n2809_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:575:141  */
  assign n2812_o = {n2810_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:574:11  */
  assign n2814_o = opcode == 7'b1101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:576:11  */
  assign n2816_o = opcode == 7'b0101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:579:51  */
  assign n2818_o = exe_engine[35];
  assign n2824_o = {n2818_o, n2818_o, n2818_o, n2818_o};
  assign n2825_o = {n2818_o, n2818_o, n2818_o, n2818_o};
  assign n2826_o = {n2818_o, n2818_o, n2818_o, n2818_o};
  assign n2827_o = {n2818_o, n2818_o, n2818_o, n2818_o};
  assign n2828_o = {n2818_o, n2818_o, n2818_o, n2818_o};
  assign n2829_o = {n2824_o, n2825_o, n2826_o, n2827_o};
  assign n2830_o = {n2828_o, n2818_o};
  assign n2831_o = {n2829_o, n2830_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:579:76  */
  assign n2833_o = exe_engine[34:25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:579:61  */
  assign n2834_o = {n2831_o, n2833_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:579:106  */
  assign n2835_o = exe_engine[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:579:91  */
  assign n2836_o = {n2834_o, n2835_o};
  assign n2837_o = {n2816_o, n2814_o, n2792_o, n2784_o, n2759_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:567:9  */
  always @*
    case (n2837_o)
      5'b10000: n2839_o = 32'b00000000000000000000000000000000;
      5'b01000: n2839_o = n2812_o;
      5'b00100: n2839_o = n2787_o;
      5'b00010: n2839_o = n2782_o;
      5'b00001: n2839_o = n2757_o;
      default: n2839_o = n2836_o;
    endcase
  assign n2840_o = {n2737_o, 4'b0100};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:559:7  */
  assign n2841_o = n2734_o ? n2840_o : n2839_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:590:22  */
  assign n2847_o = exe_engine[6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:590:45  */
  assign n2848_o = ~n2847_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:591:24  */
  assign n2849_o = exe_engine[18];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:591:45  */
  assign n2850_o = ~n2849_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:592:34  */
  assign n2851_o = alu_cmp_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:592:65  */
  assign n2852_o = exe_engine[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:592:48  */
  assign n2853_o = n2851_o ^ n2852_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:594:34  */
  assign n2854_o = alu_cmp_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:594:64  */
  assign n2855_o = exe_engine[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:594:47  */
  assign n2856_o = n2854_o ^ n2855_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:591:7  */
  assign n2857_o = n2850_o ? n2853_o : n2856_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:590:5  */
  assign n2859_o = n2848_o ? n2857_o : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:606:16  */
  assign n2862_o = ~rstn_i;
  assign n2872_o = {32'b00000000000000000000000000000000, 32'b11111111111000000000000000000000, 32'b11111111111000000000000000000000, 1'b0, 32'b00000000000000000000000000000000, 4'b0011};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:621:29  */
  assign n2877_o = exe_engine[68:38];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:621:47  */
  assign n2879_o = {n2877_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:622:30  */
  assign n2880_o = exe_engine[100:70];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:622:48  */
  assign n2882_o = {n2880_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:623:29  */
  assign n2883_o = exe_engine[132:102];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:623:47  */
  assign n2885_o = {n2883_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:626:26  */
  assign n2886_o = exe_engine[10:6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:626:75  */
  assign n2888_o = {n2886_o, 2'b11};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:637:30  */
  assign n2892_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:638:30  */
  assign n2893_o = exe_engine[35:29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:641:40  */
  assign n2894_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:642:40  */
  assign n2895_o = exe_engine[35:4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:643:40  */
  assign n2896_o = exe_engine[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:644:40  */
  assign n2897_o = exe_engine[68:37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:645:40  */
  assign n2898_o = exe_engine[100:69];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:660:15  */
  assign n2910_o = opcode[4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:661:40  */
  assign n2911_o = n2892_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:663:40  */
  assign n2912_o = n2892_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:660:5  */
  assign n2913_o = n2910_o ? n2911_o : n2912_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:668:7  */
  assign n2919_o = opcode == 7'b0010111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:668:27  */
  assign n2921_o = opcode == 7'b1101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:668:27  */
  assign n2922_o = n2919_o | n2921_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:668:42  */
  assign n2924_o = opcode == 7'b1100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:668:42  */
  assign n2925_o = n2922_o | n2924_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:667:5  */
  always @*
    case (n2925_o)
      1'b1: n2927_o = 1'b1;
      default: n2927_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:7  */
  assign n2932_o = opcode == 7'b0010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:26  */
  assign n2934_o = opcode == 7'b0110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:26  */
  assign n2935_o = n2932_o | n2934_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:41  */
  assign n2937_o = opcode == 7'b0010111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:41  */
  assign n2938_o = n2935_o | n2937_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:58  */
  assign n2940_o = opcode == 7'b0000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:58  */
  assign n2941_o = n2938_o | n2940_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:74  */
  assign n2943_o = opcode == 7'b0100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:74  */
  assign n2944_o = n2941_o | n2943_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:91  */
  assign n2946_o = opcode == 7'b0101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:91  */
  assign n2947_o = n2944_o | n2946_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:106  */
  assign n2949_o = opcode == 7'b1100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:106  */
  assign n2950_o = n2947_o | n2949_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:124  */
  assign n2952_o = opcode == 7'b1101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:124  */
  assign n2953_o = n2950_o | n2952_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:139  */
  assign n2955_o = opcode == 7'b1100111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:676:139  */
  assign n2956_o = n2953_o | n2955_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:675:5  */
  always @*
    case (n2956_o)
      1'b1: n2958_o = 1'b1;
      default: n2958_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:686:39  */
  assign n2959_o = exe_engine[9];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:21  */
  assign n2962_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:23  */
  assign n2965_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:56  */
  assign n2966_o = trap_ctrl[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:42  */
  assign n2967_o = n2965_o | n2966_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:34  */
  assign n2969_o = issue_engine[85];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:67  */
  assign n2970_o = issue_engine[86];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:45  */
  assign n2971_o = n2969_o | n2970_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:705:52  */
  assign n2973_o = issue_engine[83];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:706:52  */
  assign n2974_o = issue_engine[84];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:707:52  */
  assign n2975_o = issue_engine[82:51];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:708:49  */
  assign n2976_o = exe_engine[100:70];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:708:67  */
  assign n2978_o = {n2976_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:9  */
  assign n2980_o = n2971_o ? 1'b1 : 1'b0;
  assign n2981_o = {n2978_o, n2974_o, n2975_o, 4'b0101};
  assign n2982_o = {n2897_o, n2896_o, n2895_o, n2894_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:9  */
  assign n2983_o = n2971_o ? n2981_o : n2982_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:703:9  */
  assign n2984_o = n2971_o ? n2973_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:9  */
  assign n2985_o = n2967_o ? 1'b0 : n2980_o;
  assign n2986_o = n2983_o[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:9  */
  assign n2987_o = n2967_o ? 4'b0001 : n2986_o;
  assign n2988_o = n2983_o[68:4];
  assign n2989_o = {n2897_o, n2896_o, n2895_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:9  */
  assign n2990_o = n2967_o ? n2989_o : n2988_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:697:9  */
  assign n2991_o = n2967_o ? 1'b0 : n2984_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:692:7  */
  assign n2993_o = n2962_o == 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:719:24  */
  assign n2996_o = csr[174];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:719:55  */
  assign n2997_o = trap_ctrl[63];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:719:35  */
  assign n2998_o = n2997_o & n2996_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:720:44  */
  assign n2999_o = csr[205:181];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:720:79  */
  assign n3000_o = trap_ctrl[61:57];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:720:62  */
  assign n3001_o = {n2999_o, n3000_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:720:92  */
  assign n3003_o = {n3001_o, 2'b00};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:722:44  */
  assign n3004_o = csr[205:176];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:722:62  */
  assign n3006_o = {n3004_o, 2'b00};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:719:11  */
  assign n3007_o = n2998_o ? n3003_o : n3006_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:726:23  */
  assign n3008_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:726:9  */
  assign n3011_o = n3008_o ? 4'b0011 : n2894_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:726:9  */
  assign n3012_o = n3008_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:712:7  */
  assign n3014_o = n2962_o == 4'b0001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:736:41  */
  assign n3016_o = csr[167:137];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:736:59  */
  assign n3018_o = {n3016_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:731:7  */
  assign n3022_o = n2962_o == 4'b0010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:741:7  */
  assign n3028_o = n2962_o == 4'b0011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:749:40  */
  assign n3029_o = alu_add_i[31:1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:749:58  */
  assign n3031_o = {n3029_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:760:15  */
  assign n3034_o = n2892_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:761:15  */
  assign n3037_o = n2892_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:762:15  */
  assign n3039_o = n2892_o == 3'b011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:763:15  */
  assign n3042_o = n2892_o == 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:764:15  */
  assign n3045_o = n2892_o == 3'b110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:765:15  */
  assign n3048_o = n2892_o == 3'b111;
  assign n3050_o = {n3048_o, n3045_o, n3042_o, n3039_o, n3037_o, n3034_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:759:13  */
  always @*
    case (n3050_o)
      6'b100000: n3051_o = 3'b111;
      6'b010000: n3051_o = 3'b110;
      6'b001000: n3051_o = 3'b101;
      6'b000100: n3051_o = 3'b011;
      6'b000010: n3051_o = 3'b011;
      6'b000001: n3051_o = 3'b001;
      default: n3051_o = 3'b000;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:770:25  */
  assign n3052_o = n2892_o[2:1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:770:38  */
  assign n3054_o = n3052_o == 2'b01;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:771:27  */
  assign n3056_o = n2892_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:771:55  */
  assign n3057_o = opcode[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:771:44  */
  assign n3058_o = n3057_o & n3056_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:771:84  */
  assign n3059_o = exe_engine[34];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:771:66  */
  assign n3060_o = n3059_o & n3058_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:770:66  */
  assign n3061_o = n3054_o | n3060_o;
  assign n3063_o = n2914_o[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:770:13  */
  assign n3064_o = n3061_o ? 1'b1 : n3063_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:24  */
  assign n3065_o = opcode[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:28  */
  assign n3066_o = ~n3065_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:49  */
  assign n3068_o = n2892_o != 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:35  */
  assign n3069_o = n3068_o & n3066_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:80  */
  assign n3071_o = n2892_o != 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:66  */
  assign n3072_o = n3071_o & n3069_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:24  */
  assign n3073_o = opcode[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:51  */
  assign n3075_o = n2892_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:82  */
  assign n3077_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:68  */
  assign n3078_o = n3077_o & n3075_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:110  */
  assign n3080_o = n2892_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:141  */
  assign n3082_o = n2893_o == 7'b0100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:127  */
  assign n3083_o = n3082_o & n3080_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:96  */
  assign n3084_o = n3078_o | n3083_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:51  */
  assign n3086_o = n2892_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:82  */
  assign n3088_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:68  */
  assign n3089_o = n3088_o & n3086_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:155  */
  assign n3090_o = n3084_o | n3089_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:110  */
  assign n3092_o = n2892_o == 3'b011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:141  */
  assign n3094_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:127  */
  assign n3095_o = n3094_o & n3092_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:96  */
  assign n3096_o = n3090_o | n3095_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:51  */
  assign n3098_o = n2892_o == 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:82  */
  assign n3100_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:68  */
  assign n3101_o = n3100_o & n3098_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:778:155  */
  assign n3102_o = n3096_o | n3101_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:110  */
  assign n3104_o = n2892_o == 3'b110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:141  */
  assign n3106_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:127  */
  assign n3107_o = n3106_o & n3104_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:96  */
  assign n3108_o = n3102_o | n3107_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:780:51  */
  assign n3110_o = n2892_o == 3'b111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:780:82  */
  assign n3112_o = n2893_o == 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:780:68  */
  assign n3113_o = n3112_o & n3110_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:779:155  */
  assign n3114_o = n3108_o | n3113_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:777:35  */
  assign n3115_o = n3114_o & n3073_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:97  */
  assign n3116_o = n3072_o | n3115_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:13  */
  assign n3121_o = n3116_o ? 4'b0000 : 4'b0110;
  assign n3122_o = n2914_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:13  */
  assign n3123_o = n3116_o ? 1'b1 : n3122_o;
  assign n3124_o = n2914_o[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:776:13  */
  assign n3125_o = n3116_o ? n3124_o : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:756:11  */
  assign n3127_o = opcode == 7'b0110011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:756:29  */
  assign n3129_o = opcode == 7'b0010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:756:29  */
  assign n3130_o = n3127_o | n3129_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:789:11  */
  assign n3135_o = opcode == 7'b0110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:795:11  */
  assign n3139_o = opcode == 7'b0010111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:801:11  */
  assign n3142_o = opcode == 7'b0000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:801:30  */
  assign n3144_o = opcode == 7'b0100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:801:30  */
  assign n3145_o = n3142_o | n3144_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:801:47  */
  assign n3147_o = opcode == 7'b0101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:801:47  */
  assign n3148_o = n3145_o | n3147_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:805:11  */
  assign n3151_o = opcode == 7'b1100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:805:32  */
  assign n3153_o = opcode == 7'b1101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:805:32  */
  assign n3154_o = n3151_o | n3153_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:805:47  */
  assign n3156_o = opcode == 7'b1100111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:805:47  */
  assign n3157_o = n3154_o | n3156_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:809:11  */
  assign n3161_o = opcode == 7'b0001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:814:11  */
  assign n3165_o = opcode == 7'b1010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:819:11  */
  assign n3169_o = opcode == 7'b0001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:819:31  */
  assign n3171_o = opcode == 7'b0101011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:819:31  */
  assign n3172_o = n3169_o | n3171_o;
  assign n3174_o = {n3172_o, n3165_o, n3161_o, n3157_o, n3148_o, n3139_o, n3135_o, n3130_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3175_o = 4'b0110;
      8'b01000000: n3175_o = 4'b0110;
      8'b00100000: n3175_o = 4'b0011;
      8'b00010000: n3175_o = 4'b0111;
      8'b00001000: n3175_o = 4'b1010;
      8'b00000100: n3175_o = 4'b0000;
      8'b00000010: n3175_o = 4'b0000;
      8'b00000001: n3175_o = n3121_o;
      default: n3175_o = 4'b1001;
    endcase
  assign n3176_o = n2914_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3177_o = n3176_o;
      8'b01000000: n3177_o = n3176_o;
      8'b00100000: n3177_o = n3176_o;
      8'b00010000: n3177_o = n3176_o;
      8'b00001000: n3177_o = n3176_o;
      8'b00000100: n3177_o = 1'b1;
      8'b00000010: n3177_o = 1'b1;
      8'b00000001: n3177_o = n3123_o;
      default: n3177_o = n3176_o;
    endcase
  assign n3178_o = n2914_o[19:17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3179_o = n3178_o;
      8'b01000000: n3179_o = n3178_o;
      8'b00100000: n3179_o = n3178_o;
      8'b00010000: n3179_o = n3178_o;
      8'b00001000: n3179_o = n3178_o;
      8'b00000100: n3179_o = 3'b001;
      8'b00000010: n3179_o = 3'b100;
      8'b00000001: n3179_o = n3051_o;
      default: n3179_o = n3178_o;
    endcase
  assign n3180_o = n2914_o[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3181_o = n3180_o;
      8'b01000000: n3181_o = n3180_o;
      8'b00100000: n3181_o = n3180_o;
      8'b00010000: n3181_o = n3180_o;
      8'b00001000: n3181_o = n3180_o;
      8'b00000100: n3181_o = n3180_o;
      8'b00000010: n3181_o = n3180_o;
      8'b00000001: n3181_o = n3064_o;
      default: n3181_o = n3180_o;
    endcase
  assign n3182_o = n2914_o[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3183_o = n3182_o;
      8'b01000000: n3183_o = n3182_o;
      8'b00100000: n3183_o = n3182_o;
      8'b00010000: n3183_o = n3182_o;
      8'b00001000: n3183_o = n3182_o;
      8'b00000100: n3183_o = n3182_o;
      8'b00000010: n3183_o = n3182_o;
      8'b00000001: n3183_o = n3125_o;
      default: n3183_o = n3182_o;
    endcase
  assign n3184_o = n2914_o[25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3185_o = 1'b1;
      8'b01000000: n3185_o = n3184_o;
      8'b00100000: n3185_o = n3184_o;
      8'b00010000: n3185_o = n3184_o;
      8'b00001000: n3185_o = n3184_o;
      8'b00000100: n3185_o = n3184_o;
      8'b00000010: n3185_o = n3184_o;
      8'b00000001: n3185_o = n3184_o;
      default: n3185_o = n3184_o;
    endcase
  assign n3186_o = n2914_o[26];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3187_o = n3186_o;
      8'b01000000: n3187_o = 1'b1;
      8'b00100000: n3187_o = n3186_o;
      8'b00010000: n3187_o = n3186_o;
      8'b00001000: n3187_o = n3186_o;
      8'b00000100: n3187_o = n3186_o;
      8'b00000010: n3187_o = n3186_o;
      8'b00000001: n3187_o = n3186_o;
      default: n3187_o = n3186_o;
    endcase
  assign n3188_o = n2914_o[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:753:9  */
  always @*
    case (n3174_o)
      8'b10000000: n3189_o = n3188_o;
      8'b01000000: n3189_o = n3188_o;
      8'b00100000: n3189_o = 1'b1;
      8'b00010000: n3189_o = n3188_o;
      8'b00001000: n3189_o = n3188_o;
      8'b00000100: n3189_o = n3188_o;
      8'b00000010: n3189_o = n3188_o;
      8'b00000001: n3189_o = n3188_o;
      default: n3189_o = n3188_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:747:7  */
  assign n3191_o = n2962_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:832:55  */
  assign n3193_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:832:34  */
  assign n3194_o = alu_cp_done_i | n3193_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:832:9  */
  assign n3197_o = n3194_o ? 4'b0000 : n2894_o;
  assign n3198_o = n2914_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:832:9  */
  assign n3199_o = n3194_o ? 1'b1 : n3198_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:829:7  */
  assign n3201_o = n2962_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:839:44  */
  assign n3202_o = exe_engine[100:70];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:839:62  */
  assign n3204_o = {n3202_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:840:36  */
  assign n3205_o = opcode[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:30  */
  assign n3206_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:46  */
  assign n3207_o = ~n3206_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:53  */
  assign n3208_o = branch_taken & n3207_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:842:44  */
  assign n3209_o = alu_add_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:842:48  */
  assign n3212_o = n3209_o & 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:844:44  */
  assign n3214_o = alu_add_i[31:1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:844:62  */
  assign n3216_o = {n3214_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:9  */
  assign n3219_o = n3208_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:9  */
  assign n3220_o = n3208_o ? 4'b1000 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:9  */
  assign n3221_o = n3208_o ? n3216_o : n2898_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:841:9  */
  assign n3222_o = n3208_o ? n3212_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:837:7  */
  assign n3224_o = n2962_o == 4'b0111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:850:7  */
  assign n3227_o = n2962_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:856:30  */
  assign n3228_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:856:46  */
  assign n3229_o = ~n3228_o;
  assign n3231_o = n2914_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:856:9  */
  assign n3232_o = n3229_o ? 1'b1 : n3231_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:854:7  */
  assign n3235_o = n2962_o == 4'b1010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:863:24  */
  assign n3236_o = ~lsu_wait_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:864:30  */
  assign n3237_o = trap_ctrl[7];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:863:31  */
  assign n3238_o = n3236_o | n3237_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:864:74  */
  assign n3239_o = trap_ctrl[8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:864:53  */
  assign n3240_o = n3238_o | n3239_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:865:30  */
  assign n3241_o = trap_ctrl[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:864:97  */
  assign n3242_o = n3240_o | n3241_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:865:74  */
  assign n3243_o = trap_ctrl[6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:865:53  */
  assign n3244_o = n3242_o | n3243_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:866:30  */
  assign n3245_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:865:97  */
  assign n3246_o = n3244_o | n3245_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:867:76  */
  assign n3247_o = opcode[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:867:80  */
  assign n3248_o = ~n3247_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:867:66  */
  assign n3250_o = 1'b0 | n3248_o;
  assign n3252_o = n2914_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:863:9  */
  assign n3253_o = n3257_o ? 1'b1 : n3252_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:863:9  */
  assign n3255_o = n3246_o ? 4'b0000 : n2894_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:863:9  */
  assign n3257_o = n3250_o & n3246_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:861:7  */
  assign n3259_o = n2962_o == 4'b1011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:875:23  */
  assign n3260_o = trap_ctrl[100];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:875:9  */
  assign n3262_o = n3260_o ? 4'b0000 : n2894_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:873:7  */
  assign n3264_o = n2962_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:22  */
  assign n3267_o = n2892_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:60  */
  assign n3268_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:76  */
  assign n3269_o = ~n3268_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:38  */
  assign n3270_o = n3269_o & n3267_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:883:29  */
  assign n3271_o = exe_engine[26:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:884:13  */
  assign n3274_o = n3271_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:885:13  */
  assign n3277_o = n3271_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:886:13  */
  assign n3280_o = n3271_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:887:13  */
  assign n3283_o = n3271_o == 3'b101;
  assign n3285_o = {n3283_o, n3280_o, n3277_o, n3274_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:883:11  */
  always @*
    case (n3285_o)
      4'b1000: n3286_o = 4'b0100;
      4'b0100: n3286_o = 4'b0010;
      4'b0010: n3286_o = 4'b0000;
      4'b0001: n3286_o = 4'b0000;
      default: n3286_o = 4'b0000;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:883:11  */
  always @*
    case (n3285_o)
      4'b1000: n3287_o = 1'b0;
      4'b0100: n3287_o = 1'b0;
      4'b0010: n3287_o = 1'b0;
      4'b0001: n3287_o = 1'b1;
      default: n3287_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:883:11  */
  always @*
    case (n3285_o)
      4'b1000: n3288_o = 1'b0;
      4'b0100: n3288_o = 1'b0;
      4'b0010: n3288_o = 1'b1;
      4'b0001: n3288_o = 1'b0;
      default: n3288_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:9  */
  assign n3289_o = n3270_o ? n3286_o : 4'b0000;
  assign n3290_o = {n3288_o, n3287_o};
  assign n3291_o = {1'b0, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:882:9  */
  assign n3292_o = n3270_o ? n3290_o : n3291_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:22  */
  assign n3294_o = n2892_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:53  */
  assign n3296_o = n2892_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:40  */
  assign n3297_o = n3294_o | n3296_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:89  */
  assign n3298_o = exe_engine[23:19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:130  */
  assign n3300_o = n3298_o != 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:72  */
  assign n3301_o = n3297_o | n3300_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:892:9  */
  assign n3303_o = n3301_o ? 1'b1 : 1'b0;
  assign n3305_o = {n3264_o, n3259_o, n3235_o, n3227_o, n3224_o, n3201_o, n3191_o, n3028_o, n3022_o, n3014_o, n2993_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3306_o = 1'b0;
      11'b01000000000: n3306_o = 1'b0;
      11'b00100000000: n3306_o = 1'b0;
      11'b00010000000: n3306_o = 1'b0;
      11'b00001000000: n3306_o = n3219_o;
      11'b00000100000: n3306_o = 1'b0;
      11'b00000010000: n3306_o = 1'b0;
      11'b00000001000: n3306_o = 1'b1;
      11'b00000000100: n3306_o = 1'b0;
      11'b00000000010: n3306_o = 1'b0;
      11'b00000000001: n3306_o = 1'b0;
      default: n3306_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3307_o = 1'b0;
      11'b01000000000: n3307_o = 1'b0;
      11'b00100000000: n3307_o = 1'b0;
      11'b00010000000: n3307_o = 1'b0;
      11'b00001000000: n3307_o = 1'b0;
      11'b00000100000: n3307_o = 1'b0;
      11'b00000010000: n3307_o = 1'b0;
      11'b00000001000: n3307_o = 1'b0;
      11'b00000000100: n3307_o = 1'b0;
      11'b00000000010: n3307_o = 1'b0;
      11'b00000000001: n3307_o = n2985_o;
      default: n3307_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3308_o = n3262_o;
      11'b01000000000: n3308_o = n3255_o;
      11'b00100000000: n3308_o = 4'b1011;
      11'b00010000000: n3308_o = 4'b0000;
      11'b00001000000: n3308_o = n3220_o;
      11'b00000100000: n3308_o = n3197_o;
      11'b00000010000: n3308_o = n3175_o;
      11'b00000001000: n3308_o = 4'b1000;
      11'b00000000100: n3308_o = 4'b0011;
      11'b00000000010: n3308_o = n3011_o;
      11'b00000000001: n3308_o = n2987_o;
      default: n3308_o = n3289_o;
    endcase
  assign n3309_o = {n2897_o, n2896_o, n2895_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3310_o = n3309_o;
      11'b01000000000: n3310_o = n3309_o;
      11'b00100000000: n3310_o = n3309_o;
      11'b00010000000: n3310_o = n3309_o;
      11'b00001000000: n3310_o = n3309_o;
      11'b00000100000: n3310_o = n3309_o;
      11'b00000010000: n3310_o = n3309_o;
      11'b00000001000: n3310_o = n3309_o;
      11'b00000000100: n3310_o = n3309_o;
      11'b00000000010: n3310_o = n3309_o;
      11'b00000000001: n3310_o = n2990_o;
      default: n3310_o = n3309_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3311_o = n2898_o;
      11'b01000000000: n3311_o = n2898_o;
      11'b00100000000: n3311_o = n2898_o;
      11'b00010000000: n3311_o = n2898_o;
      11'b00001000000: n3311_o = n3221_o;
      11'b00000100000: n3311_o = n2898_o;
      11'b00000010000: n3311_o = n3031_o;
      11'b00000001000: n3311_o = n2898_o;
      11'b00000000100: n3311_o = n3018_o;
      11'b00000000010: n3311_o = n3007_o;
      11'b00000000001: n3311_o = n2898_o;
      default: n3311_o = n2898_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3312_o = 32'b00000000000000000000000000000000;
      11'b01000000000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00100000000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00010000000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00001000000: n3312_o = n3204_o;
      11'b00000100000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00000010000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00000001000: n3312_o = 32'b00000000000000000000000000000000;
      11'b00000000100: n3312_o = 32'b00000000000000000000000000000000;
      11'b00000000010: n3312_o = 32'b00000000000000000000000000000000;
      11'b00000000001: n3312_o = 32'b00000000000000000000000000000000;
      default: n3312_o = 32'b00000000000000000000000000000000;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3313_o = 1'b0;
      11'b01000000000: n3313_o = 1'b0;
      11'b00100000000: n3313_o = 1'b0;
      11'b00010000000: n3313_o = 1'b0;
      11'b00001000000: n3313_o = 1'b0;
      11'b00000100000: n3313_o = 1'b0;
      11'b00000010000: n3313_o = 1'b0;
      11'b00000001000: n3313_o = 1'b0;
      11'b00000000100: n3313_o = 1'b0;
      11'b00000000010: n3313_o = n3012_o;
      11'b00000000001: n3313_o = 1'b0;
      default: n3313_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3314_o = 1'b0;
      11'b01000000000: n3314_o = 1'b0;
      11'b00100000000: n3314_o = 1'b0;
      11'b00010000000: n3314_o = 1'b0;
      11'b00001000000: n3314_o = 1'b0;
      11'b00000100000: n3314_o = 1'b0;
      11'b00000010000: n3314_o = 1'b0;
      11'b00000001000: n3314_o = 1'b0;
      11'b00000000100: n3314_o = 1'b1;
      11'b00000000010: n3314_o = 1'b0;
      11'b00000000001: n3314_o = 1'b0;
      default: n3314_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3315_o = 1'b0;
      11'b01000000000: n3315_o = 1'b0;
      11'b00100000000: n3315_o = 1'b0;
      11'b00010000000: n3315_o = 1'b0;
      11'b00001000000: n3315_o = 1'b0;
      11'b00000100000: n3315_o = 1'b0;
      11'b00000010000: n3315_o = pmp_fault_i;
      11'b00000001000: n3315_o = 1'b0;
      11'b00000000100: n3315_o = 1'b0;
      11'b00000000010: n3315_o = 1'b0;
      11'b00000000001: n3315_o = n2991_o;
      default: n3315_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3316_o = 1'b0;
      11'b01000000000: n3316_o = 1'b0;
      11'b00100000000: n3316_o = 1'b0;
      11'b00010000000: n3316_o = 1'b0;
      11'b00001000000: n3316_o = n3222_o;
      11'b00000100000: n3316_o = 1'b0;
      11'b00000010000: n3316_o = 1'b0;
      11'b00000001000: n3316_o = 1'b0;
      11'b00000000100: n3316_o = 1'b0;
      11'b00000000010: n3316_o = 1'b0;
      11'b00000000001: n3316_o = 1'b0;
      default: n3316_o = 1'b0;
    endcase
  assign n3317_o = {1'b0, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3318_o = n3317_o;
      11'b01000000000: n3318_o = n3317_o;
      11'b00100000000: n3318_o = n3317_o;
      11'b00010000000: n3318_o = n3317_o;
      11'b00001000000: n3318_o = n3317_o;
      11'b00000100000: n3318_o = n3317_o;
      11'b00000010000: n3318_o = n3317_o;
      11'b00000001000: n3318_o = n3317_o;
      11'b00000000100: n3318_o = n3317_o;
      11'b00000000010: n3318_o = n3317_o;
      11'b00000000001: n3318_o = n3317_o;
      default: n3318_o = n3292_o;
    endcase
  assign n3319_o = n2914_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3320_o = n3319_o;
      11'b01000000000: n3320_o = n3253_o;
      11'b00100000000: n3320_o = n3319_o;
      11'b00010000000: n3320_o = n3319_o;
      11'b00001000000: n3320_o = n3205_o;
      11'b00000100000: n3320_o = n3199_o;
      11'b00000010000: n3320_o = n3177_o;
      11'b00000001000: n3320_o = n3319_o;
      11'b00000000100: n3320_o = n3319_o;
      11'b00000000010: n3320_o = n3319_o;
      11'b00000000001: n3320_o = n3319_o;
      default: n3320_o = 1'b1;
    endcase
  assign n3321_o = n2914_o[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3322_o = n3321_o;
      11'b01000000000: n3322_o = n3321_o;
      11'b00100000000: n3322_o = n3321_o;
      11'b00010000000: n3322_o = n3321_o;
      11'b00001000000: n3322_o = n3321_o;
      11'b00000100000: n3322_o = n3321_o;
      11'b00000010000: n3322_o = n3321_o;
      11'b00000001000: n3322_o = 1'b1;
      11'b00000000100: n3322_o = n3321_o;
      11'b00000000010: n3322_o = n3321_o;
      11'b00000000001: n3322_o = n3321_o;
      default: n3322_o = n3321_o;
    endcase
  assign n3323_o = n2914_o[19:17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3324_o = n3323_o;
      11'b01000000000: n3324_o = n3323_o;
      11'b00100000000: n3324_o = n3323_o;
      11'b00010000000: n3324_o = n3323_o;
      11'b00001000000: n3324_o = n3323_o;
      11'b00000100000: n3324_o = 3'b010;
      11'b00000010000: n3324_o = n3179_o;
      11'b00000001000: n3324_o = n3323_o;
      11'b00000000100: n3324_o = n3323_o;
      11'b00000000010: n3324_o = n3323_o;
      11'b00000000001: n3324_o = n3323_o;
      default: n3324_o = n3323_o;
    endcase
  assign n3325_o = n2914_o[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3326_o = n3325_o;
      11'b01000000000: n3326_o = n3325_o;
      11'b00100000000: n3326_o = n3325_o;
      11'b00010000000: n3326_o = n3325_o;
      11'b00001000000: n3326_o = n3325_o;
      11'b00000100000: n3326_o = n3325_o;
      11'b00000010000: n3326_o = n3181_o;
      11'b00000001000: n3326_o = n3325_o;
      11'b00000000100: n3326_o = n3325_o;
      11'b00000000010: n3326_o = n3325_o;
      11'b00000000001: n3326_o = n3325_o;
      default: n3326_o = n3325_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3327_o = n2927_o;
      11'b01000000000: n3327_o = n2927_o;
      11'b00100000000: n3327_o = n2927_o;
      11'b00010000000: n3327_o = n2927_o;
      11'b00001000000: n3327_o = n2927_o;
      11'b00000100000: n3327_o = n2927_o;
      11'b00000010000: n3327_o = n2927_o;
      11'b00000001000: n3327_o = n2927_o;
      11'b00000000100: n3327_o = n2927_o;
      11'b00000000010: n3327_o = n2927_o;
      11'b00000000001: n3327_o = 1'b1;
      default: n3327_o = n2927_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3328_o = n2958_o;
      11'b01000000000: n3328_o = n2958_o;
      11'b00100000000: n3328_o = n2958_o;
      11'b00010000000: n3328_o = n2958_o;
      11'b00001000000: n3328_o = n2958_o;
      11'b00000100000: n3328_o = n2958_o;
      11'b00000010000: n3328_o = n2958_o;
      11'b00000001000: n3328_o = n2958_o;
      11'b00000000100: n3328_o = n2958_o;
      11'b00000000010: n3328_o = n2958_o;
      11'b00000000001: n3328_o = 1'b1;
      default: n3328_o = n2958_o;
    endcase
  assign n3329_o = n2914_o[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3330_o = n3329_o;
      11'b01000000000: n3330_o = n3329_o;
      11'b00100000000: n3330_o = n3329_o;
      11'b00010000000: n3330_o = n3329_o;
      11'b00001000000: n3330_o = n3329_o;
      11'b00000100000: n3330_o = n3329_o;
      11'b00000010000: n3330_o = n3183_o;
      11'b00000001000: n3330_o = n3329_o;
      11'b00000000100: n3330_o = n3329_o;
      11'b00000000010: n3330_o = n3329_o;
      11'b00000000001: n3330_o = n3329_o;
      default: n3330_o = n3329_o;
    endcase
  assign n3331_o = n2914_o[25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3332_o = n3331_o;
      11'b01000000000: n3332_o = n3331_o;
      11'b00100000000: n3332_o = n3331_o;
      11'b00010000000: n3332_o = n3331_o;
      11'b00001000000: n3332_o = n3331_o;
      11'b00000100000: n3332_o = n3331_o;
      11'b00000010000: n3332_o = n3185_o;
      11'b00000001000: n3332_o = n3331_o;
      11'b00000000100: n3332_o = n3331_o;
      11'b00000000010: n3332_o = n3331_o;
      11'b00000000001: n3332_o = n3331_o;
      default: n3332_o = n3331_o;
    endcase
  assign n3333_o = n2914_o[26];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3334_o = n3333_o;
      11'b01000000000: n3334_o = n3333_o;
      11'b00100000000: n3334_o = n3333_o;
      11'b00010000000: n3334_o = n3333_o;
      11'b00001000000: n3334_o = n3333_o;
      11'b00000100000: n3334_o = n3333_o;
      11'b00000010000: n3334_o = n3187_o;
      11'b00000001000: n3334_o = n3333_o;
      11'b00000000100: n3334_o = n3333_o;
      11'b00000000010: n3334_o = n3333_o;
      11'b00000000001: n3334_o = n3333_o;
      default: n3334_o = n3333_o;
    endcase
  assign n3335_o = n2914_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3336_o = n3335_o;
      11'b01000000000: n3336_o = n3335_o;
      11'b00100000000: n3336_o = n3232_o;
      11'b00010000000: n3336_o = n3335_o;
      11'b00001000000: n3336_o = n3335_o;
      11'b00000100000: n3336_o = n3335_o;
      11'b00000010000: n3336_o = n3335_o;
      11'b00000001000: n3336_o = n3335_o;
      11'b00000000100: n3336_o = n3335_o;
      11'b00000000010: n3336_o = n3335_o;
      11'b00000000001: n3336_o = n3335_o;
      default: n3336_o = n3335_o;
    endcase
  assign n3337_o = n2914_o[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3338_o = n3337_o;
      11'b01000000000: n3338_o = n3337_o;
      11'b00100000000: n3338_o = n3337_o;
      11'b00010000000: n3338_o = n3337_o;
      11'b00001000000: n3338_o = n3337_o;
      11'b00000100000: n3338_o = n3337_o;
      11'b00000010000: n3338_o = n3189_o;
      11'b00000001000: n3338_o = n3337_o;
      11'b00000000100: n3338_o = n3337_o;
      11'b00000000010: n3338_o = n3337_o;
      11'b00000000001: n3338_o = n3337_o;
      default: n3338_o = n3337_o;
    endcase
  assign n3341_o = n2914_o[15:1];
  assign n3346_o = n2914_o[57:31];
  assign n3347_o = n2914_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:690:5  */
  always @*
    case (n3305_o)
      11'b10000000000: n3348_o = 1'b0;
      11'b01000000000: n3348_o = 1'b0;
      11'b00100000000: n3348_o = 1'b0;
      11'b00010000000: n3348_o = 1'b0;
      11'b00001000000: n3348_o = 1'b0;
      11'b00000100000: n3348_o = 1'b0;
      11'b00000010000: n3348_o = 1'b0;
      11'b00000001000: n3348_o = 1'b0;
      11'b00000000100: n3348_o = 1'b0;
      11'b00000000010: n3348_o = 1'b0;
      11'b00000000001: n3348_o = 1'b0;
      default: n3348_o = n3303_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:906:31  */
  assign n3350_o = ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:906:59  */
  assign n3351_o = trap_ctrl[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:906:45  */
  assign n3352_o = ~n3351_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:906:40  */
  assign n3353_o = n3350_o & n3352_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:907:39  */
  assign n3354_o = exe_engine[23:19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:908:39  */
  assign n3355_o = exe_engine[28:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:909:39  */
  assign n3356_o = exe_engine[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:910:31  */
  assign n3357_o = ctrl[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:912:31  */
  assign n3358_o = ctrl[19:17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:913:31  */
  assign n3359_o = ctrl[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:914:31  */
  assign n3360_o = ctrl[21];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:915:31  */
  assign n3361_o = ctrl[22];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:916:31  */
  assign n3362_o = ctrl[23];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:917:31  */
  assign n3363_o = ctrl[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:918:31  */
  assign n3364_o = ctrl[25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:919:31  */
  assign n3365_o = ctrl[26];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:921:31  */
  assign n3366_o = ctrl[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:922:31  */
  assign n3367_o = ctrl[28];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:923:47  */
  assign n3369_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:923:53  */
  assign n3371_o = n3369_o == 4'b1010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:923:30  */
  assign n3372_o = n3371_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:924:31  */
  assign n3374_o = ctrl[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:925:30  */
  assign n3375_o = csr[112];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:925:52  */
  assign n3376_o = csr[113];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:925:42  */
  assign n3377_o = n3376_o ? n3375_o : n3378_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:925:81  */
  assign n3378_o = csr[135];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:927:39  */
  assign n3379_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:928:39  */
  assign n3380_o = exe_engine[35:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:931:30  */
  assign n3381_o = csr[135];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:933:36  */
  assign n3382_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:934:37  */
  assign n3383_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:945:16  */
  assign n3385_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:948:22  */
  assign n3387_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:948:28  */
  assign n3389_o = n3387_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:949:64  */
  assign n3391_o = monitor_cnt + 10'b0000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:948:7  */
  assign n3393_o = n3389_o ? n3391_o : 10'b0000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:957:29  */
  assign n3398_o = monitor_cnt[9];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:966:32  */
  assign n3401_o = exe_engine[35:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:7  */
  assign n3405_o = n3401_o == 12'b100000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:26  */
  assign n3407_o = n3401_o == 12'b100000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:26  */
  assign n3408_o = n3405_o | n3407_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:42  */
  assign n3410_o = n3401_o == 12'b100000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:42  */
  assign n3411_o = n3408_o | n3410_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:58  */
  assign n3413_o = n3401_o == 12'b100000000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:974:58  */
  assign n3414_o = n3411_o | n3413_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:978:7  */
  assign n3418_o = n3401_o == 12'b000000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:978:25  */
  assign n3420_o = n3401_o == 12'b000000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:978:25  */
  assign n3421_o = n3418_o | n3420_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:978:37  */
  assign n3423_o = n3401_o == 12'b000000000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:978:37  */
  assign n3424_o = n3421_o | n3423_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:7  */
  assign n3427_o = n3401_o == 12'b001100000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:28  */
  assign n3429_o = n3401_o == 12'b001100010000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:28  */
  assign n3430_o = n3427_o | n3429_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:45  */
  assign n3432_o = n3401_o == 12'b001100000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:45  */
  assign n3433_o = n3430_o | n3432_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:60  */
  assign n3435_o = n3401_o == 12'b001100000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:60  */
  assign n3436_o = n3433_o | n3435_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:76  */
  assign n3438_o = n3401_o == 12'b001100000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:76  */
  assign n3439_o = n3436_o | n3438_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:95  */
  assign n3441_o = n3401_o == 12'b001101000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:95  */
  assign n3442_o = n3439_o | n3441_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:117  */
  assign n3444_o = n3401_o == 12'b001101000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:982:117  */
  assign n3445_o = n3442_o | n3444_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:28  */
  assign n3447_o = n3401_o == 12'b001101000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:28  */
  assign n3448_o = n3445_o | n3447_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:45  */
  assign n3450_o = n3401_o == 12'b001101000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:45  */
  assign n3451_o = n3448_o | n3450_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:60  */
  assign n3453_o = n3401_o == 12'b001101000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:60  */
  assign n3454_o = n3451_o | n3453_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:76  */
  assign n3456_o = n3401_o == 12'b001101001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:76  */
  assign n3457_o = n3454_o | n3456_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:95  */
  assign n3459_o = n3401_o == 12'b001100100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:95  */
  assign n3460_o = n3457_o | n3459_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:117  */
  assign n3462_o = n3401_o == 12'b111100010001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:983:117  */
  assign n3463_o = n3460_o | n3462_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:28  */
  assign n3465_o = n3401_o == 12'b111100010010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:28  */
  assign n3466_o = n3463_o | n3465_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:45  */
  assign n3468_o = n3401_o == 12'b111100010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:45  */
  assign n3469_o = n3466_o | n3468_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:60  */
  assign n3471_o = n3401_o == 12'b111100010100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:60  */
  assign n3472_o = n3469_o | n3471_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:76  */
  assign n3474_o = n3401_o == 12'b111100010101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:76  */
  assign n3475_o = n3472_o | n3474_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:95  */
  assign n3477_o = n3401_o == 12'b111111000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:984:95  */
  assign n3478_o = n3475_o | n3477_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:988:7  */
  assign n3482_o = n3401_o == 12'b001100000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:988:29  */
  assign n3484_o = n3401_o == 12'b001100001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:988:29  */
  assign n3485_o = n3482_o | n3484_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:988:45  */
  assign n3487_o = n3401_o == 12'b001100011010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:988:45  */
  assign n3488_o = n3485_o | n3487_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:7  */
  assign n3492_o = n3401_o == 12'b001110100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:28  */
  assign n3494_o = n3401_o == 12'b001110100001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:28  */
  assign n3495_o = n3492_o | n3494_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:46  */
  assign n3497_o = n3401_o == 12'b001110100010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:46  */
  assign n3498_o = n3495_o | n3497_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:64  */
  assign n3500_o = n3401_o == 12'b001110100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:64  */
  assign n3501_o = n3498_o | n3500_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:82  */
  assign n3503_o = n3401_o == 12'b001110110000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:992:82  */
  assign n3504_o = n3501_o | n3503_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:28  */
  assign n3506_o = n3401_o == 12'b001110110001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:28  */
  assign n3507_o = n3504_o | n3506_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:46  */
  assign n3509_o = n3401_o == 12'b001110110010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:46  */
  assign n3510_o = n3507_o | n3509_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:64  */
  assign n3512_o = n3401_o == 12'b001110110011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:64  */
  assign n3513_o = n3510_o | n3512_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:82  */
  assign n3515_o = n3401_o == 12'b001110110100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:993:82  */
  assign n3516_o = n3513_o | n3515_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:28  */
  assign n3518_o = n3401_o == 12'b001110110101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:28  */
  assign n3519_o = n3516_o | n3518_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:46  */
  assign n3521_o = n3401_o == 12'b001110110110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:46  */
  assign n3522_o = n3519_o | n3521_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:64  */
  assign n3524_o = n3401_o == 12'b001110110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:64  */
  assign n3525_o = n3522_o | n3524_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:82  */
  assign n3527_o = n3401_o == 12'b001110111000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:994:82  */
  assign n3528_o = n3525_o | n3527_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:28  */
  assign n3530_o = n3401_o == 12'b001110111001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:28  */
  assign n3531_o = n3528_o | n3530_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:46  */
  assign n3533_o = n3401_o == 12'b001110111010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:46  */
  assign n3534_o = n3531_o | n3533_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:64  */
  assign n3536_o = n3401_o == 12'b001110111011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:64  */
  assign n3537_o = n3534_o | n3536_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:82  */
  assign n3539_o = n3401_o == 12'b001110111100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:995:82  */
  assign n3540_o = n3537_o | n3539_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:28  */
  assign n3542_o = n3401_o == 12'b001110111101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:28  */
  assign n3543_o = n3540_o | n3542_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:46  */
  assign n3545_o = n3401_o == 12'b001110111110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:46  */
  assign n3546_o = n3543_o | n3545_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:64  */
  assign n3548_o = n3401_o == 12'b001110111111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:996:64  */
  assign n3549_o = n3546_o | n3548_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:7  */
  assign n3553_o = n3401_o == 12'b101100000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:33  */
  assign n3555_o = n3401_o == 12'b101100000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:33  */
  assign n3556_o = n3553_o | n3555_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:56  */
  assign n3558_o = n3401_o == 12'b101100000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:56  */
  assign n3559_o = n3556_o | n3558_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:79  */
  assign n3561_o = n3401_o == 12'b101100000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:79  */
  assign n3562_o = n3559_o | n3561_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:102  */
  assign n3564_o = n3401_o == 12'b101100000111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:102  */
  assign n3565_o = n3562_o | n3564_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:125  */
  assign n3567_o = n3401_o == 12'b101100001000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1000:125  */
  assign n3568_o = n3565_o | n3567_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:33  */
  assign n3570_o = n3401_o == 12'b101100001001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:33  */
  assign n3571_o = n3568_o | n3570_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:56  */
  assign n3573_o = n3401_o == 12'b101100001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:56  */
  assign n3574_o = n3571_o | n3573_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:79  */
  assign n3576_o = n3401_o == 12'b101100001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:79  */
  assign n3577_o = n3574_o | n3576_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:102  */
  assign n3579_o = n3401_o == 12'b101100001100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:102  */
  assign n3580_o = n3577_o | n3579_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:125  */
  assign n3582_o = n3401_o == 12'b101100001101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1001:125  */
  assign n3583_o = n3580_o | n3582_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:33  */
  assign n3585_o = n3401_o == 12'b101100001110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:33  */
  assign n3586_o = n3583_o | n3585_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:56  */
  assign n3588_o = n3401_o == 12'b101100001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:56  */
  assign n3589_o = n3586_o | n3588_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:79  */
  assign n3591_o = n3401_o == 12'b101110000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1002:79  */
  assign n3592_o = n3589_o | n3591_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:33  */
  assign n3594_o = n3401_o == 12'b101110000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:33  */
  assign n3595_o = n3592_o | n3594_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:56  */
  assign n3597_o = n3401_o == 12'b101110000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:56  */
  assign n3598_o = n3595_o | n3597_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:79  */
  assign n3600_o = n3401_o == 12'b101110000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:79  */
  assign n3601_o = n3598_o | n3600_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:102  */
  assign n3603_o = n3401_o == 12'b101110000111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:102  */
  assign n3604_o = n3601_o | n3603_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:125  */
  assign n3606_o = n3401_o == 12'b101110001000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1003:125  */
  assign n3607_o = n3604_o | n3606_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:33  */
  assign n3609_o = n3401_o == 12'b101110001001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:33  */
  assign n3610_o = n3607_o | n3609_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:56  */
  assign n3612_o = n3401_o == 12'b101110001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:56  */
  assign n3613_o = n3610_o | n3612_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:79  */
  assign n3615_o = n3401_o == 12'b101110001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:79  */
  assign n3616_o = n3613_o | n3615_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:102  */
  assign n3618_o = n3401_o == 12'b101110001100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:102  */
  assign n3619_o = n3616_o | n3618_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:125  */
  assign n3621_o = n3401_o == 12'b101110001101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1004:125  */
  assign n3622_o = n3619_o | n3621_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:33  */
  assign n3624_o = n3401_o == 12'b101110001110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:33  */
  assign n3625_o = n3622_o | n3624_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:56  */
  assign n3627_o = n3401_o == 12'b101110001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:56  */
  assign n3628_o = n3625_o | n3627_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:79  */
  assign n3630_o = n3401_o == 12'b001100100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1005:79  */
  assign n3631_o = n3628_o | n3630_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:33  */
  assign n3633_o = n3401_o == 12'b001100100100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:33  */
  assign n3634_o = n3631_o | n3633_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:56  */
  assign n3636_o = n3401_o == 12'b001100100101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:56  */
  assign n3637_o = n3634_o | n3636_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:79  */
  assign n3639_o = n3401_o == 12'b001100100110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:79  */
  assign n3640_o = n3637_o | n3639_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:102  */
  assign n3642_o = n3401_o == 12'b001100100111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:102  */
  assign n3643_o = n3640_o | n3642_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:125  */
  assign n3645_o = n3401_o == 12'b001100101000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1006:125  */
  assign n3646_o = n3643_o | n3645_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:33  */
  assign n3648_o = n3401_o == 12'b001100101001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:33  */
  assign n3649_o = n3646_o | n3648_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:56  */
  assign n3651_o = n3401_o == 12'b001100101010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:56  */
  assign n3652_o = n3649_o | n3651_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:79  */
  assign n3654_o = n3401_o == 12'b001100101011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:79  */
  assign n3655_o = n3652_o | n3654_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:102  */
  assign n3657_o = n3401_o == 12'b001100101100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:102  */
  assign n3658_o = n3655_o | n3657_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:125  */
  assign n3660_o = n3401_o == 12'b001100101101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1007:125  */
  assign n3661_o = n3658_o | n3660_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1008:33  */
  assign n3663_o = n3401_o == 12'b001100101110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1008:33  */
  assign n3664_o = n3661_o | n3663_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1008:56  */
  assign n3666_o = n3401_o == 12'b001100101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1008:56  */
  assign n3667_o = n3664_o | n3666_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:7  */
  assign n3671_o = n3401_o == 12'b110000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:24  */
  assign n3673_o = n3401_o == 12'b101100000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:24  */
  assign n3674_o = n3671_o | n3673_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:39  */
  assign n3676_o = n3401_o == 12'b110000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:39  */
  assign n3677_o = n3674_o | n3676_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:55  */
  assign n3679_o = n3401_o == 12'b101100000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:55  */
  assign n3680_o = n3677_o | n3679_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:72  */
  assign n3682_o = n3401_o == 12'b110010000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:72  */
  assign n3683_o = n3680_o | n3682_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:87  */
  assign n3685_o = n3401_o == 12'b101110000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:87  */
  assign n3686_o = n3683_o | n3685_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:103  */
  assign n3688_o = n3401_o == 12'b110010000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:103  */
  assign n3689_o = n3686_o | n3688_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:120  */
  assign n3691_o = n3401_o == 12'b101110000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1012:120  */
  assign n3692_o = n3689_o | n3691_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1016:7  */
  assign n3696_o = n3401_o == 12'b011110110000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1016:23  */
  assign n3698_o = n3401_o == 12'b011110110001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1016:23  */
  assign n3699_o = n3696_o | n3698_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1016:35  */
  assign n3701_o = n3401_o == 12'b011110110010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1016:35  */
  assign n3702_o = n3699_o | n3701_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:7  */
  assign n3706_o = n3401_o == 12'b011110100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:26  */
  assign n3708_o = n3401_o == 12'b011110100001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:26  */
  assign n3709_o = n3706_o | n3708_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:41  */
  assign n3711_o = n3401_o == 12'b011110100010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:41  */
  assign n3712_o = n3709_o | n3711_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:56  */
  assign n3714_o = n3401_o == 12'b011110100100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1020:56  */
  assign n3715_o = n3712_o | n3714_o;
  assign n3717_o = {n3715_o, n3702_o, n3692_o, n3667_o, n3549_o, n3488_o, n3478_o, n3424_o, n3414_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:971:5  */
  always @*
    case (n3717_o)
      9'b100000000: n3718_o = 1'b0;
      9'b010000000: n3718_o = 1'b0;
      9'b001000000: n3718_o = 1'b0;
      9'b000100000: n3718_o = 1'b0;
      9'b000010000: n3718_o = 1'b1;
      9'b000001000: n3718_o = 1'b0;
      9'b000000100: n3718_o = 1'b1;
      9'b000000010: n3718_o = 1'b0;
      9'b000000001: n3718_o = 1'b0;
      default: n3718_o = 1'b0;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1032:19  */
  assign n3719_o = n3401_o[11:10];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1032:34  */
  assign n3721_o = n3719_o == 2'b11;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1033:23  */
  assign n3722_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1033:70  */
  assign n3724_o = n3722_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1034:23  */
  assign n3725_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1034:70  */
  assign n3727_o = n3725_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1033:89  */
  assign n3728_o = n3724_o | n3727_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1035:23  */
  assign n3729_o = exe_engine[23:19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1035:64  */
  assign n3731_o = n3729_o != 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1034:89  */
  assign n3732_o = n3728_o | n3731_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1032:42  */
  assign n3733_o = n3732_o & n3721_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1032:5  */
  assign n3736_o = n3733_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:22  */
  assign n3740_o = n3401_o[9:8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:35  */
  assign n3742_o = n3740_o != 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:53  */
  assign n3743_o = csr[135];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:67  */
  assign n3744_o = ~n3743_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:44  */
  assign n3745_o = n3744_o & n3742_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1052:5  */
  assign n3748_o = n3745_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1066:23  */
  assign n3751_o = exe_engine[10:4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1068:7  */
  assign n3753_o = n3751_o == 7'b0110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1068:25  */
  assign n3755_o = n3751_o == 7'b0010111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1068:25  */
  assign n3756_o = n3753_o | n3755_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1068:42  */
  assign n3758_o = n3751_o == 7'b1101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1068:42  */
  assign n3759_o = n3756_o | n3758_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1072:26  */
  assign n3760_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1072:73  */
  assign n3762_o = n3760_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1072:9  */
  assign n3765_o = n3762_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1071:7  */
  assign n3767_o = n3751_o == 7'b1100111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1077:27  */
  assign n3768_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:11  */
  assign n3770_o = n3768_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:29  */
  assign n3772_o = n3768_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:29  */
  assign n3773_o = n3770_o | n3772_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:44  */
  assign n3775_o = n3768_o == 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:44  */
  assign n3776_o = n3773_o | n3775_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:59  */
  assign n3778_o = n3768_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:59  */
  assign n3779_o = n3776_o | n3778_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:74  */
  assign n3781_o = n3768_o == 3'b110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:74  */
  assign n3782_o = n3779_o | n3781_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:90  */
  assign n3784_o = n3768_o == 3'b111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1078:90  */
  assign n3785_o = n3782_o | n3784_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1077:9  */
  always @*
    case (n3785_o)
      1'b1: n3788_o = 1'b0;
      default: n3788_o = 1'b1;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1076:7  */
  assign n3790_o = n3751_o == 7'b1100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1083:27  */
  assign n3791_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:11  */
  assign n3793_o = n3791_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:28  */
  assign n3795_o = n3791_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:28  */
  assign n3796_o = n3793_o | n3795_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:42  */
  assign n3798_o = n3791_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:42  */
  assign n3799_o = n3796_o | n3798_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:56  */
  assign n3801_o = n3791_o == 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:56  */
  assign n3802_o = n3799_o | n3801_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:71  */
  assign n3804_o = n3791_o == 3'b101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1084:71  */
  assign n3805_o = n3802_o | n3804_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1083:9  */
  always @*
    case (n3805_o)
      1'b1: n3808_o = 1'b0;
      default: n3808_o = 1'b1;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1082:7  */
  assign n3810_o = n3751_o == 7'b0000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1089:27  */
  assign n3811_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1090:11  */
  assign n3813_o = n3811_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1090:28  */
  assign n3815_o = n3811_o == 3'b001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1090:28  */
  assign n3816_o = n3813_o | n3815_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1090:42  */
  assign n3818_o = n3811_o == 3'b010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1090:42  */
  assign n3819_o = n3816_o | n3818_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1089:9  */
  always @*
    case (n3819_o)
      1'b1: n3822_o = 1'b0;
      default: n3822_o = 1'b1;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1088:7  */
  assign n3824_o = n3751_o == 7'b0100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1094:7  */
  assign n3826_o = n3751_o == 7'b0101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:7  */
  assign n3828_o = n3751_o == 7'b0110011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:25  */
  assign n3830_o = n3751_o == 7'b0010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:25  */
  assign n3831_o = n3828_o | n3830_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:41  */
  assign n3833_o = n3751_o == 7'b1010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:41  */
  assign n3834_o = n3831_o | n3833_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:56  */
  assign n3836_o = n3751_o == 7'b0001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:56  */
  assign n3837_o = n3834_o | n3836_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:73  */
  assign n3839_o = n3751_o == 7'b0101011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1102:73  */
  assign n3840_o = n3837_o | n3839_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1106:26  */
  assign n3841_o = exe_engine[18:17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1106:75  */
  assign n3843_o = n3841_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1106:9  */
  assign n3846_o = n3843_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1105:7  */
  assign n3848_o = n3751_o == 7'b0001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1111:26  */
  assign n3849_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1111:73  */
  assign n3851_o = n3849_o == 3'b000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:28  */
  assign n3852_o = exe_engine[23:19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:69  */
  assign n3854_o = n3852_o == 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:98  */
  assign n3855_o = exe_engine[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:137  */
  assign n3857_o = n3855_o == 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:80  */
  assign n3858_o = n3857_o & n3854_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1113:31  */
  assign n3859_o = exe_engine[35:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1114:15  */
  assign n3861_o = n3859_o == 12'b000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1115:15  */
  assign n3863_o = n3859_o == 12'b000000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1116:64  */
  assign n3864_o = csr[134];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1116:56  */
  assign n3865_o = ~n3864_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1116:89  */
  assign n3866_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1116:75  */
  assign n3867_o = n3865_o | n3866_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1116:15  */
  assign n3869_o = n3859_o == 12'b001100000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1117:70  */
  assign n3870_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1117:55  */
  assign n3871_o = ~n3870_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1117:15  */
  assign n3873_o = n3859_o == 12'b011110110010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1118:64  */
  assign n3874_o = csr[134];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1118:56  */
  assign n3875_o = ~n3874_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1118:83  */
  assign n3876_o = csr[114];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1118:75  */
  assign n3877_o = n3875_o & n3876_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1118:15  */
  assign n3879_o = n3859_o == 12'b000100000101;
  assign n3880_o = {n3879_o, n3873_o, n3869_o, n3863_o, n3861_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1113:13  */
  always @*
    case (n3880_o)
      5'b10000: n3884_o = n3877_o;
      5'b01000: n3884_o = n3871_o;
      5'b00100: n3884_o = n3867_o;
      5'b00010: n3884_o = 1'b0;
      5'b00001: n3884_o = 1'b0;
      default: n3884_o = 1'b1;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1112:11  */
  assign n3886_o = n3858_o ? n3884_o : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1122:26  */
  assign n3888_o = csr_valid == 3'b111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1122:53  */
  assign n3889_o = exe_engine[18:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1122:100  */
  assign n3891_o = n3889_o != 3'b100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1122:35  */
  assign n3892_o = n3891_o & n3888_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1122:9  */
  assign n3895_o = n3892_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1111:9  */
  assign n3896_o = n3851_o ? n3886_o : n3895_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1110:7  */
  assign n3898_o = n3751_o == 7'b1110011;
  assign n3899_o = {n3898_o, n3848_o, n3840_o, n3826_o, n3824_o, n3810_o, n3790_o, n3767_o, n3759_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1066:5  */
  always @*
    case (n3899_o)
      9'b100000000: n3904_o = n3896_o;
      9'b010000000: n3904_o = n3846_o;
      9'b001000000: n3904_o = 1'b0;
      9'b000100000: n3904_o = 1'b1;
      9'b000010000: n3904_o = n3822_o;
      9'b000001000: n3904_o = n3808_o;
      9'b000000100: n3904_o = n3788_o;
      9'b000000010: n3904_o = n3765_o;
      9'b000000001: n3904_o = 1'b0;
      default: n3904_o = 1'b1;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:47  */
  assign n3908_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:53  */
  assign n3910_o = n3908_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:82  */
  assign n3911_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:88  */
  assign n3913_o = n3911_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:67  */
  assign n3914_o = n3910_o | n3913_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1136:55  */
  assign n3915_o = monitor_exc | illegal_cmd;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:104  */
  assign n3916_o = n3915_o & n3914_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1135:29  */
  assign n3917_o = n3916_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1147:16  */
  assign n3920_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:60  */
  assign n3923_o = trap_ctrl[6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:87  */
  assign n3924_o = lsu_err_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:75  */
  assign n3925_o = n3923_o | n3924_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:117  */
  assign n3926_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:103  */
  assign n3927_o = ~n3926_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1159:98  */
  assign n3928_o = n3925_o & n3927_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:60  */
  assign n3929_o = trap_ctrl[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:87  */
  assign n3930_o = lsu_err_i[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:75  */
  assign n3931_o = n3929_o | n3930_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:117  */
  assign n3932_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:103  */
  assign n3933_o = ~n3932_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1160:98  */
  assign n3934_o = n3931_o & n3933_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:60  */
  assign n3935_o = trap_ctrl[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:88  */
  assign n3936_o = trap_ctrl[102];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:75  */
  assign n3937_o = n3935_o | n3936_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:117  */
  assign n3938_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:103  */
  assign n3939_o = ~n3938_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1161:98  */
  assign n3940_o = n3937_o & n3939_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:61  */
  assign n3941_o = trap_ctrl[8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:89  */
  assign n3942_o = lsu_err_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:77  */
  assign n3943_o = n3941_o | n3942_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:119  */
  assign n3944_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:105  */
  assign n3945_o = ~n3944_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1164:100  */
  assign n3946_o = n3943_o & n3945_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:61  */
  assign n3947_o = trap_ctrl[7];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:89  */
  assign n3948_o = lsu_err_i[3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:77  */
  assign n3949_o = n3947_o | n3948_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:119  */
  assign n3950_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:105  */
  assign n3951_o = ~n3950_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1165:100  */
  assign n3952_o = n3949_o & n3951_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:61  */
  assign n3953_o = trap_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:90  */
  assign n3954_o = trap_ctrl[101];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:77  */
  assign n3955_o = n3953_o | n3954_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:119  */
  assign n3956_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:105  */
  assign n3957_o = ~n3956_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1166:100  */
  assign n3958_o = n3955_o & n3957_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:61  */
  assign n3959_o = trap_ctrl[3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:90  */
  assign n3960_o = trap_ctrl[104];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:77  */
  assign n3961_o = n3959_o | n3960_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:119  */
  assign n3962_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:105  */
  assign n3963_o = ~n3962_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1169:100  */
  assign n3964_o = n3961_o & n3963_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:61  */
  assign n3965_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:90  */
  assign n3966_o = trap_ctrl[103];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:77  */
  assign n3967_o = n3965_o | n3966_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:119  */
  assign n3968_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:105  */
  assign n3969_o = ~n3968_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1170:100  */
  assign n3970_o = n3967_o & n3969_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:62  */
  assign n3971_o = trap_ctrl[4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:90  */
  assign n3972_o = trap_ctrl[105];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:77  */
  assign n3973_o = n3971_o | n3972_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:111  */
  assign n3974_o = trap_ctrl[106];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:131  */
  assign n3975_o = csr[424];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:123  */
  assign n3976_o = ~n3975_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:118  */
  assign n3977_o = n3974_o & n3976_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:97  */
  assign n3978_o = n3973_o | n3977_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:167  */
  assign n3979_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:153  */
  assign n3980_o = ~n3979_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1179:148  */
  assign n3981_o = n3978_o & n3980_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:62  */
  assign n3982_o = trap_ctrl[9];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:93  */
  assign n3983_o = debug_ctrl[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:79  */
  assign n3984_o = n3982_o | n3983_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:124  */
  assign n3985_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:110  */
  assign n3986_o = ~n3985_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1183:105  */
  assign n3987_o = n3984_o & n3986_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:62  */
  assign n3988_o = trap_ctrl[10];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:93  */
  assign n3989_o = debug_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:79  */
  assign n3990_o = n3988_o | n3989_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:124  */
  assign n3991_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:110  */
  assign n3992_o = ~n3991_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1184:105  */
  assign n3993_o = n3990_o & n3992_o;
  assign n3994_o = {n3993_o, n3987_o, n3946_o, n3952_o, n3928_o, n3934_o, n3981_o, n3964_o, n3940_o, n3970_o, n3958_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1193:16  */
  assign n4000_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1204:56  */
  assign n4004_o = irq_machine_i[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1205:56  */
  assign n4005_o = irq_machine_i[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1206:56  */
  assign n4006_o = irq_machine_i[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:61  */
  assign n4009_o = trap_ctrl[12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:85  */
  assign n4010_o = csr[115];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:77  */
  assign n4011_o = n4009_o & n4010_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:108  */
  assign n4012_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:141  */
  assign n4013_o = trap_ctrl[33];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:120  */
  assign n4014_o = n4012_o & n4013_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1222:94  */
  assign n4015_o = n4011_o | n4014_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:61  */
  assign n4016_o = trap_ctrl[14];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:85  */
  assign n4017_o = csr[116];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:77  */
  assign n4018_o = n4016_o & n4017_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:108  */
  assign n4019_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:141  */
  assign n4020_o = trap_ctrl[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:120  */
  assign n4021_o = n4019_o & n4020_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1223:94  */
  assign n4022_o = n4018_o | n4021_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:61  */
  assign n4023_o = trap_ctrl[13];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:85  */
  assign n4024_o = csr[117];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:77  */
  assign n4025_o = n4023_o & n4024_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:108  */
  assign n4026_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:141  */
  assign n4027_o = trap_ctrl[34];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:120  */
  assign n4028_o = n4026_o & n4027_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1224:94  */
  assign n4029_o = n4025_o | n4028_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4030_o = trap_ctrl[15];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4031_o = csr[118];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4032_o = n4030_o & n4031_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4033_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4034_o = trap_ctrl[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4035_o = n4033_o & n4034_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4036_o = n4032_o | n4035_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4037_o = trap_ctrl[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4038_o = csr[119];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4039_o = n4037_o & n4038_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4040_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4041_o = trap_ctrl[37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4042_o = n4040_o & n4041_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4043_o = n4039_o | n4042_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4044_o = trap_ctrl[17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4045_o = csr[120];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4046_o = n4044_o & n4045_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4047_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4048_o = trap_ctrl[38];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4049_o = n4047_o & n4048_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4050_o = n4046_o | n4049_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4051_o = trap_ctrl[18];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4052_o = csr[121];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4053_o = n4051_o & n4052_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4054_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4055_o = trap_ctrl[39];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4056_o = n4054_o & n4055_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4057_o = n4053_o | n4056_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4058_o = trap_ctrl[19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4059_o = csr[122];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4060_o = n4058_o & n4059_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4061_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4062_o = trap_ctrl[40];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4063_o = n4061_o & n4062_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4064_o = n4060_o | n4063_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4065_o = trap_ctrl[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4066_o = csr[123];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4067_o = n4065_o & n4066_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4068_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4069_o = trap_ctrl[41];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4070_o = n4068_o & n4069_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4071_o = n4067_o | n4070_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4072_o = trap_ctrl[21];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4073_o = csr[124];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4074_o = n4072_o & n4073_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4075_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4076_o = trap_ctrl[42];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4077_o = n4075_o & n4076_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4078_o = n4074_o | n4077_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4079_o = trap_ctrl[22];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4080_o = csr[125];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4081_o = n4079_o & n4080_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4082_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4083_o = trap_ctrl[43];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4084_o = n4082_o & n4083_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4085_o = n4081_o | n4084_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4086_o = trap_ctrl[23];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4087_o = csr[126];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4088_o = n4086_o & n4087_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4089_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4090_o = trap_ctrl[44];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4091_o = n4089_o & n4090_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4092_o = n4088_o | n4091_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4093_o = trap_ctrl[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4094_o = csr[127];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4095_o = n4093_o & n4094_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4096_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4097_o = trap_ctrl[45];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4098_o = n4096_o & n4097_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4099_o = n4095_o | n4098_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4100_o = trap_ctrl[25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4101_o = csr[128];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4102_o = n4100_o & n4101_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4103_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4104_o = trap_ctrl[46];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4105_o = n4103_o & n4104_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4106_o = n4102_o | n4105_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4107_o = trap_ctrl[26];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4108_o = csr[129];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4109_o = n4107_o & n4108_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4110_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4111_o = trap_ctrl[47];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4112_o = n4110_o & n4111_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4113_o = n4109_o | n4112_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4114_o = trap_ctrl[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4115_o = csr[130];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4116_o = n4114_o & n4115_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4117_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4118_o = trap_ctrl[48];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4119_o = n4117_o & n4118_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4120_o = n4116_o | n4119_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4121_o = trap_ctrl[28];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4122_o = csr[131];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4123_o = n4121_o & n4122_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4124_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4125_o = trap_ctrl[49];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4126_o = n4124_o & n4125_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4127_o = n4123_o | n4126_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4128_o = trap_ctrl[29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4129_o = csr[132];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4130_o = n4128_o & n4129_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4131_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4132_o = trap_ctrl[50];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4133_o = n4131_o & n4132_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4134_o = n4130_o | n4133_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:64  */
  assign n4135_o = trap_ctrl[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:97  */
  assign n4136_o = csr[133];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:81  */
  assign n4137_o = n4135_o & n4136_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:116  */
  assign n4138_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:149  */
  assign n4139_o = trap_ctrl[51];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:128  */
  assign n4140_o = n4138_o & n4139_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1228:102  */
  assign n4141_o = n4137_o | n4140_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1232:54  */
  assign n4142_o = debug_ctrl[3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1232:78  */
  assign n4143_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1232:111  */
  assign n4144_o = trap_ctrl[52];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1232:90  */
  assign n4145_o = n4143_o & n4144_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1232:64  */
  assign n4146_o = n4142_o | n4145_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1233:54  */
  assign n4147_o = debug_ctrl[4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1233:78  */
  assign n4148_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1233:111  */
  assign n4149_o = trap_ctrl[53];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1233:90  */
  assign n4150_o = n4148_o & n4149_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1233:64  */
  assign n4151_o = n4147_o | n4150_o;
  assign n4152_o = {n4151_o, n4146_o, n4141_o, n4134_o, n4127_o, n4120_o, n4113_o, n4106_o, n4099_o, n4092_o, n4085_o, n4078_o, n4071_o, n4064_o, n4057_o, n4050_o, n4043_o, n4036_o, n4022_o, n4029_o, n4015_o, 1'b0, 1'b0, irq_fast_i, n4005_o, n4006_o, n4004_o};
  assign n4155_o = {21'b000000000000000000000, 21'b000000000000000000000};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1242:16  */
  assign n4159_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1247:31  */
  assign n4163_o = trap_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1248:31  */
  assign n4165_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1249:31  */
  assign n4167_o = trap_ctrl[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1250:31  */
  assign n4169_o = trap_ctrl[3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1250:120  */
  assign n4171_o = csr[134];
  assign n4177_o = {n4171_o, n4171_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1250:102  */
  assign n4180_o = {5'b00010, n4177_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1251:31  */
  assign n4181_o = trap_ctrl[4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1252:31  */
  assign n4183_o = trap_ctrl[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1253:31  */
  assign n4185_o = trap_ctrl[6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1254:31  */
  assign n4187_o = trap_ctrl[7];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1255:31  */
  assign n4189_o = trap_ctrl[8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1257:31  */
  assign n4191_o = trap_ctrl[52];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1258:31  */
  assign n4193_o = trap_ctrl[10];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1259:31  */
  assign n4195_o = trap_ctrl[9];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1260:31  */
  assign n4197_o = trap_ctrl[53];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1262:31  */
  assign n4199_o = trap_ctrl[36];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1263:31  */
  assign n4201_o = trap_ctrl[37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1264:31  */
  assign n4203_o = trap_ctrl[38];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1265:31  */
  assign n4205_o = trap_ctrl[39];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1266:31  */
  assign n4207_o = trap_ctrl[40];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1267:31  */
  assign n4209_o = trap_ctrl[41];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1268:31  */
  assign n4211_o = trap_ctrl[42];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1269:31  */
  assign n4213_o = trap_ctrl[43];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1270:31  */
  assign n4215_o = trap_ctrl[44];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1271:31  */
  assign n4217_o = trap_ctrl[45];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1272:31  */
  assign n4219_o = trap_ctrl[46];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1273:31  */
  assign n4221_o = trap_ctrl[47];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1274:31  */
  assign n4223_o = trap_ctrl[48];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1275:31  */
  assign n4225_o = trap_ctrl[49];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1276:31  */
  assign n4227_o = trap_ctrl[50];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1277:31  */
  assign n4229_o = trap_ctrl[51];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1279:31  */
  assign n4231_o = trap_ctrl[35];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1280:31  */
  assign n4233_o = trap_ctrl[33];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1281:31  */
  assign n4235_o = trap_ctrl[34];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1281:7  */
  assign n4237_o = n4235_o ? 7'b1000111 : 7'b0000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1280:7  */
  assign n4238_o = n4233_o ? 7'b1000011 : n4237_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1279:7  */
  assign n4239_o = n4231_o ? 7'b1001011 : n4238_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1277:7  */
  assign n4240_o = n4229_o ? 7'b1011111 : n4239_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1276:7  */
  assign n4241_o = n4227_o ? 7'b1011110 : n4240_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1275:7  */
  assign n4242_o = n4225_o ? 7'b1011101 : n4241_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1274:7  */
  assign n4243_o = n4223_o ? 7'b1011100 : n4242_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1273:7  */
  assign n4244_o = n4221_o ? 7'b1011011 : n4243_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1272:7  */
  assign n4245_o = n4219_o ? 7'b1011010 : n4244_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1271:7  */
  assign n4246_o = n4217_o ? 7'b1011001 : n4245_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1270:7  */
  assign n4247_o = n4215_o ? 7'b1011000 : n4246_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1269:7  */
  assign n4248_o = n4213_o ? 7'b1010111 : n4247_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1268:7  */
  assign n4249_o = n4211_o ? 7'b1010110 : n4248_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1267:7  */
  assign n4250_o = n4209_o ? 7'b1010101 : n4249_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1266:7  */
  assign n4251_o = n4207_o ? 7'b1010100 : n4250_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1265:7  */
  assign n4252_o = n4205_o ? 7'b1010011 : n4251_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1264:7  */
  assign n4253_o = n4203_o ? 7'b1010010 : n4252_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1263:7  */
  assign n4254_o = n4201_o ? 7'b1010001 : n4253_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1262:7  */
  assign n4255_o = n4199_o ? 7'b1010000 : n4254_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1260:7  */
  assign n4256_o = n4197_o ? 7'b1100100 : n4255_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1259:7  */
  assign n4257_o = n4195_o ? 7'b0100001 : n4256_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1258:7  */
  assign n4258_o = n4193_o ? 7'b0100010 : n4257_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1257:7  */
  assign n4259_o = n4191_o ? 7'b1100011 : n4258_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1255:7  */
  assign n4260_o = n4189_o ? 7'b0000101 : n4259_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1254:7  */
  assign n4261_o = n4187_o ? 7'b0000111 : n4260_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1253:7  */
  assign n4262_o = n4185_o ? 7'b0000100 : n4261_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1252:7  */
  assign n4263_o = n4183_o ? 7'b0000110 : n4262_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1251:7  */
  assign n4264_o = n4181_o ? 7'b0000011 : n4263_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1250:7  */
  assign n4265_o = n4169_o ? n4180_o : n4264_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1249:7  */
  assign n4266_o = n4167_o ? 7'b0000000 : n4265_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1248:7  */
  assign n4267_o = n4165_o ? 7'b0000010 : n4266_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1247:7  */
  assign n4268_o = n4163_o ? 7'b0000001 : n4267_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1287:31  */
  assign n4273_o = exe_engine[100:69];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1287:56  */
  assign n4274_o = trap_ctrl[63];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1287:35  */
  assign n4275_o = n4274_o ? n4273_o : n4276_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1287:102  */
  assign n4276_o = exe_engine[68:37];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1294:16  */
  assign n4278_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1299:21  */
  assign n4282_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1299:33  */
  assign n4283_o = ~n4282_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1300:23  */
  assign n4284_o = trap_ctrl[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1300:65  */
  assign n4286_o = trap_ctrl[56:54];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4292_o = n4286_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4294_o = 1'b0 | n4292_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4296_o = n4286_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4297_o = n4294_o | n4296_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4298_o = n4286_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4299_o = n4297_o | n4298_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1300:39  */
  assign n4300_o = n4284_o | n4299_o;
  assign n4302_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1300:9  */
  assign n4303_o = n4300_o ? 1'b1 : n4302_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1304:23  */
  assign n4304_o = trap_ctrl[97];
  assign n4306_o = trap_ctrl[96];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1304:9  */
  assign n4307_o = n4304_o ? 1'b0 : n4306_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1299:7  */
  assign n4308_o = n4283_o ? n4303_o : n4307_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1309:22  */
  assign n4309_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1309:28  */
  assign n4311_o = n4309_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1311:24  */
  assign n4313_o = trap_ctrl[97];
  assign n4315_o = trap_ctrl[98];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1311:7  */
  assign n4316_o = n4313_o ? 1'b1 : n4315_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1309:7  */
  assign n4317_o = n4311_o ? 1'b0 : n4316_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1318:57  */
  assign n4327_o = trap_ctrl[10:0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4333_o = n4327_o[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4335_o = 1'b0 | n4333_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4337_o = n4327_o[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4338_o = n4335_o | n4337_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4339_o = n4327_o[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4340_o = n4338_o | n4339_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4341_o = n4327_o[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4342_o = n4340_o | n4341_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4343_o = n4327_o[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4344_o = n4342_o | n4343_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4345_o = n4327_o[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4346_o = n4344_o | n4345_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4347_o = n4327_o[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4348_o = n4346_o | n4347_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4349_o = n4327_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4350_o = n4348_o | n4349_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4351_o = n4327_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4352_o = n4350_o | n4351_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4353_o = n4327_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4354_o = n4352_o | n4353_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4355_o = n4327_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4356_o = n4354_o | n4355_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1318:29  */
  assign n4357_o = n4356_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1322:17  */
  assign n4360_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1322:23  */
  assign n4362_o = n4360_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1323:35  */
  assign n4364_o = trap_ctrl[51:33];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4370_o = n4364_o[18];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4372_o = 1'b0 | n4370_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4374_o = n4364_o[17];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4375_o = n4372_o | n4374_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4376_o = n4364_o[16];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4377_o = n4375_o | n4376_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4378_o = n4364_o[15];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4379_o = n4377_o | n4378_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4380_o = n4364_o[14];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4381_o = n4379_o | n4380_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4382_o = n4364_o[13];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4383_o = n4381_o | n4382_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4384_o = n4364_o[12];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4385_o = n4383_o | n4384_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4386_o = n4364_o[11];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4387_o = n4385_o | n4386_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4388_o = n4364_o[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4389_o = n4387_o | n4388_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4390_o = n4364_o[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4391_o = n4389_o | n4390_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4392_o = n4364_o[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4393_o = n4391_o | n4392_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4394_o = n4364_o[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4395_o = n4393_o | n4394_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4396_o = n4364_o[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4397_o = n4395_o | n4396_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4398_o = n4364_o[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4399_o = n4397_o | n4398_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4400_o = n4364_o[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4401_o = n4399_o | n4400_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4402_o = n4364_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4403_o = n4401_o | n4402_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4404_o = n4364_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4405_o = n4403_o | n4404_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4406_o = n4364_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4407_o = n4405_o | n4406_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4408_o = n4364_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4409_o = n4407_o | n4408_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1322:37  */
  assign n4410_o = n4409_o & n4362_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1324:11  */
  assign n4411_o = csr[110];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1324:38  */
  assign n4412_o = csr[134];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1324:48  */
  assign n4413_o = ~n4412_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1324:30  */
  assign n4414_o = n4411_o | n4413_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1323:80  */
  assign n4415_o = n4414_o & n4410_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1325:17  */
  assign n4416_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1325:21  */
  assign n4417_o = ~n4416_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1324:66  */
  assign n4418_o = n4417_o & n4415_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1325:37  */
  assign n4419_o = csr[322];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1325:47  */
  assign n4420_o = ~n4419_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1325:28  */
  assign n4421_o = n4420_o & n4418_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1321:32  */
  assign n4422_o = n4421_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:18  */
  assign n4425_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:24  */
  assign n4427_o = n4425_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:53  */
  assign n4428_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:59  */
  assign n4430_o = n4428_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:38  */
  assign n4431_o = n4427_o | n4430_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1330:23  */
  assign n4432_o = trap_ctrl[52];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1329:75  */
  assign n4433_o = n4432_o & n4431_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1328:32  */
  assign n4434_o = n4433_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1334:18  */
  assign n4437_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1334:24  */
  assign n4439_o = n4437_o == 4'b0101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1335:18  */
  assign n4440_o = trap_ctrl[98];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1335:53  */
  assign n4441_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1335:59  */
  assign n4443_o = n4441_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1335:37  */
  assign n4444_o = n4443_o & n4440_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1334:38  */
  assign n4445_o = n4439_o | n4444_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1336:23  */
  assign n4446_o = trap_ctrl[53];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1335:76  */
  assign n4447_o = n4446_o & n4445_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1333:32  */
  assign n4448_o = n4447_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1343:16  */
  assign n4451_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1346:22  */
  assign n4453_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1346:28  */
  assign n4455_o = n4453_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1347:15  */
  assign n4456_o = ipb[73:72];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1347:20  */
  assign n4458_o = n4456_o != 2'b11;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1346:40  */
  assign n4459_o = n4458_o & n4455_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1348:21  */
  assign n4460_o = trap_ctrl[100];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1348:28  */
  assign n4461_o = ~n4460_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1347:29  */
  assign n4462_o = n4461_o & n4459_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1346:7  */
  assign n4465_o = n4462_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1357:45  */
  assign n4471_o = trap_ctrl[53:33];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4477_o = n4471_o[20];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4479_o = 1'b0 | n4477_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4481_o = n4471_o[19];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4482_o = n4479_o | n4481_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4483_o = n4471_o[18];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4484_o = n4482_o | n4483_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4485_o = n4471_o[17];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4486_o = n4484_o | n4485_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4487_o = n4471_o[16];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4488_o = n4486_o | n4487_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4489_o = n4471_o[15];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4490_o = n4488_o | n4489_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4491_o = n4471_o[14];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4492_o = n4490_o | n4491_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4493_o = n4471_o[13];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4494_o = n4492_o | n4493_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4495_o = n4471_o[12];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4496_o = n4494_o | n4495_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4497_o = n4471_o[11];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4498_o = n4496_o | n4497_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4499_o = n4471_o[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4500_o = n4498_o | n4499_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4501_o = n4471_o[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4502_o = n4500_o | n4501_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4503_o = n4471_o[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4504_o = n4502_o | n4503_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4505_o = n4471_o[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4506_o = n4504_o | n4505_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4507_o = n4471_o[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4508_o = n4506_o | n4507_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4509_o = n4471_o[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4510_o = n4508_o | n4509_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4511_o = n4471_o[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4512_o = n4510_o | n4511_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4513_o = n4471_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4514_o = n4512_o | n4513_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4515_o = n4471_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4516_o = n4514_o | n4515_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4517_o = n4471_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4518_o = n4516_o | n4517_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n4519_o = n4471_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n4520_o = n4518_o | n4519_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1357:68  */
  assign n4521_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1357:54  */
  assign n4522_o = n4520_o | n4521_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1357:79  */
  assign n4523_o = csr[322];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1357:72  */
  assign n4524_o = n4522_o | n4523_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1368:16  */
  assign n4526_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1371:18  */
  assign n4530_o = opcode == 7'b1110011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1372:34  */
  assign n4531_o = exe_engine[35:24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1380:46  */
  assign n4538_o = exe_engine[18];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1380:67  */
  assign n4539_o = ~n4538_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1380:27  */
  assign n4540_o = n4539_o ? rf_rs1_i : n4543_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1380:113  */
  assign n4541_o = exe_engine[23:19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1380:98  */
  assign n4543_o = {27'b000000000000000000000000000, n4541_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1383:21  */
  assign n4544_o = exe_engine[17:16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1384:9  */
  assign n4545_o = csr[109:78];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1384:28  */
  assign n4546_o = csr[45:14];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1384:15  */
  assign n4547_o = n4545_o | n4546_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1384:37  */
  assign n4549_o = n4544_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1385:9  */
  assign n4550_o = csr[109:78];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1385:28  */
  assign n4551_o = csr[45:14];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1385:20  */
  assign n4552_o = ~n4551_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1385:15  */
  assign n4553_o = n4550_o & n4552_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1385:37  */
  assign n4555_o = n4544_o == 2'b11;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1386:9  */
  assign n4556_o = csr[45:14];
  assign n4557_o = {n4555_o, n4549_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1383:3  */
  always @*
    case (n4557_o)
      2'b10: n4558_o = n4553_o;
      2'b01: n4558_o = n4547_o;
      default: n4558_o = n4556_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1391:23  */
  assign n4559_o = csr[12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1392:40  */
  assign n4561_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1392:46  */
  assign n4563_o = n4561_o == 4'b1001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1392:23  */
  assign n4564_o = n4563_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1393:23  */
  assign n4566_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1394:23  */
  assign n4567_o = csr[77:46];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1401:16  */
  assign n4569_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1436:21  */
  assign n4602_o = csr[13];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1436:54  */
  assign n4603_o = trap_ctrl[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1436:33  */
  assign n4604_o = ~n4603_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1436:28  */
  assign n4605_o = n4602_o & n4604_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:15  */
  assign n4606_o = csr[12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1448:17  */
  assign n4607_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1448:22  */
  assign n4609_o = n4607_o == 12'b001100000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1449:40  */
  assign n4610_o = csr[49];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1450:40  */
  assign n4611_o = csr[53];
  assign n4612_o = {n4611_o, n4610_o};
  assign n4613_o = csr[111:110];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1448:9  */
  assign n4614_o = n4609_o ? n4612_o : n4613_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1459:17  */
  assign n4615_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1459:22  */
  assign n4617_o = n4615_o == 12'b001100000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1460:36  */
  assign n4618_o = csr[49];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1461:36  */
  assign n4619_o = csr[53];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1462:36  */
  assign n4620_o = csr[57];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1463:36  */
  assign n4621_o = csr[77:62];
  assign n4622_o = {n4621_o, n4619_o, n4620_o, n4618_o};
  assign n4623_o = csr[133:115];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4624_o = n4733_o ? n4622_o : n4623_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1467:17  */
  assign n4625_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1467:22  */
  assign n4627_o = n4625_o == 12'b001100000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1468:33  */
  assign n4628_o = csr[77:48];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1468:51  */
  assign n4630_o = {n4628_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1468:68  */
  assign n4631_o = csr[46];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1468:57  */
  assign n4632_o = {n4630_o, n4631_o};
  assign n4633_o = csr[205:174];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1467:9  */
  assign n4634_o = n4627_o ? n4632_o : n4633_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1482:17  */
  assign n4638_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1482:22  */
  assign n4640_o = n4638_o == 12'b001101000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1483:31  */
  assign n4641_o = csr[77:46];
  assign n4642_o = csr[301:270];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4643_o = n4744_o ? n4641_o : n4642_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1487:17  */
  assign n4644_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1487:22  */
  assign n4646_o = n4644_o == 12'b001101000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1488:32  */
  assign n4647_o = csr[77:47];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1488:50  */
  assign n4649_o = {n4647_o, 1'b0};
  assign n4651_o = n4649_o[31:2];
  assign n4652_o = n4649_o[0];
  assign n4653_o = {n4651_o, 1'b0, n4652_o};
  assign n4654_o = csr[167:136];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1487:9  */
  assign n4655_o = n4646_o ? n4653_o : n4654_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1495:17  */
  assign n4656_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1495:22  */
  assign n4658_o = n4656_o == 12'b001101000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1496:34  */
  assign n4659_o = csr[77];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1496:50  */
  assign n4660_o = csr[50:46];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1496:39  */
  assign n4661_o = {n4659_o, n4660_o};
  assign n4662_o = csr[173:168];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1495:9  */
  assign n4663_o = n4658_o ? n4661_o : n4662_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1566:24  */
  assign n4682_o = trap_ctrl[97];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1570:40  */
  assign n4683_o = trap_ctrl[63];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1570:80  */
  assign n4684_o = trap_ctrl[61:57];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1570:63  */
  assign n4685_o = {n4683_o, n4684_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1571:38  */
  assign n4686_o = trap_ctrl[95:65];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1571:56  */
  assign n4688_o = {n4686_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1573:30  */
  assign n4689_o = trap_ctrl[63];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1573:34  */
  assign n4690_o = ~n4689_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1573:61  */
  assign n4691_o = trap_ctrl[59];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1573:41  */
  assign n4692_o = n4691_o & n4690_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1573:11  */
  assign n4694_o = n4692_o ? lsu_mar_i : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1579:30  */
  assign n4695_o = trap_ctrl[63];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1579:34  */
  assign n4696_o = ~n4695_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1580:38  */
  assign n4697_o = exe_engine[35:4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1579:11  */
  assign n4700_o = n4696_o ? n4697_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1590:35  */
  assign n4703_o = csr[110];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1591:35  */
  assign n4704_o = csr[134];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1604:24  */
  assign n4705_o = trap_ctrl[99];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1623:35  */
  assign n4706_o = csr[111];
  assign n4708_o = {1'b1, n4706_o};
  assign n4709_o = csr[111:110];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1604:7  */
  assign n4710_o = n4705_o ? n4708_o : n4709_o;
  assign n4711_o = {n4704_o, n4703_o, 1'b0};
  assign n4712_o = {n4685_o, n4688_o};
  assign n4713_o = {n4700_o, n4694_o};
  assign n4714_o = n4711_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1566:7  */
  assign n4715_o = n4682_o ? n4714_o : n4710_o;
  assign n4716_o = n4711_o[2];
  assign n4717_o = csr[112];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1566:7  */
  assign n4718_o = n4682_o ? n4716_o : n4717_o;
  assign n4721_o = csr[173:136];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1566:7  */
  assign n4722_o = n4682_o ? n4712_o : n4721_o;
  assign n4723_o = csr[269:206];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1566:7  */
  assign n4724_o = n4682_o ? n4713_o : n4723_o;
  assign n4725_o = {n4718_o, n4715_o};
  assign n4726_o = {n4634_o, n4663_o, n4655_o};
  assign n4727_o = n4725_o[1:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4728_o = n4606_o ? n4614_o : n4727_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4733_o = n4617_o & n4606_o;
  assign n4736_o = n4726_o[37:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4737_o = n4606_o ? n4736_o : n4722_o;
  assign n4738_o = n4726_o[69:38];
  assign n4739_o = csr[205:174];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4740_o = n4606_o ? n4738_o : n4739_o;
  assign n4741_o = csr[269:206];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4742_o = n4606_o ? n4741_o : n4724_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1441:7  */
  assign n4744_o = n4640_o & n4606_o;
  assign n4769_o = {1'b1, n4624_o, 1'b0, 1'b0, 1'b1, n4728_o};
  assign n4770_o = {3'b000, 1'b1, 1'b0, 1'b0, 1'b0, 13'b0000000000000, 3'b000, 1'b0, 1'b0, n4643_o, n4742_o, n4740_o, n4737_o};
  assign n4771_o = {1'b0, 1'b0, 1'b0, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000};
  assign n4782_o = {1'b1, 16'b0000000000000000, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0};
  assign n4783_o = {3'b000, 1'b0, 1'b0, 1'b0, 1'b0, 16'b0000000000000000, 1'b0, 1'b0, 32'b00011001100010000000011100000100, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000, 6'b000000, 32'b11111111111000000000000000000000};
  assign n4784_o = {1'b0, 1'b0, 1'b0, 32'b00000000000000000000000000000000, 32'b00000000000000000000000000000000};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1687:55  */
  assign n4792_o = debug_ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1687:38  */
  assign n4793_o = n4792_o ? 1'b1 : n4794_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1687:75  */
  assign n4794_o = csr[134];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1694:16  */
  assign n4796_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1698:22  */
  assign n4800_o = exe_engine[3:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1698:28  */
  assign n4802_o = n4800_o == 4'b1001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:18  */
  assign n4803_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1704:11  */
  assign n4805_o = n4803_o == 12'b000000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1704:29  */
  assign n4807_o = n4803_o == 12'b000000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1704:29  */
  assign n4808_o = n4805_o | n4807_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1704:41  */
  assign n4810_o = n4803_o == 12'b000000000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1704:41  */
  assign n4811_o = n4808_o | n4810_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:11  */
  assign n4813_o = n4803_o == 12'b100000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:30  */
  assign n4815_o = n4803_o == 12'b100000000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:30  */
  assign n4816_o = n4813_o | n4815_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:46  */
  assign n4818_o = n4803_o == 12'b100000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:46  */
  assign n4819_o = n4816_o | n4818_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:62  */
  assign n4821_o = n4803_o == 12'b100000000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1712:62  */
  assign n4822_o = n4819_o | n4821_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1721:34  */
  assign n4823_o = csr[110];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1722:34  */
  assign n4824_o = csr[111];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1723:55  */
  assign n4825_o = csr[112];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1723:55  */
  assign n4826_o = csr[112];
  assign n4827_o = {n4825_o, n4826_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1724:34  */
  assign n4828_o = csr[113];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1725:34  */
  assign n4829_o = csr[114];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1725:45  */
  assign n4832_o = n4829_o & 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1720:11  */
  assign n4834_o = n4803_o == 12'b001100000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1729:11  */
  assign n4850_o = n4803_o == 12'b001100000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1740:34  */
  assign n4851_o = csr[115];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1741:34  */
  assign n4852_o = csr[117];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1742:34  */
  assign n4853_o = csr[116];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1743:44  */
  assign n4854_o = csr[133:118];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1739:11  */
  assign n4856_o = n4803_o == 12'b001100000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1746:30  */
  assign n4857_o = csr[205:174];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1745:11  */
  assign n4859_o = n4803_o == 12'b001100000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1748:11  */
  assign n4861_o = n4803_o == 12'b001100000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1764:30  */
  assign n4862_o = csr[301:270];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1763:11  */
  assign n4864_o = n4803_o == 12'b001101000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1767:34  */
  assign n4865_o = csr[167:137];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1767:52  */
  assign n4867_o = {n4865_o, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1766:11  */
  assign n4869_o = n4803_o == 12'b001101000001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1770:48  */
  assign n4870_o = csr[173];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1771:48  */
  assign n4871_o = csr[172:168];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1769:11  */
  assign n4873_o = n4803_o == 12'b001101000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1774:30  */
  assign n4874_o = csr[237:206];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1773:11  */
  assign n4876_o = n4803_o == 12'b001101000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1777:57  */
  assign n4877_o = trap_ctrl[12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1778:57  */
  assign n4878_o = trap_ctrl[13];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1779:57  */
  assign n4879_o = trap_ctrl[14];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1780:57  */
  assign n4880_o = trap_ctrl[30:15];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1776:11  */
  assign n4882_o = n4803_o == 12'b001101000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1783:30  */
  assign n4883_o = csr[269:238];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1782:11  */
  assign n4885_o = n4803_o == 12'b001101001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:11  */
  assign n4887_o = n4803_o == 12'b001110100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:32  */
  assign n4889_o = n4803_o == 12'b001110100001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:32  */
  assign n4890_o = n4887_o | n4889_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:50  */
  assign n4892_o = n4803_o == 12'b001110100010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:50  */
  assign n4893_o = n4890_o | n4892_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:68  */
  assign n4895_o = n4803_o == 12'b001110100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:68  */
  assign n4896_o = n4893_o | n4895_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:86  */
  assign n4898_o = n4803_o == 12'b001110110000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1788:86  */
  assign n4899_o = n4896_o | n4898_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:32  */
  assign n4901_o = n4803_o == 12'b001110110001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:32  */
  assign n4902_o = n4899_o | n4901_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:50  */
  assign n4904_o = n4803_o == 12'b001110110010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:50  */
  assign n4905_o = n4902_o | n4904_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:68  */
  assign n4907_o = n4803_o == 12'b001110110011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:68  */
  assign n4908_o = n4905_o | n4907_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:86  */
  assign n4910_o = n4803_o == 12'b001110110100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1789:86  */
  assign n4911_o = n4908_o | n4910_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:32  */
  assign n4913_o = n4803_o == 12'b001110110101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:32  */
  assign n4914_o = n4911_o | n4913_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:50  */
  assign n4916_o = n4803_o == 12'b001110110110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:50  */
  assign n4917_o = n4914_o | n4916_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:68  */
  assign n4919_o = n4803_o == 12'b001110110111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:68  */
  assign n4920_o = n4917_o | n4919_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:86  */
  assign n4922_o = n4803_o == 12'b001110111000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1790:86  */
  assign n4923_o = n4920_o | n4922_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:32  */
  assign n4925_o = n4803_o == 12'b001110111001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:32  */
  assign n4926_o = n4923_o | n4925_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:50  */
  assign n4928_o = n4803_o == 12'b001110111010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:50  */
  assign n4929_o = n4926_o | n4928_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:68  */
  assign n4931_o = n4803_o == 12'b001110111011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:68  */
  assign n4932_o = n4929_o | n4931_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:86  */
  assign n4934_o = n4803_o == 12'b001110111100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1791:86  */
  assign n4935_o = n4932_o | n4934_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:32  */
  assign n4937_o = n4803_o == 12'b001110111101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:32  */
  assign n4938_o = n4935_o | n4937_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:50  */
  assign n4940_o = n4803_o == 12'b001110111110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:50  */
  assign n4941_o = n4938_o | n4940_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:68  */
  assign n4943_o = n4803_o == 12'b001110111111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1792:68  */
  assign n4944_o = n4941_o | n4943_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1800:11  */
  assign n4946_o = n4803_o == 12'b001100100000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1812:11  */
  assign n4948_o = n4803_o == 12'b001100100011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1813:11  */
  assign n4950_o = n4803_o == 12'b001100100100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1814:11  */
  assign n4952_o = n4803_o == 12'b001100100101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1815:11  */
  assign n4954_o = n4803_o == 12'b001100100110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1816:11  */
  assign n4956_o = n4803_o == 12'b001100100111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1817:11  */
  assign n4958_o = n4803_o == 12'b001100101000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1818:11  */
  assign n4960_o = n4803_o == 12'b001100101001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1819:11  */
  assign n4962_o = n4803_o == 12'b001100101010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1820:11  */
  assign n4964_o = n4803_o == 12'b001100101011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1821:11  */
  assign n4966_o = n4803_o == 12'b001100101100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1822:11  */
  assign n4968_o = n4803_o == 12'b001100101101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1823:11  */
  assign n4970_o = n4803_o == 12'b001100101110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1824:11  */
  assign n4972_o = n4803_o == 12'b001100101111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1830:11  */
  assign n4974_o = n4803_o == 12'b101100000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1830:31  */
  assign n4976_o = n4803_o == 12'b110000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1830:31  */
  assign n4977_o = n4974_o | n4976_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1831:11  */
  assign n4979_o = n4803_o == 12'b101100000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1831:31  */
  assign n4981_o = n4803_o == 12'b110000000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1831:31  */
  assign n4982_o = n4979_o | n4981_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1832:11  */
  assign n4984_o = n4803_o == 12'b101100000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1833:11  */
  assign n4986_o = n4803_o == 12'b101100000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1834:11  */
  assign n4988_o = n4803_o == 12'b101100000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1835:11  */
  assign n4990_o = n4803_o == 12'b101100000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1836:11  */
  assign n4992_o = n4803_o == 12'b101100000111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1837:11  */
  assign n4994_o = n4803_o == 12'b101100001000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1838:11  */
  assign n4996_o = n4803_o == 12'b101100001001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1839:11  */
  assign n4998_o = n4803_o == 12'b101100001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1840:11  */
  assign n5000_o = n4803_o == 12'b101100001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1841:11  */
  assign n5002_o = n4803_o == 12'b101100001100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1842:11  */
  assign n5004_o = n4803_o == 12'b101100001101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1843:11  */
  assign n5006_o = n4803_o == 12'b101100001110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1844:11  */
  assign n5008_o = n4803_o == 12'b101100001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1847:11  */
  assign n5010_o = n4803_o == 12'b101110000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1847:32  */
  assign n5012_o = n4803_o == 12'b110010000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1847:32  */
  assign n5013_o = n5010_o | n5012_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1848:11  */
  assign n5015_o = n4803_o == 12'b101110000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1848:32  */
  assign n5017_o = n4803_o == 12'b110010000010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1848:32  */
  assign n5018_o = n5015_o | n5017_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1849:11  */
  assign n5020_o = n4803_o == 12'b101110000011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1850:11  */
  assign n5022_o = n4803_o == 12'b101110000100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1851:11  */
  assign n5024_o = n4803_o == 12'b101110000101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1852:11  */
  assign n5026_o = n4803_o == 12'b101110000110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1853:11  */
  assign n5028_o = n4803_o == 12'b101110000111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1854:11  */
  assign n5030_o = n4803_o == 12'b101110001000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1855:11  */
  assign n5032_o = n4803_o == 12'b101110001001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1856:11  */
  assign n5034_o = n4803_o == 12'b101110001010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1857:11  */
  assign n5036_o = n4803_o == 12'b101110001011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1858:11  */
  assign n5038_o = n4803_o == 12'b101110001100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1859:11  */
  assign n5040_o = n4803_o == 12'b101110001101;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1860:11  */
  assign n5042_o = n4803_o == 12'b101110001110;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1861:11  */
  assign n5044_o = n4803_o == 12'b101110001111;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1866:11  */
  assign n5047_o = n4803_o == 12'b111100010001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1867:11  */
  assign n5050_o = n4803_o == 12'b111100010010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1868:11  */
  assign n5053_o = n4803_o == 12'b111100010011;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1869:11  */
  assign n5056_o = n4803_o == 12'b111100010100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1875:11  */
  assign n5058_o = n4803_o == 12'b011110110000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1876:11  */
  assign n5060_o = n4803_o == 12'b011110110001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1877:11  */
  assign n5062_o = n4803_o == 12'b011110110010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1883:11  */
  assign n5064_o = n4803_o == 12'b011110100001;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1884:11  */
  assign n5066_o = n4803_o == 12'b011110100010;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1885:11  */
  assign n5068_o = n4803_o == 12'b011110100100;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1891:11  */
  assign n5132_o = n4803_o == 12'b111111000000;
  assign n5133_o = {n5132_o, n5068_o, n5066_o, n5064_o, n5062_o, n5060_o, n5058_o, n5056_o, n5053_o, n5050_o, n5047_o, n5044_o, n5042_o, n5040_o, n5038_o, n5036_o, n5034_o, n5032_o, n5030_o, n5028_o, n5026_o, n5024_o, n5022_o, n5020_o, n5018_o, n5013_o, n5008_o, n5006_o, n5004_o, n5002_o, n5000_o, n4998_o, n4996_o, n4994_o, n4992_o, n4990_o, n4988_o, n4986_o, n4984_o, n4982_o, n4977_o, n4972_o, n4970_o, n4968_o, n4966_o, n4964_o, n4962_o, n4960_o, n4958_o, n4956_o, n4954_o, n4952_o, n4950_o, n4948_o, n4946_o, n4944_o, n4885_o, n4882_o, n4876_o, n4873_o, n4869_o, n4864_o, n4861_o, n4859_o, n4856_o, n4850_o, n4834_o, n4822_o, n4811_o};
  assign n5134_o = n4857_o[0];
  assign n5135_o = n4862_o[0];
  assign n5136_o = n4867_o[0];
  assign n5137_o = n4871_o[0];
  assign n5138_o = n4874_o[0];
  assign n5139_o = n4883_o[0];
  assign n5140_o = xcsr_rdata_i[0];
  assign n5141_o = n5045_o[0];
  assign n5142_o = n5048_o[0];
  assign n5143_o = n5051_o[0];
  assign n5144_o = n5054_o[0];
  assign n5145_o = n4799_o[0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5146_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5146_o = n5144_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5146_o = n5143_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5146_o = n5142_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5146_o = n5141_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5146_o = n5140_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5146_o = n5139_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5146_o = n5138_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5146_o = n5137_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5146_o = n5136_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5146_o = n5135_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5146_o = n5134_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5146_o = n5145_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5146_o = n5145_o;
      default: n5146_o = n5145_o;
    endcase
  assign n5147_o = n4857_o[1];
  assign n5148_o = n4862_o[1];
  assign n5149_o = n4867_o[1];
  assign n5150_o = n4871_o[1];
  assign n5151_o = n4874_o[1];
  assign n5152_o = n4883_o[1];
  assign n5153_o = xcsr_rdata_i[1];
  assign n5154_o = n5045_o[1];
  assign n5155_o = n5048_o[1];
  assign n5156_o = n5051_o[1];
  assign n5157_o = n5054_o[1];
  assign n5158_o = n4799_o[1];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5159_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5159_o = n5157_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5159_o = n5156_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5159_o = n5155_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5159_o = n5154_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5159_o = n5153_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5159_o = n5152_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5159_o = n5151_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5159_o = n5150_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5159_o = n5149_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5159_o = n5148_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5159_o = n5147_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5159_o = 1'b0;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5159_o = n5158_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5159_o = n5158_o;
      default: n5159_o = n5158_o;
    endcase
  assign n5160_o = n4857_o[2];
  assign n5161_o = n4862_o[2];
  assign n5162_o = n4867_o[2];
  assign n5163_o = n4871_o[2];
  assign n5164_o = n4874_o[2];
  assign n5165_o = n4883_o[2];
  assign n5166_o = xcsr_rdata_i[2];
  assign n5167_o = n5045_o[2];
  assign n5168_o = n5048_o[2];
  assign n5169_o = n5051_o[2];
  assign n5170_o = n5054_o[2];
  assign n5171_o = n4799_o[2];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5172_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5172_o = n5170_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5172_o = n5169_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5172_o = n5168_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5172_o = n5167_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5172_o = n5166_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5172_o = n5165_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5172_o = n5164_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5172_o = n5163_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5172_o = n5162_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5172_o = n5161_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5172_o = n5160_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5172_o = 1'b0;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5172_o = n5171_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5172_o = n5171_o;
      default: n5172_o = n5171_o;
    endcase
  assign n5173_o = n4857_o[3];
  assign n5174_o = n4862_o[3];
  assign n5175_o = n4867_o[3];
  assign n5176_o = n4871_o[3];
  assign n5177_o = n4874_o[3];
  assign n5178_o = n4883_o[3];
  assign n5179_o = xcsr_rdata_i[3];
  assign n5180_o = n5045_o[3];
  assign n5181_o = n5048_o[3];
  assign n5182_o = n5051_o[3];
  assign n5183_o = n5054_o[3];
  assign n5184_o = n4799_o[3];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5185_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5185_o = n5183_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5185_o = n5182_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5185_o = n5181_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5185_o = n5180_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5185_o = n5179_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5185_o = n5178_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5185_o = n4877_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5185_o = n5177_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5185_o = n5176_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5185_o = n5175_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5185_o = n5174_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5185_o = n5173_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5185_o = n4851_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5185_o = n4823_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5185_o = n5184_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5185_o = n5184_o;
      default: n5185_o = n5184_o;
    endcase
  assign n5186_o = n4857_o[4];
  assign n5187_o = n4862_o[4];
  assign n5188_o = n4867_o[4];
  assign n5189_o = n4871_o[4];
  assign n5190_o = n4874_o[4];
  assign n5191_o = n4883_o[4];
  assign n5192_o = xcsr_rdata_i[4];
  assign n5193_o = n5045_o[4];
  assign n5194_o = n5048_o[4];
  assign n5195_o = n5051_o[4];
  assign n5196_o = n5054_o[4];
  assign n5197_o = n4799_o[4];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5198_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5198_o = n5196_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5198_o = n5195_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5198_o = n5194_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5198_o = n5193_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5198_o = n5192_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5198_o = n5191_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5198_o = n5190_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5198_o = n5189_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5198_o = n5188_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5198_o = n5187_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5198_o = n5186_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5198_o = 1'b0;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5198_o = n5197_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5198_o = n5197_o;
      default: n5198_o = n5197_o;
    endcase
  assign n5199_o = n4857_o[5];
  assign n5200_o = n4862_o[5];
  assign n5201_o = n4867_o[5];
  assign n5202_o = n4874_o[5];
  assign n5203_o = n4883_o[5];
  assign n5204_o = xcsr_rdata_i[5];
  assign n5205_o = n5045_o[5];
  assign n5206_o = n5051_o[5];
  assign n5207_o = n5054_o[5];
  assign n5208_o = n4799_o[5];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5209_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5209_o = n5207_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5209_o = n5206_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5209_o = n5205_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5209_o = n5204_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5209_o = n5203_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5209_o = n5202_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5209_o = n5201_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5209_o = n5200_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5209_o = n5199_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5209_o = n5208_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5209_o = n5208_o;
      default: n5209_o = n5208_o;
    endcase
  assign n5210_o = n4857_o[6];
  assign n5211_o = n4862_o[6];
  assign n5212_o = n4867_o[6];
  assign n5213_o = n4874_o[6];
  assign n5214_o = n4883_o[6];
  assign n5215_o = xcsr_rdata_i[6];
  assign n5216_o = n5045_o[6];
  assign n5217_o = n5051_o[6];
  assign n5218_o = n5054_o[6];
  assign n5219_o = n4799_o[6];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5220_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5220_o = n5218_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5220_o = n5217_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5220_o = n5216_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5220_o = n5215_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5220_o = n5214_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5220_o = n5213_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5220_o = n5212_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5220_o = n5211_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5220_o = n5210_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5220_o = n5219_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5220_o = n5219_o;
      default: n5220_o = n5219_o;
    endcase
  assign n5221_o = n4857_o[7];
  assign n5222_o = n4862_o[7];
  assign n5223_o = n4867_o[7];
  assign n5224_o = n4874_o[7];
  assign n5225_o = n4883_o[7];
  assign n5226_o = xcsr_rdata_i[7];
  assign n5227_o = n5045_o[7];
  assign n5228_o = n5051_o[7];
  assign n5229_o = n5054_o[7];
  assign n5230_o = n4799_o[7];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5231_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5231_o = n5229_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5231_o = n5228_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5231_o = n5227_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5231_o = n5226_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5231_o = n5225_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5231_o = n4878_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5231_o = n5224_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5231_o = n5223_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5231_o = n5222_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5231_o = n5221_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5231_o = n4852_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5231_o = n4824_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5231_o = n5230_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5231_o = n5230_o;
      default: n5231_o = n5230_o;
    endcase
  assign n5232_o = n4857_o[8];
  assign n5233_o = n4862_o[8];
  assign n5234_o = n4867_o[8];
  assign n5235_o = n4874_o[8];
  assign n5236_o = n4883_o[8];
  assign n5237_o = xcsr_rdata_i[8];
  assign n5238_o = n5045_o[8];
  assign n5239_o = n5051_o[8];
  assign n5240_o = n5054_o[8];
  assign n5241_o = n4799_o[8];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5242_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5242_o = n5240_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5242_o = n5239_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5242_o = n5238_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5242_o = n5237_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5242_o = n5236_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5242_o = n5235_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5242_o = n5234_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5242_o = n5233_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5242_o = n5232_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5242_o = 1'b1;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5242_o = n5241_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5242_o = n5241_o;
      default: n5242_o = n5241_o;
    endcase
  assign n5243_o = n4857_o[9];
  assign n5244_o = n4862_o[9];
  assign n5245_o = n4867_o[9];
  assign n5246_o = n4874_o[9];
  assign n5247_o = n4883_o[9];
  assign n5248_o = xcsr_rdata_i[9];
  assign n5249_o = n5045_o[9];
  assign n5250_o = n5051_o[9];
  assign n5251_o = n5054_o[9];
  assign n5252_o = n4799_o[9];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5253_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5253_o = n5251_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5253_o = n5250_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5253_o = n5249_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5253_o = n5248_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5253_o = n5247_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5253_o = n5246_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5253_o = n5245_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5253_o = n5244_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5253_o = n5243_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5253_o = n5252_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5253_o = n5252_o;
      default: n5253_o = n5252_o;
    endcase
  assign n5254_o = n4857_o[10];
  assign n5255_o = n4862_o[10];
  assign n5256_o = n4867_o[10];
  assign n5257_o = n4874_o[10];
  assign n5258_o = n4883_o[10];
  assign n5259_o = xcsr_rdata_i[10];
  assign n5260_o = n5045_o[10];
  assign n5261_o = n5051_o[10];
  assign n5262_o = n4799_o[10];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5263_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5263_o = n5261_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5263_o = n5260_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5263_o = n5259_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5263_o = n5258_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5263_o = n5257_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5263_o = n5256_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5263_o = n5255_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5263_o = n5254_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5263_o = n5262_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5263_o = n5262_o;
      default: n5263_o = n5262_o;
    endcase
  assign n5264_o = n4827_o[0];
  assign n5265_o = n4857_o[11];
  assign n5266_o = n4862_o[11];
  assign n5267_o = n4867_o[11];
  assign n5268_o = n4874_o[11];
  assign n5269_o = n4883_o[11];
  assign n5270_o = xcsr_rdata_i[11];
  assign n5271_o = n5045_o[11];
  assign n5272_o = n5051_o[11];
  assign n5273_o = n4799_o[11];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5274_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5274_o = n5272_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5274_o = n5271_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5274_o = n5270_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5274_o = n5269_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5274_o = n4879_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5274_o = n5268_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5274_o = n5267_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5274_o = n5266_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5274_o = n5265_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5274_o = n4853_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5274_o = n5264_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5274_o = n5273_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5274_o = n5273_o;
      default: n5274_o = n5273_o;
    endcase
  assign n5275_o = n4827_o[1];
  assign n5276_o = n4857_o[12];
  assign n5277_o = n4862_o[12];
  assign n5278_o = n4867_o[12];
  assign n5279_o = n4874_o[12];
  assign n5280_o = n4883_o[12];
  assign n5281_o = xcsr_rdata_i[12];
  assign n5282_o = n5045_o[12];
  assign n5283_o = n5051_o[12];
  assign n5284_o = n4799_o[12];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5285_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5285_o = n5283_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5285_o = n5282_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5285_o = n5281_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5285_o = n5280_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5285_o = n5279_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5285_o = n5278_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5285_o = n5277_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5285_o = n5276_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5285_o = 1'b0;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5285_o = n5275_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5285_o = n5284_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5285_o = n5284_o;
      default: n5285_o = n5284_o;
    endcase
  assign n5286_o = n4857_o[13];
  assign n5287_o = n4862_o[13];
  assign n5288_o = n4867_o[13];
  assign n5289_o = n4874_o[13];
  assign n5290_o = n4883_o[13];
  assign n5291_o = xcsr_rdata_i[13];
  assign n5292_o = n5045_o[13];
  assign n5293_o = n5051_o[13];
  assign n5294_o = n4799_o[13];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5295_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5295_o = n5293_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5295_o = n5292_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5295_o = n5291_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5295_o = n5290_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5295_o = n5289_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5295_o = n5288_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5295_o = n5287_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5295_o = n5286_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5295_o = n5294_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5295_o = n5294_o;
      default: n5295_o = n5294_o;
    endcase
  assign n5296_o = n4857_o[14];
  assign n5297_o = n4862_o[14];
  assign n5298_o = n4867_o[14];
  assign n5299_o = n4874_o[14];
  assign n5300_o = n4883_o[14];
  assign n5301_o = xcsr_rdata_i[14];
  assign n5302_o = n5045_o[14];
  assign n5303_o = n5051_o[14];
  assign n5304_o = n4799_o[14];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5305_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5305_o = n5303_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5305_o = n5302_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5305_o = n5301_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5305_o = n5300_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5305_o = n5299_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5305_o = n5298_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5305_o = n5297_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5305_o = n5296_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5305_o = n5304_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5305_o = n5304_o;
      default: n5305_o = n5304_o;
    endcase
  assign n5306_o = n4857_o[15];
  assign n5307_o = n4862_o[15];
  assign n5308_o = n4867_o[15];
  assign n5309_o = n4874_o[15];
  assign n5310_o = n4883_o[15];
  assign n5311_o = xcsr_rdata_i[15];
  assign n5312_o = n5045_o[15];
  assign n5313_o = n5051_o[15];
  assign n5314_o = n4799_o[15];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5315_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5315_o = n5313_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5315_o = n5312_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5315_o = n5311_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5315_o = n5310_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5315_o = n5309_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5315_o = n5308_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5315_o = n5307_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5315_o = n5306_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5315_o = n5314_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5315_o = n5314_o;
      default: n5315_o = n5314_o;
    endcase
  assign n5316_o = n4854_o[0];
  assign n5317_o = n4857_o[16];
  assign n5318_o = n4862_o[16];
  assign n5319_o = n4867_o[16];
  assign n5320_o = n4874_o[16];
  assign n5321_o = n4880_o[0];
  assign n5322_o = n4883_o[16];
  assign n5323_o = xcsr_rdata_i[16];
  assign n5324_o = n5045_o[16];
  assign n5325_o = n5051_o[16];
  assign n5326_o = n4799_o[16];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5327_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5327_o = n5325_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5327_o = n5324_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5327_o = n5323_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5327_o = n5322_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5327_o = n5321_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5327_o = n5320_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5327_o = n5319_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5327_o = n5318_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5327_o = n5317_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5327_o = n5316_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5327_o = n5326_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5327_o = n5326_o;
      default: n5327_o = n5326_o;
    endcase
  assign n5328_o = n4854_o[1];
  assign n5329_o = n4857_o[17];
  assign n5330_o = n4862_o[17];
  assign n5331_o = n4867_o[17];
  assign n5332_o = n4874_o[17];
  assign n5333_o = n4880_o[1];
  assign n5334_o = n4883_o[17];
  assign n5335_o = xcsr_rdata_i[17];
  assign n5336_o = n5045_o[17];
  assign n5337_o = n5051_o[17];
  assign n5338_o = n4799_o[17];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5339_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5339_o = n5337_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5339_o = n5336_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5339_o = n5335_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5339_o = n5334_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5339_o = n5333_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5339_o = n5332_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5339_o = n5331_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5339_o = n5330_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5339_o = n5329_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5339_o = n5328_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5339_o = n4828_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5339_o = n5338_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5339_o = n5338_o;
      default: n5339_o = n5338_o;
    endcase
  assign n5340_o = n4854_o[2];
  assign n5341_o = n4857_o[18];
  assign n5342_o = n4862_o[18];
  assign n5343_o = n4867_o[18];
  assign n5344_o = n4874_o[18];
  assign n5345_o = n4880_o[2];
  assign n5346_o = n4883_o[18];
  assign n5347_o = xcsr_rdata_i[18];
  assign n5348_o = n5045_o[18];
  assign n5349_o = n5051_o[18];
  assign n5350_o = n4799_o[18];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5351_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5351_o = n5349_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5351_o = n5348_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5351_o = n5347_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5351_o = n5346_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5351_o = n5345_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5351_o = n5344_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5351_o = n5343_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5351_o = n5342_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5351_o = n5341_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5351_o = n5340_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5351_o = n5350_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5351_o = n5350_o;
      default: n5351_o = n5350_o;
    endcase
  assign n5352_o = n4854_o[3];
  assign n5353_o = n4857_o[19];
  assign n5354_o = n4862_o[19];
  assign n5355_o = n4867_o[19];
  assign n5356_o = n4874_o[19];
  assign n5357_o = n4880_o[3];
  assign n5358_o = n4883_o[19];
  assign n5359_o = xcsr_rdata_i[19];
  assign n5360_o = n5045_o[19];
  assign n5361_o = n5051_o[19];
  assign n5362_o = n4799_o[19];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5363_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5363_o = n5361_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5363_o = n5360_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5363_o = n5359_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5363_o = n5358_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5363_o = n5357_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5363_o = n5356_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5363_o = n5355_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5363_o = n5354_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5363_o = n5353_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5363_o = n5352_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5363_o = n5362_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5363_o = n5362_o;
      default: n5363_o = n5362_o;
    endcase
  assign n5364_o = n4854_o[4];
  assign n5365_o = n4857_o[20];
  assign n5366_o = n4862_o[20];
  assign n5367_o = n4867_o[20];
  assign n5368_o = n4874_o[20];
  assign n5369_o = n4880_o[4];
  assign n5370_o = n4883_o[20];
  assign n5371_o = xcsr_rdata_i[20];
  assign n5372_o = n5045_o[20];
  assign n5373_o = n5051_o[20];
  assign n5374_o = n4799_o[20];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5375_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5375_o = n5373_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5375_o = n5372_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5375_o = n5371_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5375_o = n5370_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5375_o = n5369_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5375_o = n5368_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5375_o = n5367_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5375_o = n5366_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5375_o = n5365_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5375_o = n5364_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5375_o = 1'b0;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5375_o = n5374_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5375_o = n5374_o;
      default: n5375_o = n5374_o;
    endcase
  assign n5376_o = n4854_o[5];
  assign n5377_o = n4857_o[21];
  assign n5378_o = n4862_o[21];
  assign n5379_o = n4867_o[21];
  assign n5380_o = n4874_o[21];
  assign n5381_o = n4880_o[5];
  assign n5382_o = n4883_o[21];
  assign n5383_o = xcsr_rdata_i[21];
  assign n5384_o = n5045_o[21];
  assign n5385_o = n5051_o[21];
  assign n5386_o = n4799_o[21];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5387_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5387_o = n5385_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5387_o = n5384_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5387_o = n5383_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5387_o = n5382_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5387_o = n5381_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5387_o = n5380_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5387_o = n5379_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5387_o = n5378_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5387_o = n5377_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5387_o = n5376_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5387_o = n4832_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5387_o = n5386_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5387_o = n5386_o;
      default: n5387_o = n5386_o;
    endcase
  assign n5388_o = n4854_o[6];
  assign n5389_o = n4857_o[22];
  assign n5390_o = n4862_o[22];
  assign n5391_o = n4867_o[22];
  assign n5392_o = n4874_o[22];
  assign n5393_o = n4880_o[6];
  assign n5394_o = n4883_o[22];
  assign n5395_o = xcsr_rdata_i[22];
  assign n5396_o = n5045_o[22];
  assign n5397_o = n5051_o[22];
  assign n5398_o = n4799_o[22];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5399_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5399_o = n5397_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5399_o = n5396_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5399_o = n5395_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5399_o = n5394_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5399_o = n5393_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5399_o = n5392_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5399_o = n5391_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5399_o = n5390_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5399_o = n5389_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5399_o = n5388_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5399_o = n5398_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5399_o = n5398_o;
      default: n5399_o = n5398_o;
    endcase
  assign n5400_o = n4854_o[7];
  assign n5401_o = n4857_o[23];
  assign n5402_o = n4862_o[23];
  assign n5403_o = n4867_o[23];
  assign n5404_o = n4874_o[23];
  assign n5405_o = n4880_o[7];
  assign n5406_o = n4883_o[23];
  assign n5407_o = xcsr_rdata_i[23];
  assign n5408_o = n5045_o[23];
  assign n5409_o = n5051_o[23];
  assign n5410_o = n4799_o[23];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5411_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5411_o = n5409_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5411_o = n5408_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5411_o = n5407_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5411_o = n5406_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5411_o = n5405_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5411_o = n5404_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5411_o = n5403_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5411_o = n5402_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5411_o = n5401_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5411_o = n5400_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5411_o = 1'b1;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5411_o = n5410_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5411_o = n5410_o;
      default: n5411_o = n5410_o;
    endcase
  assign n5412_o = n4854_o[8];
  assign n5413_o = n4857_o[24];
  assign n5414_o = n4862_o[24];
  assign n5415_o = n4867_o[24];
  assign n5416_o = n4874_o[24];
  assign n5417_o = n4880_o[8];
  assign n5418_o = n4883_o[24];
  assign n5419_o = xcsr_rdata_i[24];
  assign n5420_o = n5045_o[24];
  assign n5421_o = n5051_o[24];
  assign n5422_o = n4799_o[24];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5423_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5423_o = n5421_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5423_o = n5420_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5423_o = n5419_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5423_o = n5418_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5423_o = n5417_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5423_o = n5416_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5423_o = n5415_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5423_o = n5414_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5423_o = n5413_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5423_o = n5412_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5423_o = n5422_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5423_o = n5422_o;
      default: n5423_o = n5422_o;
    endcase
  assign n5424_o = n4854_o[9];
  assign n5425_o = n4857_o[25];
  assign n5426_o = n4862_o[25];
  assign n5427_o = n4867_o[25];
  assign n5428_o = n4874_o[25];
  assign n5429_o = n4880_o[9];
  assign n5430_o = n4883_o[25];
  assign n5431_o = xcsr_rdata_i[25];
  assign n5432_o = n5045_o[25];
  assign n5433_o = n5051_o[25];
  assign n5434_o = n4799_o[25];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5435_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5435_o = n5433_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5435_o = n5432_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5435_o = n5431_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5435_o = n5430_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5435_o = n5429_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5435_o = n5428_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5435_o = n5427_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5435_o = n5426_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5435_o = n5425_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5435_o = n5424_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5435_o = n5434_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5435_o = n5434_o;
      default: n5435_o = n5434_o;
    endcase
  assign n5436_o = n4854_o[10];
  assign n5437_o = n4857_o[26];
  assign n5438_o = n4862_o[26];
  assign n5439_o = n4867_o[26];
  assign n5440_o = n4874_o[26];
  assign n5441_o = n4880_o[10];
  assign n5442_o = n4883_o[26];
  assign n5443_o = xcsr_rdata_i[26];
  assign n5444_o = n5045_o[26];
  assign n5445_o = n5051_o[26];
  assign n5446_o = n4799_o[26];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5447_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5447_o = n5445_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5447_o = n5444_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5447_o = n5443_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5447_o = n5442_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5447_o = n5441_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5447_o = n5440_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5447_o = n5439_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5447_o = n5438_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5447_o = n5437_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5447_o = n5436_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5447_o = n5446_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5447_o = n5446_o;
      default: n5447_o = n5446_o;
    endcase
  assign n5448_o = n4854_o[11];
  assign n5449_o = n4857_o[27];
  assign n5450_o = n4862_o[27];
  assign n5451_o = n4867_o[27];
  assign n5452_o = n4874_o[27];
  assign n5453_o = n4880_o[11];
  assign n5454_o = n4883_o[27];
  assign n5455_o = xcsr_rdata_i[27];
  assign n5456_o = n5045_o[27];
  assign n5457_o = n5051_o[27];
  assign n5458_o = n4799_o[27];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5459_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5459_o = n5457_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5459_o = n5456_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5459_o = n5455_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5459_o = n5454_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5459_o = n5453_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5459_o = n5452_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5459_o = n5451_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5459_o = n5450_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5459_o = n5449_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5459_o = n5448_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5459_o = n5458_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5459_o = n5458_o;
      default: n5459_o = n5458_o;
    endcase
  assign n5460_o = n4854_o[12];
  assign n5461_o = n4857_o[28];
  assign n5462_o = n4862_o[28];
  assign n5463_o = n4867_o[28];
  assign n5464_o = n4874_o[28];
  assign n5465_o = n4880_o[12];
  assign n5466_o = n4883_o[28];
  assign n5467_o = xcsr_rdata_i[28];
  assign n5468_o = n5045_o[28];
  assign n5469_o = n5051_o[28];
  assign n5470_o = n4799_o[28];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5471_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5471_o = n5469_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5471_o = n5468_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5471_o = n5467_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5471_o = n5466_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5471_o = n5465_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5471_o = n5464_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5471_o = n5463_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5471_o = n5462_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5471_o = n5461_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5471_o = n5460_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5471_o = n5470_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5471_o = n5470_o;
      default: n5471_o = n5470_o;
    endcase
  assign n5472_o = n4854_o[13];
  assign n5473_o = n4857_o[29];
  assign n5474_o = n4862_o[29];
  assign n5475_o = n4867_o[29];
  assign n5476_o = n4874_o[29];
  assign n5477_o = n4880_o[13];
  assign n5478_o = n4883_o[29];
  assign n5479_o = xcsr_rdata_i[29];
  assign n5480_o = n5045_o[29];
  assign n5481_o = n5051_o[29];
  assign n5482_o = n4799_o[29];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5483_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5483_o = n5481_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5483_o = n5480_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5483_o = n5479_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5483_o = n5478_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5483_o = n5477_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5483_o = n5476_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5483_o = n5475_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5483_o = n5474_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5483_o = n5473_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5483_o = n5472_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5483_o = n5482_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5483_o = n5482_o;
      default: n5483_o = n5482_o;
    endcase
  assign n5484_o = n4848_o[0];
  assign n5485_o = n4854_o[14];
  assign n5486_o = n4857_o[30];
  assign n5487_o = n4862_o[30];
  assign n5488_o = n4867_o[30];
  assign n5489_o = n4874_o[30];
  assign n5490_o = n4880_o[14];
  assign n5491_o = n4883_o[30];
  assign n5492_o = xcsr_rdata_i[30];
  assign n5493_o = n5045_o[30];
  assign n5494_o = n5051_o[30];
  assign n5495_o = n4799_o[30];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5496_o = 1'b1;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5496_o = n5494_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5496_o = n5493_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5496_o = n5492_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5496_o = n5491_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5496_o = n5490_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5496_o = n5489_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5496_o = n5488_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5496_o = n5487_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5496_o = n5486_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5496_o = n5485_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5496_o = n5484_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5496_o = n5495_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5496_o = n5495_o;
      default: n5496_o = n5495_o;
    endcase
  assign n5497_o = n4848_o[1];
  assign n5498_o = n4854_o[15];
  assign n5499_o = n4857_o[31];
  assign n5500_o = n4862_o[31];
  assign n5501_o = n4867_o[31];
  assign n5502_o = n4874_o[31];
  assign n5503_o = n4880_o[15];
  assign n5504_o = n4883_o[31];
  assign n5505_o = xcsr_rdata_i[31];
  assign n5506_o = n5045_o[31];
  assign n5507_o = n5051_o[31];
  assign n5508_o = n4799_o[31];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1699:9  */
  always @*
    case (n5133_o)
      69'b100000000000000000000000000000000000000000000000000000000000000000000: n5509_o = 1'b0;
      69'b010000000000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b001000000000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000100000000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000010000000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000001000000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000100000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000010000000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000001000000000000000000000000000000000000000000000000000000000000: n5509_o = n5507_o;
      69'b000000000100000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000010000000000000000000000000000000000000000000000000000000000: n5509_o = n5506_o;
      69'b000000000001000000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000100000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000010000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000001000000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000100000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000010000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000001000000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000100000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000010000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000001000000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000100000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000010000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000001000000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000100000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000010000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000001000000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000100000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000010000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000001000000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000100000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000010000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000001000000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000100000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000010000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000001000000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000100000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000010000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000001000000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000100000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000010000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000001000000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000100000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000010000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000001000000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000100000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000010000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000001000000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000100000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000010000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000001000000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000100000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000010000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000001000000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000000100000000000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000000010000000000000: n5509_o = n5505_o;
      69'b000000000000000000000000000000000000000000000000000000001000000000000: n5509_o = n5504_o;
      69'b000000000000000000000000000000000000000000000000000000000100000000000: n5509_o = n5503_o;
      69'b000000000000000000000000000000000000000000000000000000000010000000000: n5509_o = n5502_o;
      69'b000000000000000000000000000000000000000000000000000000000001000000000: n5509_o = n4870_o;
      69'b000000000000000000000000000000000000000000000000000000000000100000000: n5509_o = n5501_o;
      69'b000000000000000000000000000000000000000000000000000000000000010000000: n5509_o = n5500_o;
      69'b000000000000000000000000000000000000000000000000000000000000001000000: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000000000000000100000: n5509_o = n5499_o;
      69'b000000000000000000000000000000000000000000000000000000000000000010000: n5509_o = n5498_o;
      69'b000000000000000000000000000000000000000000000000000000000000000001000: n5509_o = n5497_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000100: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000010: n5509_o = n5508_o;
      69'b000000000000000000000000000000000000000000000000000000000000000000001: n5509_o = n5508_o;
      default: n5509_o = n5508_o;
    endcase
  assign n5510_o = {n5509_o, n5496_o, n5483_o, n5471_o, n5459_o, n5447_o, n5435_o, n5423_o, n5411_o, n5399_o, n5387_o, n5375_o, n5363_o, n5351_o, n5339_o, n5327_o, n5315_o, n5305_o, n5295_o, n5285_o, n5274_o, n5263_o, n5253_o, n5242_o, n5231_o, n5220_o, n5209_o, n5198_o, n5185_o, n5172_o, n5159_o, n5146_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1698:7  */
  assign n5511_o = n4802_o ? n5510_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1940:22  */
  assign n5516_o = csr[109:78];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2140:36  */
  assign n6301_o = csr[320];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2143:36  */
  assign n6304_o = csr[321];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2143:49  */
  assign n6306_o = 1'b0 ? n6304_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2147:36  */
  assign n6311_o = csr[326:324];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2151:36  */
  assign n6315_o = csr[322];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2152:47  */
  assign n6316_o = csr[323];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2152:47  */
  assign n6317_o = csr[323];
  assign n6318_o = {n6316_o, n6317_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2194:38  */
  assign n6322_o = csr[425];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2203:46  */
  assign n6330_o = csr[424];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2203:40  */
  assign n6332_o = {3'b000, n6330_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:2210:38  */
  assign n6340_o = csr[423];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:368:5  */
  always @(posedge clk_i or posedge n2575_o)
    if (n2575_o)
      n6343_q <= 1'b0;
    else
      n6343_q <= n2633_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:368:5  */
  always @(posedge clk_i or posedge n2575_o)
    if (n2575_o)
      n6344_q <= n2639_o;
    else
      n6344_q <= n2634_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:363:5  */
  assign n6345_o = {n6343_q, n2658_o, n3306_o, n6344_q};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:363:5  */
  assign n6346_o = {prefetch_buffer_n2_prefetch_buffer_inst_avail_o, prefetch_buffer_n1_prefetch_buffer_inst_avail_o, prefetch_buffer_n2_prefetch_buffer_inst_free_o, prefetch_buffer_n1_prefetch_buffer_inst_free_o, n2728_o, n2725_o, n2683_o, n2675_o, prefetch_buffer_n1_prefetch_buffer_inst_rdata_o, prefetch_buffer_n2_prefetch_buffer_inst_rdata_o, n2661_o, n2664_o};
  assign n6347_o = {n3307_o, n2715_o, n2722_o, 32'b00000000000000000000000000000000, 16'b0000000000000000, 1'b0, 1'b0, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:614:5  */
  always @(posedge clk_i or posedge n2862_o)
    if (n2862_o)
      n6348_q <= n2872_o;
    else
      n6348_q <= exe_engine_nxt;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:606:5  */
  assign n6349_o = {n3312_o, n3311_o, n3310_o, n3308_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:947:5  */
  always @(posedge clk_i or posedge n3385_o)
    if (n3385_o)
      n6350_q <= 10'b0000000000;
    else
      n6350_q <= n3393_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1345:5  */
  always @(posedge clk_aux_i or posedge n4451_o)
    if (n4451_o)
      n6351_q <= 1'b0;
    else
      n6351_q <= n4465_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1297:5  */
  always @(posedge clk_i or posedge n4278_o)
    if (n4278_o)
      n6352_q <= 1'b0;
    else
      n6352_q <= n4317_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1297:5  */
  always @(posedge clk_i or posedge n4278_o)
    if (n4278_o)
      n6353_q <= 1'b0;
    else
      n6353_q <= n4308_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1244:5  */
  always @(posedge clk_i or posedge n4159_o)
    if (n4159_o)
      n6354_q <= 7'b0000000;
    else
      n6354_q <= n4268_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1196:5  */
  always @(posedge clk_aux_i or posedge n4000_o)
    if (n4000_o)
      n6355_q <= n4155_o;
    else
      n6355_q <= n4152_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1149:5  */
  always @(posedge clk_i or posedge n3920_o)
    if (n3920_o)
      n6356_q <= 11'b00000000000;
    else
      n6356_q <= n3994_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1147:5  */
  assign n6357_o = {1'b0, n3318_o, n3917_o, n3316_o, n3315_o, n4524_o, n3314_o, n6352_q, n3313_o, n6353_q, n4275_o, n6354_q, n4448_o, n4434_o, n4422_o, n6355_q, n4357_o, n6356_q};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:614:5  */
  always @(posedge clk_i or posedge n2862_o)
    if (n2862_o)
      n6358_q <= 58'b0000000000000000000000000000000000000000000000000000000000;
    else
      n6358_q <= ctrl_nxt;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:606:5  */
  assign n6359_o = {n3346_o, n3338_o, n3347_o, n2959_o, n3336_o, n3334_o, n3332_o, n3330_o, n2913_o, n3328_o, n3327_o, n3326_o, n3324_o, n3322_o, n3341_o, n3320_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1696:5  */
  always @(posedge clk_i or posedge n4796_o)
    if (n4796_o)
      n6360_q <= 32'b00000000000000000000000000000000;
    else
      n6360_q <= n5511_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1433:5  */
  always @(posedge clk_i or posedge n4569_o)
    if (n4569_o)
      n6361_q <= 32'b00000000000000000000000000000000;
    else
      n6361_q <= 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1433:5  */
  always @(posedge clk_i or posedge n4569_o)
    if (n4569_o)
      n6362_q <= n4784_o;
    else
      n6362_q <= n4771_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1433:5  */
  always @(posedge clk_i or posedge n4569_o)
    if (n4569_o)
      n6363_q <= n4783_o;
    else
      n6363_q <= n4770_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1433:5  */
  always @(posedge clk_i or posedge n4569_o)
    if (n4569_o)
      n6364_q <= n4782_o;
    else
      n6364_q <= n4769_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1433:5  */
  always @(posedge clk_i or posedge n4569_o)
    if (n4569_o)
      n6365_q <= 1'b0;
    else
      n6365_q <= n4605_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1370:5  */
  assign n6366_o = csr[11:0];
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1370:5  */
  assign n6367_o = n4530_o ? n4531_o : n6366_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1370:5  */
  always @(posedge clk_i or posedge n4526_o)
    if (n4526_o)
      n6368_q <= 12'b000000000000;
    else
      n6368_q <= n6367_o;
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1368:5  */
  assign n6369_o = {n6361_q, 4'b0110, n6322_o, 1'b0, 1'b0, 1'b0, 1'b0, hw_trigger_fired, 1'b0, 2'b00, 3'b000, n6332_o, 1'b0, 4'b0000, 1'b1, 1'b0, 1'b0, 1'b0, n6340_o, 1'b0, 1'b0, n6362_q, 4'b0100, 12'b000000000000, n6301_o, 1'b0, 1'b0, n6306_o, 1'b0, 1'b1, 1'b0, n6311_o, 1'b0, 1'b1, 1'b0, n6315_o, n6318_o, n6363_q, n4793_o, n6364_q, n6360_q, n4558_o, n4540_o, n3348_o, n6365_q, n6368_q};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1955:7  */
  assign n6382_o = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1955:7  */
  assign n6383_o = {n3718_o, n3736_o, n3748_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1955:7  */
  assign n6384_o = {n2569_o, n2572_o, n2571_o, n2570_o, n2554_o, n2514_o, n2474_o, n2473_o, n2568_o, n2555_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1955:7  */
  assign n6385_o = {n3383_o, n3382_o, sleep_mode, n3381_o, opcode, n3380_o, n3379_o, n3377_o, n3374_o, n3372_o, n3367_o, n3366_o, n3365_o, n3364_o, n3363_o, n3362_o, n3361_o, n3360_o, n3359_o, n3358_o, n3357_o, n3356_o, n3355_o, n3354_o, n3353_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:1955:7  */
  assign n6386_o = {n2693_o, sleep_mode, n2692_o, 4'b0000, 1'b0, n2685_o, 1'b1, 1'b0, n2654_o, 4'b0000, 32'b00000000000000000000000000000000, n2645_o};
  /* ../neorv32/rtl/core/neorv32_cpu_control.vhd:558:5  */
  always @(posedge clk_i or posedge n2730_o)
    if (n2730_o)
      n6387_q <= 32'b00000000000000000000000000000000;
    else
      n6387_q <= n2841_o;
endmodule

module neorv32_sysinfo_1_100000000_0_524288_262144_4_64_4_64_64_32_8_256_c3da06c14e11f6d4957ae578f082e3ba386eab79
  (input  clk_i,
   input  rstn_i,
   input  [31:0] bus_req_i_addr,
   input  [31:0] bus_req_i_data,
   input  [3:0] bus_req_i_ben,
   input  bus_req_i_stb,
   input  bus_req_i_rw,
   input  bus_req_i_src,
   input  bus_req_i_priv,
   input  bus_req_i_amo,
   input  [3:0] bus_req_i_amoop,
   input  bus_req_i_fence,
   input  bus_req_i_sleep,
   input  bus_req_i_debug,
   output [31:0] bus_rsp_o_data,
   output bus_rsp_o_ack,
   output bus_rsp_o_err);
  wire [79:0] n2186_o;
  wire [31:0] n2188_o;
  wire n2189_o;
  wire n2190_o;
  wire [127:0] sysinfo;
  wire [1:0] buf_adr;
  wire buf_ack;
  wire n2192_o;
  wire n2195_o;
  wire n2196_o;
  wire n2197_o;
  wire [1:0] n2198_o;
  wire n2200_o;
  wire n2201_o;
  wire [31:0] n2202_o;
  wire n2217_o;
  wire n2221_o;
  wire n2225_o;
  wire n2229_o;
  wire n2233_o;
  wire n2237_o;
  wire n2241_o;
  wire n2246_o;
  wire n2250_o;
  wire n2254_o;
  wire n2258_o;
  wire n2262_o;
  wire n2266_o;
  wire n2270_o;
  wire n2274_o;
  wire n2278_o;
  wire n2282_o;
  wire n2286_o;
  wire n2290_o;
  wire n2294_o;
  wire n2298_o;
  wire n2302_o;
  wire n2306_o;
  wire n2310_o;
  wire n2314_o;
  wire n2318_o;
  wire n2322_o;
  wire n2326_o;
  wire n2330_o;
  wire n2334_o;
  wire n2338_o;
  wire [3:0] n2343_o;
  wire [3:0] n2348_o;
  wire [3:0] n2353_o;
  wire [3:0] n2358_o;
  wire [3:0] n2362_o;
  wire [3:0] n2366_o;
  wire [3:0] n2370_o;
  wire [3:0] n2374_o;
  wire n2377_o;
  wire n2379_o;
  wire n2380_o;
  wire [1:0] n2381_o;
  wire [1:0] n2392_o;
  wire [31:0] n2395_o;
  wire [31:0] n2398_o;
  wire [31:0] n2399_o;
  reg [31:0] n2400_q;
  wire [127:0] n2401_o;
  wire [1:0] n2402_o;
  reg [1:0] n2403_q;
  reg n2404_q;
  wire [33:0] n2405_o;
  wire [31:0] n2406_o;
  wire [31:0] n2407_o;
  wire [31:0] n2408_o;
  wire [31:0] n2409_o;
  wire [1:0] n2410_o;
  reg [31:0] n2411_o;
  assign bus_rsp_o_data = n2188_o;
  assign bus_rsp_o_ack = n2189_o;
  assign bus_rsp_o_err = n2190_o;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:47:5  */
  assign n2186_o = {bus_req_i_debug, bus_req_i_sleep, bus_req_i_fence, bus_req_i_amoop, bus_req_i_amo, bus_req_i_priv, bus_req_i_src, bus_req_i_rw, bus_req_i_stb, bus_req_i_ben, bus_req_i_data, bus_req_i_addr};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:564:5  */
  assign n2188_o = n2405_o[31:0];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:48:26  */
  assign n2189_o = n2405_o[32];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:45:3  */
  assign n2190_o = n2405_o[33];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:85:10  */
  assign sysinfo = n2401_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:88:10  */
  assign buf_adr = n2403_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:89:10  */
  assign buf_ack = n2404_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:98:16  */
  assign n2192_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:21  */
  assign n2195_o = n2186_o[68];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:47  */
  assign n2196_o = n2186_o[69];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:32  */
  assign n2197_o = n2196_o & n2195_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:76  */
  assign n2198_o = n2186_o[3:2];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:89  */
  assign n2200_o = n2198_o == 2'b00;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:101:57  */
  assign n2201_o = n2200_o & n2197_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:102:33  */
  assign n2202_o = n2186_o[63:32];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:114:25  */
  assign n2217_o = 1'b1 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:115:25  */
  assign n2221_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:116:25  */
  assign n2225_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:117:25  */
  assign n2229_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:118:25  */
  assign n2233_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:119:25  */
  assign n2237_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:120:25  */
  assign n2241_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:122:25  */
  assign n2246_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:123:25  */
  assign n2250_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:124:25  */
  assign n2254_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:125:25  */
  assign n2258_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:126:25  */
  assign n2262_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:127:25  */
  assign n2266_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:128:25  */
  assign n2270_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:129:25  */
  assign n2274_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:130:25  */
  assign n2278_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:131:25  */
  assign n2282_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:132:25  */
  assign n2286_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:133:25  */
  assign n2290_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:134:25  */
  assign n2294_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:135:25  */
  assign n2298_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:136:25  */
  assign n2302_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:137:25  */
  assign n2306_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:138:25  */
  assign n2310_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:139:25  */
  assign n2314_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:140:25  */
  assign n2318_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:141:25  */
  assign n2322_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:142:25  */
  assign n2326_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:143:25  */
  assign n2330_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:144:25  */
  assign n2334_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:145:25  */
  assign n2338_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:148:98  */
  assign n2343_o = 1'b0 ? 4'b0110 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:149:98  */
  assign n2348_o = 1'b0 ? 4'b0010 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:151:98  */
  assign n2353_o = 1'b0 ? 4'b0110 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:152:98  */
  assign n2358_o = 1'b0 ? 4'b0010 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:154:101  */
  assign n2362_o = 1'b0 ? 4'b1000 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:155:101  */
  assign n2366_o = 1'b0 ? 4'b0011 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:157:102  */
  assign n2370_o = 1'b0 ? 4'b0101 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:158:102  */
  assign n2374_o = 1'b0 ? 4'b0110 : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:165:16  */
  assign n2377_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:169:28  */
  assign n2379_o = n2186_o[68];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:170:21  */
  assign n2380_o = n2186_o[68];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:171:34  */
  assign n2381_o = n2186_o[3:2];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:177:29  */
  assign n2392_o = 2'b11 - buf_adr;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:177:60  */
  assign n2395_o = buf_ack ? n2411_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:100:5  */
  assign n2398_o = sysinfo[127:96];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:100:5  */
  assign n2399_o = n2201_o ? n2202_o : n2398_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:100:5  */
  always @(posedge clk_i or posedge n2192_o)
    if (n2192_o)
      n2400_q <= 32'b00000101111101011110000100000000;
    else
      n2400_q <= n2399_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:98:5  */
  assign n2401_o = {n2400_q, 8'b00000000, 8'b00000001, 8'b00010010, 8'b00010011, n2338_o, n2334_o, n2330_o, n2326_o, n2322_o, n2318_o, n2314_o, n2310_o, n2306_o, n2302_o, n2298_o, n2294_o, n2290_o, n2286_o, n2282_o, n2278_o, n2274_o, n2270_o, n2266_o, n2262_o, n2258_o, n2254_o, n2250_o, n2246_o, 1'b0, n2241_o, n2237_o, n2233_o, n2229_o, n2225_o, n2221_o, n2217_o, n2374_o, n2370_o, n2366_o, n2362_o, n2358_o, n2353_o, n2348_o, n2343_o};
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:168:5  */
  assign n2402_o = n2380_o ? n2381_o : buf_adr;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:168:5  */
  always @(posedge clk_i or posedge n2377_o)
    if (n2377_o)
      n2403_q <= 2'b00;
    else
      n2403_q <= n2402_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:168:5  */
  always @(posedge clk_i or posedge n2377_o)
    if (n2377_o)
      n2404_q <= 1'b0;
    else
      n2404_q <= n2379_o;
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:165:5  */
  assign n2405_o = {1'b0, buf_ack, n2395_o};
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:69:5  */
  assign n2406_o = sysinfo[31:0];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:177:29  */
  assign n2407_o = sysinfo[63:32];
  assign n2408_o = sysinfo[95:64];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:168:5  */
  assign n2409_o = sysinfo[127:96];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:177:28  */
  assign n2410_o = n2392_o[1:0];
  /* ../neorv32/rtl/core/neorv32_sysinfo.vhd:177:28  */
  always @*
    case (n2410_o)
      2'b00: n2411_o = n2406_o;
      2'b01: n2411_o = n2407_o;
      2'b10: n2411_o = n2408_o;
      2'b11: n2411_o = n2409_o;
    endcase
endmodule

module neorv32_boot_rom
  (input  clk_i,
   input  rstn_i,
   input  [31:0] bus_req_i_addr,
   input  [31:0] bus_req_i_data,
   input  [3:0] bus_req_i_ben,
   input  bus_req_i_stb,
   input  bus_req_i_rw,
   input  bus_req_i_src,
   input  bus_req_i_priv,
   input  bus_req_i_amo,
   input  [3:0] bus_req_i_amoop,
   input  bus_req_i_fence,
   input  bus_req_i_sleep,
   input  bus_req_i_debug,
   output [31:0] bus_rsp_o_data,
   output bus_rsp_o_ack,
   output bus_rsp_o_err);
  wire [79:0] n2149_o;
  wire [31:0] n2151_o;
  wire n2152_o;
  wire n2153_o;
  wire rden;
  wire [31:0] rdata;
  wire [11:0] n2156_o;
  wire [9:0] n2158_o;
  wire [9:0] n2160_o;
  wire n2167_o;
  wire n2169_o;
  wire n2170_o;
  wire n2171_o;
  wire n2172_o;
  wire [31:0] n2177_o;
  reg n2180_q;
  wire [33:0] n2182_o;
  reg [31:0] n2185_data; // mem_rd
  assign bus_rsp_o_data = n2151_o;
  assign bus_rsp_o_ack = n2152_o;
  assign bus_rsp_o_err = n2153_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:653:21  */
  assign n2149_o = {bus_req_i_debug, bus_req_i_sleep, bus_req_i_fence, bus_req_i_amoop, bus_req_i_amo, bus_req_i_priv, bus_req_i_src, bus_req_i_rw, bus_req_i_stb, bus_req_i_ben, bus_req_i_data, bus_req_i_addr};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:642:3  */
  assign n2151_o = n2182_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:579:5  */
  assign n2152_o = n2182_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:578:5  */
  assign n2153_o = n2182_o[33];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:38:10  */
  assign rden = n2180_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:39:10  */
  assign rdata = n2185_data; // (signal)
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:48:60  */
  assign n2156_o = n2149_o[13:2];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:48:26  */
  assign n2158_o = n2156_o[9:0];  // trunc
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:48:26  */
  assign n2160_o = 10'b1111111111 - n2158_o;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:57:16  */
  assign n2167_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:60:25  */
  assign n2169_o = n2149_o[68];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:60:48  */
  assign n2170_o = n2149_o[69];
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:60:34  */
  assign n2171_o = ~n2170_o;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:60:29  */
  assign n2172_o = n2169_o & n2171_o;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:64:27  */
  assign n2177_o = rden ? rdata : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:59:5  */
  always @(posedge clk_i or posedge n2167_o)
    if (n2167_o)
      n2180_q <= 1'b0;
    else
      n2180_q <= n2172_o;
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:47:5  */
  assign n2182_o = {1'b0, rden, n2177_o};
  /* ../neorv32/rtl/core/neorv32_boot_rom.vhd:24:5  */
  reg [31:0] n2183[1023:0] ; // memory
  initial begin
    n2183[1023] = 32'b11110001010000000010000011110011;
    n2183[1022] = 32'b10000000001000000000001000010111;
    n2183[1021] = 32'b00001111101100100000001000010011;
    n2183[1020] = 32'b11111111000000100111000100010011;
    n2183[1019] = 32'b10000000001000000000000110010111;
    n2183[1018] = 32'b01111111000000011000000110010011;
    n2183[1017] = 32'b00000000000000000010001010110111;
    n2183[1016] = 32'b10000000000000101000001010010011;
    n2183[1015] = 32'b00110000000000101001000001110011;
    n2183[1014] = 32'b00000000000000000000001100010111;
    n2183[1013] = 32'b00010010000000110000001100010011;
    n2183[1012] = 32'b00110000010100110001000001110011;
    n2183[1011] = 32'b00110000010000000001000001110011;
    n2183[1010] = 32'b00000000000000000001001110010111;
    n2183[1009] = 32'b11111011010000111000001110010011;
    n2183[1008] = 32'b10000000001000000000010000010111;
    n2183[1007] = 32'b11111100010001000000010000010011;
    n2183[1006] = 32'b10000000001000000000010010010111;
    n2183[1005] = 32'b11111011110001001000010010010011;
    n2183[1004] = 32'b10000000001000000000010100010111;
    n2183[1003] = 32'b11111011010001010000010100010011;
    n2183[1002] = 32'b10000000001000000000010110010111;
    n2183[1001] = 32'b11111011010001011000010110010011;
    n2183[1000] = 32'b00000000000000000000011000010111;
    n2183[999] = 32'b00010010100001100000011000010011;
    n2183[998] = 32'b00000000000000000000011010010011;
    n2183[997] = 32'b00000000000000000000011100010011;
    n2183[996] = 32'b00000000000000000000011110010011;
    n2183[995] = 32'b00000110000000001000010001100011;
    n2183[994] = 32'b00000000000000000000011110010111;
    n2183[993] = 32'b00000001100001111000011110010011;
    n2183[992] = 32'b00110000010101111001000001110011;
    n2183[991] = 32'b00110000010001000110000001110011;
    n2183[990] = 32'b00110000000001000110000001110011;
    n2183[989] = 32'b00001011010000000000000001101111;
    n2183[988] = 32'b00110100001000000010011101110011;
    n2183[987] = 32'b10000000000000000000011110110111;
    n2183[986] = 32'b00000000001101111000011110010011;
    n2183[985] = 32'b00000000111101110000010001100011;
    n2183[984] = 32'b00110000001000000000000001110011;
    n2183[983] = 32'b00001111111100000000000000001111;
    n2183[982] = 32'b11111111111101000100011010110111;
    n2183[981] = 32'b00000000100001101010011010000011;
    n2183[980] = 32'b00010011001101111101011100110111;
    n2183[979] = 32'b10101111111001110000011100010011;
    n2183[978] = 32'b00000000000001101010011110000011;
    n2183[977] = 32'b00000000111101110000010001100011;
    n2183[976] = 32'b00110000001000000000000001110011;
    n2183[975] = 32'b00000000100001101010000100000011;
    n2183[974] = 32'b00000000110001101010011000000011;
    n2183[973] = 32'b00000000000001101010000000100011;
    n2183[972] = 32'b11111111111101000000011100110111;
    n2183[971] = 32'b00000000000001110010001000100011;
    n2183[970] = 32'b00000011000000000000000001101111;
    n2183[969] = 32'b00000000100000111000111001100011;
    n2183[968] = 32'b00000000100101000101110001100011;
    n2183[967] = 32'b00000000000000111010011110000011;
    n2183[966] = 32'b00000000111101000010000000100011;
    n2183[965] = 32'b00000000010000111000001110010011;
    n2183[964] = 32'b00000000010001000000010000010011;
    n2183[963] = 32'b11111110110111111111000001101111;
    n2183[962] = 32'b00000000101101010101100001100011;
    n2183[961] = 32'b00000000000001010010000000100011;
    n2183[960] = 32'b00000000010001010000010100010011;
    n2183[959] = 32'b11111111010111111111000001101111;
    n2183[958] = 32'b00001111111100000000000000001111;
    n2183[957] = 32'b00000000000000000001000000001111;
    n2183[956] = 32'b00110000000000101001000001110011;
    n2183[955] = 32'b00110100001000000001000001110011;
    n2183[954] = 32'b00110100000100000001000001110011;
    n2183[953] = 32'b00000000000000000000010100010011;
    n2183[952] = 32'b00000000000000000000010110010011;
    n2183[951] = 32'b00000000000001100000000011100111;
    n2183[950] = 32'b00110000010000000001000001110011;
    n2183[949] = 32'b00110100000001010001000001110011;
    n2183[948] = 32'b00000000000000000000010100010111;
    n2183[947] = 32'b00000001100001010000010100010011;
    n2183[946] = 32'b00110000010101010001000001110011;
    n2183[945] = 32'b00000000000100000000000001110011;
    n2183[944] = 32'b00010000010100000000000001110011;
    n2183[943] = 32'b11111111110111111111000001101111;
    n2183[942] = 32'b00110100000001000001000001110011;
    n2183[941] = 32'b00110100001000000010010001110011;
    n2183[940] = 32'b00000001111101000101010000010011;
    n2183[939] = 32'b00000010000001000001011001100011;
    n2183[938] = 32'b00110100000100000010010001110011;
    n2183[937] = 32'b00000000010001000000010000010011;
    n2183[936] = 32'b00110100000101000001000001110011;
    n2183[935] = 32'b00110100101000000010010001110011;
    n2183[934] = 32'b00000000001101000111010000010011;
    n2183[933] = 32'b11111111110101000000010000010011;
    n2183[932] = 32'b00000000000001000000100001100011;
    n2183[931] = 32'b00110100000100000010010001110011;
    n2183[930] = 32'b11111111111001000000010000010011;
    n2183[929] = 32'b00110100000101000001000001110011;
    n2183[928] = 32'b00110100000000000010010001110011;
    n2183[927] = 32'b00110000001000000000000001110011;
    n2183[926] = 32'b10000000000000000000011110110111;
    n2183[925] = 32'b11111110110000010000000100010011;
    n2183[924] = 32'b00000000000001111010001000100011;
    n2183[923] = 32'b10000000000000000000011110110111;
    n2183[922] = 32'b00000000000001111010000000100011;
    n2183[921] = 32'b11111111111000000001011110110111;
    n2183[920] = 32'b00000000000100010010100000100011;
    n2183[919] = 32'b00000000100000010010011000100011;
    n2183[918] = 32'b00000000100100010010010000100011;
    n2183[917] = 32'b10100101110001111000011110010011;
    n2183[916] = 32'b00110000010101111001000001110011;
    n2183[915] = 32'b11111111111111100000011110110111;
    n2183[914] = 32'b00000000100001111010011110000011;
    n2183[913] = 32'b00000000110101111001011100010011;
    n2183[912] = 32'b00000000000001110101101001100011;
    n2183[911] = 32'b11111111111110000000011110110111;
    n2183[910] = 32'b00000000000001111010000000100011;
    n2183[909] = 32'b00000001000100000000011100010011;
    n2183[908] = 32'b00000000111001111010000000100011;
    n2183[907] = 32'b11111111111111100000011110110111;
    n2183[906] = 32'b00000000100001111010011110000011;
    n2183[905] = 32'b00100000000001111111011110010011;
    n2183[904] = 32'b00000110000001111000001001100011;
    n2183[903] = 32'b11111111111011110000011110110111;
    n2183[902] = 32'b00000000000001111010000000100011;
    n2183[901] = 32'b00000000000001111010010000100011;
    n2183[900] = 32'b00000000000000000110011100110111;
    n2183[899] = 32'b00000000000001111010011000100011;
    n2183[898] = 32'b00100000010101110000011100010011;
    n2183[897] = 32'b00000000111001111010000000100011;
    n2183[896] = 32'b00000000000001111010010000100011;
    n2183[895] = 32'b00000000000001111010011000100011;
    n2183[894] = 32'b00000000000001111010011100000011;
    n2183[893] = 32'b00000000000101110001011010010011;
    n2183[892] = 32'b11111110000001101100110011100011;
    n2183[891] = 32'b00000000000001111010011100000011;
    n2183[890] = 32'b00000000001000000000011010110111;
    n2183[889] = 32'b00000000110101110110011100110011;
    n2183[888] = 32'b00000000111001111010000000100011;
    n2183[887] = 32'b00000000000001111010011100000011;
    n2183[886] = 32'b11111111111111111110011010110111;
    n2183[885] = 32'b01000011111101101000011010010011;
    n2183[884] = 32'b00000000110101110111011100110011;
    n2183[883] = 32'b00000000000000000001011010110111;
    n2183[882] = 32'b01100000000001101000011010010011;
    n2183[881] = 32'b00000000110101110110011100110011;
    n2183[880] = 32'b00000000111001111010000000100011;
    n2183[879] = 32'b01000111010000000000000011101111;
    n2183[878] = 32'b00000000000001010000101001100011;
    n2183[877] = 32'b11111111111111000000011110110111;
    n2183[876] = 32'b00000000000100000000011100010011;
    n2183[875] = 32'b00000000111001111010010000100011;
    n2183[874] = 32'b00000000000001111010011000100011;
    n2183[873] = 32'b11111111111101010000011110110111;
    n2183[872] = 32'b00000000000001111010000000100011;
    n2183[871] = 32'b00000000000000001001011100110111;
    n2183[870] = 32'b11111111111111100000011110110111;
    n2183[869] = 32'b11111111111111110111011000110111;
    n2183[868] = 32'b00000000000001111010011010000011;
    n2183[867] = 32'b01011111111101110000011100010011;
    n2183[866] = 32'b00000000000000000000011110010011;
    n2183[865] = 32'b10100000000001100000011000010011;
    n2183[864] = 32'b00011110110101110110110001100011;
    n2183[863] = 32'b00000000000000000000011100010011;
    n2183[862] = 32'b00111111111000000000011000010011;
    n2183[861] = 32'b00011110111101100110110001100011;
    n2183[860] = 32'b11111111111101111000011110010011;
    n2183[859] = 32'b00000000011001111001011110010011;
    n2183[858] = 32'b00000001000001111001011110010011;
    n2183[857] = 32'b00000000001101110001011100010011;
    n2183[856] = 32'b00000001100001110111011100010011;
    n2183[855] = 32'b00000001000001111101011110010011;
    n2183[854] = 32'b00000000111001111110011110110011;
    n2183[853] = 32'b00000000000101111110011110010011;
    n2183[852] = 32'b11111111111101010000011100110111;
    n2183[851] = 32'b00000000111101110010000000100011;
    n2183[850] = 32'b11111111111111100000011110110111;
    n2183[849] = 32'b00000000100001111010011100000011;
    n2183[848] = 32'b00000000111101110001011010010011;
    n2183[847] = 32'b00000010000001101101101001100011;
    n2183[846] = 32'b11111111111101001100011100110111;
    n2183[845] = 32'b11111110000001110010110000100011;
    n2183[844] = 32'b11111110000001110010110000100011;
    n2183[843] = 32'b00000000000001111010011110000011;
    n2183[842] = 32'b11111111111101000100011100110111;
    n2183[841] = 32'b00000000001001111101011110010011;
    n2183[840] = 32'b00000000111101110010000000100011;
    n2183[839] = 32'b00000000000001110010001000100011;
    n2183[838] = 32'b00001000000000000000011110010011;
    n2183[837] = 32'b00110000010001111001000001110011;
    n2183[836] = 32'b00000000100000000000011110010011;
    n2183[835] = 32'b00110000000001111010000001110011;
    n2183[834] = 32'b11111111111000000001010100110111;
    n2183[833] = 32'b11011101100001010000010100010011;
    n2183[832] = 32'b01101011010000000000000011101111;
    n2183[831] = 32'b11110001001100000010010101110011;
    n2183[830] = 32'b01100100100000000000000011101111;
    n2183[829] = 32'b11111111111000000001010100110111;
    n2183[828] = 32'b11100001000001010000010100010011;
    n2183[827] = 32'b01101010000000000000000011101111;
    n2183[826] = 32'b11111111111111100000010000110111;
    n2183[825] = 32'b00000000000001000010010100000011;
    n2183[824] = 32'b01100011000000000000000011101111;
    n2183[823] = 32'b11111111111000000001010100110111;
    n2183[822] = 32'b11100001100001010000010100010011;
    n2183[821] = 32'b01101000100000000000000011101111;
    n2183[820] = 32'b00110000000100000010010101110011;
    n2183[819] = 32'b01100001110000000000000011101111;
    n2183[818] = 32'b11111111111000000001010100110111;
    n2183[817] = 32'b11100010000001010000010100010011;
    n2183[816] = 32'b01100111010000000000000011101111;
    n2183[815] = 32'b11111100000000000010010101110011;
    n2183[814] = 32'b01100000100000000000000011101111;
    n2183[813] = 32'b11111111111000000001010100110111;
    n2183[812] = 32'b11100010100001010000010100010011;
    n2183[811] = 32'b01100110000000000000000011101111;
    n2183[810] = 32'b00000000100001000010010100000011;
    n2183[809] = 32'b00000000000100000000010010010011;
    n2183[808] = 32'b01011111000000000000000011101111;
    n2183[807] = 32'b11111111111000000001010100110111;
    n2183[806] = 32'b11100011000001010000010100010011;
    n2183[805] = 32'b01100100100000000000000011101111;
    n2183[804] = 32'b00000000010001000100010100000011;
    n2183[803] = 32'b00000000101001001001010100110011;
    n2183[802] = 32'b11111111110001010111010100010011;
    n2183[801] = 32'b01011101010000000000000011101111;
    n2183[800] = 32'b11111111111000000001010100110111;
    n2183[799] = 32'b11100011100001010000010100010011;
    n2183[798] = 32'b01100010110000000000000011101111;
    n2183[797] = 32'b00000000010101000100011110000011;
    n2183[796] = 32'b00000000111101001001010100110011;
    n2183[795] = 32'b11111111110001010111010100010011;
    n2183[794] = 32'b01011011100000000000000011101111;
    n2183[793] = 32'b11111111111000000001010010110111;
    n2183[792] = 32'b11011101010001001000010100010011;
    n2183[791] = 32'b01100001000000000000000011101111;
    n2183[790] = 32'b00000000100001000010011110000011;
    n2183[789] = 32'b00000000111101111001011100010011;
    n2183[788] = 32'b00000110000001110101000001100011;
    n2183[787] = 32'b11111111111000000001010100110111;
    n2183[786] = 32'b11100100000001010000010100010011;
    n2183[785] = 32'b01011111100000000000000011101111;
    n2183[784] = 32'b00101110000000000000000011101111;
    n2183[783] = 32'b00000000000001000010011100000011;
    n2183[782] = 32'b00000000001001110001010000010011;
    n2183[781] = 32'b00000000111001000000010000110011;
    n2183[780] = 32'b00000000000101000001010000010011;
    n2183[779] = 32'b00000000101001000000011110110011;
    n2183[778] = 32'b00000000100001111011010000110011;
    n2183[777] = 32'b00000000101101000000010000110011;
    n2183[776] = 32'b11111111111111100000011100110111;
    n2183[775] = 32'b00000000100001110010011100000011;
    n2183[774] = 32'b00000000111001110001011010010011;
    n2183[773] = 32'b00001010000001101101110001100011;
    n2183[772] = 32'b11111111111101010000011100110111;
    n2183[771] = 32'b00000000000001110010011010000011;
    n2183[770] = 32'b00000000111101101001011000010011;
    n2183[769] = 32'b00001010000001100101010001100011;
    n2183[768] = 32'b11111111111000000001010100110111;
    n2183[767] = 32'b00000000010001110010011110000011;
    n2183[766] = 32'b11100110110001010000010100010011;
    n2183[765] = 32'b01011010100000000000000011101111;
    n2183[764] = 32'b11111111111000000001011110110111;
    n2183[763] = 32'b11100111100001111000010100010011;
    n2183[762] = 32'b01011001110000000000000011101111;
    n2183[761] = 32'b11111111111000000001010100110111;
    n2183[760] = 32'b11101111100001010000010100010011;
    n2183[759] = 32'b01011001000000000000000011101111;
    n2183[758] = 32'b11111111111101010000011110110111;
    n2183[757] = 32'b00000000000001111010011100000011;
    n2183[756] = 32'b00000000111101110001011010010011;
    n2183[755] = 32'b11111110000001101101110011100011;
    n2183[754] = 32'b00000000010001111010010000000011;
    n2183[753] = 32'b00001111111101000111010000010011;
    n2183[752] = 32'b00000000000001000000010100010011;
    n2183[751] = 32'b01001111010000000000000011101111;
    n2183[750] = 32'b11011101010001001000010100010011;
    n2183[749] = 32'b01010110100000000000000011101111;
    n2183[748] = 32'b11111001101101000000010000010011;
    n2183[747] = 32'b00001111111101000111010000010011;
    n2183[746] = 32'b00000001001100000000011110010011;
    n2183[745] = 32'b00100010100001111110100001100011;
    n2183[744] = 32'b11111111111000000001011110110111;
    n2183[743] = 32'b11110111010001111000011110010011;
    n2183[742] = 32'b00000000001001000001010000010011;
    n2183[741] = 32'b00000000111101000000010000110011;
    n2183[740] = 32'b00000000000001000010011110000011;
    n2183[739] = 32'b00000000000001111000000001100111;
    n2183[738] = 32'b00000000110001101000011010110011;
    n2183[737] = 32'b00000000000101111000011110010011;
    n2183[736] = 32'b11100000000111111111000001101111;
    n2183[735] = 32'b11111111111001110000011010010011;
    n2183[734] = 32'b11111111110101101111011010010011;
    n2183[733] = 32'b00000000000001101001100001100011;
    n2183[732] = 32'b00000000001101111101011110010011;
    n2183[731] = 32'b00000000000101110000011100010011;
    n2183[730] = 32'b11011111010111111111000001101111;
    n2183[729] = 32'b00000000000101111101011110010011;
    n2183[728] = 32'b11111111010111111111000001101111;
    n2183[727] = 32'b00000000111100010010000000100011;
    n2183[726] = 32'b00011111100000000000000011101111;
    n2183[725] = 32'b00000000000000010010011110000011;
    n2183[724] = 32'b11110010100001011110100011100011;
    n2183[723] = 32'b00000000101101000001010001100011;
    n2183[722] = 32'b11110010111101010110010011100011;
    n2183[721] = 32'b00000000000100000000010100010011;
    n2183[720] = 32'b01101111100000000000000011101111;
    n2183[719] = 32'b11011101010001001000010100010011;
    n2183[718] = 32'b01001110110000000000000011101111;
    n2183[717] = 32'b00000000000000000000010100010011;
    n2183[716] = 32'b00000011000100000000000011101111;
    n2183[715] = 32'b11111111111000000000001010110111;
    n2183[714] = 32'b00000000000000101000000001100111;
    n2183[713] = 32'b00000000000000000000010100010011;
    n2183[712] = 32'b01101101100000000000000011101111;
    n2183[711] = 32'b11110011100111111111000001101111;
    n2183[710] = 32'b10000000000000000000011110110111;
    n2183[709] = 32'b00000000010001111010010000000011;
    n2183[708] = 32'b00000000000001000001100001100011;
    n2183[707] = 32'b11111111111000000001010100110111;
    n2183[706] = 32'b11110000000001010000010100010011;
    n2183[705] = 32'b11110001110111111111000001101111;
    n2183[704] = 32'b11111111111000000001010100110111;
    n2183[703] = 32'b11110001110001010000010100010011;
    n2183[702] = 32'b01001010110000000000000011101111;
    n2183[701] = 32'b00000000000001000000010100010011;
    n2183[700] = 32'b01000100000000000000000011101111;
    n2183[699] = 32'b11111111111000000001010100110111;
    n2183[698] = 32'b11110010010001010000010100010011;
    n2183[697] = 32'b01001001100000000000000011101111;
    n2183[696] = 32'b00000000010000000000010100110111;
    n2183[695] = 32'b01000010110000000000000011101111;
    n2183[694] = 32'b11111111111000000001010100110111;
    n2183[693] = 32'b11110011110001010000010100010011;
    n2183[692] = 32'b01001000010000000000000011101111;
    n2183[691] = 32'b11111111111101010000011110110111;
    n2183[690] = 32'b00000000000001111010011100000011;
    n2183[689] = 32'b00000000111101110001011010010011;
    n2183[688] = 32'b11111110000001101101110011100011;
    n2183[687] = 32'b00000000010001111010010100000011;
    n2183[686] = 32'b00001111111101010111010100010011;
    n2183[685] = 32'b00000000101000010010000000100011;
    n2183[684] = 32'b00111110100000000000000011101111;
    n2183[683] = 32'b00000000000000010010010100000011;
    n2183[682] = 32'b00000111100100000000011110010011;
    n2183[681] = 32'b11101100111101010001000011100011;
    n2183[680] = 32'b00101111100000000000000011101111;
    n2183[679] = 32'b00000000000001010000011001100011;
    n2183[678] = 32'b00000000001100000000010100010011;
    n2183[677] = 32'b01001001100000000000000011101111;
    n2183[676] = 32'b11111111111000000001010100110111;
    n2183[675] = 32'b11110100100001010000010100010011;
    n2183[674] = 32'b01000011110000000000000011101111;
    n2183[673] = 32'b00000001000001000101011110010011;
    n2183[672] = 32'b00000000000101111000011110010011;
    n2183[671] = 32'b00000000010000000000011100110111;
    n2183[670] = 32'b00000000111000010010000000100011;
    n2183[669] = 32'b11111111111101111000011110010011;
    n2183[668] = 32'b11111111111100000000011100010011;
    n2183[667] = 32'b00001000111001111001000001100011;
    n2183[666] = 32'b00000000000000000000011110010011;
    n2183[665] = 32'b00000000000000000000011100010011;
    n2183[664] = 32'b00000000000001111010010110000011;
    n2183[663] = 32'b00000000010000000000010100110111;
    n2183[662] = 32'b00000000110001010000010100010011;
    n2183[661] = 32'b00000000101101110000011100110011;
    n2183[660] = 32'b00000000101001111000010100110011;
    n2183[659] = 32'b00000000111000010010001000100011;
    n2183[658] = 32'b00000000111100010010000000100011;
    n2183[657] = 32'b00101111000000000000000011101111;
    n2183[656] = 32'b00000000000000010010011110000011;
    n2183[655] = 32'b00000000010000010010011100000011;
    n2183[654] = 32'b00000000010001111000011110010011;
    n2183[653] = 32'b11111100100001111110101011100011;
    n2183[652] = 32'b01000111100010001101010110110111;
    n2183[651] = 32'b10101111111001011000010110010011;
    n2183[650] = 32'b00000000010000000000010100110111;
    n2183[649] = 32'b00000000111000010010000000100011;
    n2183[648] = 32'b00101100110000000000000011101111;
    n2183[647] = 32'b00000000010000000000010100110111;
    n2183[646] = 32'b00000000000001000000010110010011;
    n2183[645] = 32'b00000000010001010000010100010011;
    n2183[644] = 32'b00101011110000000000000011101111;
    n2183[643] = 32'b00000000000000010010011100000011;
    n2183[642] = 32'b00000000010000000000010100110111;
    n2183[641] = 32'b00000000100001010000010100010011;
    n2183[640] = 32'b01000000111000000000010110110011;
    n2183[639] = 32'b00101010100000000000000011101111;
    n2183[638] = 32'b11111111111000000001010100110111;
    n2183[637] = 32'b11011011110001010000010100010011;
    n2183[636] = 32'b11100000100111111111000001101111;
    n2183[635] = 32'b00000000111100010010001000100011;
    n2183[634] = 32'b00011110110000000000000011101111;
    n2183[633] = 32'b00010010010000000000000011101111;
    n2183[632] = 32'b00001101100000000000010100010011;
    n2183[631] = 32'b00001100010000000000000011101111;
    n2183[630] = 32'b00000000000000010010010100000011;
    n2183[629] = 32'b00001101100000000000000011101111;
    n2183[628] = 32'b00001001110000000000000011101111;
    n2183[627] = 32'b00000000010000010010011110000011;
    n2183[626] = 32'b00000000111100010010001000100011;
    n2183[625] = 32'b00011110100000000000000011101111;
    n2183[624] = 32'b00000000000101010111010100010011;
    n2183[623] = 32'b00000000010000010010011110000011;
    n2183[622] = 32'b11111110000001010001100011100011;
    n2183[621] = 32'b00000000000000010010011010000011;
    n2183[620] = 32'b00000000000000010000011100110111;
    n2183[619] = 32'b00000000111001101000011100110011;
    n2183[618] = 32'b11110011000111111111000001101111;
    n2183[617] = 32'b00000000000100000000010100010011;
    n2183[616] = 32'b11101000000111111111000001101111;
    n2183[615] = 32'b10000000000000000000011110110111;
    n2183[614] = 32'b00000000010001111010011110000011;
    n2183[613] = 32'b11100110000001111001000011100011;
    n2183[612] = 32'b11111111111000000001010100110111;
    n2183[611] = 32'b11110101100001010000010100010011;
    n2183[610] = 32'b11011010000111111111000001101111;
    n2183[609] = 32'b11111111111111100000011110110111;
    n2183[608] = 32'b00000000100001111010011110000011;
    n2183[607] = 32'b00100000000001111111011110010011;
    n2183[606] = 32'b00000000000001111001100001100011;
    n2183[605] = 32'b11111111111000000001010100110111;
    n2183[604] = 32'b11110110100001010000010100010011;
    n2183[603] = 32'b11011000010111111111000001101111;
    n2183[602] = 32'b00000000000100000000010100010011;
    n2183[601] = 32'b11100011010111111111000001101111;
    n2183[600] = 32'b11111111111101001100011110110111;
    n2183[599] = 32'b11111111110001111010010110000011;
    n2183[598] = 32'b11111111100001111010010100000011;
    n2183[597] = 32'b11111111110001111010011100000011;
    n2183[596] = 32'b11111110111001011001101011100011;
    n2183[595] = 32'b00000000000000001000000001100111;
    n2183[594] = 32'b11111111111111100000011110110111;
    n2183[593] = 32'b00000000100001111010010100000011;
    n2183[592] = 32'b00000000111101010101010100010011;
    n2183[591] = 32'b00000000000101010111010100010011;
    n2183[590] = 32'b00000000000000001000000001100111;
    n2183[589] = 32'b11111111111110000000011110110111;
    n2183[588] = 32'b00000000000001111010011100000011;
    n2183[587] = 32'b00000000110001110001011010010011;
    n2183[586] = 32'b11111110000001101100110011100011;
    n2183[585] = 32'b10000000000000000000011100110111;
    n2183[584] = 32'b00000000111001111010001000100011;
    n2183[583] = 32'b00000000000000001000000001100111;
    n2183[582] = 32'b11111111111110000000011110110111;
    n2183[581] = 32'b00000000101001111010001000100011;
    n2183[580] = 32'b00000000000001111010011100000011;
    n2183[579] = 32'b11111110000001110100111011100011;
    n2183[578] = 32'b00000000010001111010010100000011;
    n2183[577] = 32'b00001111111101010111010100010011;
    n2183[576] = 32'b00000000000000001000000001100111;
    n2183[575] = 32'b11111111100000010000000100010011;
    n2183[574] = 32'b00000000100000010010000000100011;
    n2183[573] = 32'b00000000000001010000010000010011;
    n2183[572] = 32'b00000001000001010101010100010011;
    n2183[571] = 32'b00001111111101010111010100010011;
    n2183[570] = 32'b00000000000100010010001000100011;
    n2183[569] = 32'b11111100110111111111000011101111;
    n2183[568] = 32'b00000000100001000101010100010011;
    n2183[567] = 32'b00001111111101010111010100010011;
    n2183[566] = 32'b11111100000111111111000011101111;
    n2183[565] = 32'b00001111111101000111010100010011;
    n2183[564] = 32'b00000000000000010010010000000011;
    n2183[563] = 32'b00000000010000010010000010000011;
    n2183[562] = 32'b00000000100000010000000100010011;
    n2183[561] = 32'b11111010110111111111000001101111;
    n2183[560] = 32'b11111111111110000000011100110111;
    n2183[559] = 32'b00000000000001110010011110000011;
    n2183[558] = 32'b00000000110001111001011010010011;
    n2183[557] = 32'b11111110000001101100110011100011;
    n2183[556] = 32'b10000000000000000000011110110111;
    n2183[555] = 32'b00000000100001111000011110010011;
    n2183[554] = 32'b00000000111101110010001000100011;
    n2183[553] = 32'b00000000000000001000000001100111;
    n2183[552] = 32'b11111110100000010000000100010011;
    n2183[551] = 32'b00000000100100010010011000100011;
    n2183[550] = 32'b00000000000100010010101000100011;
    n2183[549] = 32'b00000000100000010010100000100011;
    n2183[548] = 32'b00000000000001010000011110010011;
    n2183[547] = 32'b00000000000000000000010010010011;
    n2183[546] = 32'b00000100000001111001100001100011;
    n2183[545] = 32'b11111111111101010000011100110111;
    n2183[544] = 32'b00000000000001110010011010000011;
    n2183[543] = 32'b00000000111101101001011000010011;
    n2183[542] = 32'b11111110000001100101110011100011;
    n2183[541] = 32'b00000000010001110010010000000011;
    n2183[540] = 32'b00001111111101000111010000010011;
    n2183[539] = 32'b00000000010001001000011100010011;
    n2183[538] = 32'b00000000100000010000011010010011;
    n2183[537] = 32'b00000000110101110000011100110011;
    n2183[536] = 32'b11111110100001110000111000100011;
    n2183[535] = 32'b00000000000101001000010010010011;
    n2183[534] = 32'b00000000010000000000011100010011;
    n2183[533] = 32'b11111100111001001001011011100011;
    n2183[532] = 32'b00000001010000010010000010000011;
    n2183[531] = 32'b00000001000000010010010000000011;
    n2183[530] = 32'b00000000100000010010010100000011;
    n2183[529] = 32'b00000000110000010010010010000011;
    n2183[528] = 32'b00000001100000010000000100010011;
    n2183[527] = 32'b00000000000000001000000001100111;
    n2183[526] = 32'b00000000101101001000010000110011;
    n2183[525] = 32'b00000000111100010010001000100011;
    n2183[524] = 32'b00000000101100010010000000100011;
    n2183[523] = 32'b11110110110111111111000011101111;
    n2183[522] = 32'b00000000001100000000010100010011;
    n2183[521] = 32'b11110000110111111111000011101111;
    n2183[520] = 32'b00000000000001000000010100010011;
    n2183[519] = 32'b11110010000111111111000011101111;
    n2183[518] = 32'b00000000000000000000010100010011;
    n2183[517] = 32'b11101111110111111111000011101111;
    n2183[516] = 32'b00000000000001010000010000010011;
    n2183[515] = 32'b11101101100111111111000011101111;
    n2183[514] = 32'b00000000010000010010011110000011;
    n2183[513] = 32'b00000000000000010010010110000011;
    n2183[512] = 32'b11111001010111111111000001101111;
    n2183[511] = 32'b11111111110000010000000100010011;
    n2183[510] = 32'b00000000000100010010000000100011;
    n2183[509] = 32'b11110011010111111111000011101111;
    n2183[508] = 32'b00000000011000000000010100010011;
    n2183[507] = 32'b11101101010111111111000011101111;
    n2183[506] = 32'b00000000000000010010000010000011;
    n2183[505] = 32'b00000000010000010000000100010011;
    n2183[504] = 32'b11101010110111111111000001101111;
    n2183[503] = 32'b11111111100000010000000100010011;
    n2183[502] = 32'b00000000000100010010001000100011;
    n2183[501] = 32'b11110001010111111111000011101111;
    n2183[500] = 32'b00000000010100000000010100010011;
    n2183[499] = 32'b11101011010111111111000011101111;
    n2183[498] = 32'b00000000000000000000010100010011;
    n2183[497] = 32'b11101010110111111111000011101111;
    n2183[496] = 32'b00000000101000010010000000100011;
    n2183[495] = 32'b11101000100111111111000011101111;
    n2183[494] = 32'b00000000010000010010000010000011;
    n2183[493] = 32'b00000000000000010010010100000011;
    n2183[492] = 32'b00000000100000010000000100010011;
    n2183[491] = 32'b00000000000000001000000001100111;
    n2183[490] = 32'b11111111110000010000000100010011;
    n2183[489] = 32'b00000000000100010010000000100011;
    n2183[488] = 32'b11101110000111111111000011101111;
    n2183[487] = 32'b00001010101100000000010100010011;
    n2183[486] = 32'b11101000000111111111000011101111;
    n2183[485] = 32'b11100110000111111111000011101111;
    n2183[484] = 32'b11111001010111111111000011101111;
    n2183[483] = 32'b11111011000111111111000011101111;
    n2183[482] = 32'b00000000001001010111011110010011;
    n2183[481] = 32'b11111111111100000000010100010011;
    n2183[480] = 32'b00000010000001111000000001100011;
    n2183[479] = 32'b11101011110111111111000011101111;
    n2183[478] = 32'b00000000010000000000010100010011;
    n2183[477] = 32'b11100101110111111111000011101111;
    n2183[476] = 32'b11100011110111111111000011101111;
    n2183[475] = 32'b11111001000111111111000011101111;
    n2183[474] = 32'b00000001111001010001010100010011;
    n2183[473] = 32'b01000001111101010101010100010011;
    n2183[472] = 32'b00000000000000010010000010000011;
    n2183[471] = 32'b00000000010000010000000100010011;
    n2183[470] = 32'b00000000000000001000000001100111;
    n2183[469] = 32'b11111110100000010000000100010011;
    n2183[468] = 32'b00000000100000010010100000100011;
    n2183[467] = 32'b00000000100100010010011000100011;
    n2183[466] = 32'b00000000000100010010101000100011;
    n2183[465] = 32'b00000000000001010000010000010011;
    n2183[464] = 32'b00000000101100010010010000100011;
    n2183[463] = 32'b00000000000000000000010010010011;
    n2183[462] = 32'b00000000100101000000011100110011;
    n2183[461] = 32'b00000000111000010010001000100011;
    n2183[460] = 32'b00000000010001001000011110010011;
    n2183[459] = 32'b00000000100000010000011100010011;
    n2183[458] = 32'b00000000111001111000011010110011;
    n2183[457] = 32'b11111111110001101100011110000011;
    n2183[456] = 32'b00000000111100010010000000100011;
    n2183[455] = 32'b11110010000111111111000011101111;
    n2183[454] = 32'b11100101100111111111000011101111;
    n2183[453] = 32'b00000000001000000000010100010011;
    n2183[452] = 32'b11011111100111111111000011101111;
    n2183[451] = 32'b00000000010000010010011100000011;
    n2183[450] = 32'b00000000000001110000010100010011;
    n2183[449] = 32'b11100000100111111111000011101111;
    n2183[448] = 32'b00000000000000010010010100000011;
    n2183[447] = 32'b11011110010111111111000011101111;
    n2183[446] = 32'b11011100010111111111000011101111;
    n2183[445] = 32'b11110001100111111111000011101111;
    n2183[444] = 32'b00000000000101010111010100010011;
    n2183[443] = 32'b11111110000001010001110011100011;
    n2183[442] = 32'b00000000000101001000010010010011;
    n2183[441] = 32'b00000000010000000000011100010011;
    n2183[440] = 32'b11111010111001001001010011100011;
    n2183[439] = 32'b00000001010000010010000010000011;
    n2183[438] = 32'b00000001000000010010010000000011;
    n2183[437] = 32'b00000000110000010010010010000011;
    n2183[436] = 32'b00000001100000010000000100010011;
    n2183[435] = 32'b00000000000000001000000001100111;
    n2183[434] = 32'b11111111111101010000011110110111;
    n2183[433] = 32'b00000000000001111010011100000011;
    n2183[432] = 32'b00000000101001110001011010010011;
    n2183[431] = 32'b11111110000001101100110011100011;
    n2183[430] = 32'b00000000101001111010001000100011;
    n2183[429] = 32'b00000000000000001000000001100111;
    n2183[428] = 32'b11111111010000010000000100010011;
    n2183[427] = 32'b00000000100000010010001000100011;
    n2183[426] = 32'b00000000000001010000010000010011;
    n2183[425] = 32'b00000011000000000000010100010011;
    n2183[424] = 32'b00000000000100010010010000100011;
    n2183[423] = 32'b00000000100100010010000000100011;
    n2183[422] = 32'b11111101000111111111000011101111;
    n2183[421] = 32'b00000111100000000000010100010011;
    n2183[420] = 32'b11111100100111111111000011101111;
    n2183[419] = 32'b00000001110000000000010010010011;
    n2183[418] = 32'b00000000100101000101011100110011;
    n2183[417] = 32'b11111111111000000001011110110111;
    n2183[416] = 32'b00000000111101110111011100010011;
    n2183[415] = 32'b11111100010001111000011110010011;
    n2183[414] = 32'b00000000111001111000011110110011;
    n2183[413] = 32'b00000000000001111100010100000011;
    n2183[412] = 32'b11111111110001001000010010010011;
    n2183[411] = 32'b11111010010111111111000011101111;
    n2183[410] = 32'b11111111110000000000011110010011;
    n2183[409] = 32'b11111100111101001001111011100011;
    n2183[408] = 32'b00000000100000010010000010000011;
    n2183[407] = 32'b00000000010000010010010000000011;
    n2183[406] = 32'b00000000000000010010010010000011;
    n2183[405] = 32'b00000000110000010000000100010011;
    n2183[404] = 32'b00000000000000001000000001100111;
    n2183[403] = 32'b11111111010000010000000100010011;
    n2183[402] = 32'b00000000100000010010001000100011;
    n2183[401] = 32'b00000000000100010010010000100011;
    n2183[400] = 32'b00000000100100010010000000100011;
    n2183[399] = 32'b00000000000001010000010000010011;
    n2183[398] = 32'b00000000000001000100010010000011;
    n2183[397] = 32'b00000000000101000000010000010011;
    n2183[396] = 32'b00000000000001001001110001100011;
    n2183[395] = 32'b00000000100000010010000010000011;
    n2183[394] = 32'b00000000010000010010010000000011;
    n2183[393] = 32'b00000000000000010010010010000011;
    n2183[392] = 32'b00000000110000010000000100010011;
    n2183[391] = 32'b00000000000000001000000001100111;
    n2183[390] = 32'b00000000101000000000011110010011;
    n2183[389] = 32'b00000000111101001001011001100011;
    n2183[388] = 32'b00000000110100000000010100010011;
    n2183[387] = 32'b11110100010111111111000011101111;
    n2183[386] = 32'b00000000000001001000010100010011;
    n2183[385] = 32'b11110011110111111111000011101111;
    n2183[384] = 32'b11111100100111111111000001101111;
    n2183[383] = 32'b11111111100000010000000100010011;
    n2183[382] = 32'b00000000100000010010000000100011;
    n2183[381] = 32'b00000000000001010000010000010011;
    n2183[380] = 32'b11111111111000000001010100110111;
    n2183[379] = 32'b11010110010001010000010100010011;
    n2183[378] = 32'b00000000000100010010001000100011;
    n2183[377] = 32'b11111001100111111111000011101111;
    n2183[376] = 32'b00000000001001000001011110010011;
    n2183[375] = 32'b11111111111000000001010100110111;
    n2183[374] = 32'b00000000100001111000011110110011;
    n2183[373] = 32'b11111101010001010000010100010011;
    n2183[372] = 32'b00000000111101010000010100110011;
    n2183[371] = 32'b11111000000111111111000011101111;
    n2183[370] = 32'b00000000100000000000011110010011;
    n2183[369] = 32'b00110000000001111011000001110011;
    n2183[368] = 32'b11000111100111111111000011101111;
    n2183[367] = 32'b00000000000001010000101001100011;
    n2183[366] = 32'b11111111111111000000011110110111;
    n2183[365] = 32'b00000000000100000000011100010011;
    n2183[364] = 32'b00000000111001111010010000100011;
    n2183[363] = 32'b00000000000001111010011000100011;
    n2183[362] = 32'b00010000010100000000000001110011;
    n2183[361] = 32'b11111111110111111111000001101111;
    n2183[360] = 32'b11111101000000010000000100010011;
    n2183[359] = 32'b00000010000100010010011000100011;
    n2183[358] = 32'b00000010010100010010010000100011;
    n2183[357] = 32'b00000010011000010010001000100011;
    n2183[356] = 32'b00000010011100010010000000100011;
    n2183[355] = 32'b00000000100000010010111000100011;
    n2183[354] = 32'b00000000100100010010110000100011;
    n2183[353] = 32'b00000000101000010010101000100011;
    n2183[352] = 32'b00000000101100010010100000100011;
    n2183[351] = 32'b00000000110000010010011000100011;
    n2183[350] = 32'b00000000110100010010010000100011;
    n2183[349] = 32'b00000000111000010010001000100011;
    n2183[348] = 32'b00000000111100010010000000100011;
    n2183[347] = 32'b00110100001000000010010011110011;
    n2183[346] = 32'b10000000000000000000011110110111;
    n2183[345] = 32'b00000000011101111000011110010011;
    n2183[344] = 32'b00001000111101001001111001100011;
    n2183[343] = 32'b11000001010111111111000011101111;
    n2183[342] = 32'b00000000000001010000101001100011;
    n2183[341] = 32'b11111111111111000000011100110111;
    n2183[340] = 32'b00000000100001110010011110000011;
    n2183[339] = 32'b00000000000101111100011110010011;
    n2183[338] = 32'b00000000111101110010010000100011;
    n2183[337] = 32'b11111111111111100000010000110111;
    n2183[336] = 32'b00000000100001000010011110000011;
    n2183[335] = 32'b00000000111101111001011100010011;
    n2183[334] = 32'b00000010000001110101111001100011;
    n2183[333] = 32'b10111101010111111111000011101111;
    n2183[332] = 32'b00000000000001000010011110000011;
    n2183[331] = 32'b00000000001001111101011110010011;
    n2183[330] = 32'b00000000101001111000010100110011;
    n2183[329] = 32'b00000000111101010011011110110011;
    n2183[328] = 32'b00000000101101111000011110110011;
    n2183[327] = 32'b11110001010000000010011101110011;
    n2183[326] = 32'b11111111111101000100011010110111;
    n2183[325] = 32'b00000000001101110001011100010011;
    n2183[324] = 32'b00000000110101110000011100110011;
    n2183[323] = 32'b11111111111100000000011010010011;
    n2183[322] = 32'b00000000110101110010000000100011;
    n2183[321] = 32'b00000000111101110010001000100011;
    n2183[320] = 32'b00000000101001110010000000100011;
    n2183[319] = 32'b00000001110000010010010000000011;
    n2183[318] = 32'b00000010110000010010000010000011;
    n2183[317] = 32'b00000010100000010010001010000011;
    n2183[316] = 32'b00000010010000010010001100000011;
    n2183[315] = 32'b00000010000000010010001110000011;
    n2183[314] = 32'b00000001100000010010010010000011;
    n2183[313] = 32'b00000001010000010010010100000011;
    n2183[312] = 32'b00000001000000010010010110000011;
    n2183[311] = 32'b00000000110000010010011000000011;
    n2183[310] = 32'b00000000100000010010011010000011;
    n2183[309] = 32'b00000000010000010010011100000011;
    n2183[308] = 32'b00000000000000010010011110000011;
    n2183[307] = 32'b00000011000000010000000100010011;
    n2183[306] = 32'b00110000001000000000000001110011;
    n2183[305] = 32'b00000000011100000000011110010011;
    n2183[304] = 32'b00000000111101001001110001100011;
    n2183[303] = 32'b10000000000000000000011110110111;
    n2183[302] = 32'b00000000000001111010011110000011;
    n2183[301] = 32'b00000000000001111000011001100011;
    n2183[300] = 32'b00000000000100000000010100010011;
    n2183[299] = 32'b11101011000111111111000011101111;
    n2183[298] = 32'b00110100000100000010010001110011;
    n2183[297] = 32'b11111111111111100000011110110111;
    n2183[296] = 32'b00000000100001111010011110000011;
    n2183[295] = 32'b00000000111001111001011100010011;
    n2183[294] = 32'b00000100000001110101001001100011;
    n2183[293] = 32'b11111111111000000001010100110111;
    n2183[292] = 32'b11010110110001010000010100010011;
    n2183[291] = 32'b11100100000111111111000011101111;
    n2183[290] = 32'b00000000000001001000010100010011;
    n2183[289] = 32'b11011101010111111111000011101111;
    n2183[288] = 32'b00000010000000000000010100010011;
    n2183[287] = 32'b11011011010111111111000011101111;
    n2183[286] = 32'b00000000000001000000010100010011;
    n2183[285] = 32'b11011100010111111111000011101111;
    n2183[284] = 32'b00000010000000000000010100010011;
    n2183[283] = 32'b11011010010111111111000011101111;
    n2183[282] = 32'b00110100001100000010010101110011;
    n2183[281] = 32'b11011011010111111111000011101111;
    n2183[280] = 32'b11111111111000000001010100110111;
    n2183[279] = 32'b11011101010001010000010100010011;
    n2183[278] = 32'b11100000110111111111000011101111;
    n2183[277] = 32'b00000000010001000000010000010011;
    n2183[276] = 32'b00110100000101000001000001110011;
    n2183[275] = 32'b11110101000111111111000001101111;
    n2183[274] = 32'b11111110000000010000000100010011;
    n2183[273] = 32'b00000000100100010010101000100011;
    n2183[272] = 32'b00000000000100000000011110010011;
    n2183[271] = 32'b10000000000000000000010010110111;
    n2183[270] = 32'b00000000000100010010111000100011;
    n2183[269] = 32'b00000000100000010010110000100011;
    n2183[268] = 32'b00000000101000010010000000100011;
    n2183[267] = 32'b00000000111101001010000000100011;
    n2183[266] = 32'b00000010000001010001100001100011;
    n2183[265] = 32'b11111111111000000001010100110111;
    n2183[264] = 32'b11010111100001010000010100010011;
    n2183[263] = 32'b11011101000111111111000011101111;
    n2183[262] = 32'b00000000000000010010010100000011;
    n2183[261] = 32'b00000000010000000000010110110111;
    n2183[260] = 32'b10110111000111111111000011101111;
    n2183[259] = 32'b01000111100010001101011110110111;
    n2183[258] = 32'b10101111111001111000011110010011;
    n2183[257] = 32'b00000100111101010000100001100011;
    n2183[256] = 32'b00000000000000000000010100010011;
    n2183[255] = 32'b00000011100000000000000001101111;
    n2183[254] = 32'b11111111111000000001010100110111;
    n2183[253] = 32'b11011001100001010000010100010011;
    n2183[252] = 32'b11011010010111111111000011101111;
    n2183[251] = 32'b00000000010000000000010100110111;
    n2183[250] = 32'b11010011100111111111000011101111;
    n2183[249] = 32'b11111111111000000001010100110111;
    n2183[248] = 32'b11011011010001010000010100010011;
    n2183[247] = 32'b11011001000111111111000011101111;
    n2183[246] = 32'b11111111111111100000011110110111;
    n2183[245] = 32'b00000000100001111010011110000011;
    n2183[244] = 32'b00000000110101111001011100010011;
    n2183[243] = 32'b00000000000001110100011001100011;
    n2183[242] = 32'b00000000001100000000010100010011;
    n2183[241] = 32'b11011100100111111111000011101111;
    n2183[240] = 32'b11000001100111111111000011101111;
    n2183[239] = 32'b11111010000001010000001011100011;
    n2183[238] = 32'b11111111000111111111000001101111;
    n2183[237] = 32'b00000000000000010010010100000011;
    n2183[236] = 32'b00000000010000000000010110110111;
    n2183[235] = 32'b00000000010001011000010110010011;
    n2183[234] = 32'b10110000100111111111000011101111;
    n2183[233] = 32'b00000000000001010000010000010011;
    n2183[232] = 32'b00000000000000010010010100000011;
    n2183[231] = 32'b00000000010000000000010110110111;
    n2183[230] = 32'b00000000100001011000010110010011;
    n2183[229] = 32'b10101111010111111111000011101111;
    n2183[228] = 32'b00000000000001010000011010010011;
    n2183[227] = 32'b11111111110001000111011000010011;
    n2183[226] = 32'b00000000000000000000011100010011;
    n2183[225] = 32'b00000000000000000000011110010011;
    n2183[224] = 32'b00000000010000000000010110110111;
    n2183[223] = 32'b00000000110001011000010110010011;
    n2183[222] = 32'b00000000101101110000010110110011;
    n2183[221] = 32'b00000010110001110001111001100011;
    n2183[220] = 32'b00000000110101111000011110110011;
    n2183[219] = 32'b00000000001000000000010100010011;
    n2183[218] = 32'b11111010000001111001001011100011;
    n2183[217] = 32'b11111111111000000001010100110111;
    n2183[216] = 32'b11011011110001010000010100010011;
    n2183[215] = 32'b11010001000111111111000011101111;
    n2183[214] = 32'b10000000000000000000011110110111;
    n2183[213] = 32'b00000000100001111010001000100011;
    n2183[212] = 32'b00000001110000010010000010000011;
    n2183[211] = 32'b00000001100000010010010000000011;
    n2183[210] = 32'b00000000000001001010000000100011;
    n2183[209] = 32'b00000001010000010010010010000011;
    n2183[208] = 32'b00000010000000010000000100010011;
    n2183[207] = 32'b00000000000000001000000001100111;
    n2183[206] = 32'b00000000000000010010010100000011;
    n2183[205] = 32'b00000000110000010010100000100011;
    n2183[204] = 32'b00000000111000010010011000100011;
    n2183[203] = 32'b00000000110100010010010000100011;
    n2183[202] = 32'b00000000111100010010001000100011;
    n2183[201] = 32'b10101000010111111111000011101111;
    n2183[200] = 32'b00000000110000010010011100000011;
    n2183[199] = 32'b00000000010000010010011110000011;
    n2183[198] = 32'b00000001000000010010011000000011;
    n2183[197] = 32'b00000000101001110010000000100011;
    n2183[196] = 32'b00000000100000010010011010000011;
    n2183[195] = 32'b00000000101001111000011110110011;
    n2183[194] = 32'b00000000010001110000011100010011;
    n2183[193] = 32'b11111000010111111111000001101111;
    n2183[192] = 32'b11111111100000010000000100010011;
    n2183[191] = 32'b00000000000100010010001000100011;
    n2183[190] = 32'b00000000100000010010000000100011;
    n2183[189] = 32'b00000000100000000000011110010011;
    n2183[188] = 32'b00110000000001111011000001110011;
    n2183[187] = 32'b00000000101000000011010100110011;
    n2183[186] = 32'b01000000101000000000010100110011;
    n2183[185] = 32'b11100000010000000000010000110111;
    n2183[184] = 32'b00000000101001000111010000110011;
    n2183[183] = 32'b11111111111000000001010100110111;
    n2183[182] = 32'b11011100000001010000010100010011;
    n2183[181] = 32'b11001000100111111111000011101111;
    n2183[180] = 32'b00000000000001000000010100010011;
    n2183[179] = 32'b11000001110111111111000011101111;
    n2183[178] = 32'b11111111111000000001010100110111;
    n2183[177] = 32'b11011101000001010000010100010011;
    n2183[176] = 32'b11000111010111111111000011101111;
    n2183[175] = 32'b10010111010111111111000011101111;
    n2183[174] = 32'b00000000000001010000100001100011;
    n2183[173] = 32'b11111111111111000000011110110111;
    n2183[172] = 32'b00000000000001111010010000100011;
    n2183[171] = 32'b00000000000001111010011000100011;
    n2183[170] = 32'b11111111111101010000011100110111;
    n2183[169] = 32'b00000000000001110010011110000011;
    n2183[168] = 32'b11111110000001111100111011100011;
    n2183[167] = 32'b00000000000001000000000011100111;
    n2183[166] = 32'b01010010010001010000101000000111;
    n2183[165] = 32'b00000000000000000101111101010010;
    n2183[164] = 32'b01010010010100100100010100001010;
    n2183[163] = 32'b01000011010110000100010101011111;
    n2183[162] = 32'b00000000000000000000000000100000;
    n2183[161] = 32'b01101001011000010111011101000001;
    n2183[160] = 32'b01100111011011100110100101110100;
    n2183[159] = 32'b01101111011001010110111000100000;
    n2183[158] = 32'b00110010001100110111011001110010;
    n2183[157] = 32'b01100101011110000110010101011111;
    n2183[156] = 32'b01101110011010010110001000101110;
    n2183[155] = 32'b00100000001011100010111000101110;
    n2183[154] = 32'b00000000000000000000000000000000;
    n2183[153] = 32'b01100100011000010110111101001100;
    n2183[152] = 32'b00100000011001110110111001101001;
    n2183[151] = 32'b01101101011011110111001001100110;
    n2183[150] = 32'b01001001010100000101001100100000;
    n2183[149] = 32'b01100001011011000110011000100000;
    n2183[148] = 32'b01000000001000000110100001110011;
    n2183[147] = 32'b00000000000000000000000000000000;
    n2183[146] = 32'b00001010001011100010111000101110;
    n2183[145] = 32'b00000000000000000000000000000000;
    n2183[144] = 32'b00000000000000000100101101001111;
    n2183[143] = 32'b01110100011011110110111101000010;
    n2183[142] = 32'b00100000011001110110111001101001;
    n2183[141] = 32'b01101101011011110111001001100110;
    n2183[140] = 32'b00000000000000000000000000100000;
    n2183[139] = 32'b00001010001011100010111000101110;
    n2183[138] = 32'b00000000000000000000000000001010;
    n2183[137] = 32'b00111100000010100000101000001010;
    n2183[136] = 32'b01000101010011100010000000111100;
    n2183[135] = 32'b00110011010101100101001001001111;
    n2183[134] = 32'b01101111010000100010000000110010;
    n2183[133] = 32'b01101111011011000111010001101111;
    n2183[132] = 32'b01110010011001010110010001100001;
    n2183[131] = 32'b00001010001111100011111000100000;
    n2183[130] = 32'b01000100010011000100001000001010;
    n2183[129] = 32'b01001010001000000011101001010110;
    n2183[128] = 32'b00100000001000000110111001100001;
    n2183[127] = 32'b00110000001100100010000000110010;
    n2183[126] = 32'b01001000000010100011010100110010;
    n2183[125] = 32'b00100000001110100101011001010111;
    n2183[124] = 32'b00000000000000000000000000100000;
    n2183[123] = 32'b01001011010011000100001100001010;
    n2183[122] = 32'b00000000001000000010000000111010;
    n2183[121] = 32'b01010011010010010100110100001010;
    n2183[120] = 32'b00000000001000000011101001000001;
    n2183[119] = 32'b01010011010010010101100000001010;
    n2183[118] = 32'b00000000001000000011101001000001;
    n2183[117] = 32'b01000011010011110101001100001010;
    n2183[116] = 32'b00000000001000000010000000111010;
    n2183[115] = 32'b01000101010011010100100100001010;
    n2183[114] = 32'b00000000001000000011101001001101;
    n2183[113] = 32'b01000101010011010100010000001010;
    n2183[112] = 32'b00000000001000000011101001001101;
    n2183[111] = 32'b01110100011101010100000100001010;
    n2183[110] = 32'b01101111011011110110001001101111;
    n2183[109] = 32'b01101110011010010010000001110100;
    n2183[108] = 32'b01110011001100000011000100100000;
    n2183[107] = 32'b01110010010100000010000000101110;
    n2183[106] = 32'b00100000011100110111001101100101;
    n2183[105] = 32'b00100000011110010110111001100001;
    n2183[104] = 32'b00100000011110010110010101101011;
    n2183[103] = 32'b01100001001000000110111101110100;
    n2183[102] = 32'b01110100011100100110111101100010;
    n2183[101] = 32'b00000000000000000000101000101110;
    n2183[100] = 32'b01110010011011110110001001000001;
    n2183[99] = 32'b00101110011001000110010101110100;
    n2183[98] = 32'b00000000000000000000101000001010;
    n2183[97] = 32'b01101001011000010111011001000001;
    n2183[96] = 32'b01101100011000100110000101101100;
    n2183[95] = 32'b01001101010000110010000001100101;
    n2183[94] = 32'b00001010001110100111001101000100;
    n2183[93] = 32'b00100000001110100110100000100000;
    n2183[92] = 32'b01110000011011000110010101001000;
    n2183[91] = 32'b00111010011100100010000000001010;
    n2183[90] = 32'b01110011011001010101001000100000;
    n2183[89] = 32'b01110100011100100110000101110100;
    n2183[88] = 32'b00111010011101010010000000001010;
    n2183[87] = 32'b01101100011100000101010100100000;
    n2183[86] = 32'b00001010011001000110000101101111;
    n2183[85] = 32'b00100000001110100111001100100000;
    n2183[84] = 32'b01110010011011110111010001010011;
    n2183[83] = 32'b01101111011101000010000001100101;
    n2183[82] = 32'b01100001011011000110011000100000;
    n2183[81] = 32'b00100000000010100110100001110011;
    n2183[80] = 32'b01001100001000000011101001101100;
    n2183[79] = 32'b00100000011001000110000101101111;
    n2183[78] = 32'b01101101011011110111001001100110;
    n2183[77] = 32'b01100001011011000110011000100000;
    n2183[76] = 32'b00100000000010100110100001110011;
    n2183[75] = 32'b01000010001000000011101001111000;
    n2183[74] = 32'b00100000011101000110111101101111;
    n2183[73] = 32'b01101101011011110111001001100110;
    n2183[72] = 32'b01100001011011000110011000100000;
    n2183[71] = 32'b00101000001000000110100001110011;
    n2183[70] = 32'b00101001010100000100100101011000;
    n2183[69] = 32'b00111010011001010010000000001010;
    n2183[68] = 32'b01100101011110000100010100100000;
    n2183[67] = 32'b01100101011101000111010101100011;
    n2183[66] = 32'b00000000000000000000000000000000;
    n2183[65] = 32'b01000100010011010100001100001010;
    n2183[64] = 32'b00000000001000000011111000111010;
    n2183[63] = 32'b01100101001000000110111101001110;
    n2183[62] = 32'b01110101011000110110010101111000;
    n2183[61] = 32'b01101100011000100110000101110100;
    n2183[60] = 32'b01110110011000010010000001100101;
    n2183[59] = 32'b01100001011011000110100101100001;
    n2183[58] = 32'b00101110011001010110110001100010;
    n2183[57] = 32'b00000000000000000000000000000000;
    n2183[56] = 32'b01110100011010010111001001010111;
    n2183[55] = 32'b00000000000000000010000001100101;
    n2183[54] = 32'b01110100011110010110001000100000;
    n2183[53] = 32'b01110100001000000111001101100101;
    n2183[52] = 32'b01010000010100110010000001101111;
    n2183[51] = 32'b01101100011001100010000001001001;
    n2183[50] = 32'b00100000011010000111001101100001;
    n2183[49] = 32'b00000000000000000010000001000000;
    n2183[48] = 32'b01111001001010000010000000111111;
    n2183[47] = 32'b00100000001010010110111000101111;
    n2183[46] = 32'b00000000000000000000000000000000;
    n2183[45] = 32'b01100001011011000100011000001010;
    n2183[44] = 32'b01101110011010010110100001110011;
    n2183[43] = 32'b00101110001011100010111001100111;
    n2183[42] = 32'b00000000000000000000000000100000;
    n2183[41] = 32'b01100101001000000110111101001110;
    n2183[40] = 32'b01110101011000110110010101111000;
    n2183[39] = 32'b01101100011000100110000101110100;
    n2183[38] = 32'b00000000000000000010111001100101;
    n2183[37] = 32'b01100001011101100110111001001001;
    n2183[36] = 32'b00100000011001000110100101101100;
    n2183[35] = 32'b00000000010001000100110101000011;
    n2183[34] = 32'b11111111111000000000011001100000;
    n2183[33] = 32'b11111111111000000000011010001000;
    n2183[32] = 32'b11111111111000000000011010001000;
    n2183[31] = 32'b11111111111000000000010000001100;
    n2183[30] = 32'b11111111111000000000011010001000;
    n2183[29] = 32'b11111111111000000000011010001000;
    n2183[28] = 32'b11111111111000000000011010001000;
    n2183[27] = 32'b11111111111000000000011001011000;
    n2183[26] = 32'b11111111111000000000011010001000;
    n2183[25] = 32'b11111111111000000000011010001000;
    n2183[24] = 32'b11111111111000000000011010001000;
    n2183[23] = 32'b11111111111000000000011010001000;
    n2183[22] = 32'b11111111111000000000011010001000;
    n2183[21] = 32'b11111111111000000000010011010000;
    n2183[20] = 32'b11111111111000000000010011100100;
    n2183[19] = 32'b11111111111000000000011010001000;
    n2183[18] = 32'b11111111111000000000010011011000;
    n2183[17] = 32'b11111111111000000000011010001000;
    n2183[16] = 32'b11111111111000000000011010001000;
    n2183[15] = 32'b11111111111000000000011001111000;
    n2183[14] = 32'b00110011001100100011000100110000;
    n2183[13] = 32'b00110111001101100011010100110100;
    n2183[12] = 32'b01100010011000010011100100111000;
    n2183[11] = 32'b01100110011001010110010001100011;
    n2183[10] = 32'b00000000010001010101100001000101;
    n2183[9] = 32'b01011010010010010101001100000000;
    n2183[8] = 32'b01001000010000110000000001000101;
    n2183[7] = 32'b01000110000000000101001101001011;
    n2183[6] = 32'b00000000010010000101001101001100;
    n2183[5] = 32'b00000000000000000000000000000000;
    n2183[4] = 32'b00000000000000000000000000000000;
    n2183[3] = 32'b00000000000000000000000000000000;
    n2183[2] = 32'b00000000000000000000000000000000;
    n2183[1] = 32'b00000000000000000000000000000000;
    n2183[0] = 32'b00000000000000000000000000000000;
    end
  always @(posedge clk_i)
    if (1'b1)
      n2185_data <= n2183[n2160_o];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:553:5  */
endmodule

module neorv32_bus_io_switch_65536_5ac180ff7f766b61e4f33c407b3bcda9bd021f06
  (input  clk_i,
   input  rstn_i,
   input  [31:0] main_req_i_addr,
   input  [31:0] main_req_i_data,
   input  [3:0] main_req_i_ben,
   input  main_req_i_stb,
   input  main_req_i_rw,
   input  main_req_i_src,
   input  main_req_i_priv,
   input  main_req_i_amo,
   input  [3:0] main_req_i_amoop,
   input  main_req_i_fence,
   input  main_req_i_sleep,
   input  main_req_i_debug,
   input  [31:0] dev_00_rsp_i_data,
   input  dev_00_rsp_i_ack,
   input  dev_00_rsp_i_err,
   input  [31:0] dev_01_rsp_i_data,
   input  dev_01_rsp_i_ack,
   input  dev_01_rsp_i_err,
   input  [31:0] dev_02_rsp_i_data,
   input  dev_02_rsp_i_ack,
   input  dev_02_rsp_i_err,
   input  [31:0] dev_03_rsp_i_data,
   input  dev_03_rsp_i_ack,
   input  dev_03_rsp_i_err,
   input  [31:0] dev_04_rsp_i_data,
   input  dev_04_rsp_i_ack,
   input  dev_04_rsp_i_err,
   input  [31:0] dev_05_rsp_i_data,
   input  dev_05_rsp_i_ack,
   input  dev_05_rsp_i_err,
   input  [31:0] dev_06_rsp_i_data,
   input  dev_06_rsp_i_ack,
   input  dev_06_rsp_i_err,
   input  [31:0] dev_07_rsp_i_data,
   input  dev_07_rsp_i_ack,
   input  dev_07_rsp_i_err,
   input  [31:0] dev_08_rsp_i_data,
   input  dev_08_rsp_i_ack,
   input  dev_08_rsp_i_err,
   input  [31:0] dev_09_rsp_i_data,
   input  dev_09_rsp_i_ack,
   input  dev_09_rsp_i_err,
   input  [31:0] dev_10_rsp_i_data,
   input  dev_10_rsp_i_ack,
   input  dev_10_rsp_i_err,
   input  [31:0] dev_11_rsp_i_data,
   input  dev_11_rsp_i_ack,
   input  dev_11_rsp_i_err,
   input  [31:0] dev_12_rsp_i_data,
   input  dev_12_rsp_i_ack,
   input  dev_12_rsp_i_err,
   input  [31:0] dev_13_rsp_i_data,
   input  dev_13_rsp_i_ack,
   input  dev_13_rsp_i_err,
   input  [31:0] dev_14_rsp_i_data,
   input  dev_14_rsp_i_ack,
   input  dev_14_rsp_i_err,
   input  [31:0] dev_15_rsp_i_data,
   input  dev_15_rsp_i_ack,
   input  dev_15_rsp_i_err,
   input  [31:0] dev_16_rsp_i_data,
   input  dev_16_rsp_i_ack,
   input  dev_16_rsp_i_err,
   input  [31:0] dev_17_rsp_i_data,
   input  dev_17_rsp_i_ack,
   input  dev_17_rsp_i_err,
   input  [31:0] dev_18_rsp_i_data,
   input  dev_18_rsp_i_ack,
   input  dev_18_rsp_i_err,
   input  [31:0] dev_19_rsp_i_data,
   input  dev_19_rsp_i_ack,
   input  dev_19_rsp_i_err,
   input  [31:0] dev_20_rsp_i_data,
   input  dev_20_rsp_i_ack,
   input  dev_20_rsp_i_err,
   input  [31:0] dev_21_rsp_i_data,
   input  dev_21_rsp_i_ack,
   input  dev_21_rsp_i_err,
   input  [31:0] dev_22_rsp_i_data,
   input  dev_22_rsp_i_ack,
   input  dev_22_rsp_i_err,
   input  [31:0] dev_23_rsp_i_data,
   input  dev_23_rsp_i_ack,
   input  dev_23_rsp_i_err,
   input  [31:0] dev_24_rsp_i_data,
   input  dev_24_rsp_i_ack,
   input  dev_24_rsp_i_err,
   input  [31:0] dev_25_rsp_i_data,
   input  dev_25_rsp_i_ack,
   input  dev_25_rsp_i_err,
   input  [31:0] dev_26_rsp_i_data,
   input  dev_26_rsp_i_ack,
   input  dev_26_rsp_i_err,
   input  [31:0] dev_27_rsp_i_data,
   input  dev_27_rsp_i_ack,
   input  dev_27_rsp_i_err,
   input  [31:0] dev_28_rsp_i_data,
   input  dev_28_rsp_i_ack,
   input  dev_28_rsp_i_err,
   input  [31:0] dev_29_rsp_i_data,
   input  dev_29_rsp_i_ack,
   input  dev_29_rsp_i_err,
   input  [31:0] dev_30_rsp_i_data,
   input  dev_30_rsp_i_ack,
   input  dev_30_rsp_i_err,
   input  [31:0] dev_31_rsp_i_data,
   input  dev_31_rsp_i_ack,
   input  dev_31_rsp_i_err,
   output [31:0] main_rsp_o_data,
   output main_rsp_o_ack,
   output main_rsp_o_err,
   output [31:0] dev_00_req_o_addr,
   output [31:0] dev_00_req_o_data,
   output [3:0] dev_00_req_o_ben,
   output dev_00_req_o_stb,
   output dev_00_req_o_rw,
   output dev_00_req_o_src,
   output dev_00_req_o_priv,
   output dev_00_req_o_amo,
   output [3:0] dev_00_req_o_amoop,
   output dev_00_req_o_fence,
   output dev_00_req_o_sleep,
   output dev_00_req_o_debug,
   output [31:0] dev_01_req_o_addr,
   output [31:0] dev_01_req_o_data,
   output [3:0] dev_01_req_o_ben,
   output dev_01_req_o_stb,
   output dev_01_req_o_rw,
   output dev_01_req_o_src,
   output dev_01_req_o_priv,
   output dev_01_req_o_amo,
   output [3:0] dev_01_req_o_amoop,
   output dev_01_req_o_fence,
   output dev_01_req_o_sleep,
   output dev_01_req_o_debug,
   output [31:0] dev_02_req_o_addr,
   output [31:0] dev_02_req_o_data,
   output [3:0] dev_02_req_o_ben,
   output dev_02_req_o_stb,
   output dev_02_req_o_rw,
   output dev_02_req_o_src,
   output dev_02_req_o_priv,
   output dev_02_req_o_amo,
   output [3:0] dev_02_req_o_amoop,
   output dev_02_req_o_fence,
   output dev_02_req_o_sleep,
   output dev_02_req_o_debug,
   output [31:0] dev_03_req_o_addr,
   output [31:0] dev_03_req_o_data,
   output [3:0] dev_03_req_o_ben,
   output dev_03_req_o_stb,
   output dev_03_req_o_rw,
   output dev_03_req_o_src,
   output dev_03_req_o_priv,
   output dev_03_req_o_amo,
   output [3:0] dev_03_req_o_amoop,
   output dev_03_req_o_fence,
   output dev_03_req_o_sleep,
   output dev_03_req_o_debug,
   output [31:0] dev_04_req_o_addr,
   output [31:0] dev_04_req_o_data,
   output [3:0] dev_04_req_o_ben,
   output dev_04_req_o_stb,
   output dev_04_req_o_rw,
   output dev_04_req_o_src,
   output dev_04_req_o_priv,
   output dev_04_req_o_amo,
   output [3:0] dev_04_req_o_amoop,
   output dev_04_req_o_fence,
   output dev_04_req_o_sleep,
   output dev_04_req_o_debug,
   output [31:0] dev_05_req_o_addr,
   output [31:0] dev_05_req_o_data,
   output [3:0] dev_05_req_o_ben,
   output dev_05_req_o_stb,
   output dev_05_req_o_rw,
   output dev_05_req_o_src,
   output dev_05_req_o_priv,
   output dev_05_req_o_amo,
   output [3:0] dev_05_req_o_amoop,
   output dev_05_req_o_fence,
   output dev_05_req_o_sleep,
   output dev_05_req_o_debug,
   output [31:0] dev_06_req_o_addr,
   output [31:0] dev_06_req_o_data,
   output [3:0] dev_06_req_o_ben,
   output dev_06_req_o_stb,
   output dev_06_req_o_rw,
   output dev_06_req_o_src,
   output dev_06_req_o_priv,
   output dev_06_req_o_amo,
   output [3:0] dev_06_req_o_amoop,
   output dev_06_req_o_fence,
   output dev_06_req_o_sleep,
   output dev_06_req_o_debug,
   output [31:0] dev_07_req_o_addr,
   output [31:0] dev_07_req_o_data,
   output [3:0] dev_07_req_o_ben,
   output dev_07_req_o_stb,
   output dev_07_req_o_rw,
   output dev_07_req_o_src,
   output dev_07_req_o_priv,
   output dev_07_req_o_amo,
   output [3:0] dev_07_req_o_amoop,
   output dev_07_req_o_fence,
   output dev_07_req_o_sleep,
   output dev_07_req_o_debug,
   output [31:0] dev_08_req_o_addr,
   output [31:0] dev_08_req_o_data,
   output [3:0] dev_08_req_o_ben,
   output dev_08_req_o_stb,
   output dev_08_req_o_rw,
   output dev_08_req_o_src,
   output dev_08_req_o_priv,
   output dev_08_req_o_amo,
   output [3:0] dev_08_req_o_amoop,
   output dev_08_req_o_fence,
   output dev_08_req_o_sleep,
   output dev_08_req_o_debug,
   output [31:0] dev_09_req_o_addr,
   output [31:0] dev_09_req_o_data,
   output [3:0] dev_09_req_o_ben,
   output dev_09_req_o_stb,
   output dev_09_req_o_rw,
   output dev_09_req_o_src,
   output dev_09_req_o_priv,
   output dev_09_req_o_amo,
   output [3:0] dev_09_req_o_amoop,
   output dev_09_req_o_fence,
   output dev_09_req_o_sleep,
   output dev_09_req_o_debug,
   output [31:0] dev_10_req_o_addr,
   output [31:0] dev_10_req_o_data,
   output [3:0] dev_10_req_o_ben,
   output dev_10_req_o_stb,
   output dev_10_req_o_rw,
   output dev_10_req_o_src,
   output dev_10_req_o_priv,
   output dev_10_req_o_amo,
   output [3:0] dev_10_req_o_amoop,
   output dev_10_req_o_fence,
   output dev_10_req_o_sleep,
   output dev_10_req_o_debug,
   output [31:0] dev_11_req_o_addr,
   output [31:0] dev_11_req_o_data,
   output [3:0] dev_11_req_o_ben,
   output dev_11_req_o_stb,
   output dev_11_req_o_rw,
   output dev_11_req_o_src,
   output dev_11_req_o_priv,
   output dev_11_req_o_amo,
   output [3:0] dev_11_req_o_amoop,
   output dev_11_req_o_fence,
   output dev_11_req_o_sleep,
   output dev_11_req_o_debug,
   output [31:0] dev_12_req_o_addr,
   output [31:0] dev_12_req_o_data,
   output [3:0] dev_12_req_o_ben,
   output dev_12_req_o_stb,
   output dev_12_req_o_rw,
   output dev_12_req_o_src,
   output dev_12_req_o_priv,
   output dev_12_req_o_amo,
   output [3:0] dev_12_req_o_amoop,
   output dev_12_req_o_fence,
   output dev_12_req_o_sleep,
   output dev_12_req_o_debug,
   output [31:0] dev_13_req_o_addr,
   output [31:0] dev_13_req_o_data,
   output [3:0] dev_13_req_o_ben,
   output dev_13_req_o_stb,
   output dev_13_req_o_rw,
   output dev_13_req_o_src,
   output dev_13_req_o_priv,
   output dev_13_req_o_amo,
   output [3:0] dev_13_req_o_amoop,
   output dev_13_req_o_fence,
   output dev_13_req_o_sleep,
   output dev_13_req_o_debug,
   output [31:0] dev_14_req_o_addr,
   output [31:0] dev_14_req_o_data,
   output [3:0] dev_14_req_o_ben,
   output dev_14_req_o_stb,
   output dev_14_req_o_rw,
   output dev_14_req_o_src,
   output dev_14_req_o_priv,
   output dev_14_req_o_amo,
   output [3:0] dev_14_req_o_amoop,
   output dev_14_req_o_fence,
   output dev_14_req_o_sleep,
   output dev_14_req_o_debug,
   output [31:0] dev_15_req_o_addr,
   output [31:0] dev_15_req_o_data,
   output [3:0] dev_15_req_o_ben,
   output dev_15_req_o_stb,
   output dev_15_req_o_rw,
   output dev_15_req_o_src,
   output dev_15_req_o_priv,
   output dev_15_req_o_amo,
   output [3:0] dev_15_req_o_amoop,
   output dev_15_req_o_fence,
   output dev_15_req_o_sleep,
   output dev_15_req_o_debug,
   output [31:0] dev_16_req_o_addr,
   output [31:0] dev_16_req_o_data,
   output [3:0] dev_16_req_o_ben,
   output dev_16_req_o_stb,
   output dev_16_req_o_rw,
   output dev_16_req_o_src,
   output dev_16_req_o_priv,
   output dev_16_req_o_amo,
   output [3:0] dev_16_req_o_amoop,
   output dev_16_req_o_fence,
   output dev_16_req_o_sleep,
   output dev_16_req_o_debug,
   output [31:0] dev_17_req_o_addr,
   output [31:0] dev_17_req_o_data,
   output [3:0] dev_17_req_o_ben,
   output dev_17_req_o_stb,
   output dev_17_req_o_rw,
   output dev_17_req_o_src,
   output dev_17_req_o_priv,
   output dev_17_req_o_amo,
   output [3:0] dev_17_req_o_amoop,
   output dev_17_req_o_fence,
   output dev_17_req_o_sleep,
   output dev_17_req_o_debug,
   output [31:0] dev_18_req_o_addr,
   output [31:0] dev_18_req_o_data,
   output [3:0] dev_18_req_o_ben,
   output dev_18_req_o_stb,
   output dev_18_req_o_rw,
   output dev_18_req_o_src,
   output dev_18_req_o_priv,
   output dev_18_req_o_amo,
   output [3:0] dev_18_req_o_amoop,
   output dev_18_req_o_fence,
   output dev_18_req_o_sleep,
   output dev_18_req_o_debug,
   output [31:0] dev_19_req_o_addr,
   output [31:0] dev_19_req_o_data,
   output [3:0] dev_19_req_o_ben,
   output dev_19_req_o_stb,
   output dev_19_req_o_rw,
   output dev_19_req_o_src,
   output dev_19_req_o_priv,
   output dev_19_req_o_amo,
   output [3:0] dev_19_req_o_amoop,
   output dev_19_req_o_fence,
   output dev_19_req_o_sleep,
   output dev_19_req_o_debug,
   output [31:0] dev_20_req_o_addr,
   output [31:0] dev_20_req_o_data,
   output [3:0] dev_20_req_o_ben,
   output dev_20_req_o_stb,
   output dev_20_req_o_rw,
   output dev_20_req_o_src,
   output dev_20_req_o_priv,
   output dev_20_req_o_amo,
   output [3:0] dev_20_req_o_amoop,
   output dev_20_req_o_fence,
   output dev_20_req_o_sleep,
   output dev_20_req_o_debug,
   output [31:0] dev_21_req_o_addr,
   output [31:0] dev_21_req_o_data,
   output [3:0] dev_21_req_o_ben,
   output dev_21_req_o_stb,
   output dev_21_req_o_rw,
   output dev_21_req_o_src,
   output dev_21_req_o_priv,
   output dev_21_req_o_amo,
   output [3:0] dev_21_req_o_amoop,
   output dev_21_req_o_fence,
   output dev_21_req_o_sleep,
   output dev_21_req_o_debug,
   output [31:0] dev_22_req_o_addr,
   output [31:0] dev_22_req_o_data,
   output [3:0] dev_22_req_o_ben,
   output dev_22_req_o_stb,
   output dev_22_req_o_rw,
   output dev_22_req_o_src,
   output dev_22_req_o_priv,
   output dev_22_req_o_amo,
   output [3:0] dev_22_req_o_amoop,
   output dev_22_req_o_fence,
   output dev_22_req_o_sleep,
   output dev_22_req_o_debug,
   output [31:0] dev_23_req_o_addr,
   output [31:0] dev_23_req_o_data,
   output [3:0] dev_23_req_o_ben,
   output dev_23_req_o_stb,
   output dev_23_req_o_rw,
   output dev_23_req_o_src,
   output dev_23_req_o_priv,
   output dev_23_req_o_amo,
   output [3:0] dev_23_req_o_amoop,
   output dev_23_req_o_fence,
   output dev_23_req_o_sleep,
   output dev_23_req_o_debug,
   output [31:0] dev_24_req_o_addr,
   output [31:0] dev_24_req_o_data,
   output [3:0] dev_24_req_o_ben,
   output dev_24_req_o_stb,
   output dev_24_req_o_rw,
   output dev_24_req_o_src,
   output dev_24_req_o_priv,
   output dev_24_req_o_amo,
   output [3:0] dev_24_req_o_amoop,
   output dev_24_req_o_fence,
   output dev_24_req_o_sleep,
   output dev_24_req_o_debug,
   output [31:0] dev_25_req_o_addr,
   output [31:0] dev_25_req_o_data,
   output [3:0] dev_25_req_o_ben,
   output dev_25_req_o_stb,
   output dev_25_req_o_rw,
   output dev_25_req_o_src,
   output dev_25_req_o_priv,
   output dev_25_req_o_amo,
   output [3:0] dev_25_req_o_amoop,
   output dev_25_req_o_fence,
   output dev_25_req_o_sleep,
   output dev_25_req_o_debug,
   output [31:0] dev_26_req_o_addr,
   output [31:0] dev_26_req_o_data,
   output [3:0] dev_26_req_o_ben,
   output dev_26_req_o_stb,
   output dev_26_req_o_rw,
   output dev_26_req_o_src,
   output dev_26_req_o_priv,
   output dev_26_req_o_amo,
   output [3:0] dev_26_req_o_amoop,
   output dev_26_req_o_fence,
   output dev_26_req_o_sleep,
   output dev_26_req_o_debug,
   output [31:0] dev_27_req_o_addr,
   output [31:0] dev_27_req_o_data,
   output [3:0] dev_27_req_o_ben,
   output dev_27_req_o_stb,
   output dev_27_req_o_rw,
   output dev_27_req_o_src,
   output dev_27_req_o_priv,
   output dev_27_req_o_amo,
   output [3:0] dev_27_req_o_amoop,
   output dev_27_req_o_fence,
   output dev_27_req_o_sleep,
   output dev_27_req_o_debug,
   output [31:0] dev_28_req_o_addr,
   output [31:0] dev_28_req_o_data,
   output [3:0] dev_28_req_o_ben,
   output dev_28_req_o_stb,
   output dev_28_req_o_rw,
   output dev_28_req_o_src,
   output dev_28_req_o_priv,
   output dev_28_req_o_amo,
   output [3:0] dev_28_req_o_amoop,
   output dev_28_req_o_fence,
   output dev_28_req_o_sleep,
   output dev_28_req_o_debug,
   output [31:0] dev_29_req_o_addr,
   output [31:0] dev_29_req_o_data,
   output [3:0] dev_29_req_o_ben,
   output dev_29_req_o_stb,
   output dev_29_req_o_rw,
   output dev_29_req_o_src,
   output dev_29_req_o_priv,
   output dev_29_req_o_amo,
   output [3:0] dev_29_req_o_amoop,
   output dev_29_req_o_fence,
   output dev_29_req_o_sleep,
   output dev_29_req_o_debug,
   output [31:0] dev_30_req_o_addr,
   output [31:0] dev_30_req_o_data,
   output [3:0] dev_30_req_o_ben,
   output dev_30_req_o_stb,
   output dev_30_req_o_rw,
   output dev_30_req_o_src,
   output dev_30_req_o_priv,
   output dev_30_req_o_amo,
   output [3:0] dev_30_req_o_amoop,
   output dev_30_req_o_fence,
   output dev_30_req_o_sleep,
   output dev_30_req_o_debug,
   output [31:0] dev_31_req_o_addr,
   output [31:0] dev_31_req_o_data,
   output [3:0] dev_31_req_o_ben,
   output dev_31_req_o_stb,
   output dev_31_req_o_rw,
   output dev_31_req_o_src,
   output dev_31_req_o_priv,
   output dev_31_req_o_amo,
   output [3:0] dev_31_req_o_amoop,
   output dev_31_req_o_fence,
   output dev_31_req_o_sleep,
   output dev_31_req_o_debug);
  wire [79:0] n1580_o;
  wire [31:0] n1582_o;
  wire n1583_o;
  wire n1584_o;
  wire [31:0] n1586_o;
  wire [31:0] n1587_o;
  wire [3:0] n1588_o;
  wire n1589_o;
  wire n1590_o;
  wire n1591_o;
  wire n1592_o;
  wire n1593_o;
  wire [3:0] n1594_o;
  wire n1595_o;
  wire n1596_o;
  wire n1597_o;
  wire [33:0] n1598_o;
  wire [31:0] n1600_o;
  wire [31:0] n1601_o;
  wire [3:0] n1602_o;
  wire n1603_o;
  wire n1604_o;
  wire n1605_o;
  wire n1606_o;
  wire n1607_o;
  wire [3:0] n1608_o;
  wire n1609_o;
  wire n1610_o;
  wire n1611_o;
  wire [33:0] n1612_o;
  wire [31:0] n1614_o;
  wire [31:0] n1615_o;
  wire [3:0] n1616_o;
  wire n1617_o;
  wire n1618_o;
  wire n1619_o;
  wire n1620_o;
  wire n1621_o;
  wire [3:0] n1622_o;
  wire n1623_o;
  wire n1624_o;
  wire n1625_o;
  wire [33:0] n1626_o;
  wire [31:0] n1628_o;
  wire [31:0] n1629_o;
  wire [3:0] n1630_o;
  wire n1631_o;
  wire n1632_o;
  wire n1633_o;
  wire n1634_o;
  wire n1635_o;
  wire [3:0] n1636_o;
  wire n1637_o;
  wire n1638_o;
  wire n1639_o;
  wire [33:0] n1640_o;
  wire [31:0] n1642_o;
  wire [31:0] n1643_o;
  wire [3:0] n1644_o;
  wire n1645_o;
  wire n1646_o;
  wire n1647_o;
  wire n1648_o;
  wire n1649_o;
  wire [3:0] n1650_o;
  wire n1651_o;
  wire n1652_o;
  wire n1653_o;
  wire [33:0] n1654_o;
  wire [31:0] n1656_o;
  wire [31:0] n1657_o;
  wire [3:0] n1658_o;
  wire n1659_o;
  wire n1660_o;
  wire n1661_o;
  wire n1662_o;
  wire n1663_o;
  wire [3:0] n1664_o;
  wire n1665_o;
  wire n1666_o;
  wire n1667_o;
  wire [33:0] n1668_o;
  wire [31:0] n1670_o;
  wire [31:0] n1671_o;
  wire [3:0] n1672_o;
  wire n1673_o;
  wire n1674_o;
  wire n1675_o;
  wire n1676_o;
  wire n1677_o;
  wire [3:0] n1678_o;
  wire n1679_o;
  wire n1680_o;
  wire n1681_o;
  wire [33:0] n1682_o;
  wire [31:0] n1684_o;
  wire [31:0] n1685_o;
  wire [3:0] n1686_o;
  wire n1687_o;
  wire n1688_o;
  wire n1689_o;
  wire n1690_o;
  wire n1691_o;
  wire [3:0] n1692_o;
  wire n1693_o;
  wire n1694_o;
  wire n1695_o;
  wire [33:0] n1696_o;
  wire [31:0] n1698_o;
  wire [31:0] n1699_o;
  wire [3:0] n1700_o;
  wire n1701_o;
  wire n1702_o;
  wire n1703_o;
  wire n1704_o;
  wire n1705_o;
  wire [3:0] n1706_o;
  wire n1707_o;
  wire n1708_o;
  wire n1709_o;
  wire [33:0] n1710_o;
  wire [31:0] n1712_o;
  wire [31:0] n1713_o;
  wire [3:0] n1714_o;
  wire n1715_o;
  wire n1716_o;
  wire n1717_o;
  wire n1718_o;
  wire n1719_o;
  wire [3:0] n1720_o;
  wire n1721_o;
  wire n1722_o;
  wire n1723_o;
  wire [33:0] n1724_o;
  wire [31:0] n1726_o;
  wire [31:0] n1727_o;
  wire [3:0] n1728_o;
  wire n1729_o;
  wire n1730_o;
  wire n1731_o;
  wire n1732_o;
  wire n1733_o;
  wire [3:0] n1734_o;
  wire n1735_o;
  wire n1736_o;
  wire n1737_o;
  wire [33:0] n1738_o;
  wire [31:0] n1740_o;
  wire [31:0] n1741_o;
  wire [3:0] n1742_o;
  wire n1743_o;
  wire n1744_o;
  wire n1745_o;
  wire n1746_o;
  wire n1747_o;
  wire [3:0] n1748_o;
  wire n1749_o;
  wire n1750_o;
  wire n1751_o;
  wire [33:0] n1752_o;
  wire [31:0] n1754_o;
  wire [31:0] n1755_o;
  wire [3:0] n1756_o;
  wire n1757_o;
  wire n1758_o;
  wire n1759_o;
  wire n1760_o;
  wire n1761_o;
  wire [3:0] n1762_o;
  wire n1763_o;
  wire n1764_o;
  wire n1765_o;
  wire [33:0] n1766_o;
  wire [31:0] n1768_o;
  wire [31:0] n1769_o;
  wire [3:0] n1770_o;
  wire n1771_o;
  wire n1772_o;
  wire n1773_o;
  wire n1774_o;
  wire n1775_o;
  wire [3:0] n1776_o;
  wire n1777_o;
  wire n1778_o;
  wire n1779_o;
  wire [33:0] n1780_o;
  wire [31:0] n1782_o;
  wire [31:0] n1783_o;
  wire [3:0] n1784_o;
  wire n1785_o;
  wire n1786_o;
  wire n1787_o;
  wire n1788_o;
  wire n1789_o;
  wire [3:0] n1790_o;
  wire n1791_o;
  wire n1792_o;
  wire n1793_o;
  wire [33:0] n1794_o;
  wire [31:0] n1796_o;
  wire [31:0] n1797_o;
  wire [3:0] n1798_o;
  wire n1799_o;
  wire n1800_o;
  wire n1801_o;
  wire n1802_o;
  wire n1803_o;
  wire [3:0] n1804_o;
  wire n1805_o;
  wire n1806_o;
  wire n1807_o;
  wire [33:0] n1808_o;
  wire [31:0] n1810_o;
  wire [31:0] n1811_o;
  wire [3:0] n1812_o;
  wire n1813_o;
  wire n1814_o;
  wire n1815_o;
  wire n1816_o;
  wire n1817_o;
  wire [3:0] n1818_o;
  wire n1819_o;
  wire n1820_o;
  wire n1821_o;
  wire [33:0] n1822_o;
  wire [31:0] n1824_o;
  wire [31:0] n1825_o;
  wire [3:0] n1826_o;
  wire n1827_o;
  wire n1828_o;
  wire n1829_o;
  wire n1830_o;
  wire n1831_o;
  wire [3:0] n1832_o;
  wire n1833_o;
  wire n1834_o;
  wire n1835_o;
  wire [33:0] n1836_o;
  wire [31:0] n1838_o;
  wire [31:0] n1839_o;
  wire [3:0] n1840_o;
  wire n1841_o;
  wire n1842_o;
  wire n1843_o;
  wire n1844_o;
  wire n1845_o;
  wire [3:0] n1846_o;
  wire n1847_o;
  wire n1848_o;
  wire n1849_o;
  wire [33:0] n1850_o;
  wire [31:0] n1852_o;
  wire [31:0] n1853_o;
  wire [3:0] n1854_o;
  wire n1855_o;
  wire n1856_o;
  wire n1857_o;
  wire n1858_o;
  wire n1859_o;
  wire [3:0] n1860_o;
  wire n1861_o;
  wire n1862_o;
  wire n1863_o;
  wire [33:0] n1864_o;
  wire [31:0] n1866_o;
  wire [31:0] n1867_o;
  wire [3:0] n1868_o;
  wire n1869_o;
  wire n1870_o;
  wire n1871_o;
  wire n1872_o;
  wire n1873_o;
  wire [3:0] n1874_o;
  wire n1875_o;
  wire n1876_o;
  wire n1877_o;
  wire [33:0] n1878_o;
  wire [31:0] n1880_o;
  wire [31:0] n1881_o;
  wire [3:0] n1882_o;
  wire n1883_o;
  wire n1884_o;
  wire n1885_o;
  wire n1886_o;
  wire n1887_o;
  wire [3:0] n1888_o;
  wire n1889_o;
  wire n1890_o;
  wire n1891_o;
  wire [33:0] n1892_o;
  wire [31:0] n1894_o;
  wire [31:0] n1895_o;
  wire [3:0] n1896_o;
  wire n1897_o;
  wire n1898_o;
  wire n1899_o;
  wire n1900_o;
  wire n1901_o;
  wire [3:0] n1902_o;
  wire n1903_o;
  wire n1904_o;
  wire n1905_o;
  wire [33:0] n1906_o;
  wire [31:0] n1908_o;
  wire [31:0] n1909_o;
  wire [3:0] n1910_o;
  wire n1911_o;
  wire n1912_o;
  wire n1913_o;
  wire n1914_o;
  wire n1915_o;
  wire [3:0] n1916_o;
  wire n1917_o;
  wire n1918_o;
  wire n1919_o;
  wire [33:0] n1920_o;
  wire [31:0] n1922_o;
  wire [31:0] n1923_o;
  wire [3:0] n1924_o;
  wire n1925_o;
  wire n1926_o;
  wire n1927_o;
  wire n1928_o;
  wire n1929_o;
  wire [3:0] n1930_o;
  wire n1931_o;
  wire n1932_o;
  wire n1933_o;
  wire [33:0] n1934_o;
  wire [31:0] n1936_o;
  wire [31:0] n1937_o;
  wire [3:0] n1938_o;
  wire n1939_o;
  wire n1940_o;
  wire n1941_o;
  wire n1942_o;
  wire n1943_o;
  wire [3:0] n1944_o;
  wire n1945_o;
  wire n1946_o;
  wire n1947_o;
  wire [33:0] n1948_o;
  wire [31:0] n1950_o;
  wire [31:0] n1951_o;
  wire [3:0] n1952_o;
  wire n1953_o;
  wire n1954_o;
  wire n1955_o;
  wire n1956_o;
  wire n1957_o;
  wire [3:0] n1958_o;
  wire n1959_o;
  wire n1960_o;
  wire n1961_o;
  wire [33:0] n1962_o;
  wire [31:0] n1964_o;
  wire [31:0] n1965_o;
  wire [3:0] n1966_o;
  wire n1967_o;
  wire n1968_o;
  wire n1969_o;
  wire n1970_o;
  wire n1971_o;
  wire [3:0] n1972_o;
  wire n1973_o;
  wire n1974_o;
  wire n1975_o;
  wire [33:0] n1976_o;
  wire [31:0] n1978_o;
  wire [31:0] n1979_o;
  wire [3:0] n1980_o;
  wire n1981_o;
  wire n1982_o;
  wire n1983_o;
  wire n1984_o;
  wire n1985_o;
  wire [3:0] n1986_o;
  wire n1987_o;
  wire n1988_o;
  wire n1989_o;
  wire [33:0] n1990_o;
  wire [31:0] n1992_o;
  wire [31:0] n1993_o;
  wire [3:0] n1994_o;
  wire n1995_o;
  wire n1996_o;
  wire n1997_o;
  wire n1998_o;
  wire n1999_o;
  wire [3:0] n2000_o;
  wire n2001_o;
  wire n2002_o;
  wire n2003_o;
  wire [33:0] n2004_o;
  wire [31:0] n2006_o;
  wire [31:0] n2007_o;
  wire [3:0] n2008_o;
  wire n2009_o;
  wire n2010_o;
  wire n2011_o;
  wire n2012_o;
  wire n2013_o;
  wire [3:0] n2014_o;
  wire n2015_o;
  wire n2016_o;
  wire n2017_o;
  wire [33:0] n2018_o;
  wire [31:0] n2020_o;
  wire [31:0] n2021_o;
  wire [3:0] n2022_o;
  wire n2023_o;
  wire n2024_o;
  wire n2025_o;
  wire n2026_o;
  wire n2027_o;
  wire [3:0] n2028_o;
  wire n2029_o;
  wire n2030_o;
  wire n2031_o;
  wire [33:0] n2032_o;
  wire [2559:0] dev_req;
  wire [1087:0] dev_rsp;
  wire [79:0] main_req;
  wire [33:0] main_rsp;
  wire [33:0] neorv32_bus_reg_inst_n2033;
  wire [79:0] neorv32_bus_reg_inst_n2034;
  wire [31:0] neorv32_bus_reg_inst_host_rsp_o_data;
  wire neorv32_bus_reg_inst_host_rsp_o_ack;
  wire neorv32_bus_reg_inst_host_rsp_o_err;
  wire [31:0] neorv32_bus_reg_inst_device_req_o_addr;
  wire [31:0] neorv32_bus_reg_inst_device_req_o_data;
  wire [3:0] neorv32_bus_reg_inst_device_req_o_ben;
  wire neorv32_bus_reg_inst_device_req_o_stb;
  wire neorv32_bus_reg_inst_device_req_o_rw;
  wire neorv32_bus_reg_inst_device_req_o_src;
  wire neorv32_bus_reg_inst_device_req_o_priv;
  wire neorv32_bus_reg_inst_device_req_o_amo;
  wire [3:0] neorv32_bus_reg_inst_device_req_o_amoop;
  wire neorv32_bus_reg_inst_device_req_o_fence;
  wire neorv32_bus_reg_inst_device_req_o_sleep;
  wire neorv32_bus_reg_inst_device_req_o_debug;
  wire [31:0] n2035_o;
  wire [31:0] n2036_o;
  wire [3:0] n2037_o;
  wire n2038_o;
  wire n2039_o;
  wire n2040_o;
  wire n2041_o;
  wire n2042_o;
  wire [3:0] n2043_o;
  wire n2044_o;
  wire n2045_o;
  wire n2046_o;
  wire [33:0] n2047_o;
  wire [79:0] n2049_o;
  wire [31:0] n2051_o;
  wire n2052_o;
  wire n2053_o;
  wire [79:0] n2056_o;
  wire [79:0] n2057_o;
  wire [79:0] n2058_o;
  wire [79:0] n2059_o;
  wire [79:0] n2060_o;
  wire [79:0] n2061_o;
  wire [79:0] n2062_o;
  wire [79:0] n2063_o;
  wire [79:0] n2064_o;
  wire [79:0] n2065_o;
  wire [79:0] n2066_o;
  wire [79:0] n2067_o;
  wire [79:0] n2068_o;
  wire [79:0] n2069_o;
  wire [79:0] n2070_o;
  wire [79:0] n2071_o;
  wire [79:0] n2072_o;
  wire [79:0] n2073_o;
  wire [79:0] n2074_o;
  wire [79:0] n2075_o;
  wire [79:0] n2076_o;
  wire [79:0] n2077_o;
  wire [79:0] n2078_o;
  wire [79:0] n2079_o;
  wire [79:0] n2080_o;
  wire [79:0] n2081_o;
  wire [79:0] n2082_o;
  wire [79:0] n2083_o;
  wire [79:0] n2084_o;
  wire [79:0] n2085_o;
  wire [79:0] n2086_o;
  wire [79:0] n2087_o;
  wire [4:0] n2089_o;
  wire n2091_o;
  wire n2092_o;
  wire n2094_o;
  wire [10:0] n2095_o;
  wire [67:0] n2096_o;
  wire [4:0] n2100_o;
  wire n2102_o;
  wire n2103_o;
  wire n2105_o;
  wire [10:0] n2106_o;
  wire [67:0] n2107_o;
  localparam [33:0] n2111_o = 34'b0000000000000000000000000000000000;
  wire [31:0] n2112_o;
  wire [33:0] n2113_o;
  wire [31:0] n2114_o;
  wire [31:0] n2115_o;
  localparam [33:0] n2116_o = 34'b0000000000000000000000000000000000;
  wire [1:0] n2117_o;
  wire [33:0] n2118_o;
  wire n2119_o;
  wire [33:0] n2120_o;
  wire n2121_o;
  wire n2122_o;
  wire n2123_o;
  wire [33:0] n2124_o;
  wire n2125_o;
  wire [33:0] n2126_o;
  wire n2127_o;
  wire n2128_o;
  wire [33:0] n2129_o;
  wire [31:0] n2130_o;
  wire [33:0] n2131_o;
  wire [31:0] n2132_o;
  wire [31:0] n2133_o;
  wire [33:0] n2134_o;
  wire n2135_o;
  wire [33:0] n2136_o;
  wire n2137_o;
  wire n2138_o;
  wire [33:0] n2139_o;
  wire n2140_o;
  wire [33:0] n2141_o;
  wire n2142_o;
  wire n2143_o;
  wire [33:0] n2144_o;
  wire [2559:0] n2147_o;
  wire [1087:0] n2148_o;
  assign main_rsp_o_data = n1582_o;
  assign main_rsp_o_ack = n1583_o;
  assign main_rsp_o_err = n1584_o;
  assign dev_00_req_o_addr = n1586_o;
  assign dev_00_req_o_data = n1587_o;
  assign dev_00_req_o_ben = n1588_o;
  assign dev_00_req_o_stb = n1589_o;
  assign dev_00_req_o_rw = n1590_o;
  assign dev_00_req_o_src = n1591_o;
  assign dev_00_req_o_priv = n1592_o;
  assign dev_00_req_o_amo = n1593_o;
  assign dev_00_req_o_amoop = n1594_o;
  assign dev_00_req_o_fence = n1595_o;
  assign dev_00_req_o_sleep = n1596_o;
  assign dev_00_req_o_debug = n1597_o;
  assign dev_01_req_o_addr = n1600_o;
  assign dev_01_req_o_data = n1601_o;
  assign dev_01_req_o_ben = n1602_o;
  assign dev_01_req_o_stb = n1603_o;
  assign dev_01_req_o_rw = n1604_o;
  assign dev_01_req_o_src = n1605_o;
  assign dev_01_req_o_priv = n1606_o;
  assign dev_01_req_o_amo = n1607_o;
  assign dev_01_req_o_amoop = n1608_o;
  assign dev_01_req_o_fence = n1609_o;
  assign dev_01_req_o_sleep = n1610_o;
  assign dev_01_req_o_debug = n1611_o;
  assign dev_02_req_o_addr = n1614_o;
  assign dev_02_req_o_data = n1615_o;
  assign dev_02_req_o_ben = n1616_o;
  assign dev_02_req_o_stb = n1617_o;
  assign dev_02_req_o_rw = n1618_o;
  assign dev_02_req_o_src = n1619_o;
  assign dev_02_req_o_priv = n1620_o;
  assign dev_02_req_o_amo = n1621_o;
  assign dev_02_req_o_amoop = n1622_o;
  assign dev_02_req_o_fence = n1623_o;
  assign dev_02_req_o_sleep = n1624_o;
  assign dev_02_req_o_debug = n1625_o;
  assign dev_03_req_o_addr = n1628_o;
  assign dev_03_req_o_data = n1629_o;
  assign dev_03_req_o_ben = n1630_o;
  assign dev_03_req_o_stb = n1631_o;
  assign dev_03_req_o_rw = n1632_o;
  assign dev_03_req_o_src = n1633_o;
  assign dev_03_req_o_priv = n1634_o;
  assign dev_03_req_o_amo = n1635_o;
  assign dev_03_req_o_amoop = n1636_o;
  assign dev_03_req_o_fence = n1637_o;
  assign dev_03_req_o_sleep = n1638_o;
  assign dev_03_req_o_debug = n1639_o;
  assign dev_04_req_o_addr = n1642_o;
  assign dev_04_req_o_data = n1643_o;
  assign dev_04_req_o_ben = n1644_o;
  assign dev_04_req_o_stb = n1645_o;
  assign dev_04_req_o_rw = n1646_o;
  assign dev_04_req_o_src = n1647_o;
  assign dev_04_req_o_priv = n1648_o;
  assign dev_04_req_o_amo = n1649_o;
  assign dev_04_req_o_amoop = n1650_o;
  assign dev_04_req_o_fence = n1651_o;
  assign dev_04_req_o_sleep = n1652_o;
  assign dev_04_req_o_debug = n1653_o;
  assign dev_05_req_o_addr = n1656_o;
  assign dev_05_req_o_data = n1657_o;
  assign dev_05_req_o_ben = n1658_o;
  assign dev_05_req_o_stb = n1659_o;
  assign dev_05_req_o_rw = n1660_o;
  assign dev_05_req_o_src = n1661_o;
  assign dev_05_req_o_priv = n1662_o;
  assign dev_05_req_o_amo = n1663_o;
  assign dev_05_req_o_amoop = n1664_o;
  assign dev_05_req_o_fence = n1665_o;
  assign dev_05_req_o_sleep = n1666_o;
  assign dev_05_req_o_debug = n1667_o;
  assign dev_06_req_o_addr = n1670_o;
  assign dev_06_req_o_data = n1671_o;
  assign dev_06_req_o_ben = n1672_o;
  assign dev_06_req_o_stb = n1673_o;
  assign dev_06_req_o_rw = n1674_o;
  assign dev_06_req_o_src = n1675_o;
  assign dev_06_req_o_priv = n1676_o;
  assign dev_06_req_o_amo = n1677_o;
  assign dev_06_req_o_amoop = n1678_o;
  assign dev_06_req_o_fence = n1679_o;
  assign dev_06_req_o_sleep = n1680_o;
  assign dev_06_req_o_debug = n1681_o;
  assign dev_07_req_o_addr = n1684_o;
  assign dev_07_req_o_data = n1685_o;
  assign dev_07_req_o_ben = n1686_o;
  assign dev_07_req_o_stb = n1687_o;
  assign dev_07_req_o_rw = n1688_o;
  assign dev_07_req_o_src = n1689_o;
  assign dev_07_req_o_priv = n1690_o;
  assign dev_07_req_o_amo = n1691_o;
  assign dev_07_req_o_amoop = n1692_o;
  assign dev_07_req_o_fence = n1693_o;
  assign dev_07_req_o_sleep = n1694_o;
  assign dev_07_req_o_debug = n1695_o;
  assign dev_08_req_o_addr = n1698_o;
  assign dev_08_req_o_data = n1699_o;
  assign dev_08_req_o_ben = n1700_o;
  assign dev_08_req_o_stb = n1701_o;
  assign dev_08_req_o_rw = n1702_o;
  assign dev_08_req_o_src = n1703_o;
  assign dev_08_req_o_priv = n1704_o;
  assign dev_08_req_o_amo = n1705_o;
  assign dev_08_req_o_amoop = n1706_o;
  assign dev_08_req_o_fence = n1707_o;
  assign dev_08_req_o_sleep = n1708_o;
  assign dev_08_req_o_debug = n1709_o;
  assign dev_09_req_o_addr = n1712_o;
  assign dev_09_req_o_data = n1713_o;
  assign dev_09_req_o_ben = n1714_o;
  assign dev_09_req_o_stb = n1715_o;
  assign dev_09_req_o_rw = n1716_o;
  assign dev_09_req_o_src = n1717_o;
  assign dev_09_req_o_priv = n1718_o;
  assign dev_09_req_o_amo = n1719_o;
  assign dev_09_req_o_amoop = n1720_o;
  assign dev_09_req_o_fence = n1721_o;
  assign dev_09_req_o_sleep = n1722_o;
  assign dev_09_req_o_debug = n1723_o;
  assign dev_10_req_o_addr = n1726_o;
  assign dev_10_req_o_data = n1727_o;
  assign dev_10_req_o_ben = n1728_o;
  assign dev_10_req_o_stb = n1729_o;
  assign dev_10_req_o_rw = n1730_o;
  assign dev_10_req_o_src = n1731_o;
  assign dev_10_req_o_priv = n1732_o;
  assign dev_10_req_o_amo = n1733_o;
  assign dev_10_req_o_amoop = n1734_o;
  assign dev_10_req_o_fence = n1735_o;
  assign dev_10_req_o_sleep = n1736_o;
  assign dev_10_req_o_debug = n1737_o;
  assign dev_11_req_o_addr = n1740_o;
  assign dev_11_req_o_data = n1741_o;
  assign dev_11_req_o_ben = n1742_o;
  assign dev_11_req_o_stb = n1743_o;
  assign dev_11_req_o_rw = n1744_o;
  assign dev_11_req_o_src = n1745_o;
  assign dev_11_req_o_priv = n1746_o;
  assign dev_11_req_o_amo = n1747_o;
  assign dev_11_req_o_amoop = n1748_o;
  assign dev_11_req_o_fence = n1749_o;
  assign dev_11_req_o_sleep = n1750_o;
  assign dev_11_req_o_debug = n1751_o;
  assign dev_12_req_o_addr = n1754_o;
  assign dev_12_req_o_data = n1755_o;
  assign dev_12_req_o_ben = n1756_o;
  assign dev_12_req_o_stb = n1757_o;
  assign dev_12_req_o_rw = n1758_o;
  assign dev_12_req_o_src = n1759_o;
  assign dev_12_req_o_priv = n1760_o;
  assign dev_12_req_o_amo = n1761_o;
  assign dev_12_req_o_amoop = n1762_o;
  assign dev_12_req_o_fence = n1763_o;
  assign dev_12_req_o_sleep = n1764_o;
  assign dev_12_req_o_debug = n1765_o;
  assign dev_13_req_o_addr = n1768_o;
  assign dev_13_req_o_data = n1769_o;
  assign dev_13_req_o_ben = n1770_o;
  assign dev_13_req_o_stb = n1771_o;
  assign dev_13_req_o_rw = n1772_o;
  assign dev_13_req_o_src = n1773_o;
  assign dev_13_req_o_priv = n1774_o;
  assign dev_13_req_o_amo = n1775_o;
  assign dev_13_req_o_amoop = n1776_o;
  assign dev_13_req_o_fence = n1777_o;
  assign dev_13_req_o_sleep = n1778_o;
  assign dev_13_req_o_debug = n1779_o;
  assign dev_14_req_o_addr = n1782_o;
  assign dev_14_req_o_data = n1783_o;
  assign dev_14_req_o_ben = n1784_o;
  assign dev_14_req_o_stb = n1785_o;
  assign dev_14_req_o_rw = n1786_o;
  assign dev_14_req_o_src = n1787_o;
  assign dev_14_req_o_priv = n1788_o;
  assign dev_14_req_o_amo = n1789_o;
  assign dev_14_req_o_amoop = n1790_o;
  assign dev_14_req_o_fence = n1791_o;
  assign dev_14_req_o_sleep = n1792_o;
  assign dev_14_req_o_debug = n1793_o;
  assign dev_15_req_o_addr = n1796_o;
  assign dev_15_req_o_data = n1797_o;
  assign dev_15_req_o_ben = n1798_o;
  assign dev_15_req_o_stb = n1799_o;
  assign dev_15_req_o_rw = n1800_o;
  assign dev_15_req_o_src = n1801_o;
  assign dev_15_req_o_priv = n1802_o;
  assign dev_15_req_o_amo = n1803_o;
  assign dev_15_req_o_amoop = n1804_o;
  assign dev_15_req_o_fence = n1805_o;
  assign dev_15_req_o_sleep = n1806_o;
  assign dev_15_req_o_debug = n1807_o;
  assign dev_16_req_o_addr = n1810_o;
  assign dev_16_req_o_data = n1811_o;
  assign dev_16_req_o_ben = n1812_o;
  assign dev_16_req_o_stb = n1813_o;
  assign dev_16_req_o_rw = n1814_o;
  assign dev_16_req_o_src = n1815_o;
  assign dev_16_req_o_priv = n1816_o;
  assign dev_16_req_o_amo = n1817_o;
  assign dev_16_req_o_amoop = n1818_o;
  assign dev_16_req_o_fence = n1819_o;
  assign dev_16_req_o_sleep = n1820_o;
  assign dev_16_req_o_debug = n1821_o;
  assign dev_17_req_o_addr = n1824_o;
  assign dev_17_req_o_data = n1825_o;
  assign dev_17_req_o_ben = n1826_o;
  assign dev_17_req_o_stb = n1827_o;
  assign dev_17_req_o_rw = n1828_o;
  assign dev_17_req_o_src = n1829_o;
  assign dev_17_req_o_priv = n1830_o;
  assign dev_17_req_o_amo = n1831_o;
  assign dev_17_req_o_amoop = n1832_o;
  assign dev_17_req_o_fence = n1833_o;
  assign dev_17_req_o_sleep = n1834_o;
  assign dev_17_req_o_debug = n1835_o;
  assign dev_18_req_o_addr = n1838_o;
  assign dev_18_req_o_data = n1839_o;
  assign dev_18_req_o_ben = n1840_o;
  assign dev_18_req_o_stb = n1841_o;
  assign dev_18_req_o_rw = n1842_o;
  assign dev_18_req_o_src = n1843_o;
  assign dev_18_req_o_priv = n1844_o;
  assign dev_18_req_o_amo = n1845_o;
  assign dev_18_req_o_amoop = n1846_o;
  assign dev_18_req_o_fence = n1847_o;
  assign dev_18_req_o_sleep = n1848_o;
  assign dev_18_req_o_debug = n1849_o;
  assign dev_19_req_o_addr = n1852_o;
  assign dev_19_req_o_data = n1853_o;
  assign dev_19_req_o_ben = n1854_o;
  assign dev_19_req_o_stb = n1855_o;
  assign dev_19_req_o_rw = n1856_o;
  assign dev_19_req_o_src = n1857_o;
  assign dev_19_req_o_priv = n1858_o;
  assign dev_19_req_o_amo = n1859_o;
  assign dev_19_req_o_amoop = n1860_o;
  assign dev_19_req_o_fence = n1861_o;
  assign dev_19_req_o_sleep = n1862_o;
  assign dev_19_req_o_debug = n1863_o;
  assign dev_20_req_o_addr = n1866_o;
  assign dev_20_req_o_data = n1867_o;
  assign dev_20_req_o_ben = n1868_o;
  assign dev_20_req_o_stb = n1869_o;
  assign dev_20_req_o_rw = n1870_o;
  assign dev_20_req_o_src = n1871_o;
  assign dev_20_req_o_priv = n1872_o;
  assign dev_20_req_o_amo = n1873_o;
  assign dev_20_req_o_amoop = n1874_o;
  assign dev_20_req_o_fence = n1875_o;
  assign dev_20_req_o_sleep = n1876_o;
  assign dev_20_req_o_debug = n1877_o;
  assign dev_21_req_o_addr = n1880_o;
  assign dev_21_req_o_data = n1881_o;
  assign dev_21_req_o_ben = n1882_o;
  assign dev_21_req_o_stb = n1883_o;
  assign dev_21_req_o_rw = n1884_o;
  assign dev_21_req_o_src = n1885_o;
  assign dev_21_req_o_priv = n1886_o;
  assign dev_21_req_o_amo = n1887_o;
  assign dev_21_req_o_amoop = n1888_o;
  assign dev_21_req_o_fence = n1889_o;
  assign dev_21_req_o_sleep = n1890_o;
  assign dev_21_req_o_debug = n1891_o;
  assign dev_22_req_o_addr = n1894_o;
  assign dev_22_req_o_data = n1895_o;
  assign dev_22_req_o_ben = n1896_o;
  assign dev_22_req_o_stb = n1897_o;
  assign dev_22_req_o_rw = n1898_o;
  assign dev_22_req_o_src = n1899_o;
  assign dev_22_req_o_priv = n1900_o;
  assign dev_22_req_o_amo = n1901_o;
  assign dev_22_req_o_amoop = n1902_o;
  assign dev_22_req_o_fence = n1903_o;
  assign dev_22_req_o_sleep = n1904_o;
  assign dev_22_req_o_debug = n1905_o;
  assign dev_23_req_o_addr = n1908_o;
  assign dev_23_req_o_data = n1909_o;
  assign dev_23_req_o_ben = n1910_o;
  assign dev_23_req_o_stb = n1911_o;
  assign dev_23_req_o_rw = n1912_o;
  assign dev_23_req_o_src = n1913_o;
  assign dev_23_req_o_priv = n1914_o;
  assign dev_23_req_o_amo = n1915_o;
  assign dev_23_req_o_amoop = n1916_o;
  assign dev_23_req_o_fence = n1917_o;
  assign dev_23_req_o_sleep = n1918_o;
  assign dev_23_req_o_debug = n1919_o;
  assign dev_24_req_o_addr = n1922_o;
  assign dev_24_req_o_data = n1923_o;
  assign dev_24_req_o_ben = n1924_o;
  assign dev_24_req_o_stb = n1925_o;
  assign dev_24_req_o_rw = n1926_o;
  assign dev_24_req_o_src = n1927_o;
  assign dev_24_req_o_priv = n1928_o;
  assign dev_24_req_o_amo = n1929_o;
  assign dev_24_req_o_amoop = n1930_o;
  assign dev_24_req_o_fence = n1931_o;
  assign dev_24_req_o_sleep = n1932_o;
  assign dev_24_req_o_debug = n1933_o;
  assign dev_25_req_o_addr = n1936_o;
  assign dev_25_req_o_data = n1937_o;
  assign dev_25_req_o_ben = n1938_o;
  assign dev_25_req_o_stb = n1939_o;
  assign dev_25_req_o_rw = n1940_o;
  assign dev_25_req_o_src = n1941_o;
  assign dev_25_req_o_priv = n1942_o;
  assign dev_25_req_o_amo = n1943_o;
  assign dev_25_req_o_amoop = n1944_o;
  assign dev_25_req_o_fence = n1945_o;
  assign dev_25_req_o_sleep = n1946_o;
  assign dev_25_req_o_debug = n1947_o;
  assign dev_26_req_o_addr = n1950_o;
  assign dev_26_req_o_data = n1951_o;
  assign dev_26_req_o_ben = n1952_o;
  assign dev_26_req_o_stb = n1953_o;
  assign dev_26_req_o_rw = n1954_o;
  assign dev_26_req_o_src = n1955_o;
  assign dev_26_req_o_priv = n1956_o;
  assign dev_26_req_o_amo = n1957_o;
  assign dev_26_req_o_amoop = n1958_o;
  assign dev_26_req_o_fence = n1959_o;
  assign dev_26_req_o_sleep = n1960_o;
  assign dev_26_req_o_debug = n1961_o;
  assign dev_27_req_o_addr = n1964_o;
  assign dev_27_req_o_data = n1965_o;
  assign dev_27_req_o_ben = n1966_o;
  assign dev_27_req_o_stb = n1967_o;
  assign dev_27_req_o_rw = n1968_o;
  assign dev_27_req_o_src = n1969_o;
  assign dev_27_req_o_priv = n1970_o;
  assign dev_27_req_o_amo = n1971_o;
  assign dev_27_req_o_amoop = n1972_o;
  assign dev_27_req_o_fence = n1973_o;
  assign dev_27_req_o_sleep = n1974_o;
  assign dev_27_req_o_debug = n1975_o;
  assign dev_28_req_o_addr = n1978_o;
  assign dev_28_req_o_data = n1979_o;
  assign dev_28_req_o_ben = n1980_o;
  assign dev_28_req_o_stb = n1981_o;
  assign dev_28_req_o_rw = n1982_o;
  assign dev_28_req_o_src = n1983_o;
  assign dev_28_req_o_priv = n1984_o;
  assign dev_28_req_o_amo = n1985_o;
  assign dev_28_req_o_amoop = n1986_o;
  assign dev_28_req_o_fence = n1987_o;
  assign dev_28_req_o_sleep = n1988_o;
  assign dev_28_req_o_debug = n1989_o;
  assign dev_29_req_o_addr = n1992_o;
  assign dev_29_req_o_data = n1993_o;
  assign dev_29_req_o_ben = n1994_o;
  assign dev_29_req_o_stb = n1995_o;
  assign dev_29_req_o_rw = n1996_o;
  assign dev_29_req_o_src = n1997_o;
  assign dev_29_req_o_priv = n1998_o;
  assign dev_29_req_o_amo = n1999_o;
  assign dev_29_req_o_amoop = n2000_o;
  assign dev_29_req_o_fence = n2001_o;
  assign dev_29_req_o_sleep = n2002_o;
  assign dev_29_req_o_debug = n2003_o;
  assign dev_30_req_o_addr = n2006_o;
  assign dev_30_req_o_data = n2007_o;
  assign dev_30_req_o_ben = n2008_o;
  assign dev_30_req_o_stb = n2009_o;
  assign dev_30_req_o_rw = n2010_o;
  assign dev_30_req_o_src = n2011_o;
  assign dev_30_req_o_priv = n2012_o;
  assign dev_30_req_o_amo = n2013_o;
  assign dev_30_req_o_amoop = n2014_o;
  assign dev_30_req_o_fence = n2015_o;
  assign dev_30_req_o_sleep = n2016_o;
  assign dev_30_req_o_debug = n2017_o;
  assign dev_31_req_o_addr = n2020_o;
  assign dev_31_req_o_data = n2021_o;
  assign dev_31_req_o_ben = n2022_o;
  assign dev_31_req_o_stb = n2023_o;
  assign dev_31_req_o_rw = n2024_o;
  assign dev_31_req_o_src = n2025_o;
  assign dev_31_req_o_priv = n2026_o;
  assign dev_31_req_o_amo = n2027_o;
  assign dev_31_req_o_amoop = n2028_o;
  assign dev_31_req_o_fence = n2029_o;
  assign dev_31_req_o_sleep = n2030_o;
  assign dev_31_req_o_debug = n2031_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:357:5  */
  assign n1580_o = {main_req_i_debug, main_req_i_sleep, main_req_i_fence, main_req_i_amoop, main_req_i_amo, main_req_i_priv, main_req_i_src, main_req_i_rw, main_req_i_stb, main_req_i_ben, main_req_i_data, main_req_i_addr};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:353:5  */
  assign n1582_o = neorv32_bus_reg_inst_n2033[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:351:5  */
  assign n1583_o = neorv32_bus_reg_inst_n2033[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:349:5  */
  assign n1584_o = neorv32_bus_reg_inst_n2033[33];
  assign n1586_o = n2056_o[31:0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n1587_o = n2056_o[63:32];
  assign n1588_o = n2056_o[67:64];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n1589_o = n2056_o[68];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n1590_o = n2056_o[69];
  assign n1591_o = n2056_o[70];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n1592_o = n2056_o[71];
  assign n1593_o = n2056_o[72];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1055:14  */
  assign n1594_o = n2056_o[76:73];
  assign n1595_o = n2056_o[77];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n1596_o = n2056_o[78];
  /* ../neorv32/rtl/core/neorv32_package.vhd:743:12  */
  assign n1597_o = n2056_o[79];
  assign n1598_o = {dev_00_rsp_i_err, dev_00_rsp_i_ack, dev_00_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:452:3  */
  assign n1600_o = n2057_o[31:0];
  assign n1601_o = n2057_o[63:32];
  assign n1602_o = n2057_o[67:64];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:430:3  */
  assign n1603_o = n2057_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:431:14  */
  assign n1604_o = n2057_o[69];
  assign n1605_o = n2057_o[70];
  assign n1606_o = n2057_o[71];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:418:3  */
  assign n1607_o = n2057_o[72];
  assign n1608_o = n2057_o[76:73];
  assign n1609_o = n2057_o[77];
  assign n1610_o = n2057_o[78];
  assign n1611_o = n2057_o[79];
  assign n1612_o = {dev_01_rsp_i_err, dev_01_rsp_i_ack, dev_01_rsp_i_data};
  assign n1614_o = n2058_o[31:0];
  assign n1615_o = n2058_o[63:32];
  assign n1616_o = n2058_o[67:64];
  assign n1617_o = n2058_o[68];
  assign n1618_o = n2058_o[69];
  assign n1619_o = n2058_o[70];
  assign n1620_o = n2058_o[71];
  assign n1621_o = n2058_o[72];
  assign n1622_o = n2058_o[76:73];
  assign n1623_o = n2058_o[77];
  assign n1624_o = n2058_o[78];
  assign n1625_o = n2058_o[79];
  assign n1626_o = {dev_02_rsp_i_err, dev_02_rsp_i_ack, dev_02_rsp_i_data};
  assign n1628_o = n2059_o[31:0];
  assign n1629_o = n2059_o[63:32];
  assign n1630_o = n2059_o[67:64];
  assign n1631_o = n2059_o[68];
  assign n1632_o = n2059_o[69];
  assign n1633_o = n2059_o[70];
  assign n1634_o = n2059_o[71];
  assign n1635_o = n2059_o[72];
  assign n1636_o = n2059_o[76:73];
  assign n1637_o = n2059_o[77];
  assign n1638_o = n2059_o[78];
  assign n1639_o = n2059_o[79];
  assign n1640_o = {dev_03_rsp_i_err, dev_03_rsp_i_ack, dev_03_rsp_i_data};
  assign n1642_o = n2060_o[31:0];
  assign n1643_o = n2060_o[63:32];
  assign n1644_o = n2060_o[67:64];
  assign n1645_o = n2060_o[68];
  assign n1646_o = n2060_o[69];
  assign n1647_o = n2060_o[70];
  assign n1648_o = n2060_o[71];
  assign n1649_o = n2060_o[72];
  assign n1650_o = n2060_o[76:73];
  assign n1651_o = n2060_o[77];
  assign n1652_o = n2060_o[78];
  assign n1653_o = n2060_o[79];
  assign n1654_o = {dev_04_rsp_i_err, dev_04_rsp_i_ack, dev_04_rsp_i_data};
  assign n1656_o = n2061_o[31:0];
  assign n1657_o = n2061_o[63:32];
  assign n1658_o = n2061_o[67:64];
  assign n1659_o = n2061_o[68];
  assign n1660_o = n2061_o[69];
  assign n1661_o = n2061_o[70];
  assign n1662_o = n2061_o[71];
  assign n1663_o = n2061_o[72];
  assign n1664_o = n2061_o[76:73];
  assign n1665_o = n2061_o[77];
  assign n1666_o = n2061_o[78];
  assign n1667_o = n2061_o[79];
  assign n1668_o = {dev_05_rsp_i_err, dev_05_rsp_i_ack, dev_05_rsp_i_data};
  assign n1670_o = n2062_o[31:0];
  assign n1671_o = n2062_o[63:32];
  assign n1672_o = n2062_o[67:64];
  assign n1673_o = n2062_o[68];
  assign n1674_o = n2062_o[69];
  assign n1675_o = n2062_o[70];
  assign n1676_o = n2062_o[71];
  assign n1677_o = n2062_o[72];
  assign n1678_o = n2062_o[76:73];
  assign n1679_o = n2062_o[77];
  assign n1680_o = n2062_o[78];
  assign n1681_o = n2062_o[79];
  assign n1682_o = {dev_06_rsp_i_err, dev_06_rsp_i_ack, dev_06_rsp_i_data};
  assign n1684_o = n2063_o[31:0];
  assign n1685_o = n2063_o[63:32];
  assign n1686_o = n2063_o[67:64];
  assign n1687_o = n2063_o[68];
  assign n1688_o = n2063_o[69];
  assign n1689_o = n2063_o[70];
  assign n1690_o = n2063_o[71];
  assign n1691_o = n2063_o[72];
  assign n1692_o = n2063_o[76:73];
  assign n1693_o = n2063_o[77];
  assign n1694_o = n2063_o[78];
  assign n1695_o = n2063_o[79];
  assign n1696_o = {dev_07_rsp_i_err, dev_07_rsp_i_ack, dev_07_rsp_i_data};
  assign n1698_o = n2064_o[31:0];
  assign n1699_o = n2064_o[63:32];
  assign n1700_o = n2064_o[67:64];
  assign n1701_o = n2064_o[68];
  assign n1702_o = n2064_o[69];
  assign n1703_o = n2064_o[70];
  assign n1704_o = n2064_o[71];
  assign n1705_o = n2064_o[72];
  assign n1706_o = n2064_o[76:73];
  assign n1707_o = n2064_o[77];
  assign n1708_o = n2064_o[78];
  assign n1709_o = n2064_o[79];
  assign n1710_o = {dev_08_rsp_i_err, dev_08_rsp_i_ack, dev_08_rsp_i_data};
  assign n1712_o = n2065_o[31:0];
  assign n1713_o = n2065_o[63:32];
  assign n1714_o = n2065_o[67:64];
  assign n1715_o = n2065_o[68];
  assign n1716_o = n2065_o[69];
  assign n1717_o = n2065_o[70];
  assign n1718_o = n2065_o[71];
  assign n1719_o = n2065_o[72];
  assign n1720_o = n2065_o[76:73];
  assign n1721_o = n2065_o[77];
  assign n1722_o = n2065_o[78];
  assign n1723_o = n2065_o[79];
  assign n1724_o = {dev_09_rsp_i_err, dev_09_rsp_i_ack, dev_09_rsp_i_data};
  assign n1726_o = n2066_o[31:0];
  assign n1727_o = n2066_o[63:32];
  assign n1728_o = n2066_o[67:64];
  assign n1729_o = n2066_o[68];
  assign n1730_o = n2066_o[69];
  assign n1731_o = n2066_o[70];
  assign n1732_o = n2066_o[71];
  assign n1733_o = n2066_o[72];
  assign n1734_o = n2066_o[76:73];
  assign n1735_o = n2066_o[77];
  assign n1736_o = n2066_o[78];
  assign n1737_o = n2066_o[79];
  assign n1738_o = {dev_10_rsp_i_err, dev_10_rsp_i_ack, dev_10_rsp_i_data};
  assign n1740_o = n2067_o[31:0];
  assign n1741_o = n2067_o[63:32];
  assign n1742_o = n2067_o[67:64];
  assign n1743_o = n2067_o[68];
  assign n1744_o = n2067_o[69];
  assign n1745_o = n2067_o[70];
  assign n1746_o = n2067_o[71];
  assign n1747_o = n2067_o[72];
  assign n1748_o = n2067_o[76:73];
  assign n1749_o = n2067_o[77];
  assign n1750_o = n2067_o[78];
  assign n1751_o = n2067_o[79];
  assign n1752_o = {dev_11_rsp_i_err, dev_11_rsp_i_ack, dev_11_rsp_i_data};
  assign n1754_o = n2068_o[31:0];
  assign n1755_o = n2068_o[63:32];
  assign n1756_o = n2068_o[67:64];
  assign n1757_o = n2068_o[68];
  assign n1758_o = n2068_o[69];
  assign n1759_o = n2068_o[70];
  assign n1760_o = n2068_o[71];
  assign n1761_o = n2068_o[72];
  assign n1762_o = n2068_o[76:73];
  assign n1763_o = n2068_o[77];
  assign n1764_o = n2068_o[78];
  assign n1765_o = n2068_o[79];
  assign n1766_o = {dev_12_rsp_i_err, dev_12_rsp_i_ack, dev_12_rsp_i_data};
  assign n1768_o = n2069_o[31:0];
  assign n1769_o = n2069_o[63:32];
  assign n1770_o = n2069_o[67:64];
  assign n1771_o = n2069_o[68];
  assign n1772_o = n2069_o[69];
  assign n1773_o = n2069_o[70];
  assign n1774_o = n2069_o[71];
  assign n1775_o = n2069_o[72];
  assign n1776_o = n2069_o[76:73];
  assign n1777_o = n2069_o[77];
  assign n1778_o = n2069_o[78];
  assign n1779_o = n2069_o[79];
  assign n1780_o = {dev_13_rsp_i_err, dev_13_rsp_i_ack, dev_13_rsp_i_data};
  assign n1782_o = n2070_o[31:0];
  assign n1783_o = n2070_o[63:32];
  assign n1784_o = n2070_o[67:64];
  assign n1785_o = n2070_o[68];
  assign n1786_o = n2070_o[69];
  assign n1787_o = n2070_o[70];
  assign n1788_o = n2070_o[71];
  assign n1789_o = n2070_o[72];
  assign n1790_o = n2070_o[76:73];
  assign n1791_o = n2070_o[77];
  assign n1792_o = n2070_o[78];
  assign n1793_o = n2070_o[79];
  assign n1794_o = {dev_14_rsp_i_err, dev_14_rsp_i_ack, dev_14_rsp_i_data};
  assign n1796_o = n2071_o[31:0];
  assign n1797_o = n2071_o[63:32];
  assign n1798_o = n2071_o[67:64];
  assign n1799_o = n2071_o[68];
  assign n1800_o = n2071_o[69];
  assign n1801_o = n2071_o[70];
  assign n1802_o = n2071_o[71];
  assign n1803_o = n2071_o[72];
  assign n1804_o = n2071_o[76:73];
  assign n1805_o = n2071_o[77];
  assign n1806_o = n2071_o[78];
  assign n1807_o = n2071_o[79];
  assign n1808_o = {dev_15_rsp_i_err, dev_15_rsp_i_ack, dev_15_rsp_i_data};
  assign n1810_o = n2072_o[31:0];
  assign n1811_o = n2072_o[63:32];
  assign n1812_o = n2072_o[67:64];
  assign n1813_o = n2072_o[68];
  assign n1814_o = n2072_o[69];
  assign n1815_o = n2072_o[70];
  assign n1816_o = n2072_o[71];
  assign n1817_o = n2072_o[72];
  assign n1818_o = n2072_o[76:73];
  assign n1819_o = n2072_o[77];
  assign n1820_o = n2072_o[78];
  assign n1821_o = n2072_o[79];
  assign n1822_o = {dev_16_rsp_i_err, dev_16_rsp_i_ack, dev_16_rsp_i_data};
  assign n1824_o = n2073_o[31:0];
  assign n1825_o = n2073_o[63:32];
  assign n1826_o = n2073_o[67:64];
  assign n1827_o = n2073_o[68];
  assign n1828_o = n2073_o[69];
  assign n1829_o = n2073_o[70];
  assign n1830_o = n2073_o[71];
  assign n1831_o = n2073_o[72];
  assign n1832_o = n2073_o[76:73];
  assign n1833_o = n2073_o[77];
  assign n1834_o = n2073_o[78];
  assign n1835_o = n2073_o[79];
  assign n1836_o = {dev_17_rsp_i_err, dev_17_rsp_i_ack, dev_17_rsp_i_data};
  assign n1838_o = n2074_o[31:0];
  assign n1839_o = n2074_o[63:32];
  assign n1840_o = n2074_o[67:64];
  assign n1841_o = n2074_o[68];
  assign n1842_o = n2074_o[69];
  assign n1843_o = n2074_o[70];
  assign n1844_o = n2074_o[71];
  assign n1845_o = n2074_o[72];
  assign n1846_o = n2074_o[76:73];
  assign n1847_o = n2074_o[77];
  assign n1848_o = n2074_o[78];
  assign n1849_o = n2074_o[79];
  assign n1850_o = {dev_18_rsp_i_err, dev_18_rsp_i_ack, dev_18_rsp_i_data};
  assign n1852_o = n2075_o[31:0];
  assign n1853_o = n2075_o[63:32];
  assign n1854_o = n2075_o[67:64];
  assign n1855_o = n2075_o[68];
  assign n1856_o = n2075_o[69];
  assign n1857_o = n2075_o[70];
  assign n1858_o = n2075_o[71];
  assign n1859_o = n2075_o[72];
  assign n1860_o = n2075_o[76:73];
  assign n1861_o = n2075_o[77];
  assign n1862_o = n2075_o[78];
  assign n1863_o = n2075_o[79];
  assign n1864_o = {dev_19_rsp_i_err, dev_19_rsp_i_ack, dev_19_rsp_i_data};
  assign n1866_o = n2076_o[31:0];
  assign n1867_o = n2076_o[63:32];
  assign n1868_o = n2076_o[67:64];
  assign n1869_o = n2076_o[68];
  assign n1870_o = n2076_o[69];
  assign n1871_o = n2076_o[70];
  assign n1872_o = n2076_o[71];
  assign n1873_o = n2076_o[72];
  assign n1874_o = n2076_o[76:73];
  assign n1875_o = n2076_o[77];
  assign n1876_o = n2076_o[78];
  assign n1877_o = n2076_o[79];
  assign n1878_o = {dev_20_rsp_i_err, dev_20_rsp_i_ack, dev_20_rsp_i_data};
  assign n1880_o = n2077_o[31:0];
  assign n1881_o = n2077_o[63:32];
  assign n1882_o = n2077_o[67:64];
  assign n1883_o = n2077_o[68];
  assign n1884_o = n2077_o[69];
  assign n1885_o = n2077_o[70];
  assign n1886_o = n2077_o[71];
  assign n1887_o = n2077_o[72];
  assign n1888_o = n2077_o[76:73];
  assign n1889_o = n2077_o[77];
  assign n1890_o = n2077_o[78];
  assign n1891_o = n2077_o[79];
  assign n1892_o = {dev_21_rsp_i_err, dev_21_rsp_i_ack, dev_21_rsp_i_data};
  assign n1894_o = n2078_o[31:0];
  assign n1895_o = n2078_o[63:32];
  assign n1896_o = n2078_o[67:64];
  assign n1897_o = n2078_o[68];
  assign n1898_o = n2078_o[69];
  assign n1899_o = n2078_o[70];
  assign n1900_o = n2078_o[71];
  assign n1901_o = n2078_o[72];
  assign n1902_o = n2078_o[76:73];
  assign n1903_o = n2078_o[77];
  assign n1904_o = n2078_o[78];
  assign n1905_o = n2078_o[79];
  assign n1906_o = {dev_22_rsp_i_err, dev_22_rsp_i_ack, dev_22_rsp_i_data};
  assign n1908_o = n2079_o[31:0];
  assign n1909_o = n2079_o[63:32];
  assign n1910_o = n2079_o[67:64];
  assign n1911_o = n2079_o[68];
  assign n1912_o = n2079_o[69];
  assign n1913_o = n2079_o[70];
  assign n1914_o = n2079_o[71];
  assign n1915_o = n2079_o[72];
  assign n1916_o = n2079_o[76:73];
  assign n1917_o = n2079_o[77];
  assign n1918_o = n2079_o[78];
  assign n1919_o = n2079_o[79];
  assign n1920_o = {dev_23_rsp_i_err, dev_23_rsp_i_ack, dev_23_rsp_i_data};
  assign n1922_o = n2080_o[31:0];
  assign n1923_o = n2080_o[63:32];
  assign n1924_o = n2080_o[67:64];
  assign n1925_o = n2080_o[68];
  assign n1926_o = n2080_o[69];
  assign n1927_o = n2080_o[70];
  assign n1928_o = n2080_o[71];
  assign n1929_o = n2080_o[72];
  assign n1930_o = n2080_o[76:73];
  assign n1931_o = n2080_o[77];
  assign n1932_o = n2080_o[78];
  assign n1933_o = n2080_o[79];
  assign n1934_o = {dev_24_rsp_i_err, dev_24_rsp_i_ack, dev_24_rsp_i_data};
  assign n1936_o = n2081_o[31:0];
  assign n1937_o = n2081_o[63:32];
  assign n1938_o = n2081_o[67:64];
  assign n1939_o = n2081_o[68];
  assign n1940_o = n2081_o[69];
  assign n1941_o = n2081_o[70];
  assign n1942_o = n2081_o[71];
  assign n1943_o = n2081_o[72];
  assign n1944_o = n2081_o[76:73];
  assign n1945_o = n2081_o[77];
  assign n1946_o = n2081_o[78];
  assign n1947_o = n2081_o[79];
  assign n1948_o = {dev_25_rsp_i_err, dev_25_rsp_i_ack, dev_25_rsp_i_data};
  assign n1950_o = n2082_o[31:0];
  assign n1951_o = n2082_o[63:32];
  assign n1952_o = n2082_o[67:64];
  assign n1953_o = n2082_o[68];
  assign n1954_o = n2082_o[69];
  assign n1955_o = n2082_o[70];
  assign n1956_o = n2082_o[71];
  assign n1957_o = n2082_o[72];
  assign n1958_o = n2082_o[76:73];
  assign n1959_o = n2082_o[77];
  assign n1960_o = n2082_o[78];
  assign n1961_o = n2082_o[79];
  assign n1962_o = {dev_26_rsp_i_err, dev_26_rsp_i_ack, dev_26_rsp_i_data};
  assign n1964_o = n2083_o[31:0];
  assign n1965_o = n2083_o[63:32];
  assign n1966_o = n2083_o[67:64];
  assign n1967_o = n2083_o[68];
  assign n1968_o = n2083_o[69];
  assign n1969_o = n2083_o[70];
  assign n1970_o = n2083_o[71];
  assign n1971_o = n2083_o[72];
  assign n1972_o = n2083_o[76:73];
  assign n1973_o = n2083_o[77];
  assign n1974_o = n2083_o[78];
  assign n1975_o = n2083_o[79];
  assign n1976_o = {dev_27_rsp_i_err, dev_27_rsp_i_ack, dev_27_rsp_i_data};
  assign n1978_o = n2084_o[31:0];
  assign n1979_o = n2084_o[63:32];
  assign n1980_o = n2084_o[67:64];
  assign n1981_o = n2084_o[68];
  assign n1982_o = n2084_o[69];
  assign n1983_o = n2084_o[70];
  assign n1984_o = n2084_o[71];
  assign n1985_o = n2084_o[72];
  assign n1986_o = n2084_o[76:73];
  assign n1987_o = n2084_o[77];
  assign n1988_o = n2084_o[78];
  assign n1989_o = n2084_o[79];
  assign n1990_o = {dev_28_rsp_i_err, dev_28_rsp_i_ack, dev_28_rsp_i_data};
  assign n1992_o = n2085_o[31:0];
  assign n1993_o = n2085_o[63:32];
  assign n1994_o = n2085_o[67:64];
  assign n1995_o = n2085_o[68];
  assign n1996_o = n2085_o[69];
  assign n1997_o = n2085_o[70];
  assign n1998_o = n2085_o[71];
  assign n1999_o = n2085_o[72];
  assign n2000_o = n2085_o[76:73];
  assign n2001_o = n2085_o[77];
  assign n2002_o = n2085_o[78];
  assign n2003_o = n2085_o[79];
  assign n2004_o = {dev_29_rsp_i_err, dev_29_rsp_i_ack, dev_29_rsp_i_data};
  assign n2006_o = n2086_o[31:0];
  assign n2007_o = n2086_o[63:32];
  assign n2008_o = n2086_o[67:64];
  assign n2009_o = n2086_o[68];
  assign n2010_o = n2086_o[69];
  assign n2011_o = n2086_o[70];
  assign n2012_o = n2086_o[71];
  assign n2013_o = n2086_o[72];
  assign n2014_o = n2086_o[76:73];
  assign n2015_o = n2086_o[77];
  assign n2016_o = n2086_o[78];
  assign n2017_o = n2086_o[79];
  assign n2018_o = {dev_30_rsp_i_err, dev_30_rsp_i_ack, dev_30_rsp_i_data};
  assign n2020_o = n2087_o[31:0];
  assign n2021_o = n2087_o[63:32];
  assign n2022_o = n2087_o[67:64];
  assign n2023_o = n2087_o[68];
  assign n2024_o = n2087_o[69];
  assign n2025_o = n2087_o[70];
  assign n2026_o = n2087_o[71];
  assign n2027_o = n2087_o[72];
  assign n2028_o = n2087_o[76:73];
  assign n2029_o = n2087_o[77];
  assign n2030_o = n2087_o[78];
  assign n2031_o = n2087_o[79];
  assign n2032_o = {dev_31_rsp_i_err, dev_31_rsp_i_ack, dev_31_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:631:10  */
  assign dev_req = n2147_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:632:10  */
  assign dev_rsp = n2148_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:635:10  */
  assign main_req = neorv32_bus_reg_inst_n2034; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:636:10  */
  assign main_rsp = n2144_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:653:21  */
  assign neorv32_bus_reg_inst_n2033 = n2047_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:654:21  */
  assign neorv32_bus_reg_inst_n2034 = n2049_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:642:3  */
  neorv32_bus_reg_9159cb8bcee7fcb95582f140960cdae72788d326 neorv32_bus_reg_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .host_req_i_addr(n2035_o),
    .host_req_i_data(n2036_o),
    .host_req_i_ben(n2037_o),
    .host_req_i_stb(n2038_o),
    .host_req_i_rw(n2039_o),
    .host_req_i_src(n2040_o),
    .host_req_i_priv(n2041_o),
    .host_req_i_amo(n2042_o),
    .host_req_i_amoop(n2043_o),
    .host_req_i_fence(n2044_o),
    .host_req_i_sleep(n2045_o),
    .host_req_i_debug(n2046_o),
    .device_rsp_i_data(n2051_o),
    .device_rsp_i_ack(n2052_o),
    .device_rsp_i_err(n2053_o),
    .host_rsp_o_data(neorv32_bus_reg_inst_host_rsp_o_data),
    .host_rsp_o_ack(neorv32_bus_reg_inst_host_rsp_o_ack),
    .host_rsp_o_err(neorv32_bus_reg_inst_host_rsp_o_err),
    .device_req_o_addr(neorv32_bus_reg_inst_device_req_o_addr),
    .device_req_o_data(neorv32_bus_reg_inst_device_req_o_data),
    .device_req_o_ben(neorv32_bus_reg_inst_device_req_o_ben),
    .device_req_o_stb(neorv32_bus_reg_inst_device_req_o_stb),
    .device_req_o_rw(neorv32_bus_reg_inst_device_req_o_rw),
    .device_req_o_src(neorv32_bus_reg_inst_device_req_o_src),
    .device_req_o_priv(neorv32_bus_reg_inst_device_req_o_priv),
    .device_req_o_amo(neorv32_bus_reg_inst_device_req_o_amo),
    .device_req_o_amoop(neorv32_bus_reg_inst_device_req_o_amoop),
    .device_req_o_fence(neorv32_bus_reg_inst_device_req_o_fence),
    .device_req_o_sleep(neorv32_bus_reg_inst_device_req_o_sleep),
    .device_req_o_debug(neorv32_bus_reg_inst_device_req_o_debug));
  assign n2035_o = n1580_o[31:0];
  assign n2036_o = n1580_o[63:32];
  assign n2037_o = n1580_o[67:64];
  assign n2038_o = n1580_o[68];
  assign n2039_o = n1580_o[69];
  assign n2040_o = n1580_o[70];
  assign n2041_o = n1580_o[71];
  assign n2042_o = n1580_o[72];
  assign n2043_o = n1580_o[76:73];
  assign n2044_o = n1580_o[77];
  assign n2045_o = n1580_o[78];
  assign n2046_o = n1580_o[79];
  assign n2047_o = {neorv32_bus_reg_inst_host_rsp_o_err, neorv32_bus_reg_inst_host_rsp_o_ack, neorv32_bus_reg_inst_host_rsp_o_data};
  assign n2049_o = {neorv32_bus_reg_inst_device_req_o_debug, neorv32_bus_reg_inst_device_req_o_sleep, neorv32_bus_reg_inst_device_req_o_fence, neorv32_bus_reg_inst_device_req_o_amoop, neorv32_bus_reg_inst_device_req_o_amo, neorv32_bus_reg_inst_device_req_o_priv, neorv32_bus_reg_inst_device_req_o_src, neorv32_bus_reg_inst_device_req_o_rw, neorv32_bus_reg_inst_device_req_o_stb, neorv32_bus_reg_inst_device_req_o_ben, neorv32_bus_reg_inst_device_req_o_data, neorv32_bus_reg_inst_device_req_o_addr};
  assign n2051_o = main_rsp[31:0];
  assign n2052_o = main_rsp[32];
  assign n2053_o = main_rsp[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:661:26  */
  assign n2056_o = dev_req[2559:2480];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:662:26  */
  assign n2057_o = dev_req[2479:2400];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:663:26  */
  assign n2058_o = dev_req[2399:2320];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:664:26  */
  assign n2059_o = dev_req[2319:2240];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:665:26  */
  assign n2060_o = dev_req[2239:2160];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:666:26  */
  assign n2061_o = dev_req[2159:2080];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:667:26  */
  assign n2062_o = dev_req[2079:2000];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:668:26  */
  assign n2063_o = dev_req[1999:1920];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:669:26  */
  assign n2064_o = dev_req[1919:1840];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:670:26  */
  assign n2065_o = dev_req[1839:1760];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:671:26  */
  assign n2066_o = dev_req[1759:1680];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:672:26  */
  assign n2067_o = dev_req[1679:1600];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:673:26  */
  assign n2068_o = dev_req[1599:1520];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:674:26  */
  assign n2069_o = dev_req[1519:1440];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:675:26  */
  assign n2070_o = dev_req[1439:1360];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:676:26  */
  assign n2071_o = dev_req[1359:1280];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:677:26  */
  assign n2072_o = dev_req[1279:1200];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:678:26  */
  assign n2073_o = dev_req[1199:1120];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:679:26  */
  assign n2074_o = dev_req[1119:1040];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:680:26  */
  assign n2075_o = dev_req[1039:960];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:681:26  */
  assign n2076_o = dev_req[959:880];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:682:26  */
  assign n2077_o = dev_req[879:800];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:683:26  */
  assign n2078_o = dev_req[799:720];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:684:26  */
  assign n2079_o = dev_req[719:640];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:685:26  */
  assign n2080_o = dev_req[639:560];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:686:26  */
  assign n2081_o = dev_req[559:480];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:687:26  */
  assign n2082_o = dev_req[479:400];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:688:26  */
  assign n2083_o = dev_req[399:320];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:689:26  */
  assign n2084_o = dev_req[319:240];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:690:26  */
  assign n2085_o = dev_req[239:160];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:691:26  */
  assign n2086_o = dev_req[159:80];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:692:26  */
  assign n2087_o = dev_req[79:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:26  */
  assign n2089_o = main_req[20:16];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:55  */
  assign n2091_o = n2089_o == 5'b00000;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:706:38  */
  assign n2092_o = main_req[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:9  */
  assign n2094_o = n2091_o ? n2092_o : 1'b0;
  assign n2095_o = main_req[79:69];
  assign n2096_o = main_req[67:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:26  */
  assign n2100_o = main_req[20:16];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:55  */
  assign n2102_o = n2100_o == 5'b11110;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:706:38  */
  assign n2103_o = main_req[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:705:9  */
  assign n2105_o = n2102_o ? n2103_o : 1'b0;
  assign n2106_o = main_req[79:69];
  assign n2107_o = main_req[67:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:29  */
  assign n2112_o = n2111_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:44  */
  assign n2113_o = dev_rsp[1087:1054];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:48  */
  assign n2114_o = n2113_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:34  */
  assign n2115_o = n2112_o | n2114_o;
  assign n2117_o = n2116_o[33:32];
  assign n2118_o = {n2117_o, n2115_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:29  */
  assign n2119_o = n2118_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:44  */
  assign n2120_o = dev_rsp[1087:1054];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:48  */
  assign n2121_o = n2120_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:34  */
  assign n2122_o = n2119_o | n2121_o;
  assign n2123_o = n2116_o[33];
  assign n2124_o = {n2123_o, n2122_o, n2115_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:29  */
  assign n2125_o = n2124_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:44  */
  assign n2126_o = dev_rsp[1087:1054];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:48  */
  assign n2127_o = n2126_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:34  */
  assign n2128_o = n2125_o | n2127_o;
  assign n2129_o = {n2128_o, n2122_o, n2115_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:29  */
  assign n2130_o = n2129_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:44  */
  assign n2131_o = dev_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:48  */
  assign n2132_o = n2131_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:729:34  */
  assign n2133_o = n2130_o | n2132_o;
  assign n2134_o = {n2128_o, n2122_o, n2133_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:29  */
  assign n2135_o = n2134_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:44  */
  assign n2136_o = dev_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:48  */
  assign n2137_o = n2136_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:730:34  */
  assign n2138_o = n2135_o | n2137_o;
  assign n2139_o = {n2128_o, n2138_o, n2133_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:29  */
  assign n2140_o = n2139_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:44  */
  assign n2141_o = dev_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:48  */
  assign n2142_o = n2141_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:731:34  */
  assign n2143_o = n2140_o | n2142_o;
  assign n2144_o = {n2143_o, n2138_o, n2133_o};
  assign n2147_o = {n2095_o, n2094_o, n2096_o, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, n2106_o, n2105_o, n2107_o, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000};
  assign n2148_o = {n1598_o, n1612_o, n1626_o, n1640_o, n1654_o, n1668_o, n1682_o, n1696_o, n1710_o, n1724_o, n1738_o, n1752_o, n1766_o, n1780_o, n1794_o, n1808_o, n1822_o, n1836_o, n1850_o, n1864_o, n1878_o, n1892_o, n1906_o, n1920_o, n1934_o, n1948_o, n1962_o, n1976_o, n1990_o, n2004_o, n2018_o, n2032_o};
endmodule

module neorv32_bus_gateway_15_524288_262144_268435456_2097152_be8e2975d2b8b8cba73ee62ad20a9c6f36bae27b
  (input  clk_i,
   input  rstn_i,
   input  [31:0] req_i_addr,
   input  [31:0] req_i_data,
   input  [3:0] req_i_ben,
   input  req_i_stb,
   input  req_i_rw,
   input  req_i_src,
   input  req_i_priv,
   input  req_i_amo,
   input  [3:0] req_i_amoop,
   input  req_i_fence,
   input  req_i_sleep,
   input  req_i_debug,
   input  [31:0] a_rsp_i_data,
   input  a_rsp_i_ack,
   input  a_rsp_i_err,
   input  [31:0] b_rsp_i_data,
   input  b_rsp_i_ack,
   input  b_rsp_i_err,
   input  [31:0] c_rsp_i_data,
   input  c_rsp_i_ack,
   input  c_rsp_i_err,
   input  [31:0] d_rsp_i_data,
   input  d_rsp_i_ack,
   input  d_rsp_i_err,
   input  [31:0] x_rsp_i_data,
   input  x_rsp_i_ack,
   input  x_rsp_i_err,
   output [31:0] rsp_o_data,
   output rsp_o_ack,
   output rsp_o_err,
   output [31:0] a_req_o_addr,
   output [31:0] a_req_o_data,
   output [3:0] a_req_o_ben,
   output a_req_o_stb,
   output a_req_o_rw,
   output a_req_o_src,
   output a_req_o_priv,
   output a_req_o_amo,
   output [3:0] a_req_o_amoop,
   output a_req_o_fence,
   output a_req_o_sleep,
   output a_req_o_debug,
   output [31:0] b_req_o_addr,
   output [31:0] b_req_o_data,
   output [3:0] b_req_o_ben,
   output b_req_o_stb,
   output b_req_o_rw,
   output b_req_o_src,
   output b_req_o_priv,
   output b_req_o_amo,
   output [3:0] b_req_o_amoop,
   output b_req_o_fence,
   output b_req_o_sleep,
   output b_req_o_debug,
   output [31:0] c_req_o_addr,
   output [31:0] c_req_o_data,
   output [3:0] c_req_o_ben,
   output c_req_o_stb,
   output c_req_o_rw,
   output c_req_o_src,
   output c_req_o_priv,
   output c_req_o_amo,
   output [3:0] c_req_o_amoop,
   output c_req_o_fence,
   output c_req_o_sleep,
   output c_req_o_debug,
   output [31:0] d_req_o_addr,
   output [31:0] d_req_o_data,
   output [3:0] d_req_o_ben,
   output d_req_o_stb,
   output d_req_o_rw,
   output d_req_o_src,
   output d_req_o_priv,
   output d_req_o_amo,
   output [3:0] d_req_o_amoop,
   output d_req_o_fence,
   output d_req_o_sleep,
   output d_req_o_debug,
   output [31:0] x_req_o_addr,
   output [31:0] x_req_o_data,
   output [3:0] x_req_o_ben,
   output x_req_o_stb,
   output x_req_o_rw,
   output x_req_o_src,
   output x_req_o_priv,
   output x_req_o_amo,
   output [3:0] x_req_o_amoop,
   output x_req_o_fence,
   output x_req_o_sleep,
   output x_req_o_debug);
  wire [79:0] n1356_o;
  wire [31:0] n1358_o;
  wire n1359_o;
  wire n1360_o;
  wire [31:0] n1362_o;
  wire [31:0] n1363_o;
  wire [3:0] n1364_o;
  wire n1365_o;
  wire n1366_o;
  wire n1367_o;
  wire n1368_o;
  wire n1369_o;
  wire [3:0] n1370_o;
  wire n1371_o;
  wire n1372_o;
  wire n1373_o;
  wire [33:0] n1374_o;
  wire [31:0] n1376_o;
  wire [31:0] n1377_o;
  wire [3:0] n1378_o;
  wire n1379_o;
  wire n1380_o;
  wire n1381_o;
  wire n1382_o;
  wire n1383_o;
  wire [3:0] n1384_o;
  wire n1385_o;
  wire n1386_o;
  wire n1387_o;
  wire [33:0] n1388_o;
  wire [31:0] n1390_o;
  wire [31:0] n1391_o;
  wire [3:0] n1392_o;
  wire n1393_o;
  wire n1394_o;
  wire n1395_o;
  wire n1396_o;
  wire n1397_o;
  wire [3:0] n1398_o;
  wire n1399_o;
  wire n1400_o;
  wire n1401_o;
  wire [33:0] n1402_o;
  wire [31:0] n1404_o;
  wire [31:0] n1405_o;
  wire [3:0] n1406_o;
  wire n1407_o;
  wire n1408_o;
  wire n1409_o;
  wire n1410_o;
  wire n1411_o;
  wire [3:0] n1412_o;
  wire n1413_o;
  wire n1414_o;
  wire n1415_o;
  wire [33:0] n1416_o;
  wire [31:0] n1418_o;
  wire [31:0] n1419_o;
  wire [3:0] n1420_o;
  wire n1421_o;
  wire n1422_o;
  wire n1423_o;
  wire n1424_o;
  wire n1425_o;
  wire [3:0] n1426_o;
  wire n1427_o;
  wire n1428_o;
  wire n1429_o;
  wire [33:0] n1430_o;
  wire [4:0] port_sel;
  wire [399:0] port_req;
  wire [169:0] port_rsp;
  wire [33:0] int_rsp;
  wire [7:0] keeper;
  wire n1433_o;
  wire n1437_o;
  wire n1441_o;
  wire [10:0] n1445_o;
  wire n1448_o;
  wire n1450_o;
  wire n1451_o;
  wire n1455_o;
  wire [79:0] n1457_o;
  wire [79:0] n1458_o;
  wire [79:0] n1459_o;
  wire [79:0] n1460_o;
  wire [79:0] n1461_o;
  wire n1464_o;
  wire n1465_o;
  wire n1466_o;
  wire [10:0] n1467_o;
  wire [67:0] n1468_o;
  localparam [33:0] n1472_o = 34'b0000000000000000000000000000000000;
  wire [31:0] n1473_o;
  wire [33:0] n1474_o;
  wire [31:0] n1475_o;
  wire [31:0] n1476_o;
  localparam [33:0] n1477_o = 34'b0000000000000000000000000000000000;
  wire [1:0] n1478_o;
  wire [33:0] n1479_o;
  wire n1480_o;
  wire [33:0] n1481_o;
  wire n1482_o;
  wire n1483_o;
  wire n1484_o;
  wire [33:0] n1485_o;
  wire n1486_o;
  wire [33:0] n1487_o;
  wire n1488_o;
  wire n1489_o;
  wire [33:0] n1490_o;
  wire [31:0] n1493_o;
  wire n1494_o;
  wire n1495_o;
  wire n1497_o;
  wire [4:0] n1506_o;
  wire n1512_o;
  wire n1514_o;
  wire n1516_o;
  wire n1517_o;
  wire n1518_o;
  wire n1519_o;
  wire n1520_o;
  wire n1521_o;
  wire n1522_o;
  wire n1523_o;
  wire n1524_o;
  wire n1525_o;
  wire n1527_o;
  wire [4:0] n1528_o;
  wire [4:0] n1530_o;
  wire n1531_o;
  wire [4:0] n1533_o;
  wire n1539_o;
  wire n1541_o;
  wire n1543_o;
  wire n1544_o;
  wire n1545_o;
  wire n1546_o;
  wire n1547_o;
  wire n1548_o;
  wire n1549_o;
  wire n1550_o;
  wire n1551_o;
  wire n1552_o;
  wire n1553_o;
  wire n1554_o;
  wire n1555_o;
  wire n1558_o;
  wire n1560_o;
  wire n1561_o;
  wire n1562_o;
  wire n1563_o;
  wire [6:0] n1564_o;
  wire [5:0] n1565_o;
  wire [5:0] n1566_o;
  wire [5:0] n1567_o;
  wire n1568_o;
  wire n1569_o;
  wire [7:0] n1570_o;
  wire [7:0] n1572_o;
  wire [4:0] n1575_o;
  wire [399:0] n1576_o;
  wire [169:0] n1577_o;
  reg [7:0] n1578_q;
  wire [33:0] n1579_o;
  assign rsp_o_data = n1358_o;
  assign rsp_o_ack = n1359_o;
  assign rsp_o_err = n1360_o;
  assign a_req_o_addr = n1362_o;
  assign a_req_o_data = n1363_o;
  assign a_req_o_ben = n1364_o;
  assign a_req_o_stb = n1365_o;
  assign a_req_o_rw = n1366_o;
  assign a_req_o_src = n1367_o;
  assign a_req_o_priv = n1368_o;
  assign a_req_o_amo = n1369_o;
  assign a_req_o_amoop = n1370_o;
  assign a_req_o_fence = n1371_o;
  assign a_req_o_sleep = n1372_o;
  assign a_req_o_debug = n1373_o;
  assign b_req_o_addr = n1376_o;
  assign b_req_o_data = n1377_o;
  assign b_req_o_ben = n1378_o;
  assign b_req_o_stb = n1379_o;
  assign b_req_o_rw = n1380_o;
  assign b_req_o_src = n1381_o;
  assign b_req_o_priv = n1382_o;
  assign b_req_o_amo = n1383_o;
  assign b_req_o_amoop = n1384_o;
  assign b_req_o_fence = n1385_o;
  assign b_req_o_sleep = n1386_o;
  assign b_req_o_debug = n1387_o;
  assign c_req_o_addr = n1390_o;
  assign c_req_o_data = n1391_o;
  assign c_req_o_ben = n1392_o;
  assign c_req_o_stb = n1393_o;
  assign c_req_o_rw = n1394_o;
  assign c_req_o_src = n1395_o;
  assign c_req_o_priv = n1396_o;
  assign c_req_o_amo = n1397_o;
  assign c_req_o_amoop = n1398_o;
  assign c_req_o_fence = n1399_o;
  assign c_req_o_sleep = n1400_o;
  assign c_req_o_debug = n1401_o;
  assign d_req_o_addr = n1404_o;
  assign d_req_o_data = n1405_o;
  assign d_req_o_ben = n1406_o;
  assign d_req_o_stb = n1407_o;
  assign d_req_o_rw = n1408_o;
  assign d_req_o_src = n1409_o;
  assign d_req_o_priv = n1410_o;
  assign d_req_o_amo = n1411_o;
  assign d_req_o_amoop = n1412_o;
  assign d_req_o_fence = n1413_o;
  assign d_req_o_sleep = n1414_o;
  assign d_req_o_debug = n1415_o;
  assign x_req_o_addr = n1418_o;
  assign x_req_o_data = n1419_o;
  assign x_req_o_ben = n1420_o;
  assign x_req_o_stb = n1421_o;
  assign x_req_o_rw = n1422_o;
  assign x_req_o_src = n1423_o;
  assign x_req_o_priv = n1424_o;
  assign x_req_o_amo = n1425_o;
  assign x_req_o_amoop = n1426_o;
  assign x_req_o_fence = n1427_o;
  assign x_req_o_sleep = n1428_o;
  assign x_req_o_debug = n1429_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:30:5  */
  assign n1356_o = {req_i_debug, req_i_sleep, req_i_fence, req_i_amoop, req_i_amo, req_i_priv, req_i_src, req_i_rw, req_i_stb, req_i_ben, req_i_data, req_i_addr};
  assign n1358_o = n1579_o[31:0];
  assign n1359_o = n1579_o[32];
  assign n1360_o = n1579_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:74:5  */
  assign n1362_o = n1457_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:48:3  */
  assign n1363_o = n1457_o[63:32];
  assign n1364_o = n1457_o[67:64];
  assign n1365_o = n1457_o[68];
  assign n1366_o = n1457_o[69];
  assign n1367_o = n1457_o[70];
  assign n1368_o = n1457_o[71];
  assign n1369_o = n1457_o[72];
  assign n1370_o = n1457_o[76:73];
  assign n1371_o = n1457_o[77];
  assign n1372_o = n1457_o[78];
  assign n1373_o = n1457_o[79];
  assign n1374_o = {a_rsp_i_err, a_rsp_i_ack, a_rsp_i_data};
  assign n1376_o = n1458_o[31:0];
  assign n1377_o = n1458_o[63:32];
  assign n1378_o = n1458_o[67:64];
  assign n1379_o = n1458_o[68];
  assign n1380_o = n1458_o[69];
  assign n1381_o = n1458_o[70];
  assign n1382_o = n1458_o[71];
  assign n1383_o = n1458_o[72];
  assign n1384_o = n1458_o[76:73];
  assign n1385_o = n1458_o[77];
  assign n1386_o = n1458_o[78];
  assign n1387_o = n1458_o[79];
  assign n1388_o = {b_rsp_i_err, b_rsp_i_ack, b_rsp_i_data};
  assign n1390_o = n1459_o[31:0];
  assign n1391_o = n1459_o[63:32];
  assign n1392_o = n1459_o[67:64];
  assign n1393_o = n1459_o[68];
  assign n1394_o = n1459_o[69];
  assign n1395_o = n1459_o[70];
  assign n1396_o = n1459_o[71];
  assign n1397_o = n1459_o[72];
  assign n1398_o = n1459_o[76:73];
  assign n1399_o = n1459_o[77];
  assign n1400_o = n1459_o[78];
  assign n1401_o = n1459_o[79];
  assign n1402_o = {c_rsp_i_err, c_rsp_i_ack, c_rsp_i_data};
  assign n1404_o = n1460_o[31:0];
  assign n1405_o = n1460_o[63:32];
  assign n1406_o = n1460_o[67:64];
  assign n1407_o = n1460_o[68];
  assign n1408_o = n1460_o[69];
  assign n1409_o = n1460_o[70];
  assign n1410_o = n1460_o[71];
  assign n1411_o = n1460_o[72];
  assign n1412_o = n1460_o[76:73];
  assign n1413_o = n1460_o[77];
  assign n1414_o = n1460_o[78];
  assign n1415_o = n1460_o[79];
  assign n1416_o = {d_rsp_i_err, d_rsp_i_ack, d_rsp_i_data};
  assign n1418_o = n1461_o[31:0];
  assign n1419_o = n1461_o[63:32];
  assign n1420_o = n1461_o[67:64];
  assign n1421_o = n1461_o[68];
  assign n1422_o = n1461_o[69];
  assign n1423_o = n1461_o[70];
  assign n1424_o = n1461_o[71];
  assign n1425_o = n1461_o[72];
  assign n1426_o = n1461_o[76:73];
  assign n1427_o = n1461_o[77];
  assign n1428_o = n1461_o[78];
  assign n1429_o = n1461_o[79];
  assign n1430_o = {x_rsp_i_err, x_rsp_i_ack, x_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:367:10  */
  assign port_sel = n1575_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:381:10  */
  assign port_req = n1576_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:382:10  */
  assign port_rsp = n1577_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:385:10  */
  assign int_rsp = n1490_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:394:10  */
  assign keeper = n1578_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:400:22  */
  assign n1433_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:401:22  */
  assign n1437_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:402:22  */
  assign n1441_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:403:51  */
  assign n1445_o = n1356_o[31:21];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:403:84  */
  assign n1448_o = n1445_o == 11'b11111111111;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:403:36  */
  assign n1450_o = n1448_o & 1'b1;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:403:22  */
  assign n1451_o = n1450_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:406:22  */
  assign n1455_o = 1'b0 ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:411:22  */
  assign n1457_o = port_req[399:320];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:412:22  */
  assign n1458_o = port_req[319:240];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:413:22  */
  assign n1459_o = port_req[239:160];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:414:22  */
  assign n1460_o = port_req[159:80];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:415:22  */
  assign n1461_o = port_req[79:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:424:36  */
  assign n1464_o = port_sel[3];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:424:50  */
  assign n1465_o = n1356_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:424:40  */
  assign n1466_o = n1464_o & n1465_o;
  assign n1467_o = n1356_o[79:69];
  assign n1468_o = n1356_o[67:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:436:29  */
  assign n1473_o = n1472_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:436:45  */
  assign n1474_o = port_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:436:49  */
  assign n1475_o = n1474_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:436:34  */
  assign n1476_o = n1473_o | n1475_o;
  assign n1478_o = n1477_o[33:32];
  assign n1479_o = {n1478_o, n1476_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:437:29  */
  assign n1480_o = n1479_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:437:45  */
  assign n1481_o = port_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:437:49  */
  assign n1482_o = n1481_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:437:34  */
  assign n1483_o = n1480_o | n1482_o;
  assign n1484_o = n1477_o[33];
  assign n1485_o = {n1484_o, n1483_o, n1476_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:438:29  */
  assign n1486_o = n1485_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:438:45  */
  assign n1487_o = port_rsp[67:34];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:438:49  */
  assign n1488_o = n1487_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:438:34  */
  assign n1489_o = n1486_o | n1488_o;
  assign n1490_o = {n1489_o, n1483_o, n1476_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:445:25  */
  assign n1493_o = int_rsp[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:446:25  */
  assign n1494_o = int_rsp[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:447:24  */
  assign n1495_o = keeper[6];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:454:16  */
  assign n1497_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:461:43  */
  assign n1506_o = port_sel & 5'b10100;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1512_o = n1506_o[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1514_o = 1'b0 | n1512_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1516_o = n1506_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1517_o = n1514_o | n1516_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1518_o = n1506_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1519_o = n1517_o | n1518_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1520_o = n1506_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1521_o = n1519_o | n1520_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1522_o = n1506_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1523_o = n1521_o | n1522_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:462:18  */
  assign n1524_o = keeper[0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:462:23  */
  assign n1525_o = ~n1524_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:464:30  */
  assign n1527_o = n1356_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:466:57  */
  assign n1528_o = keeper[5:1];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:466:62  */
  assign n1530_o = n1528_o - 5'b00001;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:21  */
  assign n1531_o = int_rsp[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:56  */
  assign n1533_o = keeper[5:1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1539_o = n1533_o[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1541_o = 1'b0 | n1539_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1543_o = n1533_o[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1544_o = n1541_o | n1543_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1545_o = n1533_o[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1546_o = n1544_o | n1545_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1547_o = n1533_o[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1548_o = n1546_o | n1547_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n1549_o = n1533_o[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n1550_o = n1548_o | n1549_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:61  */
  assign n1551_o = ~n1550_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:80  */
  assign n1552_o = keeper[7];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:85  */
  assign n1553_o = ~n1552_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:68  */
  assign n1554_o = n1553_o & n1551_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:32  */
  assign n1555_o = n1531_o | n1554_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:470:24  */
  assign n1558_o = int_rsp[32];
  assign n1560_o = keeper[0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:470:9  */
  assign n1561_o = n1558_o ? 1'b0 : n1560_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:9  */
  assign n1562_o = n1555_o ? 1'b0 : n1561_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:467:9  */
  assign n1563_o = n1555_o ? 1'b1 : 1'b0;
  assign n1564_o = {n1563_o, n1530_o, n1562_o};
  assign n1565_o = {5'b01111, n1527_o};
  assign n1566_o = n1564_o[5:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:462:7  */
  assign n1567_o = n1525_o ? n1565_o : n1566_o;
  assign n1568_o = n1564_o[6];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:462:7  */
  assign n1569_o = n1525_o ? 1'b0 : n1568_o;
  assign n1570_o = {n1523_o, n1569_o, n1567_o};
  assign n1572_o = {1'b0, 1'b0, 5'b00000, 1'b0};
  assign n1575_o = {n1455_o, n1451_o, n1441_o, n1437_o, n1433_o};
  assign n1576_o = {80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000, n1467_o, n1466_o, n1468_o, 80'b01000000000000000000000000000000000000000000000000000000000000000000000000000000};
  assign n1577_o = {n1374_o, n1388_o, n1402_o, n1416_o, n1430_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:459:5  */
  always @(posedge clk_i or posedge n1497_o)
    if (n1497_o)
      n1578_q <= n1572_o;
    else
      n1578_q <= n1570_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:454:5  */
  assign n1579_o = {n1495_o, n1494_o, n1493_o};
endmodule

module neorv32_bus_switch_2547cc736e951fa4919853c43ae890861a3b3264
  (input  clk_i,
   input  rstn_i,
   input  a_lock_i,
   input  [31:0] a_req_i_addr,
   input  [31:0] a_req_i_data,
   input  [3:0] a_req_i_ben,
   input  a_req_i_stb,
   input  a_req_i_rw,
   input  a_req_i_src,
   input  a_req_i_priv,
   input  a_req_i_amo,
   input  [3:0] a_req_i_amoop,
   input  a_req_i_fence,
   input  a_req_i_sleep,
   input  a_req_i_debug,
   input  [31:0] b_req_i_addr,
   input  [31:0] b_req_i_data,
   input  [3:0] b_req_i_ben,
   input  b_req_i_stb,
   input  b_req_i_rw,
   input  b_req_i_src,
   input  b_req_i_priv,
   input  b_req_i_amo,
   input  [3:0] b_req_i_amoop,
   input  b_req_i_fence,
   input  b_req_i_sleep,
   input  b_req_i_debug,
   input  [31:0] x_rsp_i_data,
   input  x_rsp_i_ack,
   input  x_rsp_i_err,
   output [31:0] a_rsp_o_data,
   output a_rsp_o_ack,
   output a_rsp_o_err,
   output [31:0] b_rsp_o_data,
   output b_rsp_o_ack,
   output b_rsp_o_err,
   output [31:0] x_req_o_addr,
   output [31:0] x_req_o_data,
   output [3:0] x_req_o_ben,
   output x_req_o_stb,
   output x_req_o_rw,
   output x_req_o_src,
   output x_req_o_priv,
   output x_req_o_amo,
   output [3:0] x_req_o_amoop,
   output x_req_o_fence,
   output x_req_o_sleep,
   output x_req_o_debug);
  wire [79:0] n1186_o;
  wire [31:0] n1188_o;
  wire n1189_o;
  wire n1190_o;
  wire [79:0] n1191_o;
  wire [31:0] n1193_o;
  wire n1194_o;
  wire n1195_o;
  wire [31:0] n1197_o;
  wire [31:0] n1198_o;
  wire [3:0] n1199_o;
  wire n1200_o;
  wire n1201_o;
  wire n1202_o;
  wire n1203_o;
  wire n1204_o;
  wire [3:0] n1205_o;
  wire n1206_o;
  wire n1207_o;
  wire n1208_o;
  wire [33:0] n1209_o;
  wire [1:0] state;
  wire [1:0] state_nxt;
  wire a_req;
  wire b_req;
  wire sel;
  wire stb;
  wire n1211_o;
  wire n1214_o;
  wire n1215_o;
  wire n1216_o;
  wire n1218_o;
  wire n1220_o;
  wire n1221_o;
  wire n1222_o;
  wire n1224_o;
  wire n1236_o;
  wire n1237_o;
  wire n1238_o;
  wire [1:0] n1240_o;
  wire n1242_o;
  wire n1243_o;
  wire n1244_o;
  wire n1245_o;
  wire [1:0] n1247_o;
  wire n1249_o;
  wire n1250_o;
  wire n1251_o;
  wire n1252_o;
  wire n1253_o;
  wire n1254_o;
  wire n1255_o;
  wire [1:0] n1257_o;
  wire n1260_o;
  wire n1263_o;
  wire [1:0] n1265_o;
  wire n1267_o;
  wire n1269_o;
  wire [1:0] n1270_o;
  reg [1:0] n1271_o;
  reg n1274_o;
  reg n1277_o;
  wire [31:0] n1280_o;
  wire n1281_o;
  wire [31:0] n1282_o;
  wire [31:0] n1283_o;
  wire n1284_o;
  wire n1285_o;
  wire n1286_o;
  wire n1287_o;
  wire [3:0] n1288_o;
  wire n1289_o;
  wire [3:0] n1290_o;
  wire [3:0] n1291_o;
  wire n1292_o;
  wire n1293_o;
  wire n1294_o;
  wire n1295_o;
  wire n1296_o;
  wire n1297_o;
  wire n1298_o;
  wire n1299_o;
  wire n1300_o;
  wire n1301_o;
  wire n1302_o;
  wire n1303_o;
  wire n1304_o;
  wire n1305_o;
  wire n1306_o;
  wire n1307_o;
  wire n1308_o;
  wire n1309_o;
  wire n1310_o;
  wire n1311_o;
  wire n1312_o;
  wire n1313_o;
  wire [31:0] n1314_o;
  wire [31:0] n1316_o;
  wire [31:0] n1317_o;
  wire [31:0] n1319_o;
  wire [31:0] n1320_o;
  wire n1321_o;
  wire [31:0] n1322_o;
  wire [31:0] n1323_o;
  wire [3:0] n1324_o;
  wire [3:0] n1326_o;
  wire [3:0] n1327_o;
  wire [3:0] n1329_o;
  wire [3:0] n1330_o;
  wire n1331_o;
  wire [3:0] n1332_o;
  wire [3:0] n1333_o;
  wire [31:0] n1334_o;
  wire n1335_o;
  wire n1336_o;
  wire n1337_o;
  wire n1339_o;
  wire n1340_o;
  wire n1341_o;
  wire [31:0] n1343_o;
  wire n1344_o;
  wire n1345_o;
  wire n1347_o;
  wire n1348_o;
  reg [1:0] n1350_q;
  reg n1351_q;
  reg n1352_q;
  wire [33:0] n1353_o;
  wire [33:0] n1354_o;
  wire [79:0] n1355_o;
  assign a_rsp_o_data = n1188_o;
  assign a_rsp_o_ack = n1189_o;
  assign a_rsp_o_err = n1190_o;
  assign b_rsp_o_data = n1193_o;
  assign b_rsp_o_ack = n1194_o;
  assign b_rsp_o_err = n1195_o;
  assign x_req_o_addr = n1197_o;
  assign x_req_o_data = n1198_o;
  assign x_req_o_ben = n1199_o;
  assign x_req_o_stb = n1200_o;
  assign x_req_o_rw = n1201_o;
  assign x_req_o_src = n1202_o;
  assign x_req_o_priv = n1203_o;
  assign x_req_o_amo = n1204_o;
  assign x_req_o_amoop = n1205_o;
  assign x_req_o_fence = n1206_o;
  assign x_req_o_sleep = n1207_o;
  assign x_req_o_debug = n1208_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:479:22  */
  assign n1186_o = {a_req_i_debug, a_req_i_sleep, a_req_i_fence, a_req_i_amoop, a_req_i_amo, a_req_i_priv, a_req_i_src, a_req_i_rw, a_req_i_stb, a_req_i_ben, a_req_i_data, a_req_i_addr};
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:451:20  */
  assign n1188_o = n1353_o[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:450:20  */
  assign n1189_o = n1353_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:449:20  */
  assign n1190_o = n1353_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:448:20  */
  assign n1191_o = {b_req_i_debug, b_req_i_sleep, b_req_i_fence, b_req_i_amoop, b_req_i_amo, b_req_i_priv, b_req_i_src, b_req_i_rw, b_req_i_stb, b_req_i_ben, b_req_i_data, b_req_i_addr};
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:428:20  */
  assign n1193_o = n1354_o[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:427:20  */
  assign n1194_o = n1354_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:426:20  */
  assign n1195_o = n1354_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:377:15  */
  assign n1197_o = n1355_o[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:376:15  */
  assign n1198_o = n1355_o[63:32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:375:15  */
  assign n1199_o = n1355_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:341:22  */
  assign n1200_o = n1355_o[68];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:340:22  */
  assign n1201_o = n1355_o[69];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:338:22  */
  assign n1202_o = n1355_o[70];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:336:22  */
  assign n1203_o = n1355_o[71];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:335:22  */
  assign n1204_o = n1355_o[72];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:334:22  */
  assign n1205_o = n1355_o[76:73];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:333:22  */
  assign n1206_o = n1355_o[77];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:331:22  */
  assign n1207_o = n1355_o[78];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:323:22  */
  assign n1208_o = n1355_o[79];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:321:22  */
  assign n1209_o = {x_rsp_i_err, x_rsp_i_ack, x_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:40:10  */
  assign state = n1350_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:40:17  */
  assign state_nxt = n1271_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:41:10  */
  assign a_req = n1351_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:41:17  */
  assign b_req = n1352_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:42:10  */
  assign sel = n1274_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:42:17  */
  assign stb = n1277_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_bus.vhd:50:16  */
  assign n1211_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:56:17  */
  assign n1214_o = state == 2'b01;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:59:35  */
  assign n1215_o = n1186_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:59:24  */
  assign n1216_o = a_req | n1215_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:56:7  */
  assign n1218_o = n1214_o ? 1'b0 : n1216_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:61:17  */
  assign n1220_o = state == 2'b11;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:64:35  */
  assign n1221_o = n1191_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:64:24  */
  assign n1222_o = b_req | n1221_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:61:7  */
  assign n1224_o = n1220_o ? 1'b0 : n1222_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:87:23  */
  assign n1236_o = n1209_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:87:46  */
  assign n1237_o = n1209_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:87:34  */
  assign n1238_o = n1236_o | n1237_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:87:11  */
  assign n1240_o = n1238_o ? 2'b00 : state;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:84:9  */
  assign n1242_o = state == 2'b01;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:94:23  */
  assign n1243_o = n1209_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:94:46  */
  assign n1244_o = n1209_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:94:34  */
  assign n1245_o = n1243_o | n1244_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:94:11  */
  assign n1247_o = n1245_o ? 2'b00 : state;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:91:9  */
  assign n1249_o = state == 2'b11;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:100:23  */
  assign n1250_o = n1186_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:100:34  */
  assign n1251_o = n1250_o | a_req;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:27  */
  assign n1252_o = n1191_o[68];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:38  */
  assign n1253_o = n1252_o | b_req;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:70  */
  assign n1254_o = ~a_lock_i;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:56  */
  assign n1255_o = n1254_o & n1253_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:11  */
  assign n1257_o = n1255_o ? 2'b11 : state;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:11  */
  assign n1260_o = n1255_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:104:11  */
  assign n1263_o = n1255_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:100:11  */
  assign n1265_o = n1251_o ? 2'b01 : n1257_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:100:11  */
  assign n1267_o = n1251_o ? 1'b0 : n1260_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:100:11  */
  assign n1269_o = n1251_o ? 1'b1 : n1263_o;
  assign n1270_o = {n1249_o, n1242_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:82:7  */
  always @*
    case (n1270_o)
      2'b10: n1271_o = n1247_o;
      2'b01: n1271_o = n1240_o;
      default: n1271_o = n1265_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_bus.vhd:82:7  */
  always @*
    case (n1270_o)
      2'b10: n1274_o = 1'b1;
      2'b01: n1274_o = 1'b0;
      default: n1274_o = n1267_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_bus.vhd:82:7  */
  always @*
    case (n1270_o)
      2'b10: n1277_o = 1'b0;
      2'b01: n1277_o = 1'b0;
      default: n1277_o = n1269_o;
    endcase
  /* ../neorv32/rtl/core/neorv32_bus.vhd:174:28  */
  assign n1280_o = n1186_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:174:44  */
  assign n1281_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:174:34  */
  assign n1282_o = n1281_o ? n1280_o : n1283_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:174:64  */
  assign n1283_o = n1191_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:175:28  */
  assign n1284_o = n1186_o[72];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:175:44  */
  assign n1285_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:175:34  */
  assign n1286_o = n1285_o ? n1284_o : n1287_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:175:64  */
  assign n1287_o = n1191_o[72];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:176:28  */
  assign n1288_o = n1186_o[76:73];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:176:44  */
  assign n1289_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:176:34  */
  assign n1290_o = n1289_o ? n1288_o : n1291_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:176:64  */
  assign n1291_o = n1191_o[76:73];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:177:28  */
  assign n1292_o = n1186_o[71];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:177:44  */
  assign n1293_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:177:34  */
  assign n1294_o = n1293_o ? n1292_o : n1295_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:177:64  */
  assign n1295_o = n1191_o[71];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:178:28  */
  assign n1296_o = n1186_o[70];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:178:44  */
  assign n1297_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:178:34  */
  assign n1298_o = n1297_o ? n1296_o : n1299_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:178:64  */
  assign n1299_o = n1191_o[70];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:179:28  */
  assign n1300_o = n1186_o[69];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:179:44  */
  assign n1301_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:179:34  */
  assign n1302_o = n1301_o ? n1300_o : n1303_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:179:64  */
  assign n1303_o = n1191_o[69];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:180:28  */
  assign n1304_o = n1186_o[77];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:180:46  */
  assign n1305_o = n1191_o[77];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:180:34  */
  assign n1306_o = n1304_o | n1305_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:181:28  */
  assign n1307_o = n1186_o[78];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:181:46  */
  assign n1308_o = n1191_o[78];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:181:34  */
  assign n1309_o = n1307_o & n1308_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:182:28  */
  assign n1310_o = n1186_o[79];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:182:44  */
  assign n1311_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:182:34  */
  assign n1312_o = n1311_o ? n1310_o : n1313_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:182:64  */
  assign n1313_o = n1191_o[79];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:184:28  */
  assign n1314_o = n1191_o[63:32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:184:34  */
  assign n1316_o = 1'b0 ? n1314_o : n1319_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:185:28  */
  assign n1317_o = n1186_o[63:32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:184:59  */
  assign n1319_o = 1'b1 ? n1317_o : n1322_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:186:28  */
  assign n1320_o = n1186_o[63:32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:186:44  */
  assign n1321_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:185:59  */
  assign n1322_o = n1321_o ? n1320_o : n1323_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:186:64  */
  assign n1323_o = n1191_o[63:32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:188:28  */
  assign n1324_o = n1191_o[67:64];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:188:34  */
  assign n1326_o = 1'b0 ? n1324_o : n1329_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:189:28  */
  assign n1327_o = n1186_o[67:64];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:188:59  */
  assign n1329_o = 1'b1 ? n1327_o : n1332_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:190:28  */
  assign n1330_o = n1186_o[67:64];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:190:44  */
  assign n1331_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:189:59  */
  assign n1332_o = n1331_o ? n1330_o : n1333_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:190:64  */
  assign n1333_o = n1191_o[67:64];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:197:27  */
  assign n1334_o = n1209_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:198:27  */
  assign n1335_o = n1209_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:198:41  */
  assign n1336_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:198:31  */
  assign n1337_o = n1336_o ? n1335_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:199:27  */
  assign n1339_o = n1209_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:199:41  */
  assign n1340_o = ~sel;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:199:31  */
  assign n1341_o = n1340_o ? n1339_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:201:27  */
  assign n1343_o = n1209_o[31:0];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:202:27  */
  assign n1344_o = n1209_o[32];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:202:31  */
  assign n1345_o = sel ? n1344_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:203:27  */
  assign n1347_o = n1209_o[33];
  /* ../neorv32/rtl/core/neorv32_bus.vhd:203:31  */
  assign n1348_o = sel ? n1347_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:54:5  */
  always @(posedge clk_i or posedge n1211_o)
    if (n1211_o)
      n1350_q <= 2'b00;
    else
      n1350_q <= state_nxt;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:54:5  */
  always @(posedge clk_i or posedge n1211_o)
    if (n1211_o)
      n1351_q <= 1'b0;
    else
      n1351_q <= n1218_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:54:5  */
  always @(posedge clk_i or posedge n1211_o)
    if (n1211_o)
      n1352_q <= 1'b0;
    else
      n1352_q <= n1224_o;
  /* ../neorv32/rtl/core/neorv32_bus.vhd:50:5  */
  assign n1353_o = {n1341_o, n1337_o, n1334_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:50:5  */
  assign n1354_o = {n1348_o, n1345_o, n1343_o};
  /* ../neorv32/rtl/core/neorv32_bus.vhd:50:5  */
  assign n1355_o = {n1312_o, n1309_o, n1306_o, n1290_o, n1286_o, n1294_o, n1298_o, n1302_o, stb, n1326_o, n1316_o, n1282_o};
endmodule

module neorv32_cpu_0_2_64_6_40_9fa4d2565fd0076aec69ba7f533094d9c9e84a87
  (input  clk_i,
   input  rstn_i,
   input  msi_i,
   input  mei_i,
   input  mti_i,
   input  [15:0] firq_i,
   input  dbi_i,
   input  [31:0] ibus_rsp_i_data,
   input  ibus_rsp_i_ack,
   input  ibus_rsp_i_err,
   input  [31:0] dbus_rsp_i_data,
   input  dbus_rsp_i_ack,
   input  dbus_rsp_i_err,
   output fpmi_fetch,
   output [31:0] fpmi_fetchedinstruction,
   output [31:0] fpmi_fetchedpc,
   output fpmi_execute,
   output [31:0] fpmi_executedinstruction,
   output [31:0] fpmi_executedpc,
   output fpmi_nop,
   output fpmi_trap,
   output fpmi_halt,
   output fpmi_intr,
   output [4:0] fpmi_rs1,
   output [4:0] fpmi_rs2,
   output [31:0] fpmi_rs1_data,
   output [31:0] fpmi_rs2_data,
   output [4:0] fpmi_rd,
   output [31:0] fpmi_rd_data,
   output [31:0] fpmi_pc_next,
   output [31:0] fpmi_mem_addr,
   output [3:0] fpmi_mem_rsize,
   output [3:0] fpmi_mem_wsize,
   output [31:0] fpmi_mem_rdata,
   output [31:0] fpmi_mem_wdata,
   output [3:0] fpmi_execute_state,
   output [3:0] fpmi_execute_state_next,
   output [3:0] fpmi_execute_state_last,
   output [1:0] fpmi_fetch_state,
   output fpmi_exception,
   output [6:0] fpmi_exception_cause,
   output [31:0] fpmi_mtvec,
   output [31:0] ibus_req_o_addr,
   output [31:0] ibus_req_o_data,
   output [3:0] ibus_req_o_ben,
   output ibus_req_o_stb,
   output ibus_req_o_rw,
   output ibus_req_o_src,
   output ibus_req_o_priv,
   output ibus_req_o_amo,
   output [3:0] ibus_req_o_amoop,
   output ibus_req_o_fence,
   output ibus_req_o_sleep,
   output ibus_req_o_debug,
   output [31:0] dbus_req_o_addr,
   output [31:0] dbus_req_o_data,
   output [3:0] dbus_req_o_ben,
   output dbus_req_o_stb,
   output dbus_req_o_rw,
   output dbus_req_o_src,
   output dbus_req_o_priv,
   output dbus_req_o_amo,
   output [3:0] dbus_req_o_amoop,
   output dbus_req_o_fence,
   output dbus_req_o_sleep,
   output dbus_req_o_debug);
  wire [31:0] n779_o;
  wire [31:0] n780_o;
  wire [3:0] n781_o;
  wire n782_o;
  wire n783_o;
  wire n784_o;
  wire n785_o;
  wire n786_o;
  wire [3:0] n787_o;
  wire n788_o;
  wire n789_o;
  wire n790_o;
  wire [33:0] n791_o;
  wire [31:0] n793_o;
  wire [31:0] n794_o;
  wire [3:0] n795_o;
  wire n796_o;
  wire n797_o;
  wire n798_o;
  wire n799_o;
  wire n800_o;
  wire [3:0] n801_o;
  wire n802_o;
  wire n803_o;
  wire n804_o;
  wire [33:0] n805_o;
  wire xcsr_we;
  wire [11:0] xcsr_addr;
  wire [31:0] xcsr_wdata;
  wire [31:0] xcsr_rdata_pmp;
  wire [31:0] xcsr_rdata_alu;
  wire [31:0] xcsr_rdata_res;
  wire clk_gated;
  wire [57:0] ctrl;
  wire [31:0] alu_imm;
  wire [31:0] rf_wdata;
  wire [31:0] rs1;
  wire [31:0] rs2;
  wire [31:0] rs3;
  wire [31:0] alu_res;
  wire [31:0] alu_add;
  wire [1:0] alu_cmp;
  wire [31:0] lsu_rdata;
  wire alu_cp_done;
  wire lsu_wait;
  wire [31:0] csr_rdata;
  wire [31:0] lsu_mar;
  wire [3:0] lsu_err;
  wire [31:0] pc_curr;
  wire [31:0] pc_next;
  wire [31:0] pc_ret;
  wire pmp_fault;
  wire [2:0] irq_machine;
  wire [146:0] fpmi_signals;
  wire fpmi_execute_result;
  wire fpmi_execute_result_delayed;
  wire fpmi_trap_result;
  wire fpmi_trap_result_delayed;
  reg firstnop;
  wire fpmi_nop_result;
  wire fpmi_nop_result_delayed;
  wire fpmi_rdwrite_delayed;
  wire [31:0] fpmi_rs1_data_delayed;
  wire [4:0] fpmi_rd_delayed;
  wire [31:0] fpmi_rd_data_delayed;
  wire [3:0] fpmi_execute_state_delayed;
  wire [31:0] fpmi_mem_addr_delayed;
  wire [3:0] fpmi_mem_rsize_delayed;
  wire [3:0] fpmi_mem_wsize_delayed;
  wire [31:0] fpmi_mem_rdata_delayed;
  wire [31:0] fpmi_mem_wdata_delayed;
  wire [31:0] neorv32_cpu_control_inst_fpmi_signals_fpmi_fetchedpc;
  wire [1:0] neorv32_cpu_control_inst_fpmi_signals_fetchstate;
  wire [31:0] neorv32_cpu_control_inst_fpmi_signals_fpmi_executedinstruction;
  wire [31:0] neorv32_cpu_control_inst_fpmi_signals_fpmi_executedpc;
  wire [3:0] neorv32_cpu_control_inst_fpmi_signals_executestate;
  wire [3:0] neorv32_cpu_control_inst_fpmi_signals_executestate_next;
  wire neorv32_cpu_control_inst_fpmi_signals_fpmi_exception;
  wire [6:0] neorv32_cpu_control_inst_fpmi_signals_fpmi_exception_cause;
  wire [31:0] neorv32_cpu_control_inst_fpmi_signals_fpmi_mtvec;
  wire neorv32_cpu_control_inst_fpmi_signals_fpmi_trap;
  wire neorv32_cpu_control_inst_ctrl_o_rf_wb_en;
  wire [4:0] neorv32_cpu_control_inst_ctrl_o_rf_rs1;
  wire [4:0] neorv32_cpu_control_inst_ctrl_o_rf_rs2;
  wire [4:0] neorv32_cpu_control_inst_ctrl_o_rf_rd;
  wire neorv32_cpu_control_inst_ctrl_o_rf_zero_we;
  wire [2:0] neorv32_cpu_control_inst_ctrl_o_alu_op;
  wire neorv32_cpu_control_inst_ctrl_o_alu_sub;
  wire neorv32_cpu_control_inst_ctrl_o_alu_opa_mux;
  wire neorv32_cpu_control_inst_ctrl_o_alu_opb_mux;
  wire neorv32_cpu_control_inst_ctrl_o_alu_unsigned;
  wire neorv32_cpu_control_inst_ctrl_o_alu_cp_alu;
  wire neorv32_cpu_control_inst_ctrl_o_alu_cp_cfu;
  wire neorv32_cpu_control_inst_ctrl_o_alu_cp_fpu;
  wire neorv32_cpu_control_inst_ctrl_o_lsu_req;
  wire neorv32_cpu_control_inst_ctrl_o_lsu_rw;
  wire neorv32_cpu_control_inst_ctrl_o_lsu_mo_we;
  wire neorv32_cpu_control_inst_ctrl_o_lsu_fence;
  wire neorv32_cpu_control_inst_ctrl_o_lsu_priv;
  wire [2:0] neorv32_cpu_control_inst_ctrl_o_ir_funct3;
  wire [11:0] neorv32_cpu_control_inst_ctrl_o_ir_funct12;
  wire [6:0] neorv32_cpu_control_inst_ctrl_o_ir_opcode;
  wire neorv32_cpu_control_inst_ctrl_o_cpu_priv;
  wire neorv32_cpu_control_inst_ctrl_o_cpu_sleep;
  wire neorv32_cpu_control_inst_ctrl_o_cpu_trap;
  wire neorv32_cpu_control_inst_ctrl_o_cpu_debug;
  wire [31:0] neorv32_cpu_control_inst_ibus_req_o_addr;
  wire [31:0] neorv32_cpu_control_inst_ibus_req_o_data;
  wire [3:0] neorv32_cpu_control_inst_ibus_req_o_ben;
  wire neorv32_cpu_control_inst_ibus_req_o_stb;
  wire neorv32_cpu_control_inst_ibus_req_o_rw;
  wire neorv32_cpu_control_inst_ibus_req_o_src;
  wire neorv32_cpu_control_inst_ibus_req_o_priv;
  wire neorv32_cpu_control_inst_ibus_req_o_amo;
  wire [3:0] neorv32_cpu_control_inst_ibus_req_o_amoop;
  wire neorv32_cpu_control_inst_ibus_req_o_fence;
  wire neorv32_cpu_control_inst_ibus_req_o_sleep;
  wire neorv32_cpu_control_inst_ibus_req_o_debug;
  wire [31:0] neorv32_cpu_control_inst_alu_imm_o;
  wire [31:0] neorv32_cpu_control_inst_pc_curr_o;
  wire [31:0] neorv32_cpu_control_inst_pc_next_o;
  wire [31:0] neorv32_cpu_control_inst_pc_ret_o;
  wire [31:0] neorv32_cpu_control_inst_csr_rdata_o;
  wire neorv32_cpu_control_inst_xcsr_we_o;
  wire neorv32_cpu_control_inst_xcsr_re_o;
  wire [11:0] neorv32_cpu_control_inst_xcsr_addr_o;
  wire [31:0] neorv32_cpu_control_inst_xcsr_wdata_o;
  wire [146:0] n843_o;
  wire [57:0] n845_o;
  wire [79:0] n847_o;
  wire [31:0] n849_o;
  wire n850_o;
  wire n851_o;
  wire [1:0] n860_o;
  wire [2:0] n861_o;
  wire [31:0] n862_o;
  wire [31:0] neorv32_cpu_regfile_inst_rs1_o;
  wire [31:0] neorv32_cpu_regfile_inst_rs2_o;
  wire [31:0] neorv32_cpu_regfile_inst_rs3_o;
  wire n863_o;
  wire [4:0] n864_o;
  wire [4:0] n865_o;
  wire [4:0] n866_o;
  wire n867_o;
  wire [2:0] n868_o;
  wire n869_o;
  wire n870_o;
  wire n871_o;
  wire n872_o;
  wire n873_o;
  wire n874_o;
  wire n875_o;
  wire n876_o;
  wire n877_o;
  wire n878_o;
  wire n879_o;
  wire n880_o;
  wire [2:0] n881_o;
  wire [11:0] n882_o;
  wire [6:0] n883_o;
  wire n884_o;
  wire n885_o;
  wire n886_o;
  wire n887_o;
  wire [31:0] n891_o;
  wire [31:0] n892_o;
  wire [31:0] n893_o;
  wire [31:0] neorv32_cpu_alu_inst_csr_rdata_o;
  wire [1:0] neorv32_cpu_alu_inst_cmp_o;
  wire [31:0] neorv32_cpu_alu_inst_res_o;
  wire [31:0] neorv32_cpu_alu_inst_add_o;
  wire neorv32_cpu_alu_inst_cp_done_o;
  wire n894_o;
  wire [4:0] n895_o;
  wire [4:0] n896_o;
  wire [4:0] n897_o;
  wire n898_o;
  wire [2:0] n899_o;
  wire n900_o;
  wire n901_o;
  wire n902_o;
  wire n903_o;
  wire n904_o;
  wire n905_o;
  wire n906_o;
  wire n907_o;
  wire n908_o;
  wire n909_o;
  wire n910_o;
  wire n911_o;
  wire [2:0] n912_o;
  wire [11:0] n913_o;
  wire [6:0] n914_o;
  wire n915_o;
  wire n916_o;
  wire n917_o;
  wire n918_o;
  wire [31:0] neorv32_cpu_lsu_inst_rdata_o;
  wire [31:0] neorv32_cpu_lsu_inst_mar_o;
  wire neorv32_cpu_lsu_inst_wait_o;
  wire [3:0] neorv32_cpu_lsu_inst_err_o;
  wire [31:0] neorv32_cpu_lsu_inst_dbus_req_o_addr;
  wire [31:0] neorv32_cpu_lsu_inst_dbus_req_o_data;
  wire [3:0] neorv32_cpu_lsu_inst_dbus_req_o_ben;
  wire neorv32_cpu_lsu_inst_dbus_req_o_stb;
  wire neorv32_cpu_lsu_inst_dbus_req_o_rw;
  wire neorv32_cpu_lsu_inst_dbus_req_o_src;
  wire neorv32_cpu_lsu_inst_dbus_req_o_priv;
  wire neorv32_cpu_lsu_inst_dbus_req_o_amo;
  wire [3:0] neorv32_cpu_lsu_inst_dbus_req_o_amoop;
  wire neorv32_cpu_lsu_inst_dbus_req_o_fence;
  wire neorv32_cpu_lsu_inst_dbus_req_o_sleep;
  wire neorv32_cpu_lsu_inst_dbus_req_o_debug;
  wire n924_o;
  wire [4:0] n925_o;
  wire [4:0] n926_o;
  wire [4:0] n927_o;
  wire n928_o;
  wire [2:0] n929_o;
  wire n930_o;
  wire n931_o;
  wire n932_o;
  wire n933_o;
  wire n934_o;
  wire n935_o;
  wire n936_o;
  wire n937_o;
  wire n938_o;
  wire n939_o;
  wire n940_o;
  wire n941_o;
  wire [2:0] n942_o;
  wire [11:0] n943_o;
  wire [6:0] n944_o;
  wire n945_o;
  wire n946_o;
  wire n947_o;
  wire n948_o;
  wire [79:0] n953_o;
  wire [31:0] n955_o;
  wire n956_o;
  wire n957_o;
  wire [31:0] pmp_inst_true_neorv32_cpu_pmp_inst_csr_rdata_o;
  wire pmp_inst_true_neorv32_cpu_pmp_inst_fault_o;
  wire n958_o;
  wire [4:0] n959_o;
  wire [4:0] n960_o;
  wire [4:0] n961_o;
  wire n962_o;
  wire [2:0] n963_o;
  wire n964_o;
  wire n965_o;
  wire n966_o;
  wire n967_o;
  wire n968_o;
  wire n969_o;
  wire n970_o;
  wire n971_o;
  wire n972_o;
  wire n973_o;
  wire n974_o;
  wire n975_o;
  wire [2:0] n976_o;
  wire [11:0] n977_o;
  wire [6:0] n978_o;
  wire n979_o;
  wire n980_o;
  wire n981_o;
  wire n982_o;
  wire [3:0] n986_o;
  wire [3:0] n987_o;
  wire [1:0] n988_o;
  wire n989_o;
  wire n990_o;
  wire n991_o;
  wire [1:0] n993_o;
  wire n995_o;
  wire n996_o;
  wire n999_o;
  wire [31:0] n1000_o;
  wire [31:0] n1001_o;
  wire n1002_o;
  wire [6:0] n1003_o;
  wire [31:0] n1004_o;
  wire [3:0] n1005_o;
  wire n1007_o;
  wire [3:0] n1008_o;
  wire n1010_o;
  wire n1011_o;
  wire [31:0] n1012_o;
  wire n1013_o;
  wire n1014_o;
  wire n1015_o;
  wire n1018_o;
  wire n1021_o;
  wire n1023_o;
  wire n1025_o;
  wire [3:0] n1026_o;
  wire n1028_o;
  wire [3:0] n1029_o;
  wire n1031_o;
  wire n1032_o;
  wire n1034_o;
  wire n1035_o;
  wire n1037_o;
  wire n1038_o;
  wire n1041_o;
  wire n1044_o;
  wire [3:0] n1045_o;
  wire [31:0] n1051_o;
  wire [31:0] n1052_o;
  wire n1053_o;
  wire n1055_o;
  wire [4:0] n1056_o;
  wire [31:0] n1061_o;
  wire [4:0] n1062_o;
  wire [4:0] n1063_o;
  wire n1064_o;
  wire [4:0] n1065_o;
  wire [4:0] n1067_o;
  wire [31:0] n1069_o;
  wire [4:0] n1070_o;
  wire [31:0] n1071_o;
  wire n1073_o;
  wire n1075_o;
  wire [3:0] n1076_o;
  wire [31:0] n1077_o;
  wire [3:0] n1078_o;
  wire [3:0] n1080_o;
  wire [3:0] n1082_o;
  wire [31:0] n1084_o;
  wire [31:0] n1086_o;
  wire [3:0] n1088_o;
  wire [3:0] n1090_o;
  wire [31:0] n1092_o;
  wire n1098_o;
  wire n1099_o;
  wire [3:0] n1100_o;
  wire n1102_o;
  wire [3:0] n1105_o;
  wire n1107_o;
  wire [31:0] n1109_o;
  wire [3:0] n1110_o;
  wire n1112_o;
  wire [31:0] n1114_o;
  wire [3:0] n1115_o;
  wire n1117_o;
  wire [31:0] n1119_o;
  wire [3:0] n1120_o;
  wire n1122_o;
  wire [31:0] n1124_o;
  wire [31:0] n1125_o;
  wire [31:0] n1126_o;
  wire [31:0] n1127_o;
  wire [31:0] n1128_o;
  wire [31:0] n1130_o;
  wire [31:0] n1133_o;
  wire [31:0] n1136_o;
  wire [3:0] n1139_o;
  wire n1141_o;
  wire [3:0] n1142_o;
  wire n1144_o;
  wire n1145_o;
  wire [3:0] n1146_o;
  wire n1148_o;
  wire n1149_o;
  wire [3:0] n1150_o;
  wire n1152_o;
  wire n1153_o;
  wire [3:0] n1154_o;
  wire n1156_o;
  wire n1157_o;
  wire n1159_o;
  wire [3:0] n1160_o;
  wire n1162_o;
  wire n1163_o;
  wire n1164_o;
  wire n1166_o;
  localparam n1168_o = 1'b0;
  reg n1169_q;
  reg n1170_q;
  wire n1171_o;
  reg n1172_q;
  reg n1173_q;
  reg n1174_q;
  reg [31:0] n1175_q;
  reg [4:0] n1176_q;
  reg [31:0] n1177_q;
  reg [3:0] n1178_q;
  reg [31:0] n1181_q;
  reg [3:0] n1182_q;
  reg [3:0] n1183_q;
  reg [31:0] n1184_q;
  reg [31:0] n1185_q;
  assign fpmi_fetch = n999_o;
  assign fpmi_fetchedinstruction = n1000_o;
  assign fpmi_fetchedpc = n1001_o;
  assign fpmi_execute = fpmi_execute_result_delayed;
  assign fpmi_executedinstruction = n1051_o;
  assign fpmi_executedpc = n1052_o;
  assign fpmi_nop = n1166_o;
  assign fpmi_trap = fpmi_trap_result_delayed;
  assign fpmi_halt = n1053_o;
  assign fpmi_intr = n1168_o;
  assign fpmi_rs1 = n1062_o;
  assign fpmi_rs2 = n1063_o;
  assign fpmi_rs1_data = n1061_o;
  assign fpmi_rs2_data = rs2;
  assign fpmi_rd = n1070_o;
  assign fpmi_rd_data = n1071_o;
  assign fpmi_pc_next = pc_next;
  assign fpmi_mem_addr = fpmi_mem_addr_delayed;
  assign fpmi_mem_rsize = fpmi_mem_rsize_delayed;
  assign fpmi_mem_wsize = fpmi_mem_wsize_delayed;
  assign fpmi_mem_rdata = fpmi_mem_rdata_delayed;
  assign fpmi_mem_wdata = fpmi_mem_wdata_delayed;
  assign fpmi_execute_state = n986_o;
  assign fpmi_execute_state_next = n987_o;
  assign fpmi_execute_state_last = fpmi_execute_state_delayed;
  assign fpmi_fetch_state = n988_o;
  assign fpmi_exception = n1002_o;
  assign fpmi_exception_cause = n1003_o;
  assign fpmi_mtvec = n1004_o;
  assign ibus_req_o_addr = n779_o;
  assign ibus_req_o_data = n780_o;
  assign ibus_req_o_ben = n781_o;
  assign ibus_req_o_stb = n782_o;
  assign ibus_req_o_rw = n783_o;
  assign ibus_req_o_src = n784_o;
  assign ibus_req_o_priv = n785_o;
  assign ibus_req_o_amo = n786_o;
  assign ibus_req_o_amoop = n787_o;
  assign ibus_req_o_fence = n788_o;
  assign ibus_req_o_sleep = n789_o;
  assign ibus_req_o_debug = n790_o;
  assign dbus_req_o_addr = n793_o;
  assign dbus_req_o_data = n794_o;
  assign dbus_req_o_ben = n795_o;
  assign dbus_req_o_stb = n796_o;
  assign dbus_req_o_rw = n797_o;
  assign dbus_req_o_src = n798_o;
  assign dbus_req_o_priv = n799_o;
  assign dbus_req_o_amo = n800_o;
  assign dbus_req_o_amoop = n801_o;
  assign dbus_req_o_fence = n802_o;
  assign dbus_req_o_sleep = n803_o;
  assign dbus_req_o_debug = n804_o;
  assign n779_o = n847_o[31:0];
  assign n780_o = n847_o[63:32];
  assign n781_o = n847_o[67:64];
  assign n782_o = n847_o[68];
  assign n783_o = n847_o[69];
  assign n784_o = n847_o[70];
  assign n785_o = n847_o[71];
  assign n786_o = n847_o[72];
  assign n787_o = n847_o[76:73];
  assign n788_o = n847_o[77];
  assign n789_o = n847_o[78];
  assign n790_o = n847_o[79];
  assign n791_o = {ibus_rsp_i_err, ibus_rsp_i_ack, ibus_rsp_i_data};
  assign n793_o = n953_o[31:0];
  assign n794_o = n953_o[63:32];
  assign n795_o = n953_o[67:64];
  assign n796_o = n953_o[68];
  assign n797_o = n953_o[69];
  assign n798_o = n953_o[70];
  assign n799_o = n953_o[71];
  assign n800_o = n953_o[72];
  assign n801_o = n953_o[76:73];
  assign n802_o = n953_o[77];
  assign n803_o = n953_o[78];
  assign n804_o = n953_o[79];
  assign n805_o = {dbus_rsp_i_err, dbus_rsp_i_ack, dbus_rsp_i_data};
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:143:10  */
  assign xcsr_we = neorv32_cpu_control_inst_xcsr_we_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:144:10  */
  assign xcsr_addr = neorv32_cpu_control_inst_xcsr_addr_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:145:10  */
  assign xcsr_wdata = neorv32_cpu_control_inst_xcsr_wdata_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:146:10  */
  assign xcsr_rdata_pmp = pmp_inst_true_neorv32_cpu_pmp_inst_csr_rdata_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:147:10  */
  assign xcsr_rdata_alu = neorv32_cpu_alu_inst_csr_rdata_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:148:10  */
  assign xcsr_rdata_res = n862_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:151:10  */
  assign clk_gated = clk_i; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:152:10  */
  assign ctrl = n845_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:153:10  */
  assign alu_imm = neorv32_cpu_control_inst_alu_imm_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:154:10  */
  assign rf_wdata = n893_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:155:10  */
  assign rs1 = neorv32_cpu_regfile_inst_rs1_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:155:15  */
  assign rs2 = neorv32_cpu_regfile_inst_rs2_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:155:20  */
  assign rs3 = neorv32_cpu_regfile_inst_rs3_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:156:10  */
  assign alu_res = neorv32_cpu_alu_inst_res_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:157:10  */
  assign alu_add = neorv32_cpu_alu_inst_add_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:158:10  */
  assign alu_cmp = neorv32_cpu_alu_inst_cmp_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:159:10  */
  assign lsu_rdata = neorv32_cpu_lsu_inst_rdata_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:160:10  */
  assign alu_cp_done = neorv32_cpu_alu_inst_cp_done_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:161:10  */
  assign lsu_wait = neorv32_cpu_lsu_inst_wait_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:162:10  */
  assign csr_rdata = neorv32_cpu_control_inst_csr_rdata_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:163:10  */
  assign lsu_mar = neorv32_cpu_lsu_inst_mar_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:164:10  */
  assign lsu_err = neorv32_cpu_lsu_inst_err_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:165:10  */
  assign pc_curr = neorv32_cpu_control_inst_pc_curr_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:166:10  */
  assign pc_next = neorv32_cpu_control_inst_pc_next_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:167:10  */
  assign pc_ret = neorv32_cpu_control_inst_pc_ret_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:168:10  */
  assign pmp_fault = pmp_inst_true_neorv32_cpu_pmp_inst_fault_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:169:10  */
  assign irq_machine = n861_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:172:10  */
  assign fpmi_signals = n843_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:173:10  */
  assign fpmi_execute_result = n1023_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:174:10  */
  assign fpmi_execute_result_delayed = n1169_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:175:10  */
  assign fpmi_trap_result = n1025_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:176:10  */
  assign fpmi_trap_result_delayed = n1170_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:177:10  */
  always @*
    firstnop = n1172_q; // (isignal)
  initial
    firstnop = 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:178:10  */
  assign fpmi_nop_result = n1041_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:179:10  */
  assign fpmi_nop_result_delayed = n1173_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:180:10  */
  assign fpmi_rdwrite_delayed = n1174_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:181:10  */
  assign fpmi_rs1_data_delayed = n1175_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:182:10  */
  assign fpmi_rd_delayed = n1176_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:183:10  */
  assign fpmi_rd_data_delayed = n1177_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:184:10  */
  assign fpmi_execute_state_delayed = n1178_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:188:10  */
  assign fpmi_mem_addr_delayed = n1181_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:189:10  */
  assign fpmi_mem_rsize_delayed = n1182_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:190:10  */
  assign fpmi_mem_wsize_delayed = n1183_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:191:10  */
  assign fpmi_mem_rdata_delayed = n1184_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:192:10  */
  assign fpmi_mem_wdata_delayed = n1185_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:266:3  */
  neorv32_cpu_control_0_6_40_2fa0f41af34c6e03db998663cb937f6fb29dd0b0 neorv32_cpu_control_inst (
    .clk_i(clk_gated),
    .clk_aux_i(clk_i),
    .rstn_i(rstn_i),
    .ibus_rsp_i_data(n849_o),
    .ibus_rsp_i_ack(n850_o),
    .ibus_rsp_i_err(n851_o),
    .pmp_fault_i(pmp_fault),
    .alu_cp_done_i(alu_cp_done),
    .alu_cmp_i(alu_cmp),
    .alu_add_i(alu_add),
    .rf_rs1_i(rs1),
    .xcsr_rdata_i(xcsr_rdata_res),
    .irq_dbg_i(dbi_i),
    .irq_machine_i(irq_machine),
    .irq_fast_i(firq_i),
    .lsu_wait_i(lsu_wait),
    .lsu_mar_i(lsu_mar),
    .lsu_err_i(lsu_err),
    .fpmi_signals_fpmi_fetchedpc(neorv32_cpu_control_inst_fpmi_signals_fpmi_fetchedpc),
    .fpmi_signals_fetchstate(neorv32_cpu_control_inst_fpmi_signals_fetchstate),
    .fpmi_signals_fpmi_executedinstruction(neorv32_cpu_control_inst_fpmi_signals_fpmi_executedinstruction),
    .fpmi_signals_fpmi_executedpc(neorv32_cpu_control_inst_fpmi_signals_fpmi_executedpc),
    .fpmi_signals_executestate(neorv32_cpu_control_inst_fpmi_signals_executestate),
    .fpmi_signals_executestate_next(neorv32_cpu_control_inst_fpmi_signals_executestate_next),
    .fpmi_signals_fpmi_exception(neorv32_cpu_control_inst_fpmi_signals_fpmi_exception),
    .fpmi_signals_fpmi_exception_cause(neorv32_cpu_control_inst_fpmi_signals_fpmi_exception_cause),
    .fpmi_signals_fpmi_mtvec(neorv32_cpu_control_inst_fpmi_signals_fpmi_mtvec),
    .fpmi_signals_fpmi_trap(neorv32_cpu_control_inst_fpmi_signals_fpmi_trap),
    .ctrl_o_rf_wb_en(neorv32_cpu_control_inst_ctrl_o_rf_wb_en),
    .ctrl_o_rf_rs1(neorv32_cpu_control_inst_ctrl_o_rf_rs1),
    .ctrl_o_rf_rs2(neorv32_cpu_control_inst_ctrl_o_rf_rs2),
    .ctrl_o_rf_rd(neorv32_cpu_control_inst_ctrl_o_rf_rd),
    .ctrl_o_rf_zero_we(neorv32_cpu_control_inst_ctrl_o_rf_zero_we),
    .ctrl_o_alu_op(neorv32_cpu_control_inst_ctrl_o_alu_op),
    .ctrl_o_alu_sub(neorv32_cpu_control_inst_ctrl_o_alu_sub),
    .ctrl_o_alu_opa_mux(neorv32_cpu_control_inst_ctrl_o_alu_opa_mux),
    .ctrl_o_alu_opb_mux(neorv32_cpu_control_inst_ctrl_o_alu_opb_mux),
    .ctrl_o_alu_unsigned(neorv32_cpu_control_inst_ctrl_o_alu_unsigned),
    .ctrl_o_alu_cp_alu(neorv32_cpu_control_inst_ctrl_o_alu_cp_alu),
    .ctrl_o_alu_cp_cfu(neorv32_cpu_control_inst_ctrl_o_alu_cp_cfu),
    .ctrl_o_alu_cp_fpu(neorv32_cpu_control_inst_ctrl_o_alu_cp_fpu),
    .ctrl_o_lsu_req(neorv32_cpu_control_inst_ctrl_o_lsu_req),
    .ctrl_o_lsu_rw(neorv32_cpu_control_inst_ctrl_o_lsu_rw),
    .ctrl_o_lsu_mo_we(neorv32_cpu_control_inst_ctrl_o_lsu_mo_we),
    .ctrl_o_lsu_fence(neorv32_cpu_control_inst_ctrl_o_lsu_fence),
    .ctrl_o_lsu_priv(neorv32_cpu_control_inst_ctrl_o_lsu_priv),
    .ctrl_o_ir_funct3(neorv32_cpu_control_inst_ctrl_o_ir_funct3),
    .ctrl_o_ir_funct12(neorv32_cpu_control_inst_ctrl_o_ir_funct12),
    .ctrl_o_ir_opcode(neorv32_cpu_control_inst_ctrl_o_ir_opcode),
    .ctrl_o_cpu_priv(neorv32_cpu_control_inst_ctrl_o_cpu_priv),
    .ctrl_o_cpu_sleep(neorv32_cpu_control_inst_ctrl_o_cpu_sleep),
    .ctrl_o_cpu_trap(neorv32_cpu_control_inst_ctrl_o_cpu_trap),
    .ctrl_o_cpu_debug(neorv32_cpu_control_inst_ctrl_o_cpu_debug),
    .ibus_req_o_addr(neorv32_cpu_control_inst_ibus_req_o_addr),
    .ibus_req_o_data(neorv32_cpu_control_inst_ibus_req_o_data),
    .ibus_req_o_ben(neorv32_cpu_control_inst_ibus_req_o_ben),
    .ibus_req_o_stb(neorv32_cpu_control_inst_ibus_req_o_stb),
    .ibus_req_o_rw(neorv32_cpu_control_inst_ibus_req_o_rw),
    .ibus_req_o_src(neorv32_cpu_control_inst_ibus_req_o_src),
    .ibus_req_o_priv(neorv32_cpu_control_inst_ibus_req_o_priv),
    .ibus_req_o_amo(neorv32_cpu_control_inst_ibus_req_o_amo),
    .ibus_req_o_amoop(neorv32_cpu_control_inst_ibus_req_o_amoop),
    .ibus_req_o_fence(neorv32_cpu_control_inst_ibus_req_o_fence),
    .ibus_req_o_sleep(neorv32_cpu_control_inst_ibus_req_o_sleep),
    .ibus_req_o_debug(neorv32_cpu_control_inst_ibus_req_o_debug),
    .alu_imm_o(neorv32_cpu_control_inst_alu_imm_o),
    .pc_curr_o(neorv32_cpu_control_inst_pc_curr_o),
    .pc_next_o(neorv32_cpu_control_inst_pc_next_o),
    .pc_ret_o(neorv32_cpu_control_inst_pc_ret_o),
    .csr_rdata_o(neorv32_cpu_control_inst_csr_rdata_o),
    .xcsr_we_o(neorv32_cpu_control_inst_xcsr_we_o),
    .xcsr_re_o(),
    .xcsr_addr_o(neorv32_cpu_control_inst_xcsr_addr_o),
    .xcsr_wdata_o(neorv32_cpu_control_inst_xcsr_wdata_o));
  assign n843_o = {neorv32_cpu_control_inst_fpmi_signals_fpmi_trap, neorv32_cpu_control_inst_fpmi_signals_fpmi_mtvec, neorv32_cpu_control_inst_fpmi_signals_fpmi_exception_cause, neorv32_cpu_control_inst_fpmi_signals_fpmi_exception, neorv32_cpu_control_inst_fpmi_signals_executestate_next, neorv32_cpu_control_inst_fpmi_signals_executestate, neorv32_cpu_control_inst_fpmi_signals_fpmi_executedpc, neorv32_cpu_control_inst_fpmi_signals_fpmi_executedinstruction, neorv32_cpu_control_inst_fpmi_signals_fetchstate, neorv32_cpu_control_inst_fpmi_signals_fpmi_fetchedpc};
  assign n845_o = {neorv32_cpu_control_inst_ctrl_o_cpu_debug, neorv32_cpu_control_inst_ctrl_o_cpu_trap, neorv32_cpu_control_inst_ctrl_o_cpu_sleep, neorv32_cpu_control_inst_ctrl_o_cpu_priv, neorv32_cpu_control_inst_ctrl_o_ir_opcode, neorv32_cpu_control_inst_ctrl_o_ir_funct12, neorv32_cpu_control_inst_ctrl_o_ir_funct3, neorv32_cpu_control_inst_ctrl_o_lsu_priv, neorv32_cpu_control_inst_ctrl_o_lsu_fence, neorv32_cpu_control_inst_ctrl_o_lsu_mo_we, neorv32_cpu_control_inst_ctrl_o_lsu_rw, neorv32_cpu_control_inst_ctrl_o_lsu_req, neorv32_cpu_control_inst_ctrl_o_alu_cp_fpu, neorv32_cpu_control_inst_ctrl_o_alu_cp_cfu, neorv32_cpu_control_inst_ctrl_o_alu_cp_alu, neorv32_cpu_control_inst_ctrl_o_alu_unsigned, neorv32_cpu_control_inst_ctrl_o_alu_opb_mux, neorv32_cpu_control_inst_ctrl_o_alu_opa_mux, neorv32_cpu_control_inst_ctrl_o_alu_sub, neorv32_cpu_control_inst_ctrl_o_alu_op, neorv32_cpu_control_inst_ctrl_o_rf_zero_we, neorv32_cpu_control_inst_ctrl_o_rf_rd, neorv32_cpu_control_inst_ctrl_o_rf_rs2, neorv32_cpu_control_inst_ctrl_o_rf_rs1, neorv32_cpu_control_inst_ctrl_o_rf_wb_en};
  assign n847_o = {neorv32_cpu_control_inst_ibus_req_o_debug, neorv32_cpu_control_inst_ibus_req_o_sleep, neorv32_cpu_control_inst_ibus_req_o_fence, neorv32_cpu_control_inst_ibus_req_o_amoop, neorv32_cpu_control_inst_ibus_req_o_amo, neorv32_cpu_control_inst_ibus_req_o_priv, neorv32_cpu_control_inst_ibus_req_o_src, neorv32_cpu_control_inst_ibus_req_o_rw, neorv32_cpu_control_inst_ibus_req_o_stb, neorv32_cpu_control_inst_ibus_req_o_ben, neorv32_cpu_control_inst_ibus_req_o_data, neorv32_cpu_control_inst_ibus_req_o_addr};
  assign n849_o = n791_o[31:0];
  assign n850_o = n791_o[32];
  assign n851_o = n791_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:354:24  */
  assign n860_o = {mti_i, mei_i};
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:354:32  */
  assign n861_o = {n860_o, msi_i};
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:357:36  */
  assign n862_o = xcsr_rdata_pmp | xcsr_rdata_alu;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:362:3  */
  neorv32_cpu_regfile_29e2dcfbb16f63bb0254df7585a15bb6fb5e927d neorv32_cpu_regfile_inst (
    .clk_i(clk_gated),
    .rstn_i(rstn_i),
    .ctrl_i_rf_wb_en(n863_o),
    .ctrl_i_rf_rs1(n864_o),
    .ctrl_i_rf_rs2(n865_o),
    .ctrl_i_rf_rd(n866_o),
    .ctrl_i_rf_zero_we(n867_o),
    .ctrl_i_alu_op(n868_o),
    .ctrl_i_alu_sub(n869_o),
    .ctrl_i_alu_opa_mux(n870_o),
    .ctrl_i_alu_opb_mux(n871_o),
    .ctrl_i_alu_unsigned(n872_o),
    .ctrl_i_alu_cp_alu(n873_o),
    .ctrl_i_alu_cp_cfu(n874_o),
    .ctrl_i_alu_cp_fpu(n875_o),
    .ctrl_i_lsu_req(n876_o),
    .ctrl_i_lsu_rw(n877_o),
    .ctrl_i_lsu_mo_we(n878_o),
    .ctrl_i_lsu_fence(n879_o),
    .ctrl_i_lsu_priv(n880_o),
    .ctrl_i_ir_funct3(n881_o),
    .ctrl_i_ir_funct12(n882_o),
    .ctrl_i_ir_opcode(n883_o),
    .ctrl_i_cpu_priv(n884_o),
    .ctrl_i_cpu_sleep(n885_o),
    .ctrl_i_cpu_trap(n886_o),
    .ctrl_i_cpu_debug(n887_o),
    .rd_i(rf_wdata),
    .rs1_o(neorv32_cpu_regfile_inst_rs1_o),
    .rs2_o(neorv32_cpu_regfile_inst_rs2_o),
    .rs3_o(neorv32_cpu_regfile_inst_rs3_o));
  assign n863_o = ctrl[0];
  assign n864_o = ctrl[5:1];
  assign n865_o = ctrl[10:6];
  assign n866_o = ctrl[15:11];
  assign n867_o = ctrl[16];
  assign n868_o = ctrl[19:17];
  assign n869_o = ctrl[20];
  assign n870_o = ctrl[21];
  assign n871_o = ctrl[22];
  assign n872_o = ctrl[23];
  assign n873_o = ctrl[24];
  assign n874_o = ctrl[25];
  assign n875_o = ctrl[26];
  assign n876_o = ctrl[27];
  assign n877_o = ctrl[28];
  assign n878_o = ctrl[29];
  assign n879_o = ctrl[30];
  assign n880_o = ctrl[31];
  assign n881_o = ctrl[34:32];
  assign n882_o = ctrl[46:35];
  assign n883_o = ctrl[53:47];
  assign n884_o = ctrl[54];
  assign n885_o = ctrl[55];
  assign n886_o = ctrl[56];
  assign n887_o = ctrl[57];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:381:23  */
  assign n891_o = alu_res | lsu_rdata;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:381:36  */
  assign n892_o = n891_o | csr_rdata;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:381:49  */
  assign n893_o = n892_o | pc_ret;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:386:3  */
  neorv32_cpu_alu_1406c769ae97e111cbd2718456f3d6a02c099cd2 neorv32_cpu_alu_inst (
    .clk_i(clk_gated),
    .rstn_i(rstn_i),
    .ctrl_i_rf_wb_en(n894_o),
    .ctrl_i_rf_rs1(n895_o),
    .ctrl_i_rf_rs2(n896_o),
    .ctrl_i_rf_rd(n897_o),
    .ctrl_i_rf_zero_we(n898_o),
    .ctrl_i_alu_op(n899_o),
    .ctrl_i_alu_sub(n900_o),
    .ctrl_i_alu_opa_mux(n901_o),
    .ctrl_i_alu_opb_mux(n902_o),
    .ctrl_i_alu_unsigned(n903_o),
    .ctrl_i_alu_cp_alu(n904_o),
    .ctrl_i_alu_cp_cfu(n905_o),
    .ctrl_i_alu_cp_fpu(n906_o),
    .ctrl_i_lsu_req(n907_o),
    .ctrl_i_lsu_rw(n908_o),
    .ctrl_i_lsu_mo_we(n909_o),
    .ctrl_i_lsu_fence(n910_o),
    .ctrl_i_lsu_priv(n911_o),
    .ctrl_i_ir_funct3(n912_o),
    .ctrl_i_ir_funct12(n913_o),
    .ctrl_i_ir_opcode(n914_o),
    .ctrl_i_cpu_priv(n915_o),
    .ctrl_i_cpu_sleep(n916_o),
    .ctrl_i_cpu_trap(n917_o),
    .ctrl_i_cpu_debug(n918_o),
    .csr_we_i(xcsr_we),
    .csr_addr_i(xcsr_addr),
    .csr_wdata_i(xcsr_wdata),
    .rs1_i(rs1),
    .rs2_i(rs2),
    .rs3_i(rs3),
    .pc_i(pc_curr),
    .imm_i(alu_imm),
    .csr_rdata_o(neorv32_cpu_alu_inst_csr_rdata_o),
    .cmp_o(neorv32_cpu_alu_inst_cmp_o),
    .res_o(neorv32_cpu_alu_inst_res_o),
    .add_o(neorv32_cpu_alu_inst_add_o),
    .cp_done_o(neorv32_cpu_alu_inst_cp_done_o));
  assign n894_o = ctrl[0];
  assign n895_o = ctrl[5:1];
  assign n896_o = ctrl[10:6];
  assign n897_o = ctrl[15:11];
  assign n898_o = ctrl[16];
  assign n899_o = ctrl[19:17];
  assign n900_o = ctrl[20];
  assign n901_o = ctrl[21];
  assign n902_o = ctrl[22];
  assign n903_o = ctrl[23];
  assign n904_o = ctrl[24];
  assign n905_o = ctrl[25];
  assign n906_o = ctrl[26];
  assign n907_o = ctrl[27];
  assign n908_o = ctrl[28];
  assign n909_o = ctrl[29];
  assign n910_o = ctrl[30];
  assign n911_o = ctrl[31];
  assign n912_o = ctrl[34:32];
  assign n913_o = ctrl[46:35];
  assign n914_o = ctrl[53:47];
  assign n915_o = ctrl[54];
  assign n916_o = ctrl[55];
  assign n917_o = ctrl[56];
  assign n918_o = ctrl[57];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:436:3  */
  neorv32_cpu_lsu_5ba93c9db0cff93f52b521d7420e43f6eda2784f neorv32_cpu_lsu_inst (
    .clk_i(clk_gated),
    .rstn_i(rstn_i),
    .ctrl_i_rf_wb_en(n924_o),
    .ctrl_i_rf_rs1(n925_o),
    .ctrl_i_rf_rs2(n926_o),
    .ctrl_i_rf_rd(n927_o),
    .ctrl_i_rf_zero_we(n928_o),
    .ctrl_i_alu_op(n929_o),
    .ctrl_i_alu_sub(n930_o),
    .ctrl_i_alu_opa_mux(n931_o),
    .ctrl_i_alu_opb_mux(n932_o),
    .ctrl_i_alu_unsigned(n933_o),
    .ctrl_i_alu_cp_alu(n934_o),
    .ctrl_i_alu_cp_cfu(n935_o),
    .ctrl_i_alu_cp_fpu(n936_o),
    .ctrl_i_lsu_req(n937_o),
    .ctrl_i_lsu_rw(n938_o),
    .ctrl_i_lsu_mo_we(n939_o),
    .ctrl_i_lsu_fence(n940_o),
    .ctrl_i_lsu_priv(n941_o),
    .ctrl_i_ir_funct3(n942_o),
    .ctrl_i_ir_funct12(n943_o),
    .ctrl_i_ir_opcode(n944_o),
    .ctrl_i_cpu_priv(n945_o),
    .ctrl_i_cpu_sleep(n946_o),
    .ctrl_i_cpu_trap(n947_o),
    .ctrl_i_cpu_debug(n948_o),
    .addr_i(alu_add),
    .wdata_i(rs2),
    .pmp_fault_i(pmp_fault),
    .dbus_rsp_i_data(n955_o),
    .dbus_rsp_i_ack(n956_o),
    .dbus_rsp_i_err(n957_o),
    .rdata_o(neorv32_cpu_lsu_inst_rdata_o),
    .mar_o(neorv32_cpu_lsu_inst_mar_o),
    .wait_o(neorv32_cpu_lsu_inst_wait_o),
    .err_o(neorv32_cpu_lsu_inst_err_o),
    .dbus_req_o_addr(neorv32_cpu_lsu_inst_dbus_req_o_addr),
    .dbus_req_o_data(neorv32_cpu_lsu_inst_dbus_req_o_data),
    .dbus_req_o_ben(neorv32_cpu_lsu_inst_dbus_req_o_ben),
    .dbus_req_o_stb(neorv32_cpu_lsu_inst_dbus_req_o_stb),
    .dbus_req_o_rw(neorv32_cpu_lsu_inst_dbus_req_o_rw),
    .dbus_req_o_src(neorv32_cpu_lsu_inst_dbus_req_o_src),
    .dbus_req_o_priv(neorv32_cpu_lsu_inst_dbus_req_o_priv),
    .dbus_req_o_amo(neorv32_cpu_lsu_inst_dbus_req_o_amo),
    .dbus_req_o_amoop(neorv32_cpu_lsu_inst_dbus_req_o_amoop),
    .dbus_req_o_fence(neorv32_cpu_lsu_inst_dbus_req_o_fence),
    .dbus_req_o_sleep(neorv32_cpu_lsu_inst_dbus_req_o_sleep),
    .dbus_req_o_debug(neorv32_cpu_lsu_inst_dbus_req_o_debug));
  assign n924_o = ctrl[0];
  assign n925_o = ctrl[5:1];
  assign n926_o = ctrl[10:6];
  assign n927_o = ctrl[15:11];
  assign n928_o = ctrl[16];
  assign n929_o = ctrl[19:17];
  assign n930_o = ctrl[20];
  assign n931_o = ctrl[21];
  assign n932_o = ctrl[22];
  assign n933_o = ctrl[23];
  assign n934_o = ctrl[24];
  assign n935_o = ctrl[25];
  assign n936_o = ctrl[26];
  assign n937_o = ctrl[27];
  assign n938_o = ctrl[28];
  assign n939_o = ctrl[29];
  assign n940_o = ctrl[30];
  assign n941_o = ctrl[31];
  assign n942_o = ctrl[34:32];
  assign n943_o = ctrl[46:35];
  assign n944_o = ctrl[53:47];
  assign n945_o = ctrl[54];
  assign n946_o = ctrl[55];
  assign n947_o = ctrl[56];
  assign n948_o = ctrl[57];
  assign n953_o = {neorv32_cpu_lsu_inst_dbus_req_o_debug, neorv32_cpu_lsu_inst_dbus_req_o_sleep, neorv32_cpu_lsu_inst_dbus_req_o_fence, neorv32_cpu_lsu_inst_dbus_req_o_amoop, neorv32_cpu_lsu_inst_dbus_req_o_amo, neorv32_cpu_lsu_inst_dbus_req_o_priv, neorv32_cpu_lsu_inst_dbus_req_o_src, neorv32_cpu_lsu_inst_dbus_req_o_rw, neorv32_cpu_lsu_inst_dbus_req_o_stb, neorv32_cpu_lsu_inst_dbus_req_o_ben, neorv32_cpu_lsu_inst_dbus_req_o_data, neorv32_cpu_lsu_inst_dbus_req_o_addr};
  assign n955_o = n805_o[31:0];
  assign n956_o = n805_o[32];
  assign n957_o = n805_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:463:5  */
  neorv32_cpu_pmp_2_64_9159cb8bcee7fcb95582f140960cdae72788d326 pmp_inst_true_neorv32_cpu_pmp_inst (
    .clk_i(clk_gated),
    .rstn_i(rstn_i),
    .ctrl_i_rf_wb_en(n958_o),
    .ctrl_i_rf_rs1(n959_o),
    .ctrl_i_rf_rs2(n960_o),
    .ctrl_i_rf_rd(n961_o),
    .ctrl_i_rf_zero_we(n962_o),
    .ctrl_i_alu_op(n963_o),
    .ctrl_i_alu_sub(n964_o),
    .ctrl_i_alu_opa_mux(n965_o),
    .ctrl_i_alu_opb_mux(n966_o),
    .ctrl_i_alu_unsigned(n967_o),
    .ctrl_i_alu_cp_alu(n968_o),
    .ctrl_i_alu_cp_cfu(n969_o),
    .ctrl_i_alu_cp_fpu(n970_o),
    .ctrl_i_lsu_req(n971_o),
    .ctrl_i_lsu_rw(n972_o),
    .ctrl_i_lsu_mo_we(n973_o),
    .ctrl_i_lsu_fence(n974_o),
    .ctrl_i_lsu_priv(n975_o),
    .ctrl_i_ir_funct3(n976_o),
    .ctrl_i_ir_funct12(n977_o),
    .ctrl_i_ir_opcode(n978_o),
    .ctrl_i_cpu_priv(n979_o),
    .ctrl_i_cpu_sleep(n980_o),
    .ctrl_i_cpu_trap(n981_o),
    .ctrl_i_cpu_debug(n982_o),
    .csr_we_i(xcsr_we),
    .csr_addr_i(xcsr_addr),
    .csr_wdata_i(xcsr_wdata),
    .addr_if_i(pc_next),
    .addr_ls_i(alu_add),
    .csr_rdata_o(pmp_inst_true_neorv32_cpu_pmp_inst_csr_rdata_o),
    .fault_o(pmp_inst_true_neorv32_cpu_pmp_inst_fault_o));
  assign n958_o = ctrl[0];
  assign n959_o = ctrl[5:1];
  assign n960_o = ctrl[10:6];
  assign n961_o = ctrl[15:11];
  assign n962_o = ctrl[16];
  assign n963_o = ctrl[19:17];
  assign n964_o = ctrl[20];
  assign n965_o = ctrl[21];
  assign n966_o = ctrl[22];
  assign n967_o = ctrl[23];
  assign n968_o = ctrl[24];
  assign n969_o = ctrl[25];
  assign n970_o = ctrl[26];
  assign n971_o = ctrl[27];
  assign n972_o = ctrl[28];
  assign n973_o = ctrl[29];
  assign n974_o = ctrl[30];
  assign n975_o = ctrl[31];
  assign n976_o = ctrl[34:32];
  assign n977_o = ctrl[46:35];
  assign n978_o = ctrl[53:47];
  assign n979_o = ctrl[54];
  assign n980_o = ctrl[55];
  assign n981_o = ctrl[56];
  assign n982_o = ctrl[57];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:499:40  */
  assign n986_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:500:45  */
  assign n987_o = fpmi_signals[105:102];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:501:38  */
  assign n988_o = fpmi_signals[33:32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:505:20  */
  assign n989_o = n791_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:505:38  */
  assign n990_o = n791_o[33];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:505:24  */
  assign n991_o = n989_o | n990_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:506:44  */
  assign n993_o = fpmi_signals[33:32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:506:55  */
  assign n995_o = n993_o == 2'b10;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:506:25  */
  assign n996_o = n995_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:505:5  */
  assign n999_o = n991_o ? n996_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:510:43  */
  assign n1000_o = n791_o[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:511:34  */
  assign n1001_o = n847_o[31:0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:513:36  */
  assign n1002_o = fpmi_signals[106];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:514:42  */
  assign n1003_o = fpmi_signals[113:107];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:515:32  */
  assign n1004_o = fpmi_signals[145:114];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:22  */
  assign n1005_o = fpmi_signals[105:102];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:40  */
  assign n1007_o = n1005_o == 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:66  */
  assign n1008_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:79  */
  assign n1010_o = n1008_o != 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:49  */
  assign n1011_o = n1010_o & n1007_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:106  */
  assign n1012_o = fpmi_signals[97:66];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:122  */
  assign n1013_o = n1012_o != pc_next;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:89  */
  assign n1014_o = n1013_o & n1011_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:519:24  */
  assign n1015_o = fpmi_signals[106];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:519:7  */
  assign n1018_o = n1015_o ? 1'b0 : 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:519:7  */
  assign n1021_o = n1015_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:5  */
  assign n1023_o = n1014_o ? n1018_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:517:5  */
  assign n1025_o = n1014_o ? n1021_o : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:22  */
  assign n1026_o = fpmi_signals[105:102];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:40  */
  assign n1028_o = n1026_o == 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:66  */
  assign n1029_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:79  */
  assign n1031_o = n1029_o != 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:49  */
  assign n1032_o = n1031_o & n1028_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:113  */
  assign n1034_o = fpmi_execute_result != 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:89  */
  assign n1035_o = n1034_o & n1032_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:142  */
  assign n1037_o = fpmi_trap_result != 1'b1;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:120  */
  assign n1038_o = n1037_o & n1035_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:531:5  */
  assign n1041_o = n1038_o ? 1'b1 : 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:543:44  */
  assign n1044_o = firstnop & fpmi_nop_result;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:544:50  */
  assign n1045_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:549:46  */
  assign n1051_o = fpmi_signals[65:34];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:550:37  */
  assign n1052_o = fpmi_signals[97:66];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:552:23  */
  assign n1053_o = ctrl[55];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:556:36  */
  assign n1055_o = ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:558:31  */
  assign n1056_o = ctrl[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:562:5  */
  assign n1061_o = fpmi_rdwrite_delayed ? fpmi_rs1_data_delayed : rs1;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:568:22  */
  assign n1062_o = ctrl[5:1];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:569:22  */
  assign n1063_o = ctrl[10:6];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:572:14  */
  assign n1064_o = ctrl[0];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:573:23  */
  assign n1065_o = ctrl[15:11];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:576:7  */
  assign n1067_o = fpmi_rdwrite_delayed ? fpmi_rd_delayed : 5'b00000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:576:7  */
  assign n1069_o = fpmi_rdwrite_delayed ? fpmi_rd_data_delayed : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:572:5  */
  assign n1070_o = n1064_o ? n1065_o : n1067_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:572:5  */
  assign n1071_o = n1064_o ? rf_wdata : n1069_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:646:22  */
  assign n1073_o = n805_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:648:24  */
  assign n1075_o = n953_o[69];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:649:48  */
  assign n1076_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:650:48  */
  assign n1077_o = n953_o[63:32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:657:48  */
  assign n1078_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:648:9  */
  assign n1080_o = n1075_o ? 4'b0000 : n1078_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:648:9  */
  assign n1082_o = n1075_o ? n1076_o : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:648:9  */
  assign n1084_o = n1075_o ? n1077_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:646:7  */
  assign n1086_o = n1073_o ? lsu_mar : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:646:7  */
  assign n1088_o = n1073_o ? n1080_o : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:646:7  */
  assign n1090_o = n1073_o ? n1082_o : 4'b0000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:646:7  */
  assign n1092_o = n1073_o ? n1084_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:669:22  */
  assign n1098_o = n805_o[32];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:670:24  */
  assign n1099_o = n953_o[69];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:675:26  */
  assign n1100_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:675:30  */
  assign n1102_o = n1100_o == 4'b0010;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:678:29  */
  assign n1105_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:678:33  */
  assign n1107_o = n1105_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:680:56  */
  assign n1109_o = lsu_rdata >> 31'b0000000000000000000000000010000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:681:29  */
  assign n1110_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:681:33  */
  assign n1112_o = n1110_o == 4'b1000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:683:56  */
  assign n1114_o = lsu_rdata >> 31'b0000000000000000000000000011000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:684:29  */
  assign n1115_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:684:33  */
  assign n1117_o = n1115_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:686:56  */
  assign n1119_o = lsu_rdata >> 31'b0000000000000000000000000001000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:687:29  */
  assign n1120_o = n953_o[67:64];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:687:33  */
  assign n1122_o = n1120_o == 4'b1100;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:689:56  */
  assign n1124_o = lsu_rdata >> 31'b0000000000000000000000000010000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:687:11  */
  assign n1125_o = n1122_o ? n1124_o : lsu_rdata;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:684:11  */
  assign n1126_o = n1117_o ? n1119_o : n1125_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:681:11  */
  assign n1127_o = n1112_o ? n1114_o : n1126_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:678:11  */
  assign n1128_o = n1107_o ? n1109_o : n1127_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:675:11  */
  assign n1130_o = n1102_o ? fpmi_mem_rdata_delayed : n1128_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:670:9  */
  assign n1133_o = n1099_o ? 32'b00000000000000000000000000000000 : n1130_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:669:7  */
  assign n1136_o = n1098_o ? n1133_o : 32'b00000000000000000000000000000000;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:22  */
  assign n1139_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:35  */
  assign n1141_o = n1139_o == 4'b0001;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:60  */
  assign n1142_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:73  */
  assign n1144_o = n1142_o == 4'b0010;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:44  */
  assign n1145_o = n1141_o | n1144_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:98  */
  assign n1146_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:111  */
  assign n1148_o = n1146_o == 4'b0011;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:82  */
  assign n1149_o = n1145_o | n1148_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:136  */
  assign n1150_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:149  */
  assign n1152_o = n1150_o == 4'b0100;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:120  */
  assign n1153_o = n1149_o | n1152_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:174  */
  assign n1154_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:187  */
  assign n1156_o = n1154_o == 4'b1001;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:158  */
  assign n1157_o = n1153_o | n1156_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:227  */
  assign n1159_o = fpmi_execute_state_delayed == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:253  */
  assign n1160_o = fpmi_signals[101:98];
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:266  */
  assign n1162_o = n1160_o == 4'b0110;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:236  */
  assign n1163_o = n1162_o & n1159_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:196  */
  assign n1164_o = n1157_o | n1163_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:708:5  */
  assign n1166_o = n1164_o ? 1'b1 : fpmi_nop_result_delayed;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  always @(posedge clk_i)
    n1169_q <= fpmi_execute_result;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  always @(posedge clk_i)
    n1170_q <= fpmi_trap_result;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  assign n1171_o = fpmi_nop_result ? fpmi_nop_result : firstnop;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  always @(posedge clk_i)
    n1172_q <= n1171_o;
  initial
    n1172_q = 1'b0;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  always @(posedge clk_i)
    n1173_q <= n1044_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:555:5  */
  always @(posedge clk_i)
    n1174_q <= n1055_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:555:5  */
  always @(posedge clk_i)
    n1175_q <= rs1;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:555:5  */
  always @(posedge clk_i)
    n1176_q <= n1056_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:555:5  */
  always @(posedge clk_i)
    n1177_q <= rf_wdata;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:537:5  */
  always @(posedge clk_i)
    n1178_q <= n1045_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:644:5  */
  always @(posedge clk_i)
    n1181_q <= n1086_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:644:5  */
  always @(posedge clk_i)
    n1182_q <= n1088_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:644:5  */
  always @(posedge clk_i)
    n1183_q <= n1090_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:668:5  */
  always @(posedge clk_i)
    n1184_q <= n1136_o;
  /* ../neorv32/rtl/core/neorv32_cpu.vhd:644:5  */
  always @(posedge clk_i)
    n1185_q <= n1092_o;
endmodule

module neorv32_sys_clock_12
  (input  clk_i,
   input  rstn_i,
   input  [11:0] enable_i,
   output [7:0] clk_en_o);
  wire en;
  wire [11:0] cnt;
  wire [11:0] cnt2;
  wire n665_o;
  wire n673_o;
  wire n675_o;
  wire n677_o;
  wire n678_o;
  wire n679_o;
  wire n680_o;
  wire n681_o;
  wire n682_o;
  wire n683_o;
  wire n684_o;
  wire n685_o;
  wire n686_o;
  wire n687_o;
  wire n688_o;
  wire n689_o;
  wire n690_o;
  wire n691_o;
  wire n692_o;
  wire n693_o;
  wire n694_o;
  wire n695_o;
  wire n696_o;
  wire n697_o;
  wire n698_o;
  wire [11:0] n700_o;
  wire [11:0] n702_o;
  wire n713_o;
  wire n714_o;
  wire n715_o;
  wire n716_o;
  wire n717_o;
  wire n718_o;
  wire n719_o;
  wire n720_o;
  wire n721_o;
  wire n722_o;
  wire n723_o;
  wire n724_o;
  wire n725_o;
  wire n726_o;
  wire n727_o;
  wire n728_o;
  wire n729_o;
  wire n730_o;
  wire n731_o;
  wire n732_o;
  wire n733_o;
  wire n734_o;
  wire n735_o;
  wire n736_o;
  wire n737_o;
  wire n738_o;
  wire n739_o;
  wire n740_o;
  wire n741_o;
  wire n742_o;
  wire n743_o;
  wire n744_o;
  reg n745_q;
  reg [11:0] n746_q;
  reg [11:0] n747_q;
  wire [7:0] n748_o;
  assign clk_en_o = n748_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:98:10  */
  assign en = n745_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sys.vhd:99:10  */
  assign cnt = n746_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sys.vhd:99:15  */
  assign cnt2 = n747_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sys.vhd:107:16  */
  assign n665_o = ~rstn_i;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n673_o = enable_i[11];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n675_o = 1'b0 | n673_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n677_o = enable_i[10];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n678_o = n675_o | n677_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n679_o = enable_i[9];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n680_o = n678_o | n679_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n681_o = enable_i[8];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n682_o = n680_o | n681_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n683_o = enable_i[7];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n684_o = n682_o | n683_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n685_o = enable_i[6];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n686_o = n684_o | n685_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n687_o = enable_i[5];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n688_o = n686_o | n687_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n689_o = enable_i[4];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n690_o = n688_o | n689_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n691_o = enable_i[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n692_o = n690_o | n691_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n693_o = enable_i[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n694_o = n692_o | n693_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n695_o = enable_i[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n696_o = n694_o | n695_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:30  */
  assign n697_o = enable_i[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1059:22  */
  assign n698_o = n696_o | n697_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:114:48  */
  assign n700_o = cnt + 12'b000000000001;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:113:7  */
  assign n702_o = en ? n700_o : 12'b000000000000;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:123:33  */
  assign n713_o = cnt[0];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:123:51  */
  assign n714_o = cnt2[0];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:123:43  */
  assign n715_o = ~n714_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:123:38  */
  assign n716_o = n713_o & n715_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:124:33  */
  assign n717_o = cnt[1];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:124:51  */
  assign n718_o = cnt2[1];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:124:43  */
  assign n719_o = ~n718_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:124:38  */
  assign n720_o = n717_o & n719_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:125:33  */
  assign n721_o = cnt[2];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:125:51  */
  assign n722_o = cnt2[2];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:125:43  */
  assign n723_o = ~n722_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:125:38  */
  assign n724_o = n721_o & n723_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:126:33  */
  assign n725_o = cnt[5];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:126:51  */
  assign n726_o = cnt2[5];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:126:43  */
  assign n727_o = ~n726_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:126:38  */
  assign n728_o = n725_o & n727_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:127:33  */
  assign n729_o = cnt[6];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:127:51  */
  assign n730_o = cnt2[6];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:127:43  */
  assign n731_o = ~n730_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:127:38  */
  assign n732_o = n729_o & n731_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:128:33  */
  assign n733_o = cnt[9];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:128:51  */
  assign n734_o = cnt2[9];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:128:43  */
  assign n735_o = ~n734_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:128:38  */
  assign n736_o = n733_o & n735_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:129:33  */
  assign n737_o = cnt[10];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:129:51  */
  assign n738_o = cnt2[10];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:129:43  */
  assign n739_o = ~n738_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:129:38  */
  assign n740_o = n737_o & n739_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:130:33  */
  assign n741_o = cnt[11];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:130:51  */
  assign n742_o = cnt2[11];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:130:43  */
  assign n743_o = ~n742_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:130:38  */
  assign n744_o = n741_o & n743_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:111:5  */
  always @(posedge clk_i or posedge n665_o)
    if (n665_o)
      n745_q <= 1'b0;
    else
      n745_q <= n698_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:111:5  */
  always @(posedge clk_i or posedge n665_o)
    if (n665_o)
      n746_q <= 12'b000000000000;
    else
      n746_q <= n702_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:111:5  */
  always @(posedge clk_i or posedge n665_o)
    if (n665_o)
      n747_q <= 12'b000000000000;
    else
      n747_q <= cnt;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:107:5  */
  assign n748_o = {n744_o, n740_o, n736_o, n732_o, n728_o, n724_o, n720_o, n716_o};
endmodule

module neorv32_sys_reset
  (input  clk_i,
   input  rstn_ext_i,
   input  rstn_wdt_i,
   input  rstn_dbg_i,
   output rstn_ext_o,
   output rstn_sys_o);
  wire [3:0] sreg_sys;
  wire [3:0] sreg_ext;
  wire n601_o;
  wire [2:0] n603_o;
  wire [3:0] n605_o;
  wire n612_o;
  wire n614_o;
  wire n616_o;
  wire n617_o;
  wire n618_o;
  wire n619_o;
  wire n620_o;
  wire n621_o;
  wire n622_o;
  wire n623_o;
  wire n624_o;
  wire [2:0] n625_o;
  wire [3:0] n627_o;
  wire [3:0] n629_o;
  wire n636_o;
  wire n638_o;
  wire n640_o;
  wire n641_o;
  wire n642_o;
  wire n643_o;
  wire n644_o;
  wire n645_o;
  reg [3:0] n659_q;
  reg [3:0] n660_q;
  reg n661_q;
  reg n662_q;
  assign rstn_ext_o = n661_q;
  assign rstn_sys_o = n662_q;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:33:10  */
  assign sreg_sys = n659_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sys.vhd:33:20  */
  assign sreg_ext = n660_q; // (signal)
  /* ../neorv32/rtl/core/neorv32_sys.vhd:41:20  */
  assign n601_o = ~rstn_ext_i;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:48:29  */
  assign n603_o = sreg_ext[2:0];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:48:56  */
  assign n605_o = {n603_o, 1'b1};
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n612_o = sreg_ext[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n614_o = 1'b1 & n612_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n616_o = sreg_ext[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n617_o = n614_o & n616_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n618_o = sreg_ext[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n619_o = n617_o & n618_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n620_o = sreg_ext[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n621_o = n619_o & n620_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:51:22  */
  assign n622_o = ~rstn_wdt_i;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:51:44  */
  assign n623_o = ~rstn_dbg_i;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:51:29  */
  assign n624_o = n622_o | n623_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:54:29  */
  assign n625_o = sreg_sys[2:0];
  /* ../neorv32/rtl/core/neorv32_sys.vhd:54:56  */
  assign n627_o = {n625_o, 1'b1};
  /* ../neorv32/rtl/core/neorv32_sys.vhd:51:7  */
  assign n629_o = n624_o ? 4'b0000 : n627_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n636_o = sreg_sys[3];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n638_o = 1'b1 & n636_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n640_o = sreg_sys[2];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n641_o = n638_o & n640_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n642_o = sreg_sys[1];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n643_o = n641_o & n642_o;
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:31  */
  assign n644_o = sreg_sys[0];
  /* ../neorv32/rtl/core/neorv32_package.vhd:1071:22  */
  assign n645_o = n643_o & n644_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:46:5  */
  always @(posedge clk_i or posedge n601_o)
    if (n601_o)
      n659_q <= 4'b0000;
    else
      n659_q <= n629_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:46:5  */
  always @(posedge clk_i or posedge n601_o)
    if (n601_o)
      n660_q <= 4'b0000;
    else
      n660_q <= n605_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:46:5  */
  always @(posedge clk_i or posedge n601_o)
    if (n601_o)
      n661_q <= 1'b0;
    else
      n661_q <= n621_o;
  /* ../neorv32/rtl/core/neorv32_sys.vhd:46:5  */
  always @(posedge clk_i or posedge n601_o)
    if (n601_o)
      n662_q <= 1'b0;
    else
      n662_q <= n645_o;
endmodule

module neorv32_top_100000000_0_2_64_6_40_524288_262144_4_64_4_64_255_64_32_8_256_0_0_64_64_1_1_1_1_1_1_0_1_32_32_1_1_1_1_5a9154c6b8ada6c7bb429ffe61a1b46a3129f063
  (input  clk_i,
   input  rstn_i,
   input  jtag_tck_i,
   input  jtag_tdi_i,
   input  jtag_tms_i,
   input  [31:0] xbus_dat_i,
   input  xbus_ack_i,
   input  xbus_err_i,
   input  [31:0] slink_rx_dat_i,
   input  [3:0] slink_rx_src_i,
   input  slink_rx_val_i,
   input  slink_rx_lst_i,
   input  slink_tx_rdy_i,
   input  xip_dat_i,
   input  [63:0] gpio_i,
   input  uart0_rxd_i,
   input  uart0_cts_i,
   input  uart1_rxd_i,
   input  uart1_cts_i,
   input  spi_dat_i,
   input  sdi_clk_i,
   input  sdi_dat_i,
   input  sdi_csn_i,
   input  twi_sda_i,
   input  twi_scl_i,
   input  twd_sda_i,
   input  twd_scl_i,
   input  onewire_i,
   input  [31:0] cfs_in_i,
   input  [31:0] xirq_i,
   input  mtime_irq_i,
   input  msw_irq_i,
   input  mext_irq_i,
   output jtag_tdo_o,
   output [31:0] xbus_adr_o,
   output [31:0] xbus_dat_o,
   output [2:0] xbus_tag_o,
   output xbus_we_o,
   output [3:0] xbus_sel_o,
   output xbus_stb_o,
   output xbus_cyc_o,
   output slink_rx_rdy_o,
   output [31:0] slink_tx_dat_o,
   output [3:0] slink_tx_dst_o,
   output slink_tx_val_o,
   output slink_tx_lst_o,
   output xip_csn_o,
   output xip_clk_o,
   output xip_dat_o,
   output [63:0] gpio_o,
   output uart0_txd_o,
   output uart0_rts_o,
   output uart1_txd_o,
   output uart1_rts_o,
   output spi_clk_o,
   output spi_dat_o,
   output [7:0] spi_csn_o,
   output sdi_dat_o,
   output twi_sda_o,
   output twi_scl_o,
   output twd_sda_o,
   output twd_scl_o,
   output onewire_o,
   output [15:0] pwm_o,
   output [31:0] cfs_out_o,
   output neoled_o,
   output [63:0] mtime_time_o);
  wire rstn_wdt;
  wire rstn_sys;
  wire [11:0] clk_gen_en;
  wire [11:0] clk_gen_en2;
  wire dci_ndmrstn;
  wire dci_haltreq;
  wire [79:0] cpu_i_req;
  wire [79:0] cpu_d_req;
  wire [79:0] icache_req;
  wire [79:0] dcache_req;
  wire [79:0] core_req;
  wire [33:0] cpu_i_rsp;
  wire [33:0] cpu_d_rsp;
  wire [33:0] icache_rsp;
  wire [33:0] dcache_rsp;
  wire [33:0] core_rsp;
  wire [79:0] complex_req;
  wire [79:0] main_req;
  wire [79:0] main2_req;
  wire [33:0] complex_rsp;
  wire [33:0] main_rsp;
  wire [33:0] main2_rsp;
  wire [79:0] io_req;
  wire [33:0] imem_rsp;
  wire [33:0] dmem_rsp;
  wire [33:0] xip_rsp;
  wire [33:0] io_rsp;
  wire [33:0] xbus_rsp;
  wire [1839:0] iodev_req;
  wire [781:0] iodev_rsp;
  wire [15:0] firq;
  wire [15:0] cpu_firq;
  wire mtime_irq;
  wire msw_irq;
  wire generators_neorv32_sys_reset_inst_rstn_ext_o;
  wire generators_neorv32_sys_reset_inst_rstn_sys_o;
  wire [7:0] generators_neorv32_sys_clock_inst_clk_en_o;
  wire n176_o;
  wire n177_o;
  wire [1:0] n178_o;
  wire n179_o;
  wire [2:0] n180_o;
  wire n181_o;
  wire [3:0] n182_o;
  wire n183_o;
  wire [4:0] n184_o;
  wire n185_o;
  wire [5:0] n186_o;
  wire n187_o;
  wire [6:0] n188_o;
  wire n189_o;
  wire [7:0] n190_o;
  wire n191_o;
  wire [8:0] n192_o;
  wire n193_o;
  wire [9:0] n194_o;
  wire n195_o;
  wire [10:0] n196_o;
  wire n197_o;
  wire [11:0] n198_o;
  wire n199_o;
  wire n200_o;
  wire n201_o;
  wire n202_o;
  wire n203_o;
  wire n204_o;
  wire n205_o;
  wire n206_o;
  wire n207_o;
  wire n208_o;
  wire n209_o;
  wire n210_o;
  wire n211_o;
  wire n212_o;
  wire n213_o;
  wire n214_o;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_fetch;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_fetchedinstruction;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_fetchedpc;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_execute;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_executedinstruction;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_executedpc;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_nop;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_trap;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_halt;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_intr;
  wire [4:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rs1;
  wire [4:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rs2;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rs1_data;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rs2_data;
  wire [4:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rd;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_rd_data;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_pc_next;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mem_addr;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mem_rsize;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mem_wsize;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mem_rdata;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mem_wdata;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_execute_state;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_execute_state_next;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_execute_state_last;
  wire [1:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_fetch_state;
  wire core_complex_gen_n1_neorv32_cpu_inst_fpmi_exception;
  wire [6:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_exception_cause;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_fpmi_mtvec;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_addr;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_data;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_ben;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_stb;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_rw;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_src;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_priv;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amo;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amoop;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_fence;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_sleep;
  wire core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_debug;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_addr;
  wire [31:0] core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_data;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_ben;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_stb;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_rw;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_src;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_priv;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amo;
  wire [3:0] core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amoop;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_fence;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_sleep;
  wire core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_debug;
  wire [79:0] n215_o;
  wire [31:0] n217_o;
  wire n218_o;
  wire n219_o;
  wire [79:0] n220_o;
  wire [31:0] n222_o;
  wire n223_o;
  wire n224_o;
  wire [31:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_data;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_ack;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_err;
  wire [31:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_data;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_ack;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_err;
  wire [31:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_addr;
  wire [31:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_data;
  wire [3:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_ben;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_stb;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_rw;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_src;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_priv;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amo;
  wire [3:0] core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amoop;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_fence;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_sleep;
  wire core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_debug;
  localparam n225_o = 1'b0;
  wire [31:0] n226_o;
  wire [31:0] n227_o;
  wire [3:0] n228_o;
  wire n229_o;
  wire n230_o;
  wire n231_o;
  wire n232_o;
  wire n233_o;
  wire [3:0] n234_o;
  wire n235_o;
  wire n236_o;
  wire n237_o;
  wire [33:0] n238_o;
  wire [31:0] n240_o;
  wire [31:0] n241_o;
  wire [3:0] n242_o;
  wire n243_o;
  wire n244_o;
  wire n245_o;
  wire n246_o;
  wire n247_o;
  wire [3:0] n248_o;
  wire n249_o;
  wire n250_o;
  wire n251_o;
  wire [33:0] n252_o;
  wire [79:0] n254_o;
  wire [31:0] n256_o;
  wire n257_o;
  wire n258_o;
  localparam [33:0] n259_o = 34'b0000000000000000000000000000000000;
  wire [31:0] neorv32_bus_gateway_inst_rsp_o_data;
  wire neorv32_bus_gateway_inst_rsp_o_ack;
  wire neorv32_bus_gateway_inst_rsp_o_err;
  wire [31:0] neorv32_bus_gateway_inst_a_req_o_addr;
  wire [31:0] neorv32_bus_gateway_inst_a_req_o_data;
  wire [3:0] neorv32_bus_gateway_inst_a_req_o_ben;
  wire neorv32_bus_gateway_inst_a_req_o_stb;
  wire neorv32_bus_gateway_inst_a_req_o_rw;
  wire neorv32_bus_gateway_inst_a_req_o_src;
  wire neorv32_bus_gateway_inst_a_req_o_priv;
  wire neorv32_bus_gateway_inst_a_req_o_amo;
  wire [3:0] neorv32_bus_gateway_inst_a_req_o_amoop;
  wire neorv32_bus_gateway_inst_a_req_o_fence;
  wire neorv32_bus_gateway_inst_a_req_o_sleep;
  wire neorv32_bus_gateway_inst_a_req_o_debug;
  wire [31:0] neorv32_bus_gateway_inst_b_req_o_addr;
  wire [31:0] neorv32_bus_gateway_inst_b_req_o_data;
  wire [3:0] neorv32_bus_gateway_inst_b_req_o_ben;
  wire neorv32_bus_gateway_inst_b_req_o_stb;
  wire neorv32_bus_gateway_inst_b_req_o_rw;
  wire neorv32_bus_gateway_inst_b_req_o_src;
  wire neorv32_bus_gateway_inst_b_req_o_priv;
  wire neorv32_bus_gateway_inst_b_req_o_amo;
  wire [3:0] neorv32_bus_gateway_inst_b_req_o_amoop;
  wire neorv32_bus_gateway_inst_b_req_o_fence;
  wire neorv32_bus_gateway_inst_b_req_o_sleep;
  wire neorv32_bus_gateway_inst_b_req_o_debug;
  wire [31:0] neorv32_bus_gateway_inst_c_req_o_addr;
  wire [31:0] neorv32_bus_gateway_inst_c_req_o_data;
  wire [3:0] neorv32_bus_gateway_inst_c_req_o_ben;
  wire neorv32_bus_gateway_inst_c_req_o_stb;
  wire neorv32_bus_gateway_inst_c_req_o_rw;
  wire neorv32_bus_gateway_inst_c_req_o_src;
  wire neorv32_bus_gateway_inst_c_req_o_priv;
  wire neorv32_bus_gateway_inst_c_req_o_amo;
  wire [3:0] neorv32_bus_gateway_inst_c_req_o_amoop;
  wire neorv32_bus_gateway_inst_c_req_o_fence;
  wire neorv32_bus_gateway_inst_c_req_o_sleep;
  wire neorv32_bus_gateway_inst_c_req_o_debug;
  wire [31:0] neorv32_bus_gateway_inst_d_req_o_addr;
  wire [31:0] neorv32_bus_gateway_inst_d_req_o_data;
  wire [3:0] neorv32_bus_gateway_inst_d_req_o_ben;
  wire neorv32_bus_gateway_inst_d_req_o_stb;
  wire neorv32_bus_gateway_inst_d_req_o_rw;
  wire neorv32_bus_gateway_inst_d_req_o_src;
  wire neorv32_bus_gateway_inst_d_req_o_priv;
  wire neorv32_bus_gateway_inst_d_req_o_amo;
  wire [3:0] neorv32_bus_gateway_inst_d_req_o_amoop;
  wire neorv32_bus_gateway_inst_d_req_o_fence;
  wire neorv32_bus_gateway_inst_d_req_o_sleep;
  wire neorv32_bus_gateway_inst_d_req_o_debug;
  wire [31:0] neorv32_bus_gateway_inst_x_req_o_addr;
  wire [31:0] neorv32_bus_gateway_inst_x_req_o_data;
  wire [3:0] neorv32_bus_gateway_inst_x_req_o_ben;
  wire neorv32_bus_gateway_inst_x_req_o_stb;
  wire neorv32_bus_gateway_inst_x_req_o_rw;
  wire neorv32_bus_gateway_inst_x_req_o_src;
  wire neorv32_bus_gateway_inst_x_req_o_priv;
  wire neorv32_bus_gateway_inst_x_req_o_amo;
  wire [3:0] neorv32_bus_gateway_inst_x_req_o_amoop;
  wire neorv32_bus_gateway_inst_x_req_o_fence;
  wire neorv32_bus_gateway_inst_x_req_o_sleep;
  wire neorv32_bus_gateway_inst_x_req_o_debug;
  wire [31:0] n261_o;
  wire [31:0] n262_o;
  wire [3:0] n263_o;
  wire n264_o;
  wire n265_o;
  wire n266_o;
  wire n267_o;
  wire n268_o;
  wire [3:0] n269_o;
  wire n270_o;
  wire n271_o;
  wire n272_o;
  wire [33:0] n273_o;
  wire [31:0] n277_o;
  wire n278_o;
  wire n279_o;
  wire [31:0] n282_o;
  wire n283_o;
  wire n284_o;
  wire [31:0] n287_o;
  wire n288_o;
  wire n289_o;
  wire [79:0] n290_o;
  wire [31:0] n292_o;
  wire n293_o;
  wire n294_o;
  wire [31:0] n297_o;
  wire n298_o;
  wire n299_o;
  localparam n304_o = 1'b1;
  localparam n305_o = 1'b0;
  localparam n306_o = 1'b0;
  localparam [31:0] n308_o = 32'b00000000000000000000000000000000;
  localparam [31:0] n309_o = 32'b00000000000000000000000000000000;
  localparam [2:0] n310_o = 3'b000;
  localparam n311_o = 1'b0;
  localparam [3:0] n312_o = 4'b0000;
  localparam n313_o = 1'b0;
  localparam n314_o = 1'b0;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_main_rsp_o_data;
  wire io_system_neorv32_bus_io_switch_inst_main_rsp_o_ack;
  wire io_system_neorv32_bus_io_switch_inst_main_rsp_o_err;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_00_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_00_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_00_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_00_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_01_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_01_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_01_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_01_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_01_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_02_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_02_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_02_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_02_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_02_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_03_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_03_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_03_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_03_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_03_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_04_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_04_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_04_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_04_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_04_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_05_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_05_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_05_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_05_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_05_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_06_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_06_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_06_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_06_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_06_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_07_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_07_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_07_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_07_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_07_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_08_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_08_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_08_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_08_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_08_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_09_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_09_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_09_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_09_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_09_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_10_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_10_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_10_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_10_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_11_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_11_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_11_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_11_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_12_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_12_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_12_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_12_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_13_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_13_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_13_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_13_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_14_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_14_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_14_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_14_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_15_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_15_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_15_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_15_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_16_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_16_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_16_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_16_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_17_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_17_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_17_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_17_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_18_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_18_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_18_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_18_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_19_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_19_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_19_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_19_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_20_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_20_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_20_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_20_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_21_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_21_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_21_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_21_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_22_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_22_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_22_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_22_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_23_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_23_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_23_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_23_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_24_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_24_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_24_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_24_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_25_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_25_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_25_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_25_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_26_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_26_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_26_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_26_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_27_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_27_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_27_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_27_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_28_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_28_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_28_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_28_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_29_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_29_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_29_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_29_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_30_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_30_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_30_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_30_req_o_debug;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_31_req_o_addr;
  wire [31:0] io_system_neorv32_bus_io_switch_inst_dev_31_req_o_data;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_31_req_o_ben;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_stb;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_rw;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_src;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_priv;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amo;
  wire [3:0] io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amoop;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_fence;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_sleep;
  wire io_system_neorv32_bus_io_switch_inst_dev_31_req_o_debug;
  wire [31:0] n315_o;
  wire [31:0] n316_o;
  wire [3:0] n317_o;
  wire n318_o;
  wire n319_o;
  wire n320_o;
  wire n321_o;
  wire n322_o;
  wire [3:0] n323_o;
  wire n324_o;
  wire n325_o;
  wire n326_o;
  wire [33:0] n327_o;
  wire [79:0] n329_o;
  wire [33:0] n331_o;
  wire [31:0] n332_o;
  wire n333_o;
  wire n334_o;
  wire [31:0] n336_o;
  wire n337_o;
  wire n338_o;
  wire [31:0] n340_o;
  wire n341_o;
  wire n342_o;
  wire [31:0] n344_o;
  wire n345_o;
  wire n346_o;
  wire [31:0] n348_o;
  wire n349_o;
  wire n350_o;
  wire [31:0] n352_o;
  wire n353_o;
  wire n354_o;
  wire [31:0] n356_o;
  wire n357_o;
  wire n358_o;
  wire [31:0] n360_o;
  wire n361_o;
  wire n362_o;
  wire [31:0] n364_o;
  wire n365_o;
  wire n366_o;
  wire [31:0] n368_o;
  wire n369_o;
  wire n370_o;
  wire [79:0] n371_o;
  wire [33:0] n373_o;
  wire [31:0] n374_o;
  wire n375_o;
  wire n376_o;
  wire [79:0] n377_o;
  wire [33:0] n379_o;
  wire [31:0] n380_o;
  wire n381_o;
  wire n382_o;
  wire [79:0] n383_o;
  wire [33:0] n385_o;
  wire [31:0] n386_o;
  wire n387_o;
  wire n388_o;
  wire [79:0] n389_o;
  wire [33:0] n391_o;
  wire [31:0] n392_o;
  wire n393_o;
  wire n394_o;
  wire [79:0] n395_o;
  wire [33:0] n397_o;
  wire [31:0] n398_o;
  wire n399_o;
  wire n400_o;
  wire [79:0] n401_o;
  wire [33:0] n403_o;
  wire [31:0] n404_o;
  wire n405_o;
  wire n406_o;
  wire [79:0] n407_o;
  wire [33:0] n409_o;
  wire [31:0] n410_o;
  wire n411_o;
  wire n412_o;
  wire [79:0] n413_o;
  wire [33:0] n415_o;
  wire [31:0] n416_o;
  wire n417_o;
  wire n418_o;
  wire [79:0] n419_o;
  wire [33:0] n421_o;
  wire [31:0] n422_o;
  wire n423_o;
  wire n424_o;
  wire [79:0] n425_o;
  wire [33:0] n427_o;
  wire [31:0] n428_o;
  wire n429_o;
  wire n430_o;
  wire [79:0] n431_o;
  wire [33:0] n433_o;
  wire [31:0] n434_o;
  wire n435_o;
  wire n436_o;
  wire [79:0] n437_o;
  wire [33:0] n439_o;
  wire [31:0] n440_o;
  wire n441_o;
  wire n442_o;
  wire [79:0] n443_o;
  wire [33:0] n445_o;
  wire [31:0] n446_o;
  wire n447_o;
  wire n448_o;
  wire [79:0] n449_o;
  wire [33:0] n451_o;
  wire [31:0] n452_o;
  wire n453_o;
  wire n454_o;
  wire [79:0] n455_o;
  wire [33:0] n457_o;
  wire [31:0] n458_o;
  wire n459_o;
  wire n460_o;
  wire [79:0] n461_o;
  wire [33:0] n463_o;
  wire [31:0] n464_o;
  wire n465_o;
  wire n466_o;
  wire [79:0] n467_o;
  wire [33:0] n469_o;
  wire [31:0] n470_o;
  wire n471_o;
  wire n472_o;
  wire [79:0] n473_o;
  wire [33:0] n475_o;
  wire [31:0] n476_o;
  wire n477_o;
  wire n478_o;
  wire [79:0] n479_o;
  wire [33:0] n481_o;
  wire [31:0] n482_o;
  wire n483_o;
  wire n484_o;
  wire [79:0] n485_o;
  wire [33:0] n487_o;
  wire [31:0] n488_o;
  wire n489_o;
  wire n490_o;
  wire [79:0] n491_o;
  wire [33:0] n493_o;
  wire [31:0] n494_o;
  wire n495_o;
  wire n496_o;
  wire [79:0] n497_o;
  wire [33:0] n499_o;
  wire [31:0] n500_o;
  wire n501_o;
  wire n502_o;
  wire [31:0] io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_data;
  wire io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_ack;
  wire io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_err;
  wire [79:0] n503_o;
  wire [31:0] n504_o;
  wire [31:0] n505_o;
  wire [3:0] n506_o;
  wire n507_o;
  wire n508_o;
  wire n509_o;
  wire n510_o;
  wire n511_o;
  wire [3:0] n512_o;
  wire n513_o;
  wire n514_o;
  wire n515_o;
  wire [33:0] n516_o;
  localparam [31:0] n520_o = 32'b00000000000000000000000000000000;
  localparam n521_o = 1'b0;
  localparam [63:0] n523_o = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  localparam [63:0] n526_o = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  localparam n527_o = 1'b0;
  localparam n528_o = 1'b1;
  localparam n532_o = 1'b0;
  localparam n533_o = 1'b1;
  localparam n537_o = 1'b0;
  localparam n538_o = 1'b0;
  localparam [7:0] n539_o = 8'b11111111;
  localparam n542_o = 1'b1;
  localparam n543_o = 1'b1;
  localparam n546_o = 1'b1;
  localparam n547_o = 1'b1;
  localparam [15:0] n551_o = 16'b0000000000000000;
  localparam n554_o = 1'b0;
  localparam n558_o = 1'b1;
  localparam n563_o = 1'b0;
  localparam [31:0] n564_o = 32'b00000000000000000000000000000000;
  localparam [3:0] n565_o = 4'b0000;
  localparam n566_o = 1'b0;
  localparam n567_o = 1'b0;
  wire [31:0] io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_data;
  wire io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_ack;
  wire io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_err;
  wire [79:0] n568_o;
  wire [31:0] n569_o;
  wire [31:0] n570_o;
  wire [3:0] n571_o;
  wire n572_o;
  wire n573_o;
  wire n574_o;
  wire n575_o;
  wire n576_o;
  wire [3:0] n577_o;
  wire n578_o;
  wire n579_o;
  wire n580_o;
  wire [33:0] n581_o;
  wire [11:0] n585_o;
  wire [1839:0] n594_o;
  wire [781:0] n595_o;
  wire [15:0] n596_o;
  wire [15:0] n597_o;
  assign jtag_tdo_o = jtag_tdi_i;
  assign xbus_adr_o = n308_o;
  assign xbus_dat_o = n309_o;
  assign xbus_tag_o = n310_o;
  assign xbus_we_o = n311_o;
  assign xbus_sel_o = n312_o;
  assign xbus_stb_o = n313_o;
  assign xbus_cyc_o = n314_o;
  assign slink_rx_rdy_o = n563_o;
  assign slink_tx_dat_o = n564_o;
  assign slink_tx_dst_o = n565_o;
  assign slink_tx_val_o = n566_o;
  assign slink_tx_lst_o = n567_o;
  assign xip_csn_o = n304_o;
  assign xip_clk_o = n305_o;
  assign xip_dat_o = n306_o;
  assign gpio_o = n523_o;
  assign uart0_txd_o = n527_o;
  assign uart0_rts_o = n528_o;
  assign uart1_txd_o = n532_o;
  assign uart1_rts_o = n533_o;
  assign spi_clk_o = n537_o;
  assign spi_dat_o = n538_o;
  assign spi_csn_o = n539_o;
  assign sdi_dat_o = n521_o;
  assign twi_sda_o = n542_o;
  assign twi_scl_o = n543_o;
  assign twd_sda_o = n546_o;
  assign twd_scl_o = n547_o;
  assign onewire_o = n558_o;
  assign pwm_o = n551_o;
  assign cfs_out_o = n520_o;
  assign neoled_o = n554_o;
  assign mtime_time_o = n526_o;
  /* ../neorv32/rtl/core/neorv32_top.vhd:293:10  */
  assign rstn_wdt = 1'b1; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:293:20  */
  assign rstn_sys = generators_neorv32_sys_reset_inst_rstn_sys_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:302:10  */
  assign clk_gen_en = n585_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:303:10  */
  assign clk_gen_en2 = n198_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:310:10  */
  assign dci_ndmrstn = 1'b1; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:311:10  */
  assign dci_haltreq = 1'b0; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:316:10  */
  assign cpu_i_req = n215_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:316:21  */
  assign cpu_d_req = n220_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:316:32  */
  assign icache_req = cpu_i_req; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:316:44  */
  assign dcache_req = cpu_d_req; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:316:56  */
  assign core_req = n254_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:317:10  */
  assign cpu_i_rsp = icache_rsp; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:317:21  */
  assign cpu_d_rsp = dcache_rsp; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:317:32  */
  assign icache_rsp = n252_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:317:44  */
  assign dcache_rsp = n238_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:317:56  */
  assign core_rsp = complex_rsp; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:320:10  */
  assign complex_req = core_req; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:320:23  */
  assign main_req = complex_req; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:320:33  */
  assign main2_req = main_req; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:321:10  */
  assign complex_rsp = main_rsp; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:321:23  */
  assign main_rsp = main2_rsp; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:321:33  */
  assign main2_rsp = n273_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:324:53  */
  assign io_req = n290_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:325:10  */
  assign imem_rsp = 34'b0000000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:325:20  */
  assign dmem_rsp = 34'b0000000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:325:44  */
  assign xip_rsp = 34'b0000000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:325:53  */
  assign io_rsp = n327_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:325:73  */
  assign xbus_rsp = 34'b0000000000000000000000000000000000; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:335:10  */
  assign iodev_req = n594_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:336:10  */
  assign iodev_rsp = n595_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:344:10  */
  assign firq = n596_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:345:10  */
  assign cpu_firq = n597_o; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:346:10  */
  assign mtime_irq = mtime_irq_i; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:347:10  */
  assign msw_irq = msw_irq_i; // (signal)
  /* ../neorv32/rtl/core/neorv32_top.vhd:438:5  */
  neorv32_sys_reset generators_neorv32_sys_reset_inst (
    .clk_i(clk_i),
    .rstn_ext_i(rstn_i),
    .rstn_wdt_i(rstn_wdt),
    .rstn_dbg_i(dci_ndmrstn),
    .rstn_ext_o(),
    .rstn_sys_o(generators_neorv32_sys_reset_inst_rstn_sys_o));
  /* ../neorv32/rtl/core/neorv32_top.vhd:451:5  */
  neorv32_sys_clock_12 generators_neorv32_sys_clock_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .enable_i(clk_gen_en2),
    .clk_en_o());
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:30  */
  assign n176_o = clk_gen_en[4];
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:54  */
  assign n177_o = clk_gen_en[10];
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:42  */
  assign n178_o = {n176_o, n177_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:77  */
  assign n179_o = clk_gen_en[9];
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:65  */
  assign n180_o = {n178_o, n179_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:100  */
  assign n181_o = clk_gen_en[8];
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:88  */
  assign n182_o = {n180_o, n181_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:30  */
  assign n183_o = clk_gen_en[7];
  /* ../neorv32/rtl/core/neorv32_top.vhd:463:109  */
  assign n184_o = {n182_o, n183_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:54  */
  assign n185_o = clk_gen_en[6];
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:42  */
  assign n186_o = {n184_o, n185_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:77  */
  assign n187_o = clk_gen_en[5];
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:65  */
  assign n188_o = {n186_o, n187_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:100  */
  assign n189_o = clk_gen_en[4];
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:88  */
  assign n190_o = {n188_o, n189_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:30  */
  assign n191_o = clk_gen_en[3];
  /* ../neorv32/rtl/core/neorv32_top.vhd:464:109  */
  assign n192_o = {n190_o, n191_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:54  */
  assign n193_o = clk_gen_en[2];
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:42  */
  assign n194_o = {n192_o, n193_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:77  */
  assign n195_o = clk_gen_en[1];
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:65  */
  assign n196_o = {n194_o, n195_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:100  */
  assign n197_o = clk_gen_en[0];
  /* ../neorv32/rtl/core/neorv32_top.vhd:465:88  */
  assign n198_o = {n196_o, n197_o};
  /* ../neorv32/rtl/core/neorv32_top.vhd:475:23  */
  assign n199_o = firq[15];
  /* ../neorv32/rtl/core/neorv32_top.vhd:476:23  */
  assign n200_o = firq[7];
  /* ../neorv32/rtl/core/neorv32_top.vhd:477:23  */
  assign n201_o = firq[14];
  /* ../neorv32/rtl/core/neorv32_top.vhd:478:23  */
  assign n202_o = firq[13];
  /* ../neorv32/rtl/core/neorv32_top.vhd:479:23  */
  assign n203_o = firq[12];
  /* ../neorv32/rtl/core/neorv32_top.vhd:480:23  */
  assign n204_o = firq[11];
  /* ../neorv32/rtl/core/neorv32_top.vhd:481:23  */
  assign n205_o = firq[10];
  /* ../neorv32/rtl/core/neorv32_top.vhd:482:23  */
  assign n206_o = firq[8];
  /* ../neorv32/rtl/core/neorv32_top.vhd:483:23  */
  assign n207_o = firq[5];
  /* ../neorv32/rtl/core/neorv32_top.vhd:484:23  */
  assign n208_o = firq[6];
  /* ../neorv32/rtl/core/neorv32_top.vhd:485:23  */
  assign n209_o = firq[2];
  /* ../neorv32/rtl/core/neorv32_top.vhd:486:23  */
  assign n210_o = firq[9];
  /* ../neorv32/rtl/core/neorv32_top.vhd:487:23  */
  assign n211_o = firq[4];
  /* ../neorv32/rtl/core/neorv32_top.vhd:488:23  */
  assign n212_o = firq[3];
  /* ../neorv32/rtl/core/neorv32_top.vhd:489:23  */
  assign n213_o = firq[1];
  /* ../neorv32/rtl/core/neorv32_top.vhd:490:23  */
  assign n214_o = firq[0];
  /* ../neorv32/rtl/core/neorv32_top.vhd:498:5  */
  neorv32_cpu_0_2_64_6_40_9fa4d2565fd0076aec69ba7f533094d9c9e84a87 core_complex_gen_n1_neorv32_cpu_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .msi_i(msw_irq),
    .mei_i(mext_irq_i),
    .mti_i(mtime_irq),
    .firq_i(cpu_firq),
    .dbi_i(dci_haltreq),
    .ibus_rsp_i_data(n217_o),
    .ibus_rsp_i_ack(n218_o),
    .ibus_rsp_i_err(n219_o),
    .dbus_rsp_i_data(n222_o),
    .dbus_rsp_i_ack(n223_o),
    .dbus_rsp_i_err(n224_o),
    .fpmi_fetch(),
    .fpmi_fetchedinstruction(),
    .fpmi_fetchedpc(),
    .fpmi_execute(),
    .fpmi_executedinstruction(),
    .fpmi_executedpc(),
    .fpmi_nop(),
    .fpmi_trap(),
    .fpmi_halt(),
    .fpmi_intr(),
    .fpmi_rs1(),
    .fpmi_rs2(),
    .fpmi_rs1_data(),
    .fpmi_rs2_data(),
    .fpmi_rd(),
    .fpmi_rd_data(),
    .fpmi_pc_next(),
    .fpmi_mem_addr(),
    .fpmi_mem_rsize(),
    .fpmi_mem_wsize(),
    .fpmi_mem_rdata(),
    .fpmi_mem_wdata(),
    .fpmi_execute_state(),
    .fpmi_execute_state_next(),
    .fpmi_execute_state_last(),
    .fpmi_fetch_state(),
    .fpmi_exception(),
    .fpmi_exception_cause(),
    .fpmi_mtvec(),
    .ibus_req_o_addr(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_addr),
    .ibus_req_o_data(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_data),
    .ibus_req_o_ben(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_ben),
    .ibus_req_o_stb(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_stb),
    .ibus_req_o_rw(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_rw),
    .ibus_req_o_src(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_src),
    .ibus_req_o_priv(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_priv),
    .ibus_req_o_amo(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amo),
    .ibus_req_o_amoop(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amoop),
    .ibus_req_o_fence(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_fence),
    .ibus_req_o_sleep(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_sleep),
    .ibus_req_o_debug(core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_debug),
    .dbus_req_o_addr(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_addr),
    .dbus_req_o_data(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_data),
    .dbus_req_o_ben(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_ben),
    .dbus_req_o_stb(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_stb),
    .dbus_req_o_rw(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_rw),
    .dbus_req_o_src(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_src),
    .dbus_req_o_priv(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_priv),
    .dbus_req_o_amo(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amo),
    .dbus_req_o_amoop(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amoop),
    .dbus_req_o_fence(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_fence),
    .dbus_req_o_sleep(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_sleep),
    .dbus_req_o_debug(core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_debug));
  assign n215_o = {core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_debug, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_sleep, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_fence, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amoop, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_amo, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_priv, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_src, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_rw, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_stb, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_ben, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_data, core_complex_gen_n1_neorv32_cpu_inst_ibus_req_o_addr};
  assign n217_o = cpu_i_rsp[31:0];
  assign n218_o = cpu_i_rsp[32];
  assign n219_o = cpu_i_rsp[33];
  assign n220_o = {core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_debug, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_sleep, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_fence, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amoop, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_amo, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_priv, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_src, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_rw, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_stb, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_ben, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_data, core_complex_gen_n1_neorv32_cpu_inst_dbus_req_o_addr};
  assign n222_o = cpu_d_rsp[31:0];
  assign n223_o = cpu_d_rsp[32];
  assign n224_o = cpu_d_rsp[33];
  /* ../neorv32/rtl/core/neorv32_top.vhd:625:5  */
  neorv32_bus_switch_2547cc736e951fa4919853c43ae890861a3b3264 core_complex_gen_n1_neorv32_core_bus_switch_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .a_lock_i(n225_o),
    .a_req_i_addr(n226_o),
    .a_req_i_data(n227_o),
    .a_req_i_ben(n228_o),
    .a_req_i_stb(n229_o),
    .a_req_i_rw(n230_o),
    .a_req_i_src(n231_o),
    .a_req_i_priv(n232_o),
    .a_req_i_amo(n233_o),
    .a_req_i_amoop(n234_o),
    .a_req_i_fence(n235_o),
    .a_req_i_sleep(n236_o),
    .a_req_i_debug(n237_o),
    .b_req_i_addr(n240_o),
    .b_req_i_data(n241_o),
    .b_req_i_ben(n242_o),
    .b_req_i_stb(n243_o),
    .b_req_i_rw(n244_o),
    .b_req_i_src(n245_o),
    .b_req_i_priv(n246_o),
    .b_req_i_amo(n247_o),
    .b_req_i_amoop(n248_o),
    .b_req_i_fence(n249_o),
    .b_req_i_sleep(n250_o),
    .b_req_i_debug(n251_o),
    .x_rsp_i_data(n256_o),
    .x_rsp_i_ack(n257_o),
    .x_rsp_i_err(n258_o),
    .a_rsp_o_data(core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_data),
    .a_rsp_o_ack(core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_ack),
    .a_rsp_o_err(core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_err),
    .b_rsp_o_data(core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_data),
    .b_rsp_o_ack(core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_ack),
    .b_rsp_o_err(core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_err),
    .x_req_o_addr(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_addr),
    .x_req_o_data(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_data),
    .x_req_o_ben(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_ben),
    .x_req_o_stb(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_stb),
    .x_req_o_rw(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_rw),
    .x_req_o_src(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_src),
    .x_req_o_priv(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_priv),
    .x_req_o_amo(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amo),
    .x_req_o_amoop(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amoop),
    .x_req_o_fence(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_fence),
    .x_req_o_sleep(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_sleep),
    .x_req_o_debug(core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_debug));
  assign n226_o = dcache_req[31:0];
  assign n227_o = dcache_req[63:32];
  assign n228_o = dcache_req[67:64];
  assign n229_o = dcache_req[68];
  assign n230_o = dcache_req[69];
  assign n231_o = dcache_req[70];
  assign n232_o = dcache_req[71];
  assign n233_o = dcache_req[72];
  assign n234_o = dcache_req[76:73];
  assign n235_o = dcache_req[77];
  assign n236_o = dcache_req[78];
  assign n237_o = dcache_req[79];
  assign n238_o = {core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_err, core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_ack, core_complex_gen_n1_neorv32_core_bus_switch_inst_a_rsp_o_data};
  assign n240_o = icache_req[31:0];
  assign n241_o = icache_req[63:32];
  assign n242_o = icache_req[67:64];
  assign n243_o = icache_req[68];
  assign n244_o = icache_req[69];
  assign n245_o = icache_req[70];
  assign n246_o = icache_req[71];
  assign n247_o = icache_req[72];
  assign n248_o = icache_req[76:73];
  assign n249_o = icache_req[77];
  assign n250_o = icache_req[78];
  assign n251_o = icache_req[79];
  assign n252_o = {core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_err, core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_ack, core_complex_gen_n1_neorv32_core_bus_switch_inst_b_rsp_o_data};
  assign n254_o = {core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_debug, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_sleep, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_fence, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amoop, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_amo, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_priv, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_src, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_rw, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_stb, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_ben, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_data, core_complex_gen_n1_neorv32_core_bus_switch_inst_x_req_o_addr};
  assign n256_o = core_rsp[31:0];
  assign n257_o = core_rsp[32];
  assign n258_o = core_rsp[33];
  /* ../neorv32/rtl/core/neorv32_top.vhd:757:3  */
  neorv32_bus_gateway_15_524288_262144_268435456_2097152_be8e2975d2b8b8cba73ee62ad20a9c6f36bae27b neorv32_bus_gateway_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .req_i_addr(n261_o),
    .req_i_data(n262_o),
    .req_i_ben(n263_o),
    .req_i_stb(n264_o),
    .req_i_rw(n265_o),
    .req_i_src(n266_o),
    .req_i_priv(n267_o),
    .req_i_amo(n268_o),
    .req_i_amoop(n269_o),
    .req_i_fence(n270_o),
    .req_i_sleep(n271_o),
    .req_i_debug(n272_o),
    .a_rsp_i_data(n277_o),
    .a_rsp_i_ack(n278_o),
    .a_rsp_i_err(n279_o),
    .b_rsp_i_data(n282_o),
    .b_rsp_i_ack(n283_o),
    .b_rsp_i_err(n284_o),
    .c_rsp_i_data(n287_o),
    .c_rsp_i_ack(n288_o),
    .c_rsp_i_err(n289_o),
    .d_rsp_i_data(n292_o),
    .d_rsp_i_ack(n293_o),
    .d_rsp_i_err(n294_o),
    .x_rsp_i_data(n297_o),
    .x_rsp_i_ack(n298_o),
    .x_rsp_i_err(n299_o),
    .rsp_o_data(neorv32_bus_gateway_inst_rsp_o_data),
    .rsp_o_ack(neorv32_bus_gateway_inst_rsp_o_ack),
    .rsp_o_err(neorv32_bus_gateway_inst_rsp_o_err),
    .a_req_o_addr(),
    .a_req_o_data(),
    .a_req_o_ben(),
    .a_req_o_stb(),
    .a_req_o_rw(),
    .a_req_o_src(),
    .a_req_o_priv(),
    .a_req_o_amo(),
    .a_req_o_amoop(),
    .a_req_o_fence(),
    .a_req_o_sleep(),
    .a_req_o_debug(),
    .b_req_o_addr(),
    .b_req_o_data(),
    .b_req_o_ben(),
    .b_req_o_stb(),
    .b_req_o_rw(),
    .b_req_o_src(),
    .b_req_o_priv(),
    .b_req_o_amo(),
    .b_req_o_amoop(),
    .b_req_o_fence(),
    .b_req_o_sleep(),
    .b_req_o_debug(),
    .c_req_o_addr(),
    .c_req_o_data(),
    .c_req_o_ben(),
    .c_req_o_stb(),
    .c_req_o_rw(),
    .c_req_o_src(),
    .c_req_o_priv(),
    .c_req_o_amo(),
    .c_req_o_amoop(),
    .c_req_o_fence(),
    .c_req_o_sleep(),
    .c_req_o_debug(),
    .d_req_o_addr(neorv32_bus_gateway_inst_d_req_o_addr),
    .d_req_o_data(neorv32_bus_gateway_inst_d_req_o_data),
    .d_req_o_ben(neorv32_bus_gateway_inst_d_req_o_ben),
    .d_req_o_stb(neorv32_bus_gateway_inst_d_req_o_stb),
    .d_req_o_rw(neorv32_bus_gateway_inst_d_req_o_rw),
    .d_req_o_src(neorv32_bus_gateway_inst_d_req_o_src),
    .d_req_o_priv(neorv32_bus_gateway_inst_d_req_o_priv),
    .d_req_o_amo(neorv32_bus_gateway_inst_d_req_o_amo),
    .d_req_o_amoop(neorv32_bus_gateway_inst_d_req_o_amoop),
    .d_req_o_fence(neorv32_bus_gateway_inst_d_req_o_fence),
    .d_req_o_sleep(neorv32_bus_gateway_inst_d_req_o_sleep),
    .d_req_o_debug(neorv32_bus_gateway_inst_d_req_o_debug),
    .x_req_o_addr(),
    .x_req_o_data(),
    .x_req_o_ben(),
    .x_req_o_stb(),
    .x_req_o_rw(),
    .x_req_o_src(),
    .x_req_o_priv(),
    .x_req_o_amo(),
    .x_req_o_amoop(),
    .x_req_o_fence(),
    .x_req_o_sleep(),
    .x_req_o_debug());
  assign n261_o = main2_req[31:0];
  assign n262_o = main2_req[63:32];
  assign n263_o = main2_req[67:64];
  assign n264_o = main2_req[68];
  assign n265_o = main2_req[69];
  assign n266_o = main2_req[70];
  assign n267_o = main2_req[71];
  assign n268_o = main2_req[72];
  assign n269_o = main2_req[76:73];
  assign n270_o = main2_req[77];
  assign n271_o = main2_req[78];
  assign n272_o = main2_req[79];
  assign n273_o = {neorv32_bus_gateway_inst_rsp_o_err, neorv32_bus_gateway_inst_rsp_o_ack, neorv32_bus_gateway_inst_rsp_o_data};
  assign n277_o = imem_rsp[31:0];
  assign n278_o = imem_rsp[32];
  assign n279_o = imem_rsp[33];
  assign n282_o = dmem_rsp[31:0];
  assign n283_o = dmem_rsp[32];
  assign n284_o = dmem_rsp[33];
  assign n287_o = xip_rsp[31:0];
  assign n288_o = xip_rsp[32];
  assign n289_o = xip_rsp[33];
  assign n290_o = {neorv32_bus_gateway_inst_d_req_o_debug, neorv32_bus_gateway_inst_d_req_o_sleep, neorv32_bus_gateway_inst_d_req_o_fence, neorv32_bus_gateway_inst_d_req_o_amoop, neorv32_bus_gateway_inst_d_req_o_amo, neorv32_bus_gateway_inst_d_req_o_priv, neorv32_bus_gateway_inst_d_req_o_src, neorv32_bus_gateway_inst_d_req_o_rw, neorv32_bus_gateway_inst_d_req_o_stb, neorv32_bus_gateway_inst_d_req_o_ben, neorv32_bus_gateway_inst_d_req_o_data, neorv32_bus_gateway_inst_d_req_o_addr};
  assign n292_o = io_rsp[31:0];
  assign n293_o = io_rsp[32];
  assign n294_o = io_rsp[33];
  assign n297_o = xbus_rsp[31:0];
  assign n298_o = xbus_rsp[32];
  assign n299_o = xbus_rsp[33];
  /* ../neorv32/rtl/core/neorv32_top.vhd:1004:5  */
  neorv32_bus_io_switch_65536_5ac180ff7f766b61e4f33c407b3bcda9bd021f06 io_system_neorv32_bus_io_switch_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .main_req_i_addr(n315_o),
    .main_req_i_data(n316_o),
    .main_req_i_ben(n317_o),
    .main_req_i_stb(n318_o),
    .main_req_i_rw(n319_o),
    .main_req_i_src(n320_o),
    .main_req_i_priv(n321_o),
    .main_req_i_amo(n322_o),
    .main_req_i_amoop(n323_o),
    .main_req_i_fence(n324_o),
    .main_req_i_sleep(n325_o),
    .main_req_i_debug(n326_o),
    .dev_00_rsp_i_data(n332_o),
    .dev_00_rsp_i_ack(n333_o),
    .dev_00_rsp_i_err(n334_o),
    .dev_01_rsp_i_data(n336_o),
    .dev_01_rsp_i_ack(n337_o),
    .dev_01_rsp_i_err(n338_o),
    .dev_02_rsp_i_data(n340_o),
    .dev_02_rsp_i_ack(n341_o),
    .dev_02_rsp_i_err(n342_o),
    .dev_03_rsp_i_data(n344_o),
    .dev_03_rsp_i_ack(n345_o),
    .dev_03_rsp_i_err(n346_o),
    .dev_04_rsp_i_data(n348_o),
    .dev_04_rsp_i_ack(n349_o),
    .dev_04_rsp_i_err(n350_o),
    .dev_05_rsp_i_data(n352_o),
    .dev_05_rsp_i_ack(n353_o),
    .dev_05_rsp_i_err(n354_o),
    .dev_06_rsp_i_data(n356_o),
    .dev_06_rsp_i_ack(n357_o),
    .dev_06_rsp_i_err(n358_o),
    .dev_07_rsp_i_data(n360_o),
    .dev_07_rsp_i_ack(n361_o),
    .dev_07_rsp_i_err(n362_o),
    .dev_08_rsp_i_data(n364_o),
    .dev_08_rsp_i_ack(n365_o),
    .dev_08_rsp_i_err(n366_o),
    .dev_09_rsp_i_data(n368_o),
    .dev_09_rsp_i_ack(n369_o),
    .dev_09_rsp_i_err(n370_o),
    .dev_10_rsp_i_data(n374_o),
    .dev_10_rsp_i_ack(n375_o),
    .dev_10_rsp_i_err(n376_o),
    .dev_11_rsp_i_data(n380_o),
    .dev_11_rsp_i_ack(n381_o),
    .dev_11_rsp_i_err(n382_o),
    .dev_12_rsp_i_data(n386_o),
    .dev_12_rsp_i_ack(n387_o),
    .dev_12_rsp_i_err(n388_o),
    .dev_13_rsp_i_data(n392_o),
    .dev_13_rsp_i_ack(n393_o),
    .dev_13_rsp_i_err(n394_o),
    .dev_14_rsp_i_data(n398_o),
    .dev_14_rsp_i_ack(n399_o),
    .dev_14_rsp_i_err(n400_o),
    .dev_15_rsp_i_data(n404_o),
    .dev_15_rsp_i_ack(n405_o),
    .dev_15_rsp_i_err(n406_o),
    .dev_16_rsp_i_data(n410_o),
    .dev_16_rsp_i_ack(n411_o),
    .dev_16_rsp_i_err(n412_o),
    .dev_17_rsp_i_data(n416_o),
    .dev_17_rsp_i_ack(n417_o),
    .dev_17_rsp_i_err(n418_o),
    .dev_18_rsp_i_data(n422_o),
    .dev_18_rsp_i_ack(n423_o),
    .dev_18_rsp_i_err(n424_o),
    .dev_19_rsp_i_data(n428_o),
    .dev_19_rsp_i_ack(n429_o),
    .dev_19_rsp_i_err(n430_o),
    .dev_20_rsp_i_data(n434_o),
    .dev_20_rsp_i_ack(n435_o),
    .dev_20_rsp_i_err(n436_o),
    .dev_21_rsp_i_data(n440_o),
    .dev_21_rsp_i_ack(n441_o),
    .dev_21_rsp_i_err(n442_o),
    .dev_22_rsp_i_data(n446_o),
    .dev_22_rsp_i_ack(n447_o),
    .dev_22_rsp_i_err(n448_o),
    .dev_23_rsp_i_data(n452_o),
    .dev_23_rsp_i_ack(n453_o),
    .dev_23_rsp_i_err(n454_o),
    .dev_24_rsp_i_data(n458_o),
    .dev_24_rsp_i_ack(n459_o),
    .dev_24_rsp_i_err(n460_o),
    .dev_25_rsp_i_data(n464_o),
    .dev_25_rsp_i_ack(n465_o),
    .dev_25_rsp_i_err(n466_o),
    .dev_26_rsp_i_data(n470_o),
    .dev_26_rsp_i_ack(n471_o),
    .dev_26_rsp_i_err(n472_o),
    .dev_27_rsp_i_data(n476_o),
    .dev_27_rsp_i_ack(n477_o),
    .dev_27_rsp_i_err(n478_o),
    .dev_28_rsp_i_data(n482_o),
    .dev_28_rsp_i_ack(n483_o),
    .dev_28_rsp_i_err(n484_o),
    .dev_29_rsp_i_data(n488_o),
    .dev_29_rsp_i_ack(n489_o),
    .dev_29_rsp_i_err(n490_o),
    .dev_30_rsp_i_data(n494_o),
    .dev_30_rsp_i_ack(n495_o),
    .dev_30_rsp_i_err(n496_o),
    .dev_31_rsp_i_data(n500_o),
    .dev_31_rsp_i_ack(n501_o),
    .dev_31_rsp_i_err(n502_o),
    .main_rsp_o_data(io_system_neorv32_bus_io_switch_inst_main_rsp_o_data),
    .main_rsp_o_ack(io_system_neorv32_bus_io_switch_inst_main_rsp_o_ack),
    .main_rsp_o_err(io_system_neorv32_bus_io_switch_inst_main_rsp_o_err),
    .dev_00_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_addr),
    .dev_00_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_data),
    .dev_00_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_ben),
    .dev_00_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_stb),
    .dev_00_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_rw),
    .dev_00_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_src),
    .dev_00_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_priv),
    .dev_00_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amo),
    .dev_00_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amoop),
    .dev_00_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_fence),
    .dev_00_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_sleep),
    .dev_00_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_00_req_o_debug),
    .dev_01_req_o_addr(),
    .dev_01_req_o_data(),
    .dev_01_req_o_ben(),
    .dev_01_req_o_stb(),
    .dev_01_req_o_rw(),
    .dev_01_req_o_src(),
    .dev_01_req_o_priv(),
    .dev_01_req_o_amo(),
    .dev_01_req_o_amoop(),
    .dev_01_req_o_fence(),
    .dev_01_req_o_sleep(),
    .dev_01_req_o_debug(),
    .dev_02_req_o_addr(),
    .dev_02_req_o_data(),
    .dev_02_req_o_ben(),
    .dev_02_req_o_stb(),
    .dev_02_req_o_rw(),
    .dev_02_req_o_src(),
    .dev_02_req_o_priv(),
    .dev_02_req_o_amo(),
    .dev_02_req_o_amoop(),
    .dev_02_req_o_fence(),
    .dev_02_req_o_sleep(),
    .dev_02_req_o_debug(),
    .dev_03_req_o_addr(),
    .dev_03_req_o_data(),
    .dev_03_req_o_ben(),
    .dev_03_req_o_stb(),
    .dev_03_req_o_rw(),
    .dev_03_req_o_src(),
    .dev_03_req_o_priv(),
    .dev_03_req_o_amo(),
    .dev_03_req_o_amoop(),
    .dev_03_req_o_fence(),
    .dev_03_req_o_sleep(),
    .dev_03_req_o_debug(),
    .dev_04_req_o_addr(),
    .dev_04_req_o_data(),
    .dev_04_req_o_ben(),
    .dev_04_req_o_stb(),
    .dev_04_req_o_rw(),
    .dev_04_req_o_src(),
    .dev_04_req_o_priv(),
    .dev_04_req_o_amo(),
    .dev_04_req_o_amoop(),
    .dev_04_req_o_fence(),
    .dev_04_req_o_sleep(),
    .dev_04_req_o_debug(),
    .dev_05_req_o_addr(),
    .dev_05_req_o_data(),
    .dev_05_req_o_ben(),
    .dev_05_req_o_stb(),
    .dev_05_req_o_rw(),
    .dev_05_req_o_src(),
    .dev_05_req_o_priv(),
    .dev_05_req_o_amo(),
    .dev_05_req_o_amoop(),
    .dev_05_req_o_fence(),
    .dev_05_req_o_sleep(),
    .dev_05_req_o_debug(),
    .dev_06_req_o_addr(),
    .dev_06_req_o_data(),
    .dev_06_req_o_ben(),
    .dev_06_req_o_stb(),
    .dev_06_req_o_rw(),
    .dev_06_req_o_src(),
    .dev_06_req_o_priv(),
    .dev_06_req_o_amo(),
    .dev_06_req_o_amoop(),
    .dev_06_req_o_fence(),
    .dev_06_req_o_sleep(),
    .dev_06_req_o_debug(),
    .dev_07_req_o_addr(),
    .dev_07_req_o_data(),
    .dev_07_req_o_ben(),
    .dev_07_req_o_stb(),
    .dev_07_req_o_rw(),
    .dev_07_req_o_src(),
    .dev_07_req_o_priv(),
    .dev_07_req_o_amo(),
    .dev_07_req_o_amoop(),
    .dev_07_req_o_fence(),
    .dev_07_req_o_sleep(),
    .dev_07_req_o_debug(),
    .dev_08_req_o_addr(),
    .dev_08_req_o_data(),
    .dev_08_req_o_ben(),
    .dev_08_req_o_stb(),
    .dev_08_req_o_rw(),
    .dev_08_req_o_src(),
    .dev_08_req_o_priv(),
    .dev_08_req_o_amo(),
    .dev_08_req_o_amoop(),
    .dev_08_req_o_fence(),
    .dev_08_req_o_sleep(),
    .dev_08_req_o_debug(),
    .dev_09_req_o_addr(),
    .dev_09_req_o_data(),
    .dev_09_req_o_ben(),
    .dev_09_req_o_stb(),
    .dev_09_req_o_rw(),
    .dev_09_req_o_src(),
    .dev_09_req_o_priv(),
    .dev_09_req_o_amo(),
    .dev_09_req_o_amoop(),
    .dev_09_req_o_fence(),
    .dev_09_req_o_sleep(),
    .dev_09_req_o_debug(),
    .dev_10_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_addr),
    .dev_10_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_data),
    .dev_10_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_ben),
    .dev_10_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_stb),
    .dev_10_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_rw),
    .dev_10_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_src),
    .dev_10_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_priv),
    .dev_10_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amo),
    .dev_10_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amoop),
    .dev_10_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_fence),
    .dev_10_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_sleep),
    .dev_10_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_10_req_o_debug),
    .dev_11_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_addr),
    .dev_11_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_data),
    .dev_11_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_ben),
    .dev_11_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_stb),
    .dev_11_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_rw),
    .dev_11_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_src),
    .dev_11_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_priv),
    .dev_11_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amo),
    .dev_11_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amoop),
    .dev_11_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_fence),
    .dev_11_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_sleep),
    .dev_11_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_11_req_o_debug),
    .dev_12_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_addr),
    .dev_12_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_data),
    .dev_12_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_ben),
    .dev_12_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_stb),
    .dev_12_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_rw),
    .dev_12_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_src),
    .dev_12_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_priv),
    .dev_12_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amo),
    .dev_12_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amoop),
    .dev_12_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_fence),
    .dev_12_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_sleep),
    .dev_12_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_12_req_o_debug),
    .dev_13_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_addr),
    .dev_13_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_data),
    .dev_13_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_ben),
    .dev_13_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_stb),
    .dev_13_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_rw),
    .dev_13_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_src),
    .dev_13_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_priv),
    .dev_13_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amo),
    .dev_13_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amoop),
    .dev_13_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_fence),
    .dev_13_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_sleep),
    .dev_13_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_13_req_o_debug),
    .dev_14_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_addr),
    .dev_14_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_data),
    .dev_14_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_ben),
    .dev_14_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_stb),
    .dev_14_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_rw),
    .dev_14_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_src),
    .dev_14_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_priv),
    .dev_14_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amo),
    .dev_14_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amoop),
    .dev_14_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_fence),
    .dev_14_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_sleep),
    .dev_14_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_14_req_o_debug),
    .dev_15_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_addr),
    .dev_15_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_data),
    .dev_15_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_ben),
    .dev_15_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_stb),
    .dev_15_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_rw),
    .dev_15_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_src),
    .dev_15_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_priv),
    .dev_15_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amo),
    .dev_15_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amoop),
    .dev_15_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_fence),
    .dev_15_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_sleep),
    .dev_15_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_15_req_o_debug),
    .dev_16_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_addr),
    .dev_16_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_data),
    .dev_16_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_ben),
    .dev_16_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_stb),
    .dev_16_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_rw),
    .dev_16_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_src),
    .dev_16_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_priv),
    .dev_16_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amo),
    .dev_16_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amoop),
    .dev_16_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_fence),
    .dev_16_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_sleep),
    .dev_16_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_16_req_o_debug),
    .dev_17_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_addr),
    .dev_17_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_data),
    .dev_17_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_ben),
    .dev_17_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_stb),
    .dev_17_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_rw),
    .dev_17_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_src),
    .dev_17_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_priv),
    .dev_17_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amo),
    .dev_17_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amoop),
    .dev_17_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_fence),
    .dev_17_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_sleep),
    .dev_17_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_17_req_o_debug),
    .dev_18_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_addr),
    .dev_18_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_data),
    .dev_18_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_ben),
    .dev_18_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_stb),
    .dev_18_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_rw),
    .dev_18_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_src),
    .dev_18_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_priv),
    .dev_18_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amo),
    .dev_18_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amoop),
    .dev_18_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_fence),
    .dev_18_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_sleep),
    .dev_18_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_18_req_o_debug),
    .dev_19_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_addr),
    .dev_19_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_data),
    .dev_19_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_ben),
    .dev_19_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_stb),
    .dev_19_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_rw),
    .dev_19_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_src),
    .dev_19_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_priv),
    .dev_19_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amo),
    .dev_19_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amoop),
    .dev_19_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_fence),
    .dev_19_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_sleep),
    .dev_19_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_19_req_o_debug),
    .dev_20_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_addr),
    .dev_20_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_data),
    .dev_20_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_ben),
    .dev_20_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_stb),
    .dev_20_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_rw),
    .dev_20_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_src),
    .dev_20_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_priv),
    .dev_20_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amo),
    .dev_20_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amoop),
    .dev_20_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_fence),
    .dev_20_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_sleep),
    .dev_20_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_20_req_o_debug),
    .dev_21_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_addr),
    .dev_21_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_data),
    .dev_21_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_ben),
    .dev_21_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_stb),
    .dev_21_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_rw),
    .dev_21_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_src),
    .dev_21_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_priv),
    .dev_21_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amo),
    .dev_21_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amoop),
    .dev_21_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_fence),
    .dev_21_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_sleep),
    .dev_21_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_21_req_o_debug),
    .dev_22_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_addr),
    .dev_22_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_data),
    .dev_22_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_ben),
    .dev_22_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_stb),
    .dev_22_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_rw),
    .dev_22_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_src),
    .dev_22_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_priv),
    .dev_22_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amo),
    .dev_22_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amoop),
    .dev_22_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_fence),
    .dev_22_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_sleep),
    .dev_22_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_22_req_o_debug),
    .dev_23_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_addr),
    .dev_23_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_data),
    .dev_23_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_ben),
    .dev_23_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_stb),
    .dev_23_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_rw),
    .dev_23_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_src),
    .dev_23_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_priv),
    .dev_23_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amo),
    .dev_23_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amoop),
    .dev_23_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_fence),
    .dev_23_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_sleep),
    .dev_23_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_23_req_o_debug),
    .dev_24_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_addr),
    .dev_24_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_data),
    .dev_24_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_ben),
    .dev_24_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_stb),
    .dev_24_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_rw),
    .dev_24_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_src),
    .dev_24_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_priv),
    .dev_24_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amo),
    .dev_24_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amoop),
    .dev_24_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_fence),
    .dev_24_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_sleep),
    .dev_24_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_24_req_o_debug),
    .dev_25_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_addr),
    .dev_25_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_data),
    .dev_25_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_ben),
    .dev_25_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_stb),
    .dev_25_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_rw),
    .dev_25_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_src),
    .dev_25_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_priv),
    .dev_25_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amo),
    .dev_25_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amoop),
    .dev_25_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_fence),
    .dev_25_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_sleep),
    .dev_25_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_25_req_o_debug),
    .dev_26_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_addr),
    .dev_26_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_data),
    .dev_26_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_ben),
    .dev_26_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_stb),
    .dev_26_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_rw),
    .dev_26_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_src),
    .dev_26_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_priv),
    .dev_26_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amo),
    .dev_26_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amoop),
    .dev_26_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_fence),
    .dev_26_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_sleep),
    .dev_26_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_26_req_o_debug),
    .dev_27_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_addr),
    .dev_27_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_data),
    .dev_27_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_ben),
    .dev_27_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_stb),
    .dev_27_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_rw),
    .dev_27_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_src),
    .dev_27_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_priv),
    .dev_27_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amo),
    .dev_27_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amoop),
    .dev_27_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_fence),
    .dev_27_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_sleep),
    .dev_27_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_27_req_o_debug),
    .dev_28_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_addr),
    .dev_28_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_data),
    .dev_28_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_ben),
    .dev_28_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_stb),
    .dev_28_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_rw),
    .dev_28_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_src),
    .dev_28_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_priv),
    .dev_28_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amo),
    .dev_28_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amoop),
    .dev_28_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_fence),
    .dev_28_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_sleep),
    .dev_28_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_28_req_o_debug),
    .dev_29_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_addr),
    .dev_29_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_data),
    .dev_29_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_ben),
    .dev_29_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_stb),
    .dev_29_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_rw),
    .dev_29_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_src),
    .dev_29_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_priv),
    .dev_29_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amo),
    .dev_29_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amoop),
    .dev_29_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_fence),
    .dev_29_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_sleep),
    .dev_29_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_29_req_o_debug),
    .dev_30_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_addr),
    .dev_30_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_data),
    .dev_30_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_ben),
    .dev_30_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_stb),
    .dev_30_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_rw),
    .dev_30_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_src),
    .dev_30_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_priv),
    .dev_30_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amo),
    .dev_30_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amoop),
    .dev_30_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_fence),
    .dev_30_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_sleep),
    .dev_30_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_30_req_o_debug),
    .dev_31_req_o_addr(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_addr),
    .dev_31_req_o_data(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_data),
    .dev_31_req_o_ben(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_ben),
    .dev_31_req_o_stb(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_stb),
    .dev_31_req_o_rw(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_rw),
    .dev_31_req_o_src(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_src),
    .dev_31_req_o_priv(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_priv),
    .dev_31_req_o_amo(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amo),
    .dev_31_req_o_amoop(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amoop),
    .dev_31_req_o_fence(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_fence),
    .dev_31_req_o_sleep(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_sleep),
    .dev_31_req_o_debug(io_system_neorv32_bus_io_switch_inst_dev_31_req_o_debug));
  assign n315_o = io_req[31:0];
  assign n316_o = io_req[63:32];
  assign n317_o = io_req[67:64];
  assign n318_o = io_req[68];
  assign n319_o = io_req[69];
  assign n320_o = io_req[70];
  assign n321_o = io_req[71];
  assign n322_o = io_req[72];
  assign n323_o = io_req[76:73];
  assign n324_o = io_req[77];
  assign n325_o = io_req[78];
  assign n326_o = io_req[79];
  assign n327_o = {io_system_neorv32_bus_io_switch_inst_main_rsp_o_err, io_system_neorv32_bus_io_switch_inst_main_rsp_o_ack, io_system_neorv32_bus_io_switch_inst_main_rsp_o_data};
  assign n329_o = {io_system_neorv32_bus_io_switch_inst_dev_00_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_00_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1047:74  */
  assign n331_o = iodev_rsp[781:748];
  assign n332_o = n331_o[31:0];
  assign n333_o = n331_o[32];
  assign n334_o = n331_o[33];
  assign n336_o = n259_o[31:0];
  assign n337_o = n259_o[32];
  assign n338_o = n259_o[33];
  assign n340_o = n259_o[31:0];
  assign n341_o = n259_o[32];
  assign n342_o = n259_o[33];
  assign n344_o = n259_o[31:0];
  assign n345_o = n259_o[32];
  assign n346_o = n259_o[33];
  assign n348_o = n259_o[31:0];
  assign n349_o = n259_o[32];
  assign n350_o = n259_o[33];
  assign n352_o = n259_o[31:0];
  assign n353_o = n259_o[32];
  assign n354_o = n259_o[33];
  assign n356_o = n259_o[31:0];
  assign n357_o = n259_o[32];
  assign n358_o = n259_o[33];
  assign n360_o = n259_o[31:0];
  assign n361_o = n259_o[32];
  assign n362_o = n259_o[33];
  assign n364_o = n259_o[31:0];
  assign n365_o = n259_o[32];
  assign n366_o = n259_o[33];
  assign n368_o = n259_o[31:0];
  assign n369_o = n259_o[32];
  assign n370_o = n259_o[33];
  assign n371_o = {io_system_neorv32_bus_io_switch_inst_dev_10_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_10_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1057:74  */
  assign n373_o = iodev_rsp[33:0];
  assign n374_o = n373_o[31:0];
  assign n375_o = n373_o[32];
  assign n376_o = n373_o[33];
  assign n377_o = {io_system_neorv32_bus_io_switch_inst_dev_11_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_11_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1058:74  */
  assign n379_o = iodev_rsp[67:34];
  assign n380_o = n379_o[31:0];
  assign n381_o = n379_o[32];
  assign n382_o = n379_o[33];
  assign n383_o = {io_system_neorv32_bus_io_switch_inst_dev_12_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_12_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1059:74  */
  assign n385_o = iodev_rsp[101:68];
  assign n386_o = n385_o[31:0];
  assign n387_o = n385_o[32];
  assign n388_o = n385_o[33];
  assign n389_o = {io_system_neorv32_bus_io_switch_inst_dev_13_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_13_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1060:74  */
  assign n391_o = iodev_rsp[135:102];
  assign n392_o = n391_o[31:0];
  assign n393_o = n391_o[32];
  assign n394_o = n391_o[33];
  assign n395_o = {io_system_neorv32_bus_io_switch_inst_dev_14_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_14_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1061:74  */
  assign n397_o = iodev_rsp[169:136];
  assign n398_o = n397_o[31:0];
  assign n399_o = n397_o[32];
  assign n400_o = n397_o[33];
  assign n401_o = {io_system_neorv32_bus_io_switch_inst_dev_15_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_15_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1062:74  */
  assign n403_o = iodev_rsp[203:170];
  assign n404_o = n403_o[31:0];
  assign n405_o = n403_o[32];
  assign n406_o = n403_o[33];
  assign n407_o = {io_system_neorv32_bus_io_switch_inst_dev_16_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_16_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1063:74  */
  assign n409_o = iodev_rsp[237:204];
  assign n410_o = n409_o[31:0];
  assign n411_o = n409_o[32];
  assign n412_o = n409_o[33];
  assign n413_o = {io_system_neorv32_bus_io_switch_inst_dev_17_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_17_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1064:74  */
  assign n415_o = iodev_rsp[271:238];
  assign n416_o = n415_o[31:0];
  assign n417_o = n415_o[32];
  assign n418_o = n415_o[33];
  assign n419_o = {io_system_neorv32_bus_io_switch_inst_dev_18_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_18_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1065:74  */
  assign n421_o = iodev_rsp[305:272];
  assign n422_o = n421_o[31:0];
  assign n423_o = n421_o[32];
  assign n424_o = n421_o[33];
  assign n425_o = {io_system_neorv32_bus_io_switch_inst_dev_19_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_19_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1066:74  */
  assign n427_o = iodev_rsp[339:306];
  assign n428_o = n427_o[31:0];
  assign n429_o = n427_o[32];
  assign n430_o = n427_o[33];
  assign n431_o = {io_system_neorv32_bus_io_switch_inst_dev_20_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_20_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1067:74  */
  assign n433_o = iodev_rsp[373:340];
  assign n434_o = n433_o[31:0];
  assign n435_o = n433_o[32];
  assign n436_o = n433_o[33];
  assign n437_o = {io_system_neorv32_bus_io_switch_inst_dev_21_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_21_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1068:74  */
  assign n439_o = iodev_rsp[407:374];
  assign n440_o = n439_o[31:0];
  assign n441_o = n439_o[32];
  assign n442_o = n439_o[33];
  assign n443_o = {io_system_neorv32_bus_io_switch_inst_dev_22_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_22_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1069:74  */
  assign n445_o = iodev_rsp[441:408];
  assign n446_o = n445_o[31:0];
  assign n447_o = n445_o[32];
  assign n448_o = n445_o[33];
  assign n449_o = {io_system_neorv32_bus_io_switch_inst_dev_23_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_23_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1070:74  */
  assign n451_o = iodev_rsp[475:442];
  assign n452_o = n451_o[31:0];
  assign n453_o = n451_o[32];
  assign n454_o = n451_o[33];
  assign n455_o = {io_system_neorv32_bus_io_switch_inst_dev_24_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_24_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1071:74  */
  assign n457_o = iodev_rsp[509:476];
  assign n458_o = n457_o[31:0];
  assign n459_o = n457_o[32];
  assign n460_o = n457_o[33];
  assign n461_o = {io_system_neorv32_bus_io_switch_inst_dev_25_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_25_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1072:74  */
  assign n463_o = iodev_rsp[543:510];
  assign n464_o = n463_o[31:0];
  assign n465_o = n463_o[32];
  assign n466_o = n463_o[33];
  assign n467_o = {io_system_neorv32_bus_io_switch_inst_dev_26_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_26_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1073:74  */
  assign n469_o = iodev_rsp[577:544];
  assign n470_o = n469_o[31:0];
  assign n471_o = n469_o[32];
  assign n472_o = n469_o[33];
  assign n473_o = {io_system_neorv32_bus_io_switch_inst_dev_27_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_27_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1074:74  */
  assign n475_o = iodev_rsp[611:578];
  assign n476_o = n475_o[31:0];
  assign n477_o = n475_o[32];
  assign n478_o = n475_o[33];
  assign n479_o = {io_system_neorv32_bus_io_switch_inst_dev_28_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_28_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1075:74  */
  assign n481_o = iodev_rsp[645:612];
  assign n482_o = n481_o[31:0];
  assign n483_o = n481_o[32];
  assign n484_o = n481_o[33];
  assign n485_o = {io_system_neorv32_bus_io_switch_inst_dev_29_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_29_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1076:74  */
  assign n487_o = iodev_rsp[679:646];
  assign n488_o = n487_o[31:0];
  assign n489_o = n487_o[32];
  assign n490_o = n487_o[33];
  assign n491_o = {io_system_neorv32_bus_io_switch_inst_dev_30_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_30_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1077:74  */
  assign n493_o = iodev_rsp[713:680];
  assign n494_o = n493_o[31:0];
  assign n495_o = n493_o[32];
  assign n496_o = n493_o[33];
  assign n497_o = {io_system_neorv32_bus_io_switch_inst_dev_31_req_o_debug, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_sleep, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_fence, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amoop, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_amo, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_priv, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_src, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_rw, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_stb, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_ben, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_data, io_system_neorv32_bus_io_switch_inst_dev_31_req_o_addr};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1078:74  */
  assign n499_o = iodev_rsp[747:714];
  assign n500_o = n499_o[31:0];
  assign n501_o = n499_o[32];
  assign n502_o = n499_o[33];
  /* ../neorv32/rtl/core/neorv32_top.vhd:1086:7  */
  neorv32_boot_rom io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .bus_req_i_addr(n504_o),
    .bus_req_i_data(n505_o),
    .bus_req_i_ben(n506_o),
    .bus_req_i_stb(n507_o),
    .bus_req_i_rw(n508_o),
    .bus_req_i_src(n509_o),
    .bus_req_i_priv(n510_o),
    .bus_req_i_amo(n511_o),
    .bus_req_i_amoop(n512_o),
    .bus_req_i_fence(n513_o),
    .bus_req_i_sleep(n514_o),
    .bus_req_i_debug(n515_o),
    .bus_rsp_o_data(io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_data),
    .bus_rsp_o_ack(io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_ack),
    .bus_rsp_o_err(io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_err));
  /* ../neorv32/rtl/core/neorv32_top.vhd:1090:31  */
  assign n503_o = iodev_req[1839:1760];
  assign n504_o = n503_o[31:0];
  assign n505_o = n503_o[63:32];
  assign n506_o = n503_o[67:64];
  assign n507_o = n503_o[68];
  assign n508_o = n503_o[69];
  assign n509_o = n503_o[70];
  assign n510_o = n503_o[71];
  assign n511_o = n503_o[72];
  assign n512_o = n503_o[76:73];
  assign n513_o = n503_o[77];
  assign n514_o = n503_o[78];
  assign n515_o = n503_o[79];
  assign n516_o = {io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_err, io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_ack, io_system_neorv32_boot_rom_inst_true_neorv32_boot_rom_inst_bus_rsp_o_data};
  /* ../neorv32/rtl/core/neorv32_top.vhd:1639:7  */
  neorv32_sysinfo_1_100000000_0_524288_262144_4_64_4_64_64_32_8_256_c3da06c14e11f6d4957ae578f082e3ba386eab79 io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_sys),
    .bus_req_i_addr(n569_o),
    .bus_req_i_data(n570_o),
    .bus_req_i_ben(n571_o),
    .bus_req_i_stb(n572_o),
    .bus_req_i_rw(n573_o),
    .bus_req_i_src(n574_o),
    .bus_req_i_priv(n575_o),
    .bus_req_i_amo(n576_o),
    .bus_req_i_amoop(n577_o),
    .bus_req_i_fence(n578_o),
    .bus_req_i_sleep(n579_o),
    .bus_req_i_debug(n580_o),
    .bus_rsp_o_data(io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_data),
    .bus_rsp_o_ack(io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_ack),
    .bus_rsp_o_err(io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_err));
  /* ../neorv32/rtl/core/neorv32_top.vhd:1689:31  */
  assign n568_o = iodev_req[1679:1600];
  assign n569_o = n568_o[31:0];
  assign n570_o = n568_o[63:32];
  assign n571_o = n568_o[67:64];
  assign n572_o = n568_o[68];
  assign n573_o = n568_o[69];
  assign n574_o = n568_o[70];
  assign n575_o = n568_o[71];
  assign n576_o = n568_o[72];
  assign n577_o = n568_o[76:73];
  assign n578_o = n568_o[77];
  assign n579_o = n568_o[78];
  assign n580_o = n568_o[79];
  assign n581_o = {io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_err, io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_ack, io_system_neorv32_sysinfo_inst_true_neorv32_sysinfo_inst_bus_rsp_o_data};
  assign n585_o = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0};
  assign n594_o = {n329_o, n497_o, n491_o, n485_o, n479_o, n473_o, n467_o, n461_o, n455_o, n449_o, n443_o, n437_o, n431_o, n425_o, n419_o, n413_o, n407_o, n401_o, n395_o, n389_o, n383_o, n377_o, n371_o};
  assign n595_o = {n516_o, 34'b0000000000000000000000000000000000, n581_o, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000, 34'b0000000000000000000000000000000000};
  assign n596_o = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0};
  assign n597_o = {n214_o, n213_o, n212_o, n211_o, n210_o, n209_o, n208_o, n207_o, n206_o, n205_o, n204_o, n203_o, n202_o, n201_o, n200_o, n199_o};
endmodule

module neorv32_verilog_wrapper
  (input  clk_i,
   input  rstn_i,
   input  uart0_rxd_i,
   output uart0_txd_o);
  localparam n1_o = 1'b0;
  localparam n2_o = 1'b0;
  localparam n4_o = 1'b0;
  localparam [31:0] n12_o = 32'b00000000000000000000000000000000;
  localparam n13_o = 1'b0;
  localparam n14_o = 1'b0;
  localparam [31:0] n15_o = 32'b00000000000000000000000000000000;
  localparam [3:0] n16_o = 4'b0000;
  localparam n17_o = 1'b0;
  localparam n18_o = 1'b0;
  localparam n24_o = 1'b0;
  localparam n27_o = 1'b0;
  localparam [63:0] n30_o = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  wire neorv32_top_inst_n31;
  localparam n33_o = 1'b0;
  localparam n35_o = 1'b0;
  localparam n37_o = 1'b0;
  localparam n40_o = 1'b0;
  localparam n42_o = 1'b0;
  localparam n44_o = 1'b0;
  localparam n45_o = 1'b1;
  localparam n46_o = 1'b1;
  localparam n48_o = 1'b1;
  localparam n50_o = 1'b1;
  localparam n52_o = 1'b1;
  localparam n54_o = 1'b1;
  localparam [31:0] n57_o = 32'b00000000000000000000000000000000;
  localparam [31:0] n61_o = 32'b00000000000000000000000000000000;
  localparam n62_o = 1'b0;
  localparam n63_o = 1'b0;
  localparam n64_o = 1'b0;
  wire neorv32_top_inst_jtag_tdo_o;
  wire [31:0] neorv32_top_inst_xbus_adr_o;
  wire [31:0] neorv32_top_inst_xbus_dat_o;
  wire [2:0] neorv32_top_inst_xbus_tag_o;
  wire neorv32_top_inst_xbus_we_o;
  wire [3:0] neorv32_top_inst_xbus_sel_o;
  wire neorv32_top_inst_xbus_stb_o;
  wire neorv32_top_inst_xbus_cyc_o;
  wire neorv32_top_inst_slink_rx_rdy_o;
  wire [31:0] neorv32_top_inst_slink_tx_dat_o;
  wire [3:0] neorv32_top_inst_slink_tx_dst_o;
  wire neorv32_top_inst_slink_tx_val_o;
  wire neorv32_top_inst_slink_tx_lst_o;
  wire neorv32_top_inst_xip_csn_o;
  wire neorv32_top_inst_xip_clk_o;
  wire neorv32_top_inst_xip_dat_o;
  wire [63:0] neorv32_top_inst_gpio_o;
  wire neorv32_top_inst_uart0_txd_o;
  wire neorv32_top_inst_uart0_rts_o;
  wire neorv32_top_inst_uart1_txd_o;
  wire neorv32_top_inst_uart1_rts_o;
  wire neorv32_top_inst_spi_clk_o;
  wire neorv32_top_inst_spi_dat_o;
  wire [7:0] neorv32_top_inst_spi_csn_o;
  wire neorv32_top_inst_sdi_dat_o;
  wire neorv32_top_inst_twi_sda_o;
  wire neorv32_top_inst_twi_scl_o;
  wire neorv32_top_inst_twd_sda_o;
  wire neorv32_top_inst_twd_scl_o;
  wire neorv32_top_inst_onewire_o;
  wire [15:0] neorv32_top_inst_pwm_o;
  wire [31:0] neorv32_top_inst_cfs_out_o;
  wire neorv32_top_inst_neoled_o;
  wire [63:0] neorv32_top_inst_mtime_time_o;
  assign uart0_txd_o = neorv32_top_inst_n31;
  /* ./neorv32_verilog_wrapper.vhd:111:20  */
  assign neorv32_top_inst_n31 = neorv32_top_inst_uart0_txd_o; // (signal)
  /* ./neorv32_verilog_wrapper.vhd:34:3  */
  neorv32_top_100000000_0_2_64_6_40_524288_262144_4_64_4_64_255_64_32_8_256_0_0_64_64_1_1_1_1_1_1_0_1_32_32_1_1_1_1_5a9154c6b8ada6c7bb429ffe61a1b46a3129f063 neorv32_top_inst (
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .jtag_tck_i(n1_o),
    .jtag_tdi_i(n2_o),
    .jtag_tms_i(n4_o),
    .xbus_dat_i(n12_o),
    .xbus_ack_i(n13_o),
    .xbus_err_i(n14_o),
    .slink_rx_dat_i(n15_o),
    .slink_rx_src_i(n16_o),
    .slink_rx_val_i(n17_o),
    .slink_rx_lst_i(n18_o),
    .slink_tx_rdy_i(n24_o),
    .xip_dat_i(n27_o),
    .gpio_i(n30_o),
    .uart0_rxd_i(uart0_rxd_i),
    .uart0_cts_i(n33_o),
    .uart1_rxd_i(n35_o),
    .uart1_cts_i(n37_o),
    .spi_dat_i(n40_o),
    .sdi_clk_i(n42_o),
    .sdi_dat_i(n44_o),
    .sdi_csn_i(n45_o),
    .twi_sda_i(n46_o),
    .twi_scl_i(n48_o),
    .twd_sda_i(n50_o),
    .twd_scl_i(n52_o),
    .onewire_i(n54_o),
    .cfs_in_i(n57_o),
    .xirq_i(n61_o),
    .mtime_irq_i(n62_o),
    .msw_irq_i(n63_o),
    .mext_irq_i(n64_o),
    .jtag_tdo_o(),
    .xbus_adr_o(),
    .xbus_dat_o(),
    .xbus_tag_o(),
    .xbus_we_o(),
    .xbus_sel_o(),
    .xbus_stb_o(),
    .xbus_cyc_o(),
    .slink_rx_rdy_o(),
    .slink_tx_dat_o(),
    .slink_tx_dst_o(),
    .slink_tx_val_o(),
    .slink_tx_lst_o(),
    .xip_csn_o(),
    .xip_clk_o(),
    .xip_dat_o(),
    .gpio_o(),
    .uart0_txd_o(neorv32_top_inst_uart0_txd_o),
    .uart0_rts_o(),
    .uart1_txd_o(),
    .uart1_rts_o(),
    .spi_clk_o(),
    .spi_dat_o(),
    .spi_csn_o(),
    .sdi_dat_o(),
    .twi_sda_o(),
    .twi_scl_o(),
    .twd_sda_o(),
    .twd_scl_o(),
    .onewire_o(),
    .pwm_o(),
    .cfs_out_o(),
    .neoled_o(),
    .mtime_time_o());
endmodule

