## ------
## Comandos de ISim para la simulacion de comportamiento de main (CPU multiciclo)
## (Process Properties -> Use Custom Simulation Command File)
## ------
onerror {resume}

## reloj: empieza en 1, baja a 0 a los 500 ns, periodo 1 us (como en el monociclo).
## primeros flancos de subida: 1, 2, 3 us...
isim force add /main/CLK 1 -value 0 -time 500 ns -repeat 1 us

## reset: en 1 durante los tres primeros flancos (1, 2 y 3 us) y en 0 desde los 3.5 us.
## la FSM arranca en Fetch 0 y el PC en 0.
isim force add /main/rst 1 -value 0 -time 3500 ns

## se registran las senales desde 0 sin mostrarlas, se corre 1 us y despues se agregan a la
## ventana; asi ISim no salta la vista al final.
## instancias en main.vhf: XLXI_1 = reg_file, XLXI_14 = PC, XLXI_13 = OldPC, XLXI_12 = IR,
## XLXI_45 = A, XLXI_46 = B, XLXI_43 = ALUOut, XLXI_47 = MDR, XLXI_53 = control_unit
## (si cambias el esquematico y ISE renumera las instancias, ajusta estos nombres)
wave log /main/CLK /main/rst /main/XLXI_53/estado
wave log /main/XLXI_14/dout /main/XLXI_13/dout /main/XLXI_12/dout
wave log /main/XLXI_45/dout /main/XLXI_46/dout /main/XLXI_43/dout /main/XLXI_47/dout
wave log /main/XLXI_1/regs

## el Fibonacci termina en ~1350 ciclos = ~1.35 ms; aqui corre 1 us y el resto lo corre ISE (Simulation Run Time = 1500 us)
run 1 us

## --- reloj y reset ---
wave add -color #FFFF00 /main/CLK
wave add -color #FF0000 /main/rst

## --- FSM: estado actual (0 Fetch 0, 1 Fetch 1, 2 Decode, 3 Execute, 4 Memory 0, 5 Memory 1, 6 Writeback)
wave add -radix unsigned -color #FFFFFF -name estado /main/XLXI_53/estado

## --- registros sueltos ---
## PC y OldPC (direcciones) en verde, hexadecimal
wave add -radix hex -color #00C000 -name PC     /main/XLXI_14/dout
wave add -radix hex -color #00C000 -name OldPC  /main/XLXI_13/dout
## IR (instruccion) en naranja, hexadecimal
wave add -radix hex -color #FF8000 -name IR     /main/XLXI_12/dout
## operandos A y B en celeste, decimal con signo (dec = signed decimal)
wave add -radix dec -color #00C0FF -name A      /main/XLXI_45/dout
wave add -radix dec -color #00C0FF -name B      /main/XLXI_46/dout
## salida de la ALU en azul (igual que en el monociclo)
wave add -radix dec -color #0000FF -name ALUOut /main/XLXI_43/dout
## dato leido de memoria en magenta
wave add -radix dec -color #C000C0 -name MDR    /main/XLXI_47/dout

## --- banco de registros x0..x31, cada uno en decimal con signo ---
## solo se pintan los importantes; los demas quedan con el color normal.
##   x0 (zero) gris | x1 (ra) y x2 (sp) morado | los que usa el Fibonacci (x5, x6, x10, x11, x12) dorado
## para pintar otro, agrega su numero a la lista que le toque
set grises  {0}
set morados {1 2}
set dorados {5 6 10 11 12}

set regs [group add registros]
for {set i 0} {$i < 32} {incr i} {
  if {[lsearch $grises $i] >= 0} {
    wave add -into $regs -radix dec -color #808080 -name x$i /main/XLXI_1/regs($i)
  } elseif {[lsearch $morados $i] >= 0} {
    wave add -into $regs -radix dec -color #A040FF -name x$i /main/XLXI_1/regs($i)
  } elseif {[lsearch $dorados $i] >= 0} {
    wave add -into $regs -radix dec -color #FFC000 -name x$i /main/XLXI_1/regs($i)
  } else {
    wave add -into $regs -radix dec -name x$i /main/XLXI_1/regs($i)
  }
}
