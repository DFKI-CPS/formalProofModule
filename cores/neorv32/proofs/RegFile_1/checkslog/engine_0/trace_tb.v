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
  reg [0:0] PI_reset;
  wire [0:0] PI_clock = clock;
  Formal_Proof_Module_Wrapper UUT (
    .reset(PI_reset),
    .clock(PI_clock)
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
    // UUT.pm.$auto$async2sync.\cc:101:execute$8403  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:101:execute$8439  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:110:execute$8425  = 1'b1;
    UUT.pm._zz_regFileCheck_regChange = 1024'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.pm.proofCtrl_firstFetch = 1'b0;
    UUT.pm.proofCtrl_postFetchCycles = 12'b000000000000;
    UUT.pm.proofCtrl_postReset = 1'b0;
    UUT.pm.proofCtrl_postResetCycles = 12'b000000000000;
    UUT.uut1.n1169_q = 1'b0;
    UUT.uut1.n1170_q = 1'b0;
    UUT.uut1.n1172_q = 1'b0;
    UUT.uut1.n1173_q = 1'b0;
    UUT.uut1.n1174_q = 1'b0;
    UUT.uut1.n1175_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1176_q = 5'b00000;
    UUT.uut1.n1177_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1178_q = 4'b0000;
    UUT.uut1.n1181_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1182_q = 4'b0000;
    UUT.uut1.n1183_q = 4'b0000;
    UUT.uut1.n1184_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1185_q = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_alu_inst.neorv32_cpu_cp_shifter_inst._witness_.anyinit_procdff_8136 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8005 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8008 = 12'b000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8011 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8014 = 25'b0000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8017 = 187'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8026 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8029 = 31'b0000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8032 = 11'b00000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8035 = 42'b000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8038 = 7'b0000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8041 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8044 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8047 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8050 = 10'b0000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8053 = 133'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8056 = 35'b00000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8059 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8130 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8133 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.n7900_q = 2'b01;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8130 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8133 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.n7900_q = 2'b00;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8067 = 36'b000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8070 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8073 = 6'b000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8076 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8079 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8082 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8085 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8088 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6434_data = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6436_data = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8091 = 1'b0;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8094 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8097 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8100 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8103 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8106 = 8'b00000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8109 = 8'b00000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b10000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b10000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00000] = 32'b00000000000000000000000000000000;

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

    genclock <= cycle < 5;
    cycle <= cycle + 1;
  end
endmodule
