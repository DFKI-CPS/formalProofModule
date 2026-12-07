`include "Formal_Proof_ModuleV2.sv"
`include "VexRiscv.v"

module Formal_Proof_Module_Wrapper (
	input         clock,
	input         reset,
);

	(* keep *) wire				iBus_cmd_ready = 1;
	(* keep *) wire				iBus_rsp_valid; // = 1;
	(* keep *) wire				iBus_cmd_valid;
	(* keep *) wire		[31:0]	iBus_cmd_payload_pc;
	(* keep *) wire				iBus_rsp_payload_error = 0;
	(* keep *) rand reg [31:0]	iBus_rsp_payload_inst;

	(* keep *) wire				dBus_cmd_ready = 1;
	(* keep *) wire				dBus_rsp_ready = 1;
	(* keep *) wire				dBus_rsp_error = 0;
	(* keep *) rand reg [31:0]	dBus_rsp_data;

	(* keep *) wire             timerInterrupt = 0;
	(* keep *) wire             externalInterrupt = 0;
	(* keep *) wire             softwareInterrupt = 0;

	reg fetchSig = 0;
	assign iBus_rsp_valid = fetchSig;
	always @(posedge clk) begin
		fetchSig <= (iBus_cmd_ready & iBus_cmd_valid);
	end


	wire      		     	fpmi_fetch;
	wire      	[31:0]   	fpmi_fetchedInstruction;
	wire     	[31:0]   	fpmi_fetchedPc;
	wire              		fpmi_execute;
	wire     	[31:0]   	fpmi_executedInstruction;
	// wire					vexNop;
	wire               		fpmi_trap;
	wire              		fpmi_nop;

	// assign fpmi_nop = (fpmi_trap | vexNop);


	wire					fpmi_halt;						// ?
	wire					fpmi_intr = 0;						// ?

	wire      [31:0]   		fpmi_executedPc;
	wire      [31:0]   		fpmi_pc_next;

	wire 	[4:0]    fpmi_rs1;
	wire	[4:0]    fpmi_rs2;
	wire	[31:0]   fpmi_rs1_data;
	wire	[31:0]   fpmi_rs2_data;
	wire	[4:0]    fpmi_rd;
	wire	[31:0]   fpmi_rd_data;

	wire 	[1023:0] fpmi_regs;


	wire [31:0] fpmi_mem_addr;
	wire [3:0] fpmi_mem_rsize;
	wire [3:0] fpmi_mem_wsize;
	wire [31:0] fpmi_mem_rdata;
	wire [31:0] fpmi_mem_wdata;

	wire [31:0]   csr_mtvec;


	Formal_Proof_ModuleV2 pm(
		.clk       (clock),
		.reset    (reset),

		.fpmi_fetch(fpmi_fetch),
		.fpmi_fetchedInstruction(fpmi_fetchedInstruction),
		.fpmi_fetchedPc(fpmi_fetchedPc),
		.fpmi_execute(fpmi_execute),
		.fpmi_executedInstruction(fpmi_executedInstruction),
		.fpmi_nop(fpmi_nop),
		.fpmi_trap(fpmi_trap),
		.fpmi_halt(fpmi_halt),
		.fpmi_intr(fpmi_intr),

		.fpmi_rs1(fpmi_rs1),
		.fpmi_rs2(fpmi_rs2),
		.fpmi_rs1_data(fpmi_rs1_data),
		.fpmi_rs2_data(fpmi_rs2_data),
		.fpmi_rd(fpmi_rd),
		.fpmi_rd_data(fpmi_rd_data),
		.fpmi_regs(fpmi_regs),

		// input      [31:0]   fpmi_csr_data,

		.fpmi_executedPc(fpmi_executedPc),
		.fpmi_pc_next(fpmi_pc_next),

		.fpmi_mem_addr(fpmi_mem_addr),
		.fpmi_mem_rsize(fpmi_mem_rsize),
		.fpmi_mem_wsize(fpmi_mem_wsize),
		.fpmi_mem_rdata(fpmi_mem_rdata),
		.fpmi_mem_wdata(fpmi_mem_wdata),

		.csr_mtvec(csr_mtvec),

		// input      [31:0]   csr_mtvec,
		// input      [31:0]   csr_mepc,
		// input      [31:0]   csr_mcause,
		// input      [31:0]   csr_mtval,
	);


	VexRiscv uut1 (
		.clk       (clock),
		.reset    (reset),
		
		.timerInterrupt(timerInterrupt),
		.externalInterrupt(externalInterrupt),
		.softwareInterrupt(softwareInterrupt),
		
		.iBus_cmd_ready(iBus_cmd_ready),
		.iBus_rsp_valid(iBus_rsp_valid),
		.iBus_cmd_valid(iBus_cmd_valid),
  		.iBus_rsp_payload_error(iBus_rsp_payload_error),
  		.iBus_rsp_payload_inst(iBus_rsp_payload_inst),
		.iBus_cmd_payload_pc(iBus_cmd_payload_pc),

		.dBus_cmd_ready(dBus_cmd_ready),
		.dBus_rsp_ready(dBus_rsp_ready),
  		.dBus_rsp_error(dBus_rsp_error),
  		.dBus_rsp_data(dBus_rsp_data),

		.fpmi_fetch(fpmi_fetch),
		.fpmi_fetchedInstruction(fpmi_fetchedInstruction),
		.fpmi_fetchedPc(fpmi_fetchedPc),
		.fpmi_execute(fpmi_execute),
		.fpmi_executedInstruction(fpmi_executedInstruction),
		.fpmi_nop(fpmi_nop),
		
		.fpmi_trap(fpmi_trap),
		.fpmi_halt(fpmi_halt),

		.fpmi_executedPc(fpmi_executedPc),
		.fpmi_pc_next(fpmi_pc_next),

		.fpmi_rs1(fpmi_rs1),
		.fpmi_rs2(fpmi_rs2),
		.fpmi_rs1_data(fpmi_rs1_data),
		.fpmi_rs2_data(fpmi_rs2_data),
		.fpmi_rd(fpmi_rd),
		.fpmi_rd_data(fpmi_rd_data),
		.fpmi_regs(fpmi_regs),

		.fpmi_mem_addr(fpmi_mem_addr),
		.fpmi_mem_rsize(fpmi_mem_rsize),
		.fpmi_mem_wsize(fpmi_mem_wsize),
		.fpmi_mem_rdata(fpmi_mem_rdata),
		.fpmi_mem_wdata(fpmi_mem_wdata),

		.fpmi_csr_mtvec(csr_mtvec),
	);

endmodule

