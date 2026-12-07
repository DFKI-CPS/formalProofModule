// Generator : SpinalHDL v1.8.1    git head : 2a7592004363e5b40ec43e1f122ed8641cd8965b
// Component : Formal_Proof_ModuleV2
// Git hash  : 5ea79da076423d461cd8ba3d8afaeb8fdc1c875c

`timescale 1ns/1ps

module Formal_Proof_ModuleV2 (
  input               fpmi_fetch,
  input      [31:0]   fpmi_fetchedInstruction,
  input      [31:0]   fpmi_fetchedPc,
  input               fpmi_execute,
  input      [31:0]   fpmi_executedInstruction,
  input      [31:0]   fpmi_executedPc,
  input               fpmi_nop,
  input               fpmi_trap,
  input               fpmi_halt,
  input               fpmi_intr,
  input      [4:0]    fpmi_rs1,
  input      [4:0]    fpmi_rs2,
  input      [31:0]   fpmi_rs1_data,
  input      [31:0]   fpmi_rs2_data,
  input      [4:0]    fpmi_rd,
  input      [31:0]   fpmi_rd_data,
  input      [31:0]   fpmi_csr_data,
  input      [31:0]   fpmi_pc_next,
  input      [31:0]   fpmi_mem_addr,
  input      [3:0]    fpmi_mem_rsize,
  input      [3:0]    fpmi_mem_wsize,
  input      [31:0]   fpmi_mem_rdata,
  input      [31:0]   fpmi_mem_wdata,
  input      [1023:0] fpmi_regs,
  input      [31:0]   csr_mtvec,
  input      [31:0]   csr_mepc,
  input      [31:0]   csr_mcause,
  input      [31:0]   csr_mtval,
  output              dbg_postReset,
  output     [11:0]   dbg_postResetCycles,
  output              dbg_firstFetch,
  output     [11:0]   dbg_postFetchCycles,
  input               reset,
  output reg          fetchCheck_valid,
  output     [7:0]    fetchCheck_insCount,
  output     [2:0]    fetchCheck_fetched,
  output     [2:0]    fetchCheck_popped,
  output reg          fetchCheck_fetchedExecuted,
  output     [31:0]   fetchCheck_expectedInstr,
  output     [31:0]   fetchCheck_expectedPc,
  output              regCheck_valid,
  output reg [2:0]    regCheck_errorNr,
  output              regFileCheck_valid,
  output reg [3:0]    regFileCheck_errorNr,
  output              regFileCheck_regChange,
  output              pcCheck_valid,
  output reg [1:0]    pcCheck_errorNr,
  output     [31:0]   pcCheck_expected,
  output              memCheck_valid,
  output reg [2:0]    memCheck_errorNr,
  output              exceptionCheck_valid,
  output reg [1:0]    exceptionCheck_errorNr,
  input               clk
);

  wire                livenessCheck_1_property_1;
  wire       [7:0]    isa_io_insNr;
  wire       [7:0]    isa_io_insType;
  wire       [4:0]    isa_io_rs1;
  wire       [4:0]    isa_io_rs2;
  wire       [4:0]    isa_io_rd;
  wire                isa_io_reg1Read;
  wire                isa_io_reg2Read;
  wire                isa_io_regWrite;
  wire       [31:0]   isa_io_regWrite_data;
  wire                isa_io_csrRead;
  wire                isa_io_csrWrite;
  wire       [11:0]   isa_io_csr;
  wire       [31:0]   isa_io_csrWrite_data;
  wire                isa_io_memActive;
  wire       [31:0]   isa_io_memAddress;
  wire                isa_io_memAddressMisaligned;
  wire                isa_io_memWrite;
  wire       [1:0]    isa_io_memSize;
  wire       [31:0]   isa_io_memWrite_data;
  wire                isa_io_jump;
  wire       [31:0]   isa_io_jumpAddress;
  wire                isa_io_jumpCond;
  wire                isa_io_trap;
  wire       [4:0]    isa_io_exception;
  wire       [31:0]   livenessCheck_1_cycles;
  wire                livenessCheck_1_valid;
  reg        [31:0]   _zz__zz_fetchCheck_valid_16;
  reg        [31:0]   _zz__zz_fetchCheck_valid_17;
  wire       [10:0]   _zz_when_Formal_Proof_Module_l1107;
  wire       [10:0]   _zz_when_Formal_Proof_Module_l1121;
  wire       [10:0]   _zz_when_Formal_Proof_Module_l1127;
  wire       [31:0]   _zz_when_Formal_Proof_Module_l1165;
  wire       [31:0]   _zz__zz_pcCheck_expected;
  wire       [31:0]   _zz__zz_pcCheck_expected_1;
  reg                 proofCtrl_postReset;
  reg        [11:0]   proofCtrl_postResetCycles;
  reg                 proofCtrl_firstFetch;
  reg        [11:0]   proofCtrl_postFetchCycles;
  reg        [7:0]    fetchCheck_fullInstructionDone;
  reg        [31:0]   _zz_fetchCheck_valid;
  reg        [31:0]   _zz_fetchCheck_valid_1;
  reg        [31:0]   _zz_fetchCheck_valid_2;
  reg        [31:0]   _zz_fetchCheck_valid_3;
  reg        [31:0]   _zz_fetchCheck_valid_4;
  reg        [31:0]   _zz_fetchCheck_valid_5;
  reg        [31:0]   _zz_fetchCheck_valid_6;
  reg        [31:0]   _zz_fetchCheck_valid_7;
  reg        [31:0]   _zz_fetchCheck_valid_8;
  reg        [31:0]   _zz_fetchCheck_valid_9;
  reg        [31:0]   _zz_fetchCheck_valid_10;
  reg        [31:0]   _zz_fetchCheck_valid_11;
  reg        [31:0]   _zz_fetchCheck_valid_12;
  reg        [31:0]   _zz_fetchCheck_valid_13;
  reg        [31:0]   _zz_fetchCheck_valid_14;
  reg        [31:0]   _zz_fetchCheck_valid_15;
  reg        [2:0]    _zz_fetchCheck_fetched;
  reg        [2:0]    _zz_fetchCheck_popped;
  wire       [31:0]   _zz_fetchCheck_valid_16;
  wire       [31:0]   _zz_fetchCheck_valid_17;
  wire       [7:0]    _zz_1;
  wire       [7:0]    _zz_2;
  wire                when_Formal_Proof_Module_l996;
  wire                when_Formal_Proof_Module_l1001;
  wire                when_Formal_Proof_Module_l1038;
  wire                when_Formal_Proof_Module_l1041;
  wire                when_Formal_Proof_Module_l1045;
  wire                when_Formal_Proof_Module_l1051;
  wire                when_Formal_Proof_Module_l1056;
  reg        [1023:0] _zz_regFileCheck_regChange;
  wire                when_Formal_Proof_Module_l1080;
  wire                when_Formal_Proof_Module_l1086;
  wire                when_Formal_Proof_Module_l1093;
  wire                when_Formal_Proof_Module_l1100;
  wire                when_Formal_Proof_Module_l1107;
  wire                when_Formal_Proof_Module_l1114;
  wire                when_Formal_Proof_Module_l1121;
  wire                when_Formal_Proof_Module_l1127;
  reg        [31:0]   _zz_pcCheck_expected;
  wire                when_Formal_Proof_Module_l1149;
  wire                when_Formal_Proof_Module_l1155;
  wire                when_Formal_Proof_Module_l1160;
  wire                when_Formal_Proof_Module_l1165;
  wire                when_Formal_Proof_Module_l1195;
  wire                when_Formal_Proof_Module_l1196;
  wire                when_Formal_Proof_Module_l1200;
  wire                when_Formal_Proof_Module_l1223;
  wire                when_Formal_Proof_Module_l1224;
  wire                when_Formal_Proof_Module_l1227;
  wire                when_Formal_Proof_Module_l1230;
  wire                when_Formal_Proof_Module_l1233;
  wire                when_Formal_Proof_Module_l1236;
  wire                when_Formal_Proof_Module_l1240;
  wire                when_Formal_Proof_Module_l1241;
  wire                when_Formal_Proof_Module_l1244;
  wire                when_Formal_Proof_Module_l1247;
  wire                when_Formal_Proof_Module_l1250;
  wire                when_Formal_Proof_Module_l1254;
  wire                when_Formal_Proof_Module_l1255;
  wire                when_Formal_Proof_Module_l1258;
  wire                when_Formal_Proof_Module_l1263;
  wire                when_Formal_Proof_Module_l1277;
  wire                when_Formal_Proof_Module_l1278;
  wire                when_Formal_Proof_Module_l1282;
  wire                when_Formal_Proof_Module_l1283;
  wire                when_Formal_Proof_Module_l1287;
  wire                when_Formal_Proof_Module_l1288;
  wire                when_Formal_Proof_Module_l1294;
  wire                when_Formal_Proof_Module_l1310;
  wire                when_Formal_Proof_Module_l1313;

  assign _zz_when_Formal_Proof_Module_l1107 = (isa_io_rd * 6'h20);
  assign _zz_when_Formal_Proof_Module_l1121 = (isa_io_rs1 * 6'h20);
  assign _zz_when_Formal_Proof_Module_l1127 = (isa_io_rs2 * 6'h20);
  assign _zz_when_Formal_Proof_Module_l1165 = (_zz_pcCheck_expected + 32'h00000004);
  assign _zz__zz_pcCheck_expected = _zz__zz_pcCheck_expected_1;
  assign _zz__zz_pcCheck_expected_1 = ({2'd0,csr_mtvec[31 : 2]} <<< 2);
  Formal_ISA isa (
    .io_instruction          (fpmi_executedInstruction[31:0]), //i
    .io_pc                   (fpmi_executedPc[31:0]         ), //i
    .io_rs1_data             (fpmi_rs1_data[31:0]           ), //i
    .io_rs2_data             (fpmi_rs2_data[31:0]           ), //i
    .io_memRead_data         (fpmi_mem_rdata[31:0]          ), //i
    .io_insNr                (isa_io_insNr[7:0]             ), //o
    .io_insType              (isa_io_insType[7:0]           ), //o
    .io_rs1                  (isa_io_rs1[4:0]               ), //o
    .io_rs2                  (isa_io_rs2[4:0]               ), //o
    .io_rd                   (isa_io_rd[4:0]                ), //o
    .io_reg1Read             (isa_io_reg1Read               ), //o
    .io_reg2Read             (isa_io_reg2Read               ), //o
    .io_regWrite             (isa_io_regWrite               ), //o
    .io_regWrite_data        (isa_io_regWrite_data[31:0]    ), //o
    .io_csr_data             (fpmi_csr_data[31:0]           ), //i
    .io_csr_mepc             (csr_mepc[31:0]                ), //i
    .io_csrRead              (isa_io_csrRead                ), //o
    .io_csrWrite             (isa_io_csrWrite               ), //o
    .io_csr                  (isa_io_csr[11:0]              ), //o
    .io_csrWrite_data        (isa_io_csrWrite_data[31:0]    ), //o
    .io_memActive            (isa_io_memActive              ), //o
    .io_memAddress           (isa_io_memAddress[31:0]       ), //o
    .io_memAddressMisaligned (isa_io_memAddressMisaligned   ), //o
    .io_memWrite             (isa_io_memWrite               ), //o
    .io_memSize              (isa_io_memSize[1:0]           ), //o
    .io_memWrite_data        (isa_io_memWrite_data[31:0]    ), //o
    .io_jump                 (isa_io_jump                   ), //o
    .io_jumpAddress          (isa_io_jumpAddress[31:0]      ), //o
    .io_jumpCond             (isa_io_jumpCond               ), //o
    .io_trap                 (isa_io_trap                   ), //o
    .io_exception            (isa_io_exception[4:0]         )  //o
  );
  LivenessCheck livenessCheck_1 (
    .trigger    (fpmi_fetch                  ), //i
    .property_1 (livenessCheck_1_property_1  ), //i
    .active     (1'b1                        ), //i
    .restart    (reset                       ), //i
    .cycles     (livenessCheck_1_cycles[31:0]), //o
    .valid      (livenessCheck_1_valid       ), //o
    .clk        (clk                         )  //i
  );
  initial begin
    assume((proofCtrl_postReset == 1'b0)); // Formal_Proof_Module.scala:L919
    assume((proofCtrl_postResetCycles == 12'h0)); // Formal_Proof_Module.scala:L920
    assume((proofCtrl_firstFetch == 1'b0)); // Formal_Proof_Module.scala:L921
    assume((proofCtrl_postFetchCycles == 12'h0)); // Formal_Proof_Module.scala:L922
    assume((_zz_fetchCheck_valid == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_1 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_2 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_3 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_4 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_5 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_6 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_7 == 32'h0)); // Formal_Proof_Module.scala:L971
    assume((_zz_fetchCheck_valid_8 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_9 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_10 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_11 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_12 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_13 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_14 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_valid_15 == 32'h0)); // Formal_Proof_Module.scala:L974
    assume((_zz_fetchCheck_fetched == 3'b000)); // Formal_Proof_Module.scala:L978
    assume((_zz_fetchCheck_popped == 3'b000)); // Formal_Proof_Module.scala:L983
    assume((fetchCheck_fullInstructionDone == 8'h0)); // Formal_Proof_Module.scala:L984
    assume(reset); // Formal_Proof_Module.scala:L1326
  end

  always @(*) begin
    case(_zz_fetchCheck_popped)
      3'b000 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_8;
      end
      3'b001 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_1;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_9;
      end
      3'b010 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_2;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_10;
      end
      3'b011 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_3;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_11;
      end
      3'b100 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_4;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_12;
      end
      3'b101 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_5;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_13;
      end
      3'b110 : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_6;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_14;
      end
      default : begin
        _zz__zz_fetchCheck_valid_16 = _zz_fetchCheck_valid_7;
        _zz__zz_fetchCheck_valid_17 = _zz_fetchCheck_valid_15;
      end
    endcase
  end

  assign dbg_postReset = proofCtrl_postReset;
  assign dbg_postResetCycles = proofCtrl_postResetCycles;
  assign dbg_firstFetch = proofCtrl_firstFetch;
  assign dbg_postFetchCycles = proofCtrl_postFetchCycles;
  assign fetchCheck_fetched = _zz_fetchCheck_fetched;
  assign fetchCheck_popped = _zz_fetchCheck_popped;
  assign _zz_fetchCheck_valid_16 = _zz__zz_fetchCheck_valid_16;
  assign fetchCheck_expectedInstr = _zz_fetchCheck_valid_16;
  assign _zz_fetchCheck_valid_17 = _zz__zz_fetchCheck_valid_17;
  assign fetchCheck_expectedPc = _zz_fetchCheck_valid_17;
  assign _zz_1 = ({7'd0,1'b1} <<< _zz_fetchCheck_fetched);
  assign _zz_2 = ({7'd0,1'b1} <<< _zz_fetchCheck_fetched);
  assign when_Formal_Proof_Module_l996 = (((! proofCtrl_postReset) && (_zz_fetchCheck_popped < 3'b000)) && ((fpmi_nop || fpmi_execute) || fpmi_trap));
  always @(*) begin
    if(when_Formal_Proof_Module_l996) begin
      fetchCheck_valid = 1'b1;
    end else begin
      fetchCheck_valid = ((! fpmi_execute) || ((fpmi_executedInstruction == _zz_fetchCheck_valid_16) && (fpmi_executedPc == _zz_fetchCheck_valid_17)));
    end
  end

  always @(*) begin
    if(when_Formal_Proof_Module_l996) begin
      fetchCheck_fetchedExecuted = 1'b0;
    end else begin
      fetchCheck_fetchedExecuted = (((fpmi_execute || fpmi_nop) && fetchCheck_valid) && proofCtrl_firstFetch);
    end
  end

  assign when_Formal_Proof_Module_l1001 = (proofCtrl_firstFetch && (fpmi_nop || fpmi_execute));
  assign fetchCheck_insCount = fetchCheck_fullInstructionDone;
  always @(*) begin
    regCheck_errorNr = 3'b000;
    if(fpmi_execute) begin
      if(isa_io_regWrite) begin
        if(when_Formal_Proof_Module_l1038) begin
          regCheck_errorNr = 3'b001;
        end
        if(when_Formal_Proof_Module_l1041) begin
          regCheck_errorNr = 3'b010;
        end
      end else begin
        if(when_Formal_Proof_Module_l1045) begin
          regCheck_errorNr = 3'b011;
        end
      end
      if(isa_io_reg1Read) begin
        if(when_Formal_Proof_Module_l1051) begin
          regCheck_errorNr = 3'b100;
        end
      end
      if(isa_io_reg2Read) begin
        if(when_Formal_Proof_Module_l1056) begin
          regCheck_errorNr = 3'b101;
        end
      end
    end
  end

  assign when_Formal_Proof_Module_l1038 = (isa_io_rd != fpmi_rd);
  assign when_Formal_Proof_Module_l1041 = ((isa_io_regWrite_data != fpmi_rd_data) && (isa_io_rd != 5'h0));
  assign when_Formal_Proof_Module_l1045 = ((fpmi_rd != 5'h0) || (fpmi_rd_data != 32'h0));
  assign when_Formal_Proof_Module_l1051 = (isa_io_rs1 != fpmi_rs1);
  assign when_Formal_Proof_Module_l1056 = (isa_io_rs2 != fpmi_rs2);
  assign regCheck_valid = ((regCheck_errorNr == 3'b000) || (! proofCtrl_postReset));
  always @(*) begin
    regFileCheck_errorNr = 4'b0000;
    if(when_Formal_Proof_Module_l1086) begin
      regFileCheck_errorNr = 4'b0001;
    end
    if(when_Formal_Proof_Module_l1093) begin
      regFileCheck_errorNr = 4'b0010;
    end
    if(when_Formal_Proof_Module_l1100) begin
      regFileCheck_errorNr = 4'b0011;
    end
    if(when_Formal_Proof_Module_l1107) begin
      regFileCheck_errorNr = 4'b0100;
    end
    if(when_Formal_Proof_Module_l1114) begin
      regFileCheck_errorNr = 4'b0101;
    end
    if(when_Formal_Proof_Module_l1121) begin
      regFileCheck_errorNr = 4'b0110;
    end
    if(when_Formal_Proof_Module_l1127) begin
      regFileCheck_errorNr = 4'b0111;
    end
  end

  assign regFileCheck_regChange = ((_zz_regFileCheck_regChange != fpmi_regs) && (! reset));
  assign when_Formal_Proof_Module_l1080 = ((fpmi_fetch && (! proofCtrl_firstFetch)) || fpmi_execute);
  assign when_Formal_Proof_Module_l1086 = (proofCtrl_firstFetch && (fpmi_regs[31 : 0] != 32'h0));
  assign when_Formal_Proof_Module_l1093 = (((! isa_io_regWrite) && proofCtrl_firstFetch) && regFileCheck_regChange);
  assign when_Formal_Proof_Module_l1100 = ((fpmi_execute && (! isa_io_regWrite)) && regFileCheck_regChange);
  assign when_Formal_Proof_Module_l1107 = ((((fpmi_execute && isa_io_regWrite) && (isa_io_rd == 5'h0)) && (isa_io_rd != 5'h0)) && (fpmi_regs[_zz_when_Formal_Proof_Module_l1107 +: 32] != isa_io_regWrite_data));
  assign when_Formal_Proof_Module_l1114 = (((fpmi_execute && isa_io_regWrite) && (5'h0 != isa_io_rd)) && (fpmi_regs[31 : 0] != _zz_regFileCheck_regChange[31 : 0]));
  assign when_Formal_Proof_Module_l1121 = (((fpmi_execute && (isa_io_rs1 == 5'h0)) && isa_io_reg1Read) && (fpmi_rs1_data != _zz_regFileCheck_regChange[_zz_when_Formal_Proof_Module_l1121 +: 32]));
  assign when_Formal_Proof_Module_l1127 = (((fpmi_execute && (isa_io_rs2 == 5'h0)) && isa_io_reg2Read) && (fpmi_rs2_data != _zz_regFileCheck_regChange[_zz_when_Formal_Proof_Module_l1127 +: 32]));
  assign regFileCheck_valid = ((regFileCheck_errorNr == 4'b0000) || (! proofCtrl_postReset));
  assign when_Formal_Proof_Module_l1149 = ((! proofCtrl_firstFetch) && fpmi_fetch);
  always @(*) begin
    pcCheck_errorNr = 2'b00;
    if(fpmi_execute) begin
      if(when_Formal_Proof_Module_l1155) begin
        pcCheck_errorNr = 2'b01;
      end
      if(isa_io_jump) begin
        if(when_Formal_Proof_Module_l1160) begin
          pcCheck_errorNr = 2'b10;
        end
      end else begin
        if(when_Formal_Proof_Module_l1165) begin
          pcCheck_errorNr = 2'b10;
        end
      end
    end
  end

  assign when_Formal_Proof_Module_l1155 = (fpmi_executedPc != _zz_pcCheck_expected);
  assign when_Formal_Proof_Module_l1160 = (fpmi_pc_next != isa_io_jumpAddress);
  assign when_Formal_Proof_Module_l1165 = (fpmi_pc_next != _zz_when_Formal_Proof_Module_l1165);
  assign pcCheck_valid = ((pcCheck_errorNr == 2'b00) || (! proofCtrl_postReset));
  assign pcCheck_expected = _zz_pcCheck_expected;
  always @(*) begin
    memCheck_errorNr = 3'b000;
    if(when_Formal_Proof_Module_l1195) begin
      if(when_Formal_Proof_Module_l1196) begin
        memCheck_errorNr = 3'b001;
      end
      if(isa_io_memWrite) begin
        if(when_Formal_Proof_Module_l1200) begin
          memCheck_errorNr = 3'b010;
        end
        if(when_Formal_Proof_Module_l1223) begin
          if(when_Formal_Proof_Module_l1224) begin
            memCheck_errorNr = 3'b011;
          end
          if(when_Formal_Proof_Module_l1227) begin
            memCheck_errorNr = 3'b100;
          end
          if(when_Formal_Proof_Module_l1230) begin
            memCheck_errorNr = 3'b100;
          end
          if(when_Formal_Proof_Module_l1233) begin
            memCheck_errorNr = 3'b100;
          end
          if(when_Formal_Proof_Module_l1236) begin
            memCheck_errorNr = 3'b100;
          end
        end
        if(when_Formal_Proof_Module_l1240) begin
          if(when_Formal_Proof_Module_l1241) begin
            memCheck_errorNr = 3'b011;
          end
          if(when_Formal_Proof_Module_l1244) begin
            memCheck_errorNr = 3'b100;
          end
          if(when_Formal_Proof_Module_l1247) begin
            memCheck_errorNr = 3'b100;
          end
          if(when_Formal_Proof_Module_l1250) begin
            memCheck_errorNr = 3'b100;
          end
        end
        if(when_Formal_Proof_Module_l1254) begin
          if(when_Formal_Proof_Module_l1255) begin
            memCheck_errorNr = 3'b011;
          end
          if(when_Formal_Proof_Module_l1258) begin
            memCheck_errorNr = 3'b100;
          end
        end
      end else begin
        if(when_Formal_Proof_Module_l1263) begin
          memCheck_errorNr = 3'b010;
        end
        if(when_Formal_Proof_Module_l1277) begin
          if(when_Formal_Proof_Module_l1278) begin
            memCheck_errorNr = 3'b011;
          end
        end
        if(when_Formal_Proof_Module_l1282) begin
          if(when_Formal_Proof_Module_l1283) begin
            memCheck_errorNr = 3'b011;
          end
        end
        if(when_Formal_Proof_Module_l1287) begin
          if(when_Formal_Proof_Module_l1288) begin
            memCheck_errorNr = 3'b011;
          end
        end
      end
    end else begin
      if(when_Formal_Proof_Module_l1294) begin
        memCheck_errorNr = 3'b101;
      end
    end
  end

  assign when_Formal_Proof_Module_l1195 = (fpmi_execute && isa_io_memActive);
  assign when_Formal_Proof_Module_l1196 = (isa_io_memAddress != fpmi_mem_addr);
  assign when_Formal_Proof_Module_l1200 = (fpmi_mem_rsize != 4'b0000);
  assign when_Formal_Proof_Module_l1223 = (isa_io_memSize == 2'b01);
  assign when_Formal_Proof_Module_l1224 = (! ((((fpmi_mem_wsize == 4'b0001) || (fpmi_mem_wsize == 4'b0010)) || (fpmi_mem_wsize == 4'b0100)) || (fpmi_mem_wsize == 4'b1000)));
  assign when_Formal_Proof_Module_l1227 = ((fpmi_mem_wsize == 4'b0001) && (fpmi_mem_wdata[7 : 0] != isa_io_memWrite_data[7 : 0]));
  assign when_Formal_Proof_Module_l1230 = ((fpmi_mem_wsize == 4'b0010) && (fpmi_mem_wdata[15 : 8] != isa_io_memWrite_data[7 : 0]));
  assign when_Formal_Proof_Module_l1233 = ((fpmi_mem_wsize == 4'b0010) && (fpmi_mem_wdata[23 : 16] != isa_io_memWrite_data[7 : 0]));
  assign when_Formal_Proof_Module_l1236 = ((fpmi_mem_wsize == 4'b0010) && (fpmi_mem_wdata[31 : 24] != isa_io_memWrite_data[7 : 0]));
  assign when_Formal_Proof_Module_l1240 = (isa_io_memSize == 2'b10);
  assign when_Formal_Proof_Module_l1241 = (! (((fpmi_mem_wsize == 4'b0011) || (fpmi_mem_wsize == 4'b0110)) || (fpmi_mem_wsize == 4'b1100)));
  assign when_Formal_Proof_Module_l1244 = ((fpmi_mem_wsize == 4'b0011) && (fpmi_mem_wdata[15 : 0] != isa_io_memWrite_data[15 : 0]));
  assign when_Formal_Proof_Module_l1247 = ((fpmi_mem_wsize == 4'b0110) && (fpmi_mem_wdata[23 : 8] != isa_io_memWrite_data[15 : 0]));
  assign when_Formal_Proof_Module_l1250 = ((fpmi_mem_wsize == 4'b1100) && (fpmi_mem_wdata[31 : 16] != isa_io_memWrite_data[15 : 0]));
  assign when_Formal_Proof_Module_l1254 = (isa_io_memSize == 2'b11);
  assign when_Formal_Proof_Module_l1255 = (! (fpmi_mem_wsize == 4'b1111));
  assign when_Formal_Proof_Module_l1258 = (fpmi_mem_wdata != isa_io_memWrite_data);
  assign when_Formal_Proof_Module_l1263 = (fpmi_mem_wsize != 4'b0000);
  assign when_Formal_Proof_Module_l1277 = (isa_io_memSize == 2'b01);
  assign when_Formal_Proof_Module_l1278 = (! ((((fpmi_mem_rsize == 4'b0001) || (fpmi_mem_rsize == 4'b0010)) || (fpmi_mem_rsize == 4'b0100)) || (fpmi_mem_rsize == 4'b1000)));
  assign when_Formal_Proof_Module_l1282 = (isa_io_memSize == 2'b10);
  assign when_Formal_Proof_Module_l1283 = (! (((fpmi_mem_rsize == 4'b0011) || (fpmi_mem_rsize == 4'b0110)) || (fpmi_mem_rsize == 4'b1100)));
  assign when_Formal_Proof_Module_l1287 = (isa_io_memSize == 2'b11);
  assign when_Formal_Proof_Module_l1288 = (! (fpmi_mem_rsize == 4'b1111));
  assign when_Formal_Proof_Module_l1294 = (fpmi_execute && isa_io_memActive);
  assign memCheck_valid = ((memCheck_errorNr == 3'b000) || (! proofCtrl_postReset));
  always @(*) begin
    exceptionCheck_errorNr = 2'b00;
    if(when_Formal_Proof_Module_l1310) begin
      exceptionCheck_errorNr = 2'b01;
    end
    if(when_Formal_Proof_Module_l1313) begin
      exceptionCheck_errorNr = 2'b10;
    end
  end

  assign when_Formal_Proof_Module_l1310 = (fpmi_execute && (isa_io_exception != 5'h0));
  assign when_Formal_Proof_Module_l1313 = (fpmi_trap && (isa_io_trap == 1'b0));
  assign exceptionCheck_valid = ((exceptionCheck_errorNr == 2'b00) || (! proofCtrl_postReset));
  assign livenessCheck_1_property_1 = ((fpmi_execute || fpmi_trap) || fpmi_nop);
  always @(posedge clk) begin
    if(fpmi_fetch) begin
      proofCtrl_firstFetch <= 1'b1;
    end
    if(reset) begin
      proofCtrl_postReset <= 1'b1;
      proofCtrl_postResetCycles <= 12'h001;
      proofCtrl_firstFetch <= 1'b0;
      proofCtrl_postFetchCycles <= 12'h0;
    end else begin
      if(proofCtrl_postReset) begin
        proofCtrl_postResetCycles <= (proofCtrl_postResetCycles + 12'h001);
      end
      if(proofCtrl_firstFetch) begin
        proofCtrl_postFetchCycles <= (proofCtrl_postFetchCycles + 12'h001);
      end
    end
    if(fetchCheck_fetchedExecuted) begin
      fetchCheck_fullInstructionDone <= (fetchCheck_fullInstructionDone + 8'h01);
    end
    if(when_Formal_Proof_Module_l1080) begin
      _zz_regFileCheck_regChange <= fpmi_regs;
    end
    if(when_Formal_Proof_Module_l1149) begin
      _zz_pcCheck_expected <= fpmi_fetchedPc;
    end
    if(fpmi_execute) begin
      if(isa_io_jump) begin
        _zz_pcCheck_expected <= isa_io_jumpAddress;
      end else begin
        _zz_pcCheck_expected <= (_zz_pcCheck_expected + 32'h00000004);
      end
    end else begin
      if(fpmi_trap) begin
        _zz_pcCheck_expected <= _zz__zz_pcCheck_expected;
      end
    end
  end

  always @(posedge clk or posedge reset) begin
    if(reset) begin
      _zz_fetchCheck_valid <= 32'h0;
      _zz_fetchCheck_valid_1 <= 32'h0;
      _zz_fetchCheck_valid_2 <= 32'h0;
      _zz_fetchCheck_valid_3 <= 32'h0;
      _zz_fetchCheck_valid_4 <= 32'h0;
      _zz_fetchCheck_valid_5 <= 32'h0;
      _zz_fetchCheck_valid_6 <= 32'h0;
      _zz_fetchCheck_valid_7 <= 32'h0;
      _zz_fetchCheck_valid_8 <= 32'h0;
      _zz_fetchCheck_valid_9 <= 32'h0;
      _zz_fetchCheck_valid_10 <= 32'h0;
      _zz_fetchCheck_valid_11 <= 32'h0;
      _zz_fetchCheck_valid_12 <= 32'h0;
      _zz_fetchCheck_valid_13 <= 32'h0;
      _zz_fetchCheck_valid_14 <= 32'h0;
      _zz_fetchCheck_valid_15 <= 32'h0;
      _zz_fetchCheck_fetched <= 3'b000;
      _zz_fetchCheck_popped <= 3'b000;
    end else begin
      if(fpmi_fetch) begin
        if(_zz_1[0]) begin
          _zz_fetchCheck_valid <= fpmi_fetchedInstruction;
        end
        if(_zz_1[1]) begin
          _zz_fetchCheck_valid_1 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[2]) begin
          _zz_fetchCheck_valid_2 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[3]) begin
          _zz_fetchCheck_valid_3 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[4]) begin
          _zz_fetchCheck_valid_4 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[5]) begin
          _zz_fetchCheck_valid_5 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[6]) begin
          _zz_fetchCheck_valid_6 <= fpmi_fetchedInstruction;
        end
        if(_zz_1[7]) begin
          _zz_fetchCheck_valid_7 <= fpmi_fetchedInstruction;
        end
        if(_zz_2[0]) begin
          _zz_fetchCheck_valid_8 <= fpmi_fetchedPc;
        end
        if(_zz_2[1]) begin
          _zz_fetchCheck_valid_9 <= fpmi_fetchedPc;
        end
        if(_zz_2[2]) begin
          _zz_fetchCheck_valid_10 <= fpmi_fetchedPc;
        end
        if(_zz_2[3]) begin
          _zz_fetchCheck_valid_11 <= fpmi_fetchedPc;
        end
        if(_zz_2[4]) begin
          _zz_fetchCheck_valid_12 <= fpmi_fetchedPc;
        end
        if(_zz_2[5]) begin
          _zz_fetchCheck_valid_13 <= fpmi_fetchedPc;
        end
        if(_zz_2[6]) begin
          _zz_fetchCheck_valid_14 <= fpmi_fetchedPc;
        end
        if(_zz_2[7]) begin
          _zz_fetchCheck_valid_15 <= fpmi_fetchedPc;
        end
        _zz_fetchCheck_fetched <= (_zz_fetchCheck_fetched + 3'b001);
      end
      if(when_Formal_Proof_Module_l996) begin
        _zz_fetchCheck_popped <= (_zz_fetchCheck_popped + 3'b001);
      end else begin
        if(when_Formal_Proof_Module_l1001) begin
          _zz_fetchCheck_popped <= (_zz_fetchCheck_popped + 3'b001);
        end
      end
    end
  end

  always @(posedge clk) begin
    assume((isa_io_insNr != 8'h27)); // Formal_Proof_Module.scala:L1329
    assume((isa_io_insNr != 8'h28)); // Formal_Proof_Module.scala:L1330
    cover(((! reset) && fpmi_fetch)); // Formal_Proof_Module.scala:L1415
    cover(((! reset) && fpmi_execute)); // Formal_Proof_Module.scala:L1416
    cover(((! reset) && fpmi_nop)); // Formal_Proof_Module.scala:L1417
    cover(((! reset) && fpmi_trap)); // Formal_Proof_Module.scala:L1418
  end


endmodule

module LivenessCheck (
  input               trigger,
  input               property_1,
  input               active,
  input               restart,
  output     [31:0]   cycles,
  output              valid,
  input               clk
);

  reg                 postTrigger;
  reg        [31:0]   postTriggerCycles;
  reg                 propWitnessed;
  wire                when_Formal_Proof_Module_l48;
  wire                when_Formal_Proof_Module_l53;
  wire                when_Formal_Proof_Module_l63;

  initial begin
    assume((! postTrigger)); // Formal_Proof_Module.scala:L28
    assume((postTriggerCycles == 32'h0)); // Formal_Proof_Module.scala:L29
    assume((! propWitnessed)); // Formal_Proof_Module.scala:L30
  end

  assign cycles = postTriggerCycles;
  assign valid = (property_1 || propWitnessed);
  assign when_Formal_Proof_Module_l48 = (postTrigger || trigger);
  assign when_Formal_Proof_Module_l53 = (postTrigger && property_1);
  assign when_Formal_Proof_Module_l63 = (32'h00000005 <= postTriggerCycles);
  always @(posedge clk) begin
    if(restart) begin
      postTrigger <= 1'b0;
      postTriggerCycles <= 32'h0;
    end else begin
      if(trigger) begin
        postTrigger <= 1'b1;
      end
      if(active) begin
        if(when_Formal_Proof_Module_l48) begin
          postTriggerCycles <= (postTriggerCycles + 32'h00000001);
        end
      end
      if(when_Formal_Proof_Module_l53) begin
        propWitnessed <= 1'b1;
      end
    end
  end

  always @(posedge clk) begin
    cover(trigger); // Formal_Proof_Module.scala:L58
    cover((32'h00000005 <= postTriggerCycles)); // Formal_Proof_Module.scala:L59
    cover(valid); // Formal_Proof_Module.scala:L60
    cover(((32'h00000005 <= postTriggerCycles) && valid)); // Formal_Proof_Module.scala:L61
    if(when_Formal_Proof_Module_l63) begin
      assert(valid); // Formal_Proof_Module.scala:L64
    end
  end


endmodule

module Formal_ISA (
  input      [31:0]   io_instruction,
  input      [31:0]   io_pc,
  input      [31:0]   io_rs1_data,
  input      [31:0]   io_rs2_data,
  input      [31:0]   io_memRead_data,
  output reg [7:0]    io_insNr,
  output reg [7:0]    io_insType,
  output reg [4:0]    io_rs1,
  output reg [4:0]    io_rs2,
  output reg [4:0]    io_rd,
  output reg          io_reg1Read,
  output reg          io_reg2Read,
  output reg          io_regWrite,
  output reg [31:0]   io_regWrite_data,
  input      [31:0]   io_csr_data,
  input      [31:0]   io_csr_mepc,
  output reg          io_csrRead,
  output reg          io_csrWrite,
  output reg [11:0]   io_csr,
  output reg [31:0]   io_csrWrite_data,
  output reg          io_memActive,
  output reg [31:0]   io_memAddress,
  output              io_memAddressMisaligned,
  output reg          io_memWrite,
  output reg [1:0]    io_memSize,
  output reg [31:0]   io_memWrite_data,
  output reg          io_jump,
  output reg [31:0]   io_jumpAddress,
  output reg          io_jumpCond,
  output reg          io_trap,
  output reg [4:0]    io_exception
);

  wire       [20:0]   _zz_instruction_IImm;
  wire       [0:0]    _zz_instruction_IImm_1;
  wire       [19:0]   _zz_instruction_BImm;
  wire       [0:0]    _zz_instruction_BImm_1;
  wire       [20:0]   _zz_instruction_SImm;
  wire       [0:0]    _zz_instruction_SImm_1;
  wire       [31:0]   _zz_instruction_JImm;
  wire       [20:0]   _zz_instruction_JImm_1;
  wire       [31:0]   _zz_io_regWrite_data;
  wire       [31:0]   _zz_when_Formal_Proof_Module_l216;
  wire       [31:0]   _zz_when_Formal_Proof_Module_l216_1;
  wire       [31:0]   _zz_io_regWrite_data_1;
  wire       [31:0]   _zz_io_regWrite_data_2;
  wire       [31:0]   _zz_io_regWrite_data_3;
  wire       [31:0]   _zz_io_regWrite_data_4;
  wire       [31:0]   _zz_io_regWrite_data_5;
  wire       [31:0]   _zz_io_regWrite_data_6;
  wire       [31:0]   _zz_io_regWrite_data_7;
  wire       [31:0]   _zz_io_regWrite_data_8;
  wire       [31:0]   _zz_io_regWrite_data_9;
  wire       [31:0]   _zz_when_Formal_Proof_Module_l393;
  wire       [31:0]   _zz_when_Formal_Proof_Module_l393_1;
  wire       [31:0]   _zz_io_regWrite_data_10;
  wire       [31:0]   _zz_io_regWrite_data_11;
  wire       [2:0]    _zz_io_trap;
  wire       [31:0]   _zz_io_regWrite_data_12;
  wire       [31:0]   _zz_io_jumpAddress;
  wire       [31:0]   _zz_io_jumpAddress_1;
  wire       [2:0]    _zz_io_trap_1;
  wire       [31:0]   _zz_io_regWrite_data_13;
  wire       [31:0]   _zz_io_jumpCond;
  wire       [31:0]   _zz_io_jumpCond_1;
  wire       [31:0]   _zz_io_jumpCond_2;
  wire       [31:0]   _zz_io_jumpCond_3;
  wire       [2:0]    _zz_when_Formal_Proof_Module_l522;
  wire       [31:0]   _zz_io_regWrite_data_14;
  wire       [7:0]    _zz_io_regWrite_data_15;
  wire       [31:0]   _zz_io_regWrite_data_16;
  wire       [15:0]   _zz_io_regWrite_data_17;
  wire       [31:0]   _zz_io_regWrite_data_18;
  wire       [31:0]   _zz_io_regWrite_data_19;
  wire       [7:0]    _zz_io_regWrite_data_20;
  wire       [31:0]   _zz_io_regWrite_data_21;
  wire       [15:0]   _zz_io_regWrite_data_22;
  wire       [2:0]    _zz_io_trap_2;
  wire       [2:0]    _zz_io_trap_3;
  wire       [6:0]    instruction_opcode;
  wire       [2:0]    instruction_f3;
  wire       [6:0]    instruction_f7;
  wire       [11:0]   instruction_f12;
  wire       [4:0]    instruction_rs1;
  wire       [4:0]    instruction_rs2;
  wire       [4:0]    instruction_rd;
  wire       [4:0]    instruction_shamt;
  wire       [31:0]   instruction_IImm;
  wire       [31:0]   instruction_BImm;
  wire       [31:0]   instruction_SImm;
  wire       [31:0]   instruction_UImm;
  wire       [31:0]   instruction_JImm;
  wire       [31:0]   instruction_loadAddress;
  wire       [31:0]   instruction_storeAddress;
  wire       [11:0]   instruction_csrAddress;
  wire                when_Formal_Proof_Module_l216;
  wire                when_Formal_Proof_Module_l224;
  wire                when_Formal_Proof_Module_l243;
  wire                when_Formal_Proof_Module_l284;
  wire                when_Formal_Proof_Module_l385;
  wire                when_Formal_Proof_Module_l391;
  wire                when_Formal_Proof_Module_l393;
  wire                when_Formal_Proof_Module_l401;
  wire                when_Formal_Proof_Module_l403;
  wire                when_Formal_Proof_Module_l411;
  wire                when_Formal_Proof_Module_l431;
  wire                when_Formal_Proof_Module_l437;
  wire                when_Formal_Proof_Module_l464;
  wire                when_Formal_Proof_Module_l486;
  wire                when_Formal_Proof_Module_l522;
  wire                when_Formal_Proof_Module_l534;
  wire                when_Formal_Proof_Module_l595;
  wire                when_Formal_Proof_Module_l645;
  wire                when_Formal_Proof_Module_l790;
  wire                when_Formal_Proof_Module_l795;
  wire                when_Formal_Proof_Module_l802;

  assign _zz_instruction_IImm_1 = io_instruction[31];
  assign _zz_instruction_IImm = {{20{_zz_instruction_IImm_1[0]}}, _zz_instruction_IImm_1};
  assign _zz_instruction_BImm_1 = io_instruction[31];
  assign _zz_instruction_BImm = {{19{_zz_instruction_BImm_1[0]}}, _zz_instruction_BImm_1};
  assign _zz_instruction_SImm_1 = io_instruction[31];
  assign _zz_instruction_SImm = {{20{_zz_instruction_SImm_1[0]}}, _zz_instruction_SImm_1};
  assign _zz_instruction_JImm_1 = {{{{{io_instruction[31],io_instruction[19 : 12]},io_instruction[20]},io_instruction[30 : 25]},io_instruction[24 : 21]},1'b0};
  assign _zz_instruction_JImm = {{11{_zz_instruction_JImm_1[20]}}, _zz_instruction_JImm_1};
  assign _zz_io_regWrite_data = (io_rs1_data + instruction_IImm);
  assign _zz_when_Formal_Proof_Module_l216 = io_rs1_data;
  assign _zz_when_Formal_Proof_Module_l216_1 = instruction_IImm;
  assign _zz_io_regWrite_data_1 = ($signed(_zz_io_regWrite_data_2) >>> instruction_shamt);
  assign _zz_io_regWrite_data_2 = io_rs1_data;
  assign _zz_io_regWrite_data_3 = (io_pc + instruction_UImm);
  assign _zz_io_regWrite_data_4 = ($signed(_zz_io_regWrite_data_5) + $signed(_zz_io_regWrite_data_6));
  assign _zz_io_regWrite_data_5 = io_rs1_data;
  assign _zz_io_regWrite_data_6 = io_rs2_data;
  assign _zz_io_regWrite_data_7 = ($signed(_zz_io_regWrite_data_8) - $signed(_zz_io_regWrite_data_9));
  assign _zz_io_regWrite_data_8 = io_rs1_data;
  assign _zz_io_regWrite_data_9 = io_rs2_data;
  assign _zz_when_Formal_Proof_Module_l393 = io_rs1_data;
  assign _zz_when_Formal_Proof_Module_l393_1 = io_rs2_data;
  assign _zz_io_regWrite_data_10 = ($signed(_zz_io_regWrite_data_11) >>> io_rs2_data[4 : 0]);
  assign _zz_io_regWrite_data_11 = io_rs1_data;
  assign _zz_io_trap = (io_jumpAddress % 3'b100);
  assign _zz_io_regWrite_data_12 = (io_pc + 32'h00000004);
  assign _zz_io_jumpAddress = _zz_io_jumpAddress_1;
  assign _zz_io_jumpAddress_1 = (io_rs1_data + instruction_IImm);
  assign _zz_io_trap_1 = (io_jumpAddress % 3'b100);
  assign _zz_io_regWrite_data_13 = (io_pc + 32'h00000004);
  assign _zz_io_jumpCond = io_rs1_data;
  assign _zz_io_jumpCond_1 = io_rs2_data;
  assign _zz_io_jumpCond_2 = io_rs2_data;
  assign _zz_io_jumpCond_3 = io_rs1_data;
  assign _zz_when_Formal_Proof_Module_l522 = (io_jumpAddress % 3'b100);
  assign _zz_io_regWrite_data_15 = io_memRead_data[7 : 0];
  assign _zz_io_regWrite_data_14 = {{24{_zz_io_regWrite_data_15[7]}}, _zz_io_regWrite_data_15};
  assign _zz_io_regWrite_data_17 = io_memRead_data[15 : 0];
  assign _zz_io_regWrite_data_16 = {{16{_zz_io_regWrite_data_17[15]}}, _zz_io_regWrite_data_17};
  assign _zz_io_regWrite_data_18 = io_memRead_data[31 : 0];
  assign _zz_io_regWrite_data_20 = io_memRead_data[7 : 0];
  assign _zz_io_regWrite_data_19 = {24'd0, _zz_io_regWrite_data_20};
  assign _zz_io_regWrite_data_22 = io_memRead_data[15 : 0];
  assign _zz_io_regWrite_data_21 = {16'd0, _zz_io_regWrite_data_22};
  assign _zz_io_trap_2 = (io_jumpAddress % 3'b100);
  assign _zz_io_trap_3 = (io_jumpAddress % 3'b100);
  assign instruction_opcode = io_instruction[6 : 0];
  assign instruction_f3 = io_instruction[14 : 12];
  assign instruction_f7 = io_instruction[31 : 25];
  assign instruction_f12 = io_instruction[31 : 20];
  assign instruction_rs1 = io_instruction[19 : 15];
  assign instruction_rs2 = io_instruction[24 : 20];
  assign instruction_rd = io_instruction[11 : 7];
  assign instruction_shamt = io_instruction[24 : 20];
  assign instruction_IImm = {{{_zz_instruction_IImm,io_instruction[30 : 25]},io_instruction[24 : 21]},io_instruction[20]};
  assign instruction_BImm = {{{{_zz_instruction_BImm,io_instruction[7]},io_instruction[30 : 25]},io_instruction[11 : 8]},1'b0};
  assign instruction_SImm = {{{_zz_instruction_SImm,io_instruction[30 : 25]},io_instruction[11 : 8]},io_instruction[7]};
  assign instruction_UImm = {{{io_instruction[31],io_instruction[30 : 20]},io_instruction[19 : 12]},12'h0};
  assign instruction_JImm = _zz_instruction_JImm;
  assign instruction_loadAddress = (io_rs1_data + instruction_IImm);
  assign instruction_storeAddress = (io_rs1_data + instruction_SImm);
  assign instruction_csrAddress = io_instruction[31 : 20];
  always @(*) begin
    io_insNr = 8'h0;
    case(instruction_opcode)
      7'h13 : begin
        case(instruction_f3)
          3'b000 : begin
            io_insNr = 8'h01;
          end
          3'b010 : begin
            io_insNr = 8'h02;
          end
          3'b011 : begin
            io_insNr = 8'h03;
          end
          3'b100 : begin
            io_insNr = 8'h04;
          end
          3'b110 : begin
            io_insNr = 8'h05;
          end
          3'b111 : begin
            io_insNr = 8'h06;
          end
          3'b001 : begin
            if(when_Formal_Proof_Module_l243) begin
              io_insNr = 8'h07;
            end
          end
          default : begin
            case(instruction_f7)
              7'h0 : begin
                io_insNr = 8'h08;
              end
              7'h20 : begin
                io_insNr = 8'h09;
              end
              default : begin
              end
            endcase
          end
        endcase
      end
      7'h37 : begin
        io_insNr = 8'h0a;
      end
      7'h17 : begin
        io_insNr = 8'h0b;
      end
      7'h33 : begin
        if(!when_Formal_Proof_Module_l284) begin
          case(instruction_f3)
            3'b000 : begin
              case(instruction_f7)
                7'h0 : begin
                  io_insNr = 8'h0c;
                end
                7'h20 : begin
                  io_insNr = 8'h0d;
                end
                default : begin
                end
              endcase
            end
            3'b001 : begin
              if(when_Formal_Proof_Module_l385) begin
                io_insNr = 8'h0e;
              end
            end
            3'b010 : begin
              if(when_Formal_Proof_Module_l391) begin
                io_insNr = 8'h0f;
              end
            end
            3'b011 : begin
              if(when_Formal_Proof_Module_l401) begin
                io_insNr = 8'h10;
              end
            end
            3'b100 : begin
              if(when_Formal_Proof_Module_l411) begin
                io_insNr = 8'h11;
              end
            end
            3'b101 : begin
              case(instruction_f7)
                7'h0 : begin
                  io_insNr = 8'h12;
                end
                7'h20 : begin
                  io_insNr = 8'h13;
                end
                default : begin
                end
              endcase
            end
            3'b110 : begin
              if(when_Formal_Proof_Module_l431) begin
                io_insNr = 8'h14;
              end
            end
            default : begin
              if(when_Formal_Proof_Module_l437) begin
                io_insNr = 8'h15;
              end
            end
          endcase
        end
      end
      7'h6f : begin
        io_insNr = 8'h16;
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_insNr = 8'h17;
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          case(instruction_f3)
            3'b000 : begin
              io_insNr = 8'h18;
            end
            3'b001 : begin
              io_insNr = 8'h19;
            end
            3'b100 : begin
              io_insNr = 8'h1a;
            end
            3'b101 : begin
              io_insNr = 8'h1b;
            end
            3'b110 : begin
              io_insNr = 8'h1c;
            end
            3'b111 : begin
              io_insNr = 8'h1d;
            end
            default : begin
            end
          endcase
        end
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          case(instruction_f3)
            3'b000 : begin
              io_insNr = 8'h1e;
            end
            3'b001 : begin
              io_insNr = 8'h1f;
            end
            3'b010 : begin
              io_insNr = 8'h20;
            end
            3'b100 : begin
              io_insNr = 8'h21;
            end
            3'b101 : begin
              io_insNr = 8'h22;
            end
            default : begin
            end
          endcase
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          case(instruction_f3)
            3'b000 : begin
              io_insNr = 8'h23;
            end
            3'b001 : begin
              io_insNr = 8'h24;
            end
            3'b010 : begin
              io_insNr = 8'h25;
            end
            default : begin
            end
          endcase
        end
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
            if(when_Formal_Proof_Module_l645) begin
              case(instruction_f12)
                12'h0 : begin
                  io_insNr = 8'h27;
                end
                12'h001 : begin
                  io_insNr = 8'h27;
                end
                12'h102 : begin
                  io_insNr = 8'h27;
                end
                12'h302 : begin
                  io_insNr = 8'h27;
                end
                default : begin
                end
              endcase
            end
          end
          3'b001 : begin
            io_insNr = 8'h27;
          end
          3'b010 : begin
            io_insNr = 8'h27;
          end
          3'b011 : begin
            io_insNr = 8'h27;
          end
          3'b101 : begin
            io_insNr = 8'h27;
          end
          3'b110 : begin
            io_insNr = 8'h27;
          end
          3'b111 : begin
            io_insNr = 8'h27;
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
        if(when_Formal_Proof_Module_l790) begin
          io_insNr = 8'h28;
        end
        if(when_Formal_Proof_Module_l795) begin
          io_insNr = 8'h28;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_insType = 8'h0;
    case(instruction_opcode)
      7'h13 : begin
        io_insType = 8'h01;
      end
      7'h37 : begin
        io_insType = 8'h01;
      end
      7'h17 : begin
        io_insType = 8'h01;
      end
      7'h33 : begin
        if(!when_Formal_Proof_Module_l284) begin
          io_insType = 8'h02;
        end
      end
      7'h6f : begin
        io_insType = 8'h03;
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_insType = 8'h03;
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_insType = 8'h03;
        end
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_insType = 8'h04;
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_insType = 8'h04;
        end
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
            if(when_Formal_Proof_Module_l645) begin
              case(instruction_f12)
                12'h0 : begin
                  io_insType = 8'h05;
                end
                12'h001 : begin
                  io_insType = 8'h05;
                end
                12'h102 : begin
                  io_insType = 8'h05;
                end
                12'h302 : begin
                  io_insType = 8'h05;
                end
                default : begin
                end
              endcase
            end
          end
          3'b001 : begin
            io_insType = 8'h06;
          end
          3'b010 : begin
            io_insType = 8'h06;
          end
          3'b011 : begin
            io_insType = 8'h06;
          end
          3'b101 : begin
            io_insType = 8'h06;
          end
          3'b110 : begin
            io_insType = 8'h06;
          end
          3'b111 : begin
            io_insType = 8'h06;
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
        if(when_Formal_Proof_Module_l790) begin
          io_insType = 8'h06;
        end
        if(when_Formal_Proof_Module_l795) begin
          io_insType = 8'h06;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_rs1 = 5'h0;
    case(instruction_opcode)
      7'h13 : begin
        io_rs1 = instruction_rs1;
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
        io_rs1 = instruction_rs1;
      end
      7'h6f : begin
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_rs1 = instruction_rs1;
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_rs1 = instruction_rs1;
        end
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_rs1 = instruction_rs1;
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_rs1 = instruction_rs1;
        end
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_rs1 = instruction_rs1;
          end
          3'b010 : begin
            io_rs1 = instruction_rs1;
          end
          3'b011 : begin
            io_rs1 = instruction_rs1;
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_rs2 = 5'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
        io_rs2 = instruction_rs2;
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_rs2 = instruction_rs2;
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_rs2 = instruction_rs2;
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_rd = 5'h0;
    case(instruction_opcode)
      7'h13 : begin
        io_rd = instruction_rd;
      end
      7'h37 : begin
        io_rd = instruction_rd;
      end
      7'h17 : begin
        io_rd = instruction_rd;
      end
      7'h33 : begin
        io_rd = instruction_rd;
      end
      7'h6f : begin
        if(!io_trap) begin
          io_rd = instruction_rd;
        end
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          if(!io_trap) begin
            io_rd = instruction_rd;
          end
        end
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_rd = instruction_rd;
        end
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_rd = instruction_rd;
          end
          3'b010 : begin
            io_rd = instruction_rd;
          end
          3'b011 : begin
            io_rd = instruction_rd;
          end
          3'b101 : begin
            io_rd = instruction_rd;
          end
          3'b110 : begin
            io_rd = instruction_rd;
          end
          3'b111 : begin
            io_rd = instruction_rd;
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_reg1Read = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
        io_reg1Read = 1'b1;
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
        io_reg1Read = 1'b1;
      end
      7'h6f : begin
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_reg1Read = 1'b1;
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_reg1Read = 1'b1;
        end
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_reg1Read = 1'b1;
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_reg1Read = 1'b1;
        end
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_reg1Read = 1'b1;
          end
          3'b010 : begin
            io_reg1Read = 1'b1;
          end
          3'b011 : begin
            io_reg1Read = 1'b1;
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_reg2Read = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
        io_reg2Read = 1'b1;
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_reg2Read = 1'b1;
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_reg2Read = 1'b1;
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_regWrite = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
        io_regWrite = 1'b1;
      end
      7'h37 : begin
        io_regWrite = 1'b1;
      end
      7'h17 : begin
        io_regWrite = 1'b1;
      end
      7'h33 : begin
        io_regWrite = 1'b1;
      end
      7'h6f : begin
        if(!io_trap) begin
          io_regWrite = 1'b1;
        end
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          if(!io_trap) begin
            io_regWrite = 1'b1;
          end
        end
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_regWrite = 1'b1;
        end
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_regWrite = 1'b1;
          end
          3'b010 : begin
            io_regWrite = 1'b1;
          end
          3'b011 : begin
            io_regWrite = 1'b1;
          end
          3'b101 : begin
            io_regWrite = 1'b1;
          end
          3'b110 : begin
            io_regWrite = 1'b1;
          end
          3'b111 : begin
            io_regWrite = 1'b1;
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_regWrite_data = 32'h0;
    case(instruction_opcode)
      7'h13 : begin
        case(instruction_f3)
          3'b000 : begin
            io_regWrite_data = _zz_io_regWrite_data;
          end
          3'b010 : begin
            if(when_Formal_Proof_Module_l216) begin
              io_regWrite_data = 32'h00000001;
            end else begin
              io_regWrite_data = 32'h0;
            end
          end
          3'b011 : begin
            if(when_Formal_Proof_Module_l224) begin
              io_regWrite_data = 32'h00000001;
            end else begin
              io_regWrite_data = 32'h0;
            end
          end
          3'b100 : begin
            io_regWrite_data = (io_rs1_data ^ instruction_IImm);
          end
          3'b110 : begin
            io_regWrite_data = (io_rs1_data | instruction_IImm);
          end
          3'b111 : begin
            io_regWrite_data = (io_rs1_data & instruction_IImm);
          end
          3'b001 : begin
            if(when_Formal_Proof_Module_l243) begin
              io_regWrite_data = (io_rs1_data <<< instruction_shamt);
            end
          end
          default : begin
            case(instruction_f7)
              7'h0 : begin
                io_regWrite_data = (io_rs1_data >>> instruction_shamt);
              end
              7'h20 : begin
                io_regWrite_data = _zz_io_regWrite_data_1;
              end
              default : begin
              end
            endcase
          end
        endcase
      end
      7'h37 : begin
        io_regWrite_data = instruction_UImm;
      end
      7'h17 : begin
        io_regWrite_data = _zz_io_regWrite_data_3;
      end
      7'h33 : begin
        if(!when_Formal_Proof_Module_l284) begin
          case(instruction_f3)
            3'b000 : begin
              case(instruction_f7)
                7'h0 : begin
                  io_regWrite_data = _zz_io_regWrite_data_4;
                end
                7'h20 : begin
                  io_regWrite_data = _zz_io_regWrite_data_7;
                end
                default : begin
                end
              endcase
            end
            3'b001 : begin
              if(when_Formal_Proof_Module_l385) begin
                io_regWrite_data = (io_rs1_data <<< io_rs2_data[4 : 0]);
              end
            end
            3'b010 : begin
              if(when_Formal_Proof_Module_l391) begin
                if(when_Formal_Proof_Module_l393) begin
                  io_regWrite_data = 32'h00000001;
                end else begin
                  io_regWrite_data = 32'h0;
                end
              end
            end
            3'b011 : begin
              if(when_Formal_Proof_Module_l401) begin
                if(when_Formal_Proof_Module_l403) begin
                  io_regWrite_data = 32'h00000001;
                end else begin
                  io_regWrite_data = 32'h0;
                end
              end
            end
            3'b100 : begin
              if(when_Formal_Proof_Module_l411) begin
                io_regWrite_data = (io_rs1_data ^ io_rs2_data);
              end
            end
            3'b101 : begin
              case(instruction_f7)
                7'h0 : begin
                  io_regWrite_data = (io_rs1_data >>> io_rs2_data[4 : 0]);
                end
                7'h20 : begin
                  io_regWrite_data = _zz_io_regWrite_data_10;
                end
                default : begin
                end
              endcase
            end
            3'b110 : begin
              if(when_Formal_Proof_Module_l431) begin
                io_regWrite_data = (io_rs1_data | io_rs2_data);
              end
            end
            default : begin
              if(when_Formal_Proof_Module_l437) begin
                io_regWrite_data = (io_rs1_data & io_rs2_data);
              end
            end
          endcase
        end
      end
      7'h6f : begin
        if(!io_trap) begin
          io_regWrite_data = _zz_io_regWrite_data_12;
        end
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          if(!io_trap) begin
            io_regWrite_data = _zz_io_regWrite_data_13;
          end
        end
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          case(instruction_f3)
            3'b000 : begin
              io_regWrite_data = _zz_io_regWrite_data_14;
            end
            3'b001 : begin
              io_regWrite_data = _zz_io_regWrite_data_16;
            end
            3'b010 : begin
              io_regWrite_data = _zz_io_regWrite_data_18;
            end
            3'b100 : begin
              io_regWrite_data = _zz_io_regWrite_data_19;
            end
            3'b101 : begin
              io_regWrite_data = _zz_io_regWrite_data_21;
            end
            default : begin
            end
          endcase
        end
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_regWrite_data = io_csr_data;
          end
          3'b010 : begin
            io_regWrite_data = io_csr_data;
          end
          3'b011 : begin
            io_regWrite_data = io_csr_data;
          end
          3'b101 : begin
            io_regWrite_data = io_csr_data;
          end
          3'b110 : begin
            io_regWrite_data = io_csr_data;
          end
          3'b111 : begin
            io_regWrite_data = io_csr_data;
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_csrRead = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_csrRead = 1'b1;
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_csrWrite = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_csrWrite = 1'b1;
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_csr = 12'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_csr = instruction_csrAddress;
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_csrWrite_data = 32'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
          end
          3'b001 : begin
            io_csrWrite_data = io_rs1_data;
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_memActive = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_memActive = 1'b1;
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_memActive = 1'b1;
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_memAddress = 32'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          io_memAddress = instruction_loadAddress;
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_memAddress = instruction_storeAddress;
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  assign io_memAddressMisaligned = 1'b0;
  always @(*) begin
    io_memWrite = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          io_memWrite = 1'b1;
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_memSize = 2'b00;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
        if(when_Formal_Proof_Module_l534) begin
          case(instruction_f3)
            3'b000 : begin
              io_memSize = 2'b01;
            end
            3'b001 : begin
              io_memSize = 2'b10;
            end
            3'b010 : begin
              io_memSize = 2'b11;
            end
            3'b100 : begin
              io_memSize = 2'b01;
            end
            3'b101 : begin
              io_memSize = 2'b10;
            end
            default : begin
            end
          endcase
        end
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          case(instruction_f3)
            3'b000 : begin
              io_memSize = 2'b01;
            end
            3'b001 : begin
              io_memSize = 2'b10;
            end
            3'b010 : begin
              io_memSize = 2'b11;
            end
            default : begin
            end
          endcase
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_memWrite_data = 32'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
      end
      7'h03 : begin
      end
      7'h23 : begin
        if(when_Formal_Proof_Module_l595) begin
          case(instruction_f3)
            3'b000 : begin
              io_memWrite_data = io_rs2_data;
            end
            3'b001 : begin
              io_memWrite_data = io_rs2_data;
            end
            3'b010 : begin
              io_memWrite_data = io_rs2_data;
            end
            default : begin
            end
          endcase
        end
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_jump = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
        if(!io_trap) begin
          io_jump = 1'b1;
        end
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          if(!io_trap) begin
            io_jump = 1'b1;
          end
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          if(!when_Formal_Proof_Module_l522) begin
            io_jump = io_jumpCond;
          end
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
            if(when_Formal_Proof_Module_l645) begin
              case(instruction_f12)
                12'h0 : begin
                end
                12'h001 : begin
                end
                12'h102 : begin
                  io_jump = (! io_trap);
                end
                12'h302 : begin
                  io_jump = (! io_trap);
                end
                default : begin
                end
              endcase
            end
          end
          3'b001 : begin
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_jumpAddress = 32'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
        io_jumpAddress = (io_pc + instruction_JImm);
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_jumpAddress = {_zz_io_jumpAddress[31 : 1],1'b0};
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          io_jumpAddress = (io_pc + instruction_BImm);
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
            if(when_Formal_Proof_Module_l645) begin
              case(instruction_f12)
                12'h0 : begin
                end
                12'h001 : begin
                end
                12'h102 : begin
                  io_jumpAddress = io_csr_mepc;
                end
                12'h302 : begin
                  io_jumpAddress = io_csr_mepc;
                end
                default : begin
                end
              endcase
            end
          end
          3'b001 : begin
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_jumpCond = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
      end
      7'h67 : begin
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          case(instruction_f3)
            3'b000 : begin
              io_jumpCond = (io_rs1_data == io_rs2_data);
            end
            3'b001 : begin
              io_jumpCond = (io_rs1_data != io_rs2_data);
            end
            3'b100 : begin
              io_jumpCond = ($signed(_zz_io_jumpCond) < $signed(_zz_io_jumpCond_1));
            end
            3'b101 : begin
              io_jumpCond = ($signed(_zz_io_jumpCond_2) <= $signed(_zz_io_jumpCond_3));
            end
            3'b110 : begin
              io_jumpCond = (io_rs1_data < io_rs2_data);
            end
            3'b111 : begin
              io_jumpCond = (io_rs2_data <= io_rs1_data);
            end
            default : begin
            end
          endcase
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_trap = 1'b0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
        io_trap = (! (_zz_io_trap == 3'b000));
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          io_trap = (! (_zz_io_trap_1 == 3'b000));
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          if(when_Formal_Proof_Module_l522) begin
            io_trap = 1'b1;
          end
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
        case(instruction_f3)
          3'b000 : begin
            if(when_Formal_Proof_Module_l645) begin
              case(instruction_f12)
                12'h0 : begin
                end
                12'h001 : begin
                end
                12'h102 : begin
                  io_trap = (! (_zz_io_trap_2 == 3'b000));
                end
                12'h302 : begin
                  io_trap = (! (_zz_io_trap_3 == 3'b000));
                end
                default : begin
                end
              endcase
            end
          end
          3'b001 : begin
          end
          3'b010 : begin
          end
          3'b011 : begin
          end
          3'b101 : begin
          end
          3'b110 : begin
          end
          3'b111 : begin
          end
          default : begin
          end
        endcase
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
    if(when_Formal_Proof_Module_l802) begin
      io_trap = 1'b1;
    end
  end

  always @(*) begin
    io_exception = 5'h0;
    case(instruction_opcode)
      7'h13 : begin
      end
      7'h37 : begin
      end
      7'h17 : begin
      end
      7'h33 : begin
      end
      7'h6f : begin
        if(io_trap) begin
          io_exception = 5'h01;
        end
      end
      7'h67 : begin
        if(when_Formal_Proof_Module_l464) begin
          if(io_trap) begin
            io_exception = 5'h01;
          end
        end
      end
      7'h63 : begin
        if(when_Formal_Proof_Module_l486) begin
          if(when_Formal_Proof_Module_l522) begin
            io_exception = 5'h01;
          end
        end
      end
      7'h03 : begin
      end
      7'h23 : begin
      end
      7'h73 : begin
      end
      7'h0f : begin
      end
      default : begin
      end
    endcase
    if(when_Formal_Proof_Module_l802) begin
      io_exception = 5'h03;
    end
  end

  assign when_Formal_Proof_Module_l216 = ($signed(_zz_when_Formal_Proof_Module_l216) < $signed(_zz_when_Formal_Proof_Module_l216_1));
  assign when_Formal_Proof_Module_l224 = (io_rs1_data < instruction_IImm);
  assign when_Formal_Proof_Module_l243 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l284 = (instruction_f7 == 7'h01);
  assign when_Formal_Proof_Module_l385 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l391 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l393 = ($signed(_zz_when_Formal_Proof_Module_l393) < $signed(_zz_when_Formal_Proof_Module_l393_1));
  assign when_Formal_Proof_Module_l401 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l403 = (io_rs1_data < io_rs2_data);
  assign when_Formal_Proof_Module_l411 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l431 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l437 = (instruction_f7 == 7'h0);
  assign when_Formal_Proof_Module_l464 = (instruction_f3 == 3'b000);
  assign when_Formal_Proof_Module_l486 = ((! (instruction_f3 == 3'b010)) || (instruction_f3 == 3'b011));
  assign when_Formal_Proof_Module_l522 = ((! (_zz_when_Formal_Proof_Module_l522 == 3'b000)) && io_jumpCond);
  assign when_Formal_Proof_Module_l534 = (! (((instruction_f3 == 3'b011) || (instruction_f3 == 3'b110)) || (instruction_f3 == 3'b111)));
  assign when_Formal_Proof_Module_l595 = (((instruction_f3 == 3'b000) || (instruction_f3 == 3'b001)) || (instruction_f3 == 3'b010));
  assign when_Formal_Proof_Module_l645 = ((instruction_rs1 == 5'h0) && (instruction_rd == 5'h0));
  assign when_Formal_Proof_Module_l790 = ((((instruction_f3 == 3'b000) || (instruction_f3 == 3'b001)) && (instruction_rs1 == 5'h0)) && (instruction_rd == 5'h0));
  assign when_Formal_Proof_Module_l795 = ((instruction_f3 == 3'b000) || (instruction_f3 == 3'b001));
  assign when_Formal_Proof_Module_l802 = (io_insNr == 8'h0);

endmodule
