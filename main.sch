<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan3e" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_2(31:0)" />
        <signal name="XLXN_3(31:0)" />
        <signal name="XLXN_4(31:0)" />
        <signal name="XLXN_5(31:0)" />
        <signal name="XLXN_6(31:0)" />
        <signal name="XLXN_10(31:0)" />
        <signal name="XLXN_11(31:0)" />
        <signal name="XLXN_12(31:0)" />
        <signal name="XLXN_15(31:0)" />
        <signal name="XLXN_16(31:0)" />
        <signal name="CLK" />
        <signal name="XLXN_27(31:0)" />
        <signal name="IR(31:0)" />
        <signal name="XLXN_30(31:0)" />
        <signal name="IR(19:15)" />
        <signal name="IR(24:20)" />
        <signal name="IR(11:7)" />
        <signal name="XLXN_34(31:0)" />
        <signal name="XLXN_36(31:0)" />
        <signal name="XLXN_38(31:0)" />
        <signal name="XLXN_40(31:0)" />
        <signal name="XLXN_41(31:0)" />
        <signal name="rst" />
        <signal name="IR(6:0)" />
        <signal name="IR(14:12)" />
        <signal name="IR(30)" />
        <signal name="XLXN_58" />
        <signal name="XLXN_59(3:0)" />
        <signal name="XLXN_62" />
        <signal name="XLXN_63" />
        <signal name="XLXN_65" />
        <signal name="XLXN_67" />
        <signal name="XLXN_68" />
        <signal name="XLXN_69" />
        <signal name="XLXN_70(1:0)" />
        <signal name="XLXN_71(1:0)" />
        <signal name="XLXN_72(1:0)" />
        <signal name="XLXN_74" />
        <signal name="XLXN_75" />
        <port polarity="Input" name="CLK" />
        <port polarity="Input" name="rst" />
        <blockdef name="reg_file">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="192" x="32" y="-288" height="256" />
            <line x2="128" y1="-32" y2="-52" x1="116" />
            <line x2="140" y1="-52" y2="-32" x1="128" />
            <line x2="128" y1="-320" y2="-288" x1="128" />
            <line x2="128" y1="0" y2="-32" x1="128" />
            <rect width="32" x="0" y="-262" height="12" />
            <line x2="32" y1="-256" y2="-256" x1="0" />
            <rect width="32" x="0" y="-198" height="12" />
            <line x2="32" y1="-192" y2="-192" x1="0" />
            <rect width="32" x="0" y="-134" height="12" />
            <line x2="32" y1="-128" y2="-128" x1="0" />
            <rect width="32" x="0" y="-70" height="12" />
            <line x2="32" y1="-64" y2="-64" x1="0" />
            <rect width="32" x="224" y="-262" height="12" />
            <line x2="224" y1="-256" y2="-256" x1="256" />
            <rect width="32" x="224" y="-198" height="12" />
            <line x2="224" y1="-192" y2="-192" x1="256" />
        </blockdef>
        <blockdef name="alu">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <line x2="160" y1="-288" y2="-224" x1="32" />
            <line x2="160" y1="-224" y2="-96" x1="160" />
            <line x2="32" y1="-96" y2="-32" x1="160" />
            <line x2="32" y1="-32" y2="-128" x1="32" />
            <line x2="64" y1="-128" y2="-160" x1="32" />
            <line x2="32" y1="-160" y2="-192" x1="64" />
            <line x2="32" y1="-192" y2="-288" x1="32" />
            <rect width="32" x="0" y="-230" height="12" />
            <line x2="32" y1="-224" y2="-224" x1="0" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="12" x="90" y="-64" height="64" />
            <line x2="96" y1="0" y2="-64" x1="96" />
            <line x2="160" y1="-192" y2="-192" x1="192" />
            <rect width="32" x="160" y="-134" height="12" />
            <line x2="160" y1="-128" y2="-128" x1="192" />
        </blockdef>
        <blockdef name="IR_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="112" y1="-224" y2="-192" x1="112" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="OldPc_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="112" y1="-224" y2="-192" x1="112" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="Pc_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="160" y1="0" y2="-32" x1="160" />
            <line x2="112" y1="-224" y2="-192" x1="112" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="mux2a1_32bits">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <line x2="96" y1="-128" y2="-96" x1="32" />
            <line x2="96" y1="-96" y2="-32" x1="96" />
            <line x2="32" y1="-32" y2="0" x1="96" />
            <line x2="32" y1="0" y2="-128" x1="32" />
            <line x2="64" y1="-160" y2="-112" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="0" y="-38" height="12" />
            <line x2="32" y1="-32" y2="-32" x1="0" />
            <rect width="32" x="96" y="-70" height="12" />
            <line x2="96" y1="-64" y2="-64" x1="128" />
        </blockdef>
        <blockdef name="mux3a1_32bits">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <line x2="96" y1="-192" y2="-160" x1="32" />
            <line x2="96" y1="-160" y2="-32" x1="96" />
            <line x2="32" y1="-32" y2="0" x1="96" />
            <line x2="32" y1="0" y2="-192" x1="32" />
            <rect width="12" x="58" y="-224" height="48" />
            <line x2="64" y1="-224" y2="-176" x1="64" />
            <rect width="32" x="0" y="-166" height="12" />
            <line x2="32" y1="-160" y2="-160" x1="0" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="0" y="-38" height="12" />
            <line x2="32" y1="-32" y2="-32" x1="0" />
            <rect width="32" x="96" y="-102" height="12" />
            <line x2="96" y1="-96" y2="-96" x1="128" />
        </blockdef>
        <blockdef name="ALU_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="A_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="B_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="MDR_reg">
            <timestamp>2026-12-4T3:51:18</timestamp>
            <rect width="160" x="32" y="-192" height="160" />
            <line x2="64" y1="-32" y2="-52" x1="52" />
            <line x2="76" y1="-52" y2="-32" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="192" y="-102" height="12" />
            <line x2="192" y1="-96" y2="-96" x1="224" />
        </blockdef>
        <blockdef name="memory">
            <timestamp>2026-12-7T4:43:39</timestamp>
            <rect width="192" x="32" y="-288" height="256" />
            <line x2="128" y1="-32" y2="-52" x1="116" />
            <line x2="140" y1="-52" y2="-32" x1="128" />
            <line x2="128" y1="-320" y2="-288" x1="128" />
            <line x2="128" y1="0" y2="-32" x1="128" />
            <rect width="32" x="0" y="-230" height="12" />
            <line x2="32" y1="-224" y2="-224" x1="0" />
            <rect width="32" x="0" y="-102" height="12" />
            <line x2="32" y1="-96" y2="-96" x1="0" />
            <rect width="32" x="224" y="-230" height="12" />
            <line x2="224" y1="-224" y2="-224" x1="256" />
        </blockdef>
        <blockdef name="immgen">
            <timestamp>2026-12-6T2:10:0</timestamp>
            <line x2="288" y1="-104" y2="-128" x1="32" />
            <line x2="288" y1="-128" y2="0" x1="288" />
            <line x2="32" y1="0" y2="-24" x1="288" />
            <line x2="32" y1="-24" y2="-104" x1="32" />
            <rect width="32" x="0" y="-70" height="12" />
            <line x2="32" y1="-64" y2="-64" x1="0" />
            <rect width="32" x="288" y="-70" height="12" />
            <line x2="320" y1="-64" y2="-64" x1="288" />
        </blockdef>
        <blockdef name="cuatro">
            <timestamp>2026-12-6T4:5:0</timestamp>
            <rect width="64" x="0" y="-64" height="64" />
            <rect width="32" x="64" y="-38" height="12" />
            <line x2="64" y1="-32" y2="-32" x1="96" />
        </blockdef>
        <blockdef name="control_unit">
            <timestamp>2026-12-7T4:1:46</timestamp>
            <line x2="984" y1="-192" y2="-192" x1="72" />
            <line x2="1008" y1="-192" y2="-168" x1="984" />
            <line x2="1008" y1="-168" y2="-72" x1="1008" />
            <line x2="984" y1="-72" y2="-48" x1="1008" />
            <line x2="72" y1="-48" y2="-48" x1="984" />
            <line x2="48" y1="-48" y2="-72" x1="72" />
            <line x2="48" y1="-72" y2="-168" x1="48" />
            <line x2="72" y1="-168" y2="-192" x1="48" />
            <line x2="336" y1="-180" y2="-60" x1="336" />
            <line x2="672" y1="-180" y2="-60" x1="672" />
            <rect width="12" x="138" y="-48" height="48" />
            <line x2="144" y1="0" y2="-48" x1="144" />
            <rect width="12" x="186" y="-48" height="48" />
            <line x2="192" y1="0" y2="-48" x1="192" />
            <line x2="240" y1="0" y2="-48" x1="240" />
            <line x2="288" y1="0" y2="-48" x1="288" />
            <line x2="384" y1="0" y2="-48" x1="384" />
            <line x2="432" y1="0" y2="-48" x1="432" />
            <line x2="480" y1="0" y2="-48" x1="480" />
            <line x2="528" y1="0" y2="-48" x1="528" />
            <line x2="576" y1="0" y2="-48" x1="576" />
            <line x2="624" y1="0" y2="-48" x1="624" />
            <rect width="12" x="714" y="-48" height="48" />
            <line x2="720" y1="0" y2="-48" x1="720" />
            <rect width="12" x="762" y="-48" height="48" />
            <line x2="768" y1="0" y2="-48" x1="768" />
            <rect width="12" x="810" y="-48" height="48" />
            <line x2="816" y1="0" y2="-48" x1="816" />
            <line x2="864" y1="0" y2="-48" x1="864" />
            <line x2="912" y1="0" y2="-48" x1="912" />
            <rect width="12" x="954" y="-48" height="48" />
            <line x2="960" y1="0" y2="-48" x1="960" />
            <line x2="48" y1="-144" y2="-144" x1="0" />
            <line x2="48" y1="-96" y2="-96" x1="0" />
            <line x2="60" y1="-154" y2="-144" x1="48" />
            <line x2="48" y1="-144" y2="-134" x1="60" />
        </blockdef>
        <block symbolname="reg_file" name="XLXI_1">
            <blockpin signalname="XLXN_68" name="we" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="IR(19:15)" name="a0(4:0)" />
            <blockpin signalname="IR(24:20)" name="a1(4:0)" />
            <blockpin signalname="IR(11:7)" name="ad(4:0)" />
            <blockpin signalname="XLXN_40(31:0)" name="di(31:0)" />
            <blockpin signalname="XLXN_10(31:0)" name="do0(31:0)" />
            <blockpin signalname="XLXN_11(31:0)" name="do1(31:0)" />
        </block>
        <block symbolname="mux3a1_32bits" name="XLXI_41">
            <blockpin signalname="XLXN_70(1:0)" name="sel(1:0)" />
            <blockpin signalname="XLXN_4(31:0)" name="d0(31:0)" />
            <blockpin signalname="XLXN_34(31:0)" name="d1(31:0)" />
            <blockpin signalname="XLXN_27(31:0)" name="d2(31:0)" />
            <blockpin signalname="XLXN_6(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="A_reg" name="XLXI_45">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_10(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_4(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="mux3a1_32bits" name="XLXI_40">
            <blockpin signalname="XLXN_71(1:0)" name="sel(1:0)" />
            <blockpin signalname="XLXN_3(31:0)" name="d0(31:0)" />
            <blockpin signalname="XLXN_30(31:0)" name="d1(31:0)" />
            <blockpin signalname="XLXN_36(31:0)" name="d2(31:0)" />
            <blockpin signalname="XLXN_5(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="B_reg" name="XLXI_46">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_11(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_3(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="alu" name="XLXI_4">
            <blockpin signalname="XLXN_6(31:0)" name="srcA(31:0)" />
            <blockpin signalname="XLXN_5(31:0)" name="srcB(31:0)" />
            <blockpin signalname="XLXN_59(3:0)" name="alu_op(3:0)" />
            <blockpin signalname="XLXN_58" name="cmp" />
            <blockpin signalname="XLXN_41(31:0)" name="res(31:0)" />
        </block>
        <block symbolname="ALU_reg" name="XLXI_43">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_41(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="IR_reg" name="XLXI_12">
            <blockpin signalname="XLXN_62" name="we" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_16(31:0)" name="din(31:0)" />
            <blockpin signalname="IR(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="OldPc_reg" name="XLXI_13">
            <blockpin signalname="XLXN_63" name="we" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_27(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_34(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="Pc_reg" name="XLXI_14">
            <blockpin signalname="XLXN_67" name="rst" />
            <blockpin signalname="XLXN_65" name="we" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_2(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_27(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="mux2a1_32bits" name="XLXI_39">
            <blockpin signalname="XLXN_74" name="sel" />
            <blockpin signalname="XLXN_41(31:0)" name="d0(31:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="d1(31:0)" />
            <blockpin signalname="XLXN_2(31:0)" name="y(31:0)" />
        </block>
        <block symbolname="MDR_reg" name="XLXI_47">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_16(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_38(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="memory" name="XLXI_48">
            <blockpin signalname="XLXN_69" name="we" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_3(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_12(31:0)" name="addr(31:0)" />
            <blockpin signalname="XLXN_16(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="mux2a1_32bits" name="XLXI_49">
            <blockpin signalname="XLXN_75" name="sel" />
            <blockpin signalname="XLXN_27(31:0)" name="d0(31:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="d1(31:0)" />
            <blockpin signalname="XLXN_12(31:0)" name="y(31:0)" />
        </block>
        <block symbolname="immgen" name="XLXI_50">
            <blockpin signalname="IR(31:0)" name="inst(31:0)" />
            <blockpin signalname="XLXN_30(31:0)" name="imm(31:0)" />
        </block>
        <block symbolname="cuatro" name="XLXI_51">
            <blockpin signalname="XLXN_36(31:0)" name="q(31:0)" />
        </block>
        <block symbolname="mux3a1_32bits" name="XLXI_52">
            <blockpin signalname="XLXN_72(1:0)" name="sel(1:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="d0(31:0)" />
            <blockpin signalname="XLXN_38(31:0)" name="d1(31:0)" />
            <blockpin signalname="XLXN_27(31:0)" name="d2(31:0)" />
            <blockpin signalname="XLXN_40(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="control_unit" name="XLXI_53">
            <blockpin signalname="IR(6:0)" name="opcode(6:0)" />
            <blockpin signalname="IR(14:12)" name="func3(2:0)" />
            <blockpin signalname="IR(30)" name="func7" />
            <blockpin signalname="XLXN_58" name="cmp" />
            <blockpin signalname="XLXN_62" name="IR_we" />
            <blockpin signalname="XLXN_63" name="OldPc_we" />
            <blockpin signalname="XLXN_65" name="Pc_we" />
            <blockpin signalname="XLXN_67" name="Pc_rst" />
            <blockpin signalname="XLXN_68" name="reg_we" />
            <blockpin signalname="XLXN_69" name="memory_we" />
            <blockpin signalname="XLXN_70(1:0)" name="a_mux(1:0)" />
            <blockpin signalname="XLXN_71(1:0)" name="b_mux(1:0)" />
            <blockpin signalname="XLXN_72(1:0)" name="di_mux(1:0)" />
            <blockpin signalname="XLXN_74" name="D_mux" />
            <blockpin signalname="XLXN_75" name="addr_mux" />
            <blockpin signalname="XLXN_59(3:0)" name="alu_op(3:0)" />
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="rst" name="rst" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1376" y="1616" name="XLXI_1" orien="R0">
        </instance>
        <instance x="2080" y="1344" name="XLXI_41" orien="R0">
        </instance>
        <instance x="1744" y="1184" name="XLXI_45" orien="R0">
        </instance>
        <instance x="2080" y="2128" name="XLXI_40" orien="R0">
        </instance>
        <instance x="1776" y="1968" name="XLXI_46" orien="R0">
        </instance>
        <instance x="2336" y="1776" name="XLXI_4" orien="R0" />
        <instance x="2608" y="1712" name="XLXI_43" orien="R0">
        </instance>
        <instance x="992" y="2080" name="XLXI_13" orien="R0">
        </instance>
        <instance x="832" y="1328" name="XLXI_39" orien="R0">
        </instance>
        <branch name="XLXN_2(31:0)">
            <wire x2="992" y1="1264" y2="1264" x1="960" />
        </branch>
        <branch name="XLXN_3(31:0)">
            <wire x2="464" y1="1600" y2="1600" x1="448" />
            <wire x2="448" y1="1600" y2="2128" x1="448" />
            <wire x2="2032" y1="2128" y2="2128" x1="448" />
            <wire x2="2032" y1="1872" y2="1872" x1="2000" />
            <wire x2="2032" y1="1872" y2="1968" x1="2032" />
            <wire x2="2080" y1="1968" y2="1968" x1="2032" />
            <wire x2="2032" y1="1968" y2="2128" x1="2032" />
        </branch>
        <branch name="XLXN_4(31:0)">
            <wire x2="2016" y1="1088" y2="1088" x1="1968" />
            <wire x2="2016" y1="1088" y2="1184" x1="2016" />
            <wire x2="2080" y1="1184" y2="1184" x1="2016" />
        </branch>
        <branch name="XLXN_5(31:0)">
            <wire x2="2272" y1="2032" y2="2032" x1="2208" />
            <wire x2="2272" y1="1680" y2="2032" x1="2272" />
            <wire x2="2336" y1="1680" y2="1680" x1="2272" />
        </branch>
        <branch name="XLXN_6(31:0)">
            <wire x2="2272" y1="1248" y2="1248" x1="2208" />
            <wire x2="2272" y1="1248" y2="1552" x1="2272" />
            <wire x2="2336" y1="1552" y2="1552" x1="2272" />
        </branch>
        <branch name="XLXN_10(31:0)">
            <wire x2="1680" y1="1360" y2="1360" x1="1632" />
            <wire x2="1680" y1="1088" y2="1360" x1="1680" />
            <wire x2="1744" y1="1088" y2="1088" x1="1680" />
        </branch>
        <branch name="XLXN_11(31:0)">
            <wire x2="1696" y1="1424" y2="1424" x1="1632" />
            <wire x2="1696" y1="1424" y2="1872" x1="1696" />
            <wire x2="1776" y1="1872" y2="1872" x1="1696" />
        </branch>
        <instance x="464" y="1696" name="XLXI_48" orien="R0">
        </instance>
        <instance x="304" y="1536" name="XLXI_49" orien="R0">
        </instance>
        <branch name="XLXN_12(31:0)">
            <wire x2="464" y1="1472" y2="1472" x1="432" />
        </branch>
        <branch name="XLXN_15(31:0)">
            <wire x2="224" y1="688" y2="1504" x1="224" />
            <wire x2="304" y1="1504" y2="1504" x1="224" />
            <wire x2="720" y1="688" y2="688" x1="224" />
            <wire x2="720" y1="688" y2="1296" x1="720" />
            <wire x2="832" y1="1296" y2="1296" x1="720" />
            <wire x2="1168" y1="688" y2="688" x1="720" />
            <wire x2="2896" y1="688" y2="688" x1="1168" />
            <wire x2="2896" y1="688" y2="1616" x1="2896" />
            <wire x2="1168" y1="688" y2="864" x1="1168" />
            <wire x2="1184" y1="864" y2="864" x1="1168" />
            <wire x2="2896" y1="1616" y2="1616" x1="2832" />
        </branch>
        <iomarker fontsize="28" x="560" y="2160" name="CLK" orien="R180" />
        <instance x="816" y="1024" name="XLXI_47" orien="R0">
        </instance>
        <instance x="800" y="1728" name="XLXI_12" orien="R0">
        </instance>
        <branch name="XLXN_16(31:0)">
            <wire x2="752" y1="1472" y2="1472" x1="720" />
            <wire x2="752" y1="1472" y2="1632" x1="752" />
            <wire x2="800" y1="1632" y2="1632" x1="752" />
            <wire x2="816" y1="928" y2="928" x1="752" />
            <wire x2="752" y1="928" y2="1472" x1="752" />
        </branch>
        <branch name="XLXN_27(31:0)">
            <wire x2="240" y1="1072" y2="1440" x1="240" />
            <wire x2="304" y1="1440" y2="1440" x1="240" />
            <wire x2="1168" y1="1072" y2="1072" x1="240" />
            <wire x2="1296" y1="1072" y2="1072" x1="1168" />
            <wire x2="1296" y1="1072" y2="1264" x1="1296" />
            <wire x2="1712" y1="1264" y2="1264" x1="1296" />
            <wire x2="1712" y1="1264" y2="2144" x1="1712" />
            <wire x2="1856" y1="1264" y2="1264" x1="1712" />
            <wire x2="1856" y1="1264" y2="1312" x1="1856" />
            <wire x2="2080" y1="1312" y2="1312" x1="1856" />
            <wire x2="992" y1="1984" y2="1984" x1="928" />
            <wire x2="928" y1="1984" y2="2144" x1="928" />
            <wire x2="1712" y1="2144" y2="2144" x1="928" />
            <wire x2="1184" y1="992" y2="992" x1="1168" />
            <wire x2="1168" y1="992" y2="1072" x1="1168" />
            <wire x2="1296" y1="1264" y2="1264" x1="1216" />
        </branch>
        <branch name="XLXN_30(31:0)">
            <wire x2="1680" y1="1712" y2="1712" x1="1456" />
            <wire x2="1680" y1="1712" y2="2032" x1="1680" />
            <wire x2="2080" y1="2032" y2="2032" x1="1680" />
        </branch>
        <bustap x2="1168" y1="1408" y2="1408" x1="1072" />
        <branch name="IR(19:15)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1264" y="1360" type="branch" />
            <wire x2="1184" y1="1408" y2="1408" x1="1168" />
            <wire x2="1184" y1="1360" y2="1408" x1="1184" />
            <wire x2="1264" y1="1360" y2="1360" x1="1184" />
            <wire x2="1376" y1="1360" y2="1360" x1="1264" />
        </branch>
        <bustap x2="1168" y1="1456" y2="1456" x1="1072" />
        <branch name="IR(24:20)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1264" y="1424" type="branch" />
            <wire x2="1200" y1="1456" y2="1456" x1="1168" />
            <wire x2="1200" y1="1424" y2="1456" x1="1200" />
            <wire x2="1264" y1="1424" y2="1424" x1="1200" />
            <wire x2="1376" y1="1424" y2="1424" x1="1264" />
        </branch>
        <bustap x2="1168" y1="1504" y2="1504" x1="1072" />
        <branch name="XLXN_34(31:0)">
            <wire x2="1664" y1="1984" y2="1984" x1="1216" />
            <wire x2="1664" y1="1280" y2="1984" x1="1664" />
            <wire x2="1872" y1="1280" y2="1280" x1="1664" />
            <wire x2="1872" y1="1248" y2="1280" x1="1872" />
            <wire x2="2080" y1="1248" y2="1248" x1="1872" />
        </branch>
        <instance x="1920" y="2112" name="XLXI_51" orien="R0" />
        <branch name="XLXN_36(31:0)">
            <wire x2="2048" y1="2080" y2="2080" x1="2016" />
            <wire x2="2048" y1="2080" y2="2096" x1="2048" />
            <wire x2="2080" y1="2096" y2="2096" x1="2048" />
        </branch>
        <instance x="1184" y="1024" name="XLXI_52" orien="R0">
        </instance>
        <branch name="XLXN_38(31:0)">
            <wire x2="1184" y1="928" y2="928" x1="1040" />
        </branch>
        <branch name="XLXN_41(31:0)">
            <wire x2="784" y1="720" y2="1232" x1="784" />
            <wire x2="832" y1="1232" y2="1232" x1="784" />
            <wire x2="2576" y1="720" y2="720" x1="784" />
            <wire x2="2576" y1="720" y2="1616" x1="2576" />
            <wire x2="2576" y1="1616" y2="1648" x1="2576" />
            <wire x2="2608" y1="1616" y2="1616" x1="2576" />
            <wire x2="2576" y1="1648" y2="1648" x1="2528" />
        </branch>
        <instance x="1136" y="1776" name="XLXI_50" orien="R0">
        </instance>
        <branch name="IR(31:0)">
            <attrtext style="alignment:SOFT-TCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1072" y="1712" type="branch" />
            <wire x2="1072" y1="1632" y2="1632" x1="1024" />
            <wire x2="1072" y1="1632" y2="1712" x1="1072" />
            <wire x2="1136" y1="1712" y2="1712" x1="1072" />
            <wire x2="1072" y1="1408" y2="1456" x1="1072" />
            <wire x2="1072" y1="1456" y2="1504" x1="1072" />
            <wire x2="1072" y1="1504" y2="1536" x1="1072" />
            <wire x2="1072" y1="1536" y2="1568" x1="1072" />
            <wire x2="1072" y1="1568" y2="1600" x1="1072" />
            <wire x2="1072" y1="1600" y2="1632" x1="1072" />
        </branch>
        <iomarker fontsize="28" x="1088" y="512" name="rst" orien="R180" />
        <bustap x2="1168" y1="1536" y2="1536" x1="1072" />
        <branch name="IR(6:0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1296" y="1504" type="branch" />
            <wire x2="1232" y1="1536" y2="1536" x1="1168" />
            <wire x2="1232" y1="1504" y2="1536" x1="1232" />
            <wire x2="1296" y1="1504" y2="1504" x1="1232" />
            <wire x2="1344" y1="1504" y2="1504" x1="1296" />
            <wire x2="1328" y1="608" y2="864" x1="1328" />
            <wire x2="1344" y1="864" y2="864" x1="1328" />
            <wire x2="1344" y1="864" y2="1504" x1="1344" />
        </branch>
        <bustap x2="1168" y1="1568" y2="1568" x1="1072" />
        <branch name="IR(14:12)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1216" y="1568" type="branch" />
            <wire x2="1216" y1="1568" y2="1568" x1="1168" />
            <wire x2="1248" y1="1568" y2="1568" x1="1216" />
            <wire x2="1248" y1="1520" y2="1568" x1="1248" />
            <wire x2="1360" y1="1520" y2="1520" x1="1248" />
            <wire x2="1360" y1="832" y2="1520" x1="1360" />
            <wire x2="1376" y1="832" y2="832" x1="1360" />
            <wire x2="1376" y1="608" y2="832" x1="1376" />
        </branch>
        <bustap x2="1168" y1="1600" y2="1600" x1="1072" />
        <branch name="IR(30)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1216" y="1600" type="branch" />
            <wire x2="1216" y1="1600" y2="1600" x1="1168" />
            <wire x2="1280" y1="1600" y2="1600" x1="1216" />
            <wire x2="1280" y1="1280" y2="1600" x1="1280" />
            <wire x2="1424" y1="1280" y2="1280" x1="1280" />
            <wire x2="1424" y1="608" y2="1280" x1="1424" />
        </branch>
        <instance x="992" y="1360" name="XLXI_14" orien="R0">
        </instance>
        <branch name="XLXN_40(31:0)">
            <wire x2="1328" y1="928" y2="928" x1="1312" />
            <wire x2="1328" y1="928" y2="1552" x1="1328" />
            <wire x2="1376" y1="1552" y2="1552" x1="1328" />
        </branch>
        <branch name="IR(11:7)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1184" y="1504" type="branch" />
            <wire x2="1184" y1="1504" y2="1504" x1="1168" />
            <wire x2="1216" y1="1504" y2="1504" x1="1184" />
            <wire x2="1216" y1="1488" y2="1504" x1="1216" />
            <wire x2="1376" y1="1488" y2="1488" x1="1216" />
        </branch>
        <branch name="rst">
            <wire x2="1184" y1="512" y2="512" x1="1088" />
        </branch>
        <branch name="CLK">
            <wire x2="592" y1="2160" y2="2160" x1="560" />
            <wire x2="768" y1="2160" y2="2160" x1="592" />
            <wire x2="1056" y1="2160" y2="2160" x1="768" />
            <wire x2="1504" y1="2160" y2="2160" x1="1056" />
            <wire x2="1840" y1="2160" y2="2160" x1="1504" />
            <wire x2="2672" y1="2160" y2="2160" x1="1840" />
            <wire x2="592" y1="1696" y2="2160" x1="592" />
            <wire x2="768" y1="1088" y2="1408" x1="768" />
            <wire x2="768" y1="1408" y2="1760" x1="768" />
            <wire x2="768" y1="1760" y2="2160" x1="768" />
            <wire x2="864" y1="1760" y2="1760" x1="768" />
            <wire x2="1056" y1="1408" y2="1408" x1="768" />
            <wire x2="880" y1="1088" y2="1088" x1="768" />
            <wire x2="1152" y1="1088" y2="1088" x1="880" />
            <wire x2="1312" y1="1088" y2="1088" x1="1152" />
            <wire x2="1312" y1="1088" y2="1248" x1="1312" />
            <wire x2="1808" y1="1248" y2="1248" x1="1312" />
            <wire x2="864" y1="1728" y2="1760" x1="864" />
            <wire x2="880" y1="1024" y2="1088" x1="880" />
            <wire x2="1056" y1="1360" y2="1408" x1="1056" />
            <wire x2="1056" y1="2080" y2="2160" x1="1056" />
            <wire x2="1152" y1="464" y2="1088" x1="1152" />
            <wire x2="1184" y1="464" y2="464" x1="1152" />
            <wire x2="1504" y1="1616" y2="2160" x1="1504" />
            <wire x2="1808" y1="1184" y2="1248" x1="1808" />
            <wire x2="1840" y1="1968" y2="2160" x1="1840" />
            <wire x2="2672" y1="1712" y2="2160" x1="2672" />
        </branch>
        <instance x="1184" y="608" name="XLXI_53" orien="R0">
        </instance>
        <branch name="XLXN_58">
            <wire x2="1472" y1="608" y2="752" x1="1472" />
            <wire x2="2544" y1="752" y2="752" x1="1472" />
            <wire x2="2544" y1="752" y2="1584" x1="2544" />
            <wire x2="2544" y1="1584" y2="1584" x1="2528" />
        </branch>
        <branch name="XLXN_59(3:0)">
            <wire x2="2144" y1="608" y2="784" x1="2144" />
            <wire x2="2304" y1="784" y2="784" x1="2144" />
            <wire x2="2304" y1="784" y2="1792" x1="2304" />
            <wire x2="2432" y1="1792" y2="1792" x1="2304" />
            <wire x2="2432" y1="1776" y2="1792" x1="2432" />
        </branch>
        <branch name="XLXN_62">
            <wire x2="1568" y1="672" y2="672" x1="736" />
            <wire x2="736" y1="672" y2="1488" x1="736" />
            <wire x2="912" y1="1488" y2="1488" x1="736" />
            <wire x2="912" y1="1488" y2="1504" x1="912" />
            <wire x2="1568" y1="608" y2="672" x1="1568" />
        </branch>
        <branch name="XLXN_63">
            <wire x2="256" y1="1328" y2="1840" x1="256" />
            <wire x2="1104" y1="1840" y2="1840" x1="256" />
            <wire x2="1104" y1="1840" y2="1856" x1="1104" />
            <wire x2="704" y1="1328" y2="1328" x1="256" />
            <wire x2="1616" y1="656" y2="656" x1="704" />
            <wire x2="704" y1="656" y2="1328" x1="704" />
            <wire x2="1616" y1="608" y2="656" x1="1616" />
        </branch>
        <branch name="XLXN_65">
            <wire x2="1664" y1="1120" y2="1120" x1="1104" />
            <wire x2="1104" y1="1120" y2="1136" x1="1104" />
            <wire x2="1664" y1="608" y2="1120" x1="1664" />
        </branch>
        <branch name="XLXN_67">
            <wire x2="976" y1="1104" y2="1376" x1="976" />
            <wire x2="1152" y1="1376" y2="1376" x1="976" />
            <wire x2="1136" y1="1104" y2="1104" x1="976" />
            <wire x2="1712" y1="704" y2="704" x1="1136" />
            <wire x2="1136" y1="704" y2="1104" x1="1136" />
            <wire x2="1152" y1="1360" y2="1376" x1="1152" />
            <wire x2="1712" y1="608" y2="704" x1="1712" />
        </branch>
        <branch name="XLXN_68">
            <wire x2="1504" y1="768" y2="1296" x1="1504" />
            <wire x2="1760" y1="768" y2="768" x1="1504" />
            <wire x2="1760" y1="608" y2="768" x1="1760" />
        </branch>
        <branch name="XLXN_69">
            <wire x2="592" y1="736" y2="1376" x1="592" />
            <wire x2="1808" y1="736" y2="736" x1="592" />
            <wire x2="1808" y1="608" y2="736" x1="1808" />
        </branch>
        <branch name="XLXN_70(1:0)">
            <wire x2="1904" y1="608" y2="768" x1="1904" />
            <wire x2="2128" y1="768" y2="768" x1="1904" />
            <wire x2="2128" y1="768" y2="944" x1="2128" />
            <wire x2="2144" y1="944" y2="944" x1="2128" />
            <wire x2="2144" y1="944" y2="1120" x1="2144" />
        </branch>
        <branch name="XLXN_71(1:0)">
            <wire x2="1952" y1="608" y2="800" x1="1952" />
            <wire x2="2288" y1="800" y2="800" x1="1952" />
            <wire x2="2288" y1="800" y2="1888" x1="2288" />
            <wire x2="2288" y1="1888" y2="1888" x1="2144" />
            <wire x2="2144" y1="1888" y2="1904" x1="2144" />
        </branch>
        <branch name="XLXN_72(1:0)">
            <wire x2="2000" y1="784" y2="784" x1="1248" />
            <wire x2="1248" y1="784" y2="800" x1="1248" />
            <wire x2="2000" y1="608" y2="784" x1="2000" />
        </branch>
        <branch name="XLXN_74">
            <wire x2="896" y1="1136" y2="1168" x1="896" />
            <wire x2="1392" y1="1136" y2="1136" x1="896" />
            <wire x2="2048" y1="816" y2="816" x1="1392" />
            <wire x2="1392" y1="816" y2="1136" x1="1392" />
            <wire x2="2048" y1="608" y2="816" x1="2048" />
        </branch>
        <branch name="XLXN_75">
            <wire x2="576" y1="1360" y2="1360" x1="368" />
            <wire x2="368" y1="1360" y2="1376" x1="368" />
            <wire x2="2096" y1="640" y2="640" x1="576" />
            <wire x2="576" y1="640" y2="1360" x1="576" />
            <wire x2="2096" y1="608" y2="640" x1="2096" />
        </branch>
    </sheet>
</drawing>