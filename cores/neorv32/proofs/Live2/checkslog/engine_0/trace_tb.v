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
    // UUT.pm.$auto$async2sync.\cc:101:execute$8746  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:101:execute$8782  = 1'b0;
    // UUT.pm.$auto$async2sync.\cc:110:execute$8786  = 1'b1;
    UUT.pm._witness_.anyinit_procdff_8326 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8329 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8332 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8335 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8338 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8341 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8344 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8347 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8350 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8353 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8356 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8359 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8362 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8365 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8368 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8371 = 32'b00000000000000000000000000000000;
    UUT.pm._witness_.anyinit_procdff_8374 = 3'b000;
    UUT.pm._witness_.anyinit_procdff_8377 = 3'b000;
    UUT.pm.fetchCheck_fullInstructionDone = 8'b00000000;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:101:execute$8612  = 1'b0;
    // UUT.pm.livenessCheck_1.$auto$async2sync.\cc:110:execute$8616  = 1'b1;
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
    UUT.uut1.neorv32_cpu_alu_inst.neorv32_cpu_cp_shifter_inst._witness_.anyinit_procdff_8320 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8189 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8192 = 12'b000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8195 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8198 = 25'b0000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8201 = 187'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8210 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8213 = 31'b0000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8216 = 11'b00000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8219 = 42'b000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8222 = 7'b0000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8225 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8228 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8231 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8234 = 10'b0000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8237 = 133'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8240 = 35'b00000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_control_inst._witness_.anyinit_procdff_8243 = 1'b0;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8314 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst._witness_.anyinit_procdff_8317 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.n7890_q = 2'b01;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8314 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst._witness_.anyinit_procdff_8317 = 2'b00;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.n7890_q = 2'b01;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8251 = 36'b000000000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8254 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8257 = 6'b000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8260 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8263 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8266 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8269 = 1'b0;
    UUT.uut1.neorv32_cpu_lsu_inst._witness_.anyinit_procdff_8272 = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6424_data = 32'b01000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.n6426_data = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8275 = 1'b0;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8278 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8281 = 26'b00000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8284 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8287 = 32'b00000000000000000000000000000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8290 = 8'b00000000;
    UUT.uut1.pmp_inst_true_neorv32_cpu_pmp_inst._witness_.anyinit_procdff_8293 = 8'b00000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000000000000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n1_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00001000100010011;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b1] = 17'b00000000000010000;
    UUT.uut1.neorv32_cpu_control_inst.prefetch_buffer_n2_prefetch_buffer_inst.fifo_mem[1'b0] = 17'b00000000000010000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00000] = 32'b00000000000000000000000000000000;
    UUT.uut1.neorv32_cpu_regfile_inst.reg_file[5'b00001] = 32'b10000000000000000000000000000000;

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
