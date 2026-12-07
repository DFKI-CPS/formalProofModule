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
    // UUT.pm.$auto$async2sync.\cc:101:execute$9069  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:110:execute$9055  = 1'b1;
    // UUT.pm.$auto$async2sync.\cc:110:execute$9061  = 1'b1;
    // UUT.pm.$auto$async2sync.\cc:110:execute$9067  = 1'b1;
    // UUT.pm.$auto$async2sync.\cc:110:execute$9073  = 1'b1;
    UUT.pm._witness_.anyinit_procdff_8742 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8745 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8748 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8751 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8754 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8757 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8760 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8763 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8766 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8769 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8772 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8775 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8778 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8781 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8784 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8787 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8790 = 3'b000;
    UUT.pm._witness_.anyinit_procdff_8793 = 3'b000;
    UUT.pm._zz_pcCheck_expected = 32'b00000000000000000000000000000000;
    UUT.pm._zz_regFileCheck_regChange = 1024'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.pm.fetchCheck_fullInstructionDone = 8'b00000000;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:101:execute$9025  = 1'b0;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:101:execute$9045  = 1'b0;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:110:execute$9017  = 1'b1;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:110:execute$9023  = 1'b1;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:110:execute$9029  = 1'b1;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:110:execute$9035  = 1'b1;
    UUT.pm.livenessCheck_1.postTrigger = 1'b0;
    UUT.pm.livenessCheck_1.postTriggerCycles = 32'b00000000000000000000000000000000;
    UUT.pm.livenessCheck_1.propWitnessed = 1'b0;
    UUT.pm.proofCtrl_firstFetch = 1'b0;
    UUT.pm.proofCtrl_postFetchCycles = 12'b000000000000;
    UUT.pm.proofCtrl_postReset = 1'b0;
    UUT.pm.proofCtrl_postResetCycles = 12'b000000000000;
    UUT.uut1.n1159_q = 1'b0;
    UUT.uut1.n1160_q = 1'b0;
    UUT.uut1.n1162_q = 1'b0;
    UUT.uut1.n1163_q = 1'b0;
    UUT.uut1.n1164_q = 1'b0;
    UUT.uut1.n1165_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1166_q = 5'b00000;
    UUT.uut1.n1167_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1168_q = 4'b0000;
    UUT.uut1.n1171_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1172_q = 4'b0000;
    UUT.uut1.n1173_q = 4'b0000;
    UUT.uut1.n1174_q = 32'b00000000000000000000000000000000;
    UUT.uut1.n1175_q = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_alu_inst.neorv32_cpu_cp_shifter_inst._witness_.anyinit_procdff_8736 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8605 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8608 = 12'b000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8611 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8614 = 25'b0000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8617 = 187'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8626 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8629 = 31'b0000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8632 = 11'b00000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8635 = 42'b000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8638 = 7'b0000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8641 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8644 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8647 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8650 = 10'b0000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8653 = 133'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8656 = 35'b00000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8659 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8730 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8733 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.n7890_q = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8730 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8733 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.n7890_q = 2'b00;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8667 = 36'b000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8670 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8673 = 6'b000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8676 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8679 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8682 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8685 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8688 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6424_data = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6426_data = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8691 = 1'b0;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8694 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8697 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8700 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8703 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8706 = 8'b00000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8709 = 8'b00000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00110000011110010;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b01000000000000001;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00000] = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b01111] = 32'b00000000000000000000000000000000;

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
      PI_reset <= 1'b1;
    end

    // state 9
    if (cycle == 8) begin
      PI_reset <= 1'b0;
    end

    genclock <= cycle < 9;
    cycle <= cycle + 1;
  end
endmodule
