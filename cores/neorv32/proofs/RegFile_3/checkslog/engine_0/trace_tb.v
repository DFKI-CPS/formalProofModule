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
    // UUT.pm.$auto$async2sync.\cc:101:execute$8410  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:101:execute$8440  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:110:execute$8426  = 1'b1;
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
    UUT.uut1.neorv32_cpu_alu_inst.neorv32_cpu_cp_shifter_inst._witness_.anyinit_procdff_8137 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8006 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8009 = 12'b000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8012 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8015 = 25'b0000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8018 = 187'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8027 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8030 = 31'b0000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8033 = 11'b00000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8036 = 42'b000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8039 = 7'b0000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8042 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8045 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8048 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8051 = 10'b0000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8054 = 133'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8057 = 35'b00000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8060 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8131 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8134 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.n7900_q = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8131 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8134 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.n7900_q = 2'b00;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8068 = 36'b000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8071 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8074 = 6'b000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8077 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8080 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8083 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8086 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8089 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6434_data = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6436_data = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8092 = 1'b0;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8095 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8098 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8101 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8104 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8107 = 8'b00000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8110 = 8'b00000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00000] = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b01001] = 32'b10000000000000000000000000000000;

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

    genclock <= cycle < 8;
    cycle <= cycle + 1;
  end
endmodule
