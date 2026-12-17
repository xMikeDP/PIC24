VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL Clk
        SIGNAL New_PC(5:0)
        SIGNAL PC(5:0)
        SIGNAL PC(5:1)
        SIGNAL Instr(23:0)
        SIGNAL Instr(3:0)
        SIGNAL WrReg(3:0)
        SIGNAL Instr(18:15)
        SIGNAL Instr(14:11)
        SIGNAL TargetReg(3:0)
        SIGNAL Instr(4:0)
        SIGNAL CE_N
        SIGNAL CE_OV
        SIGNAL CE_Z
        SIGNAL CE_C
        SIGNAL N
        SIGNAL OV
        SIGNAL Z
        SIGNAL C
        SIGNAL Instr(23:19)
        SIGNAL MemWr
        SIGNAL Mem2Reg
        SIGNAL RegWr
        SIGNAL RegDest
        SIGNAL RegTarget
        SIGNAL Instr(10:7)
        SIGNAL ALUOP(2:0)
        SIGNAL Branch
        SIGNAL Instr(8:4)
        SIGNAL INW0(15:0)
        SIGNAL INW1(15:0)
        SIGNAL OUTW0(15:0)
        SIGNAL MemDataOut(15:0)
        SIGNAL ALUResult(15:0)
        SIGNAL RdData2(15:0)
        SIGNAL RdData1(15:0)
        SIGNAL Instr(15:0)
        SIGNAL Instr(18:16)
        SIGNAL WrData(15:0)
        PORT Input Clk
        PORT Input INW0(15:0)
        PORT Input INW1(15:0)
        PORT Output OUTW0(15:0)
        BEGIN BLOCKDEF ProgCnt
            TIMESTAMP 2025 11 28 20 53 16
            RECTANGLE N 64 -128 320 0 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -108 384 -84 
            LINE N 320 -96 384 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF PC_Update
            TIMESTAMP 2025 12 27 17 52 35
            LINE N 64 224 0 224 
            LINE N 64 288 0 288 
            LINE N 64 352 0 352 
            LINE N 64 416 0 416 
            RECTANGLE N 0 468 64 492 
            LINE N 64 480 0 480 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
            RECTANGLE N 0 148 64 172 
            LINE N 64 160 0 160 
            LINE N 64 32 0 32 
            RECTANGLE N 0 84 64 108 
            LINE N 64 96 0 96 
            RECTANGLE N 64 -64 320 512 
        END BLOCKDEF
        BEGIN BLOCKDEF ROM32x24
            TIMESTAMP 2026 1 7 16 37 29
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF File_Regs
            TIMESTAMP 2025 10 29 11 54 18
            LINE N 64 -416 0 -416 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 416 -428 480 -404 
            LINE N 416 -416 480 -416 
            RECTANGLE N 0 -12 64 12 
            LINE N 64 0 0 0 
            RECTANGLE N 416 -364 480 -340 
            LINE N 416 -352 480 -352 
            RECTANGLE N 0 84 64 108 
            LINE N 64 96 0 96 
            RECTANGLE N 64 -448 416 132 
            LINE N 64 -352 0 -352 
        END BLOCKDEF
        BEGIN BLOCKDEF DataMem
            TIMESTAMP 2025 12 26 16 2 34
            RECTANGLE N 0 68 64 92 
            LINE N 64 80 0 80 
            RECTANGLE N 0 132 64 156 
            LINE N 64 144 0 144 
            RECTANGLE N 384 132 448 156 
            LINE N 384 144 448 144 
            LINE N 64 16 0 16 
            RECTANGLE N 64 -240 384 188 
            LINE N 64 -208 0 -208 
            RECTANGLE N 0 -156 64 -132 
            LINE N 64 -144 0 -144 
            RECTANGLE N 384 -156 448 -132 
            LINE N 384 -144 448 -144 
            RECTANGLE N 0 -92 64 -68 
            LINE N 64 -80 0 -80 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V4
            TIMESTAMP 2025 12 27 16 58 8
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCKDEF ALU
            TIMESTAMP 2025 12 27 17 1 47
            LINE N 64 32 0 32 
            LINE N 64 96 0 96 
            LINE N 64 160 0 160 
            LINE N 64 224 0 224 
            RECTANGLE N 0 276 64 300 
            LINE N 64 288 0 288 
            RECTANGLE N 0 340 64 364 
            LINE N 64 352 0 352 
            LINE N 320 32 384 32 
            LINE N 320 96 384 96 
            LINE N 320 160 384 160 
            LINE N 320 224 384 224 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 320 -76 384 -52 
            LINE N 320 -64 384 -64 
            RECTANGLE N 64 -320 320 424 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            LINE N 64 -288 0 -288 
        END BLOCKDEF
        BEGIN BLOCKDEF Ctrl
            TIMESTAMP 2025 12 27 12 58 58
            RECTANGLE N 0 -684 64 -660 
            LINE N 64 -672 0 -672 
            LINE N 320 -608 384 -608 
            LINE N 320 -544 384 -544 
            LINE N 320 -480 384 -480 
            RECTANGLE N 64 -704 320 80 
            LINE N 320 -416 384 -416 
            LINE N 320 -288 384 -288 
            LINE N 320 -224 384 -224 
            LINE N 320 -160 384 -160 
            LINE N 320 -96 384 -96 
            LINE N 320 -32 384 -32 
            RECTANGLE N 320 20 384 44 
            LINE N 320 32 384 32 
            LINE N 320 -352 384 -352 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V16
            TIMESTAMP 2025 12 26 16 4 3
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCK U_PC ProgCnt
            PIN Clk Clk
            PIN New_PC(5:0) New_PC(5:0)
            PIN PC(5:0) PC(5:0)
        END BLOCK
        BEGIN BLOCK U_PCUpdate PC_Update
            PIN Z Z
            PIN OV OV
            PIN C C
            PIN N N
            PIN Branch Branch
            PIN Offset(15:0) Instr(15:0)
            PIN BranchType(2:0) Instr(18:16)
            PIN PC(5:0) PC(5:0)
            PIN New_PC(5:0) New_PC(5:0)
        END BLOCK
        BEGIN BLOCK U_ROM ROM32x24
            PIN Addr(4:0) PC(5:1)
            PIN Data(23:0) Instr(23:0)
        END BLOCK
        BEGIN BLOCK U_FileRegs File_Regs
            PIN Clk Clk
            PIN WrEn RegWr
            PIN RdReg1(3:0) TargetReg(3:0)
            PIN RdReg2(3:0) Instr(3:0)
            PIN WrReg(3:0) WrReg(3:0)
            PIN WrData(15:0) WrData(15:0)
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
        END BLOCK
        BEGIN BLOCK RT_Sel MUX2V4
            PIN Sel RegTarget
            PIN I0(3:0) Instr(18:15)
            PIN I1(3:0) Instr(14:11)
            PIN Y(3:0) TargetReg(3:0)
        END BLOCK
        BEGIN BLOCK U_ALU ALU
            PIN CE_N CE_N
            PIN CE_OV CE_OV
            PIN CE_Z CE_Z
            PIN CE_C CE_C
            PIN ALUOP(2:0) ALUOP(2:0)
            PIN lit4(3:0) Instr(3:0)
            PIN lit5(4:0) Instr(4:0)
            PIN N N
            PIN OV OV
            PIN Z Z
            PIN C C
            PIN Y(15:0) ALUResult(15:0)
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
            PIN Clk Clk
        END BLOCK
        BEGIN BLOCK RD_Sel MUX2V4
            PIN Sel RegDest
            PIN I0(3:0) Instr(3:0)
            PIN I1(3:0) Instr(10:7)
            PIN Y(3:0) WrReg(3:0)
        END BLOCK
        BEGIN BLOCK U_Ctrl Ctrl
            PIN OP(4:0) Instr(23:19)
            PIN MemWr MemWr
            PIN Mem2Reg Mem2Reg
            PIN RegWr RegWr
            PIN RegDest RegDest
            PIN RegTarget RegTarget
            PIN Branch Branch
            PIN CE_N CE_N
            PIN CE_OV CE_OV
            PIN CE_Z CE_Z
            PIN CE_C CE_C
            PIN ALUOP(2:0) ALUOP(2:0)
        END BLOCK
        BEGIN BLOCK U_DataMem DataMem
            PIN Clk Clk
            PIN Wr MemWr
            PIN INW0(15:0) INW0(15:0)
            PIN INW1(15:0) INW1(15:0)
            PIN Addr(4:0) Instr(8:4)
            PIN DataIn(15:0) RdData2(15:0)
            PIN OUTW0(15:0) OUTW0(15:0)
            PIN DataOut(15:0) MemDataOut(15:0)
        END BLOCK
        BEGIN BLOCK U_MUX2V16 MUX2V16
            PIN Sel Mem2Reg
            PIN I0(15:0) ALUResult(15:0)
            PIN I1(15:0) MemDataOut(15:0)
            PIN Y(15:0) WrData(15:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 5440 3520
        BEGIN INSTANCE U_PC 288 960 R0
        END INSTANCE
        BEGIN BRANCH Clk
            WIRE 256 864 288 864
        END BRANCH
        BEGIN BRANCH New_PC(5:0)
            WIRE 32 144 288 144
            WIRE 32 144 32 688
            WIRE 32 688 32 928
            WIRE 32 928 288 928
            BEGIN DISPLAY 32 688 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH PC(5:0)
            WIRE 672 336 880 336
            WIRE 880 336 880 800
            WIRE 880 800 880 864
            WIRE 672 864 752 864
            WIRE 752 864 752 912
            WIRE 752 912 752 960
            WIRE 752 864 880 864
            BEGIN DISPLAY 880 800 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_ROM 928 944 R0
            BEGIN DISPLAY 0 -184 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BUSTAP 752 912 848 912
        BEGIN BRANCH PC(5:1)
            WIRE 848 912 880 912
            WIRE 880 912 928 912
            BEGIN DISPLAY 880 912 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 256 864 Clk R180 28
        BEGIN INSTANCE RD_Sel 1776 1104 R0
            BEGIN DISPLAY 0 -280 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BUSTAP 1472 1008 1568 1008
        BUSTAP 1472 1072 1568 1072
        BEGIN BRANCH Instr(10:7)
            WIRE 1568 1072 1600 1072
            WIRE 1600 1072 1616 1072
            WIRE 1616 1072 1776 1072
            BEGIN DISPLAY 1616 1072 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH WrReg(3:0)
            WIRE 2160 944 2240 944
            WIRE 2240 944 2432 944
            BEGIN DISPLAY 2240 944 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_FileRegs 2432 944 R0
        END INSTANCE
        BEGIN INSTANCE RT_Sel 1792 752 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BUSTAP 1472 656 1568 656
        BUSTAP 1472 720 1568 720
        BEGIN BRANCH Instr(18:15)
            WIRE 1568 656 1584 656
            WIRE 1584 656 1792 656
            BEGIN DISPLAY 1584 656 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(14:11)
            WIRE 1568 720 1584 720
            WIRE 1584 720 1792 720
            BEGIN DISPLAY 1584 720 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH TargetReg(3:0)
            WIRE 2176 592 2224 592
            WIRE 2224 592 2304 592
            WIRE 2304 592 2304 720
            WIRE 2304 720 2432 720
            BEGIN DISPLAY 2224 592 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(3:0)
            WIRE 3088 1104 3248 1104
            BEGIN DISPLAY 3088 1104 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(4:0)
            WIRE 3088 1168 3248 1168
            BEGIN DISPLAY 3088 1168 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_N
            WIRE 3200 848 3248 848
            BEGIN DISPLAY 3200 848 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OV
            WIRE 3200 912 3248 912
            BEGIN DISPLAY 3200 912 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_Z
            WIRE 3200 976 3248 976
            BEGIN DISPLAY 3200 976 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_C
            WIRE 3200 1040 3248 1040
            BEGIN DISPLAY 3200 1040 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH N
            WIRE 3632 848 3664 848
            BEGIN DISPLAY 3664 848 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OV
            WIRE 3632 912 3664 912
            BEGIN DISPLAY 3664 912 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Z
            WIRE 3632 976 3664 976
            BEGIN DISPLAY 3664 976 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH C
            WIRE 3632 1040 3664 1040
            BEGIN DISPLAY 3664 1040 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_Ctrl 1664 1952 R0
        END INSTANCE
        BUSTAP 1472 1280 1568 1280
        BEGIN BRANCH Instr(23:19)
            WIRE 1568 1280 1584 1280
            WIRE 1584 1280 1664 1280
            BEGIN DISPLAY 1584 1280 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 2048 1344 2080 1344
            BEGIN DISPLAY 2080 1344 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 2048 1408 2080 1408
            BEGIN DISPLAY 2080 1408 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2048 1472 2080 1472
            BEGIN DISPLAY 2080 1472 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 2048 1536 2080 1536
            BEGIN DISPLAY 2080 1536 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegTarget
            WIRE 2048 1600 2080 1600
            BEGIN DISPLAY 2080 1600 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Branch
            WIRE 2048 1664 2080 1664
            BEGIN DISPLAY 2080 1664 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_N
            WIRE 2048 1728 2080 1728
            BEGIN DISPLAY 2080 1728 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OV
            WIRE 2048 1792 2080 1792
            BEGIN DISPLAY 2080 1792 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_Z
            WIRE 2048 1856 2080 1856
            BEGIN DISPLAY 2080 1856 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_C
            WIRE 2048 1920 2080 1920
            BEGIN DISPLAY 2080 1920 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(3:0)
            WIRE 1568 1008 1584 1008
            WIRE 1584 1008 1776 1008
            BEGIN DISPLAY 1584 1008 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1472 784 1568 784
        BEGIN BRANCH Instr(3:0)
            WIRE 1568 784 1712 784
            WIRE 1712 784 2432 784
            BEGIN DISPLAY 1712 784 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegTarget
            WIRE 1760 592 1792 592
            BEGIN DISPLAY 1760 592 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 1760 944 1776 944
            BEGIN DISPLAY 1760 944 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 2048 1984 2080 1984
            BEGIN DISPLAY 2080 1984 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 3216 720 3248 720
            BEGIN DISPLAY 3216 720 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2400 592 2432 592
            BEGIN DISPLAY 2400 592 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 2400 528 2432 528
            BEGIN DISPLAY 2400 528 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BUSTAP 1472 1168 1568 1168
        BEGIN BRANCH Instr(8:4)
            WIRE 1568 1168 2096 1168
            WIRE 2096 1168 2672 1168
            WIRE 2672 1168 2672 1680
            WIRE 2672 1680 3104 1680
            BEGIN DISPLAY 2096 1168 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 3072 1616 3104 1616
            BEGIN DISPLAY 3072 1616 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH INW0(15:0)
            WIRE 3088 1456 3104 1456
        END BRANCH
        BEGIN BRANCH INW1(15:0)
            WIRE 3088 1520 3104 1520
        END BRANCH
        BEGIN BRANCH OUTW0(15:0)
            WIRE 3552 1456 3584 1456
        END BRANCH
        IOMARKER 3088 1456 INW0(15:0) R180 28
        IOMARKER 3088 1520 INW1(15:0) R180 28
        IOMARKER 3584 1456 OUTW0(15:0) R0 28
        BEGIN BRANCH MemDataOut(15:0)
            WIRE 3552 1744 3664 1744
            WIRE 3664 1744 3904 1744
            WIRE 3904 1344 3904 1744
            WIRE 3904 1344 3984 1344
            BEGIN DISPLAY 3664 1744 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUResult(15:0)
            WIRE 3632 752 3792 752
            WIRE 3792 752 3792 1024
            WIRE 3792 1024 3792 1280
            WIRE 3792 1280 3984 1280
            BEGIN DISPLAY 3792 1024 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 3952 1216 3984 1216
            BEGIN DISPLAY 3952 1216 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_ALU 3248 816 R0
        END INSTANCE
        BEGIN BRANCH Clk
            WIRE 3072 1392 3104 1392
            BEGIN DISPLAY 3072 1392 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_DataMem 3104 1600 R0
        END INSTANCE
        BEGIN INSTANCE U_MUX2V16 3984 1376 R0
        END INSTANCE
        BEGIN BRANCH RdData2(15:0)
            WIRE 2848 1392 2944 1392
            WIRE 2848 1392 2848 1744
            WIRE 2848 1744 3104 1744
            WIRE 2912 592 2944 592
            WIRE 2944 592 2944 1392
            WIRE 2944 592 2976 592
            WIRE 2976 592 3072 592
            WIRE 3072 592 3072 656
            WIRE 3072 656 3248 656
            BEGIN DISPLAY 2976 592 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdData1(15:0)
            WIRE 2912 528 2976 528
            WIRE 2976 528 3104 528
            WIRE 3104 528 3104 592
            WIRE 3104 592 3248 592
            BEGIN DISPLAY 2976 528 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 3232 528 3248 528
            BEGIN DISPLAY 3232 528 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_PCUpdate 672 176 M0
        END INSTANCE
        BEGIN BRANCH Branch
            WIRE 672 208 704 208
            BEGIN DISPLAY 704 208 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Z
            WIRE 672 400 704 400
            BEGIN DISPLAY 704 400 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OV
            WIRE 672 464 704 464
            BEGIN DISPLAY 704 464 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH C
            WIRE 672 528 704 528
            BEGIN DISPLAY 704 528 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH N
            WIRE 672 592 704 592
            BEGIN DISPLAY 704 592 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(18:16)
            WIRE 672 656 704 656
            BEGIN DISPLAY 704 656 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(15:0)
            WIRE 672 272 704 272
            WIRE 704 272 720 272
            WIRE 720 272 1008 272
            WIRE 1008 272 1376 272
            BEGIN DISPLAY 1008 272 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(23:0)
            WIRE 1312 912 1360 912
            WIRE 1360 912 1472 912
            WIRE 1472 912 1472 1008
            WIRE 1472 1008 1472 1072
            WIRE 1472 1072 1472 1168
            WIRE 1472 1168 1472 1280
            WIRE 1472 1280 1472 1424
            WIRE 1472 192 1472 272
            WIRE 1472 272 1472 432
            WIRE 1472 432 1472 656
            WIRE 1472 656 1472 720
            WIRE 1472 720 1472 784
            WIRE 1472 784 1472 912
            BEGIN DISPLAY 1360 912 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1472 272 1376 272
        BEGIN BRANCH WrData(15:0)
            WIRE 2416 1040 2432 1040
            WIRE 2416 1040 2416 1872
            WIRE 2416 1872 2528 1872
            WIRE 2528 1872 4448 1872
            WIRE 4368 1216 4448 1216
            WIRE 4448 1216 4448 1472
            WIRE 4448 1472 4448 1872
            BEGIN DISPLAY 4448 1472 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
    END SHEET
END SCHEMATIC
