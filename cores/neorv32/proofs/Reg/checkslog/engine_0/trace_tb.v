`ifndef VERILATOR
module testbench;
  reg [4095:0] vcdfile;
  reg clock;
`else
module testbench(input clock, output reg genclock);
  initial genclock = 1;
`endif
  reg genclock = 1;
  reg [31:0] cycle = 0;
  wire [0:0] PI_clock = clock;
  reg [0:0] PI_reset;
  Formal_Proof_Module_Wrapper UUT (
    .clock(PI_clock),
    .reset(PI_reset)
  );
`ifndef VERILATOR
  initial begin
    if ($value$plusargs("vcd=%s", vcdfile)) begin
      $dumpfile(vcdfile);
      $dumpvars(0, testbench);
    end
    #5 clock = 0;
    while (genclock) begin
      #5 clock = 0;
      #5 clock = 1;
    end
  end
`endif
  initial begin
`ifndef VERILATOR
    #1;
`endif
    // UUT.pm.$auto$async2sync.\cc:101:execute$8468  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:101:execute$8504  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:110:execute$8496  = 1'b1;
    UUT.pm.proofCtrl_firstFetch = 1'b0;
    UUT.pm.proofCtrl_postFetchCycles = 12'b000000000000;
    UUT.pm.proofCtrl_postReset = 1'b0;
    UUT.pm.proofCtrl_postResetCycles = 12'b000000000000;
    UUT.uut1.n1175_q = 1'b0;
    UUT.uut1.n1176_q = 1'b0;
    UUT.uut1.n1178_q = 1'b0;
    UUT.uut1.n1179_q = 1'b0;
    UUT.uut1.n1180_q = 1'b1;
    UUT.uut1.n1181_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1182_q = 5'b10000;
    UUT.uut1.n1183_q = 32'b10000000000000000000000000000000;
    UUT.uut1.n1184_q = 4'b0000;
    UUT.uut1.n1187_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1188_q = 4'b0000;
    UUT.uut1.n1189_q = 4'b0000;
    UUT.uut1.n1190_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1191_q = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_alu_inst.neorv32_cpu_cp_shifter_inst._witness_.anyinit_procdff_8198 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8067 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8070 = 12'b000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8073 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8076 = 25'b0000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8079 = 187'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8088 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8091 = 31'b0000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8094 = 11'b00000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8097 = 42'b000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8100 = 7'b0000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8103 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8106 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8109 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8112 = 10'b0000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8115 = 133'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8118 = 35'b00000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8121 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8192 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8195 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.n7906_q = 2'b01;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8192 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8195 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.n7906_q = 2'b01;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8129 = 36'b000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8132 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8135 = 6'b000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8138 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8141 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8144 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8147 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8150 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6440_data = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6442_data = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8153 = 1'b0;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8156 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8159 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8162 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8165 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8168 = 8'b00000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8171 = 8'b00000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000001110011;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00001111110110011;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000001000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00000] = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b10001] = 32'b00000101000011000100001001101011;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b01001] = 32'b00000101000011000100001001101011;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b01111] = 32'b00000101000011000100001001101011;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00100] = 32'b00000000000000000000000000000000;

    // state 0
    PI_reset = 1'b1;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_reset <= 1'b0;
    end

    // state 2
    if (cycle == 1) begin
      PI_reset <= 1'b0;
    end

    // state 3
    if (cycle == 2) begin
      PI_reset <= 1'b0;
    end

    // state 4
    if (cycle == 3) begin
      PI_reset <= 1'b0;
    end

    // state 5
    if (cycle == 4) begin
      PI_reset <= 1'b0;
    end

    // state 6
    if (cycle == 5) begin
      PI_reset <= 1'b0;
    end

    // state 7
    if (cycle == 6) begin
      PI_reset <= 1'b0;
    end

    // state 8
    if (cycle == 7) begin
      PI_reset <= 1'b0;
    end

    // state 9
    if (cycle == 8) begin
      PI_reset <= 1'b0;
    end

    genclock <= cycle < 9;
    cycle <= cycle + 1;
  end
endmodule
