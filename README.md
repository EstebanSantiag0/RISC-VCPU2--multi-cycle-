# CPU RISC-V multiciclo (RV32I) en VHDL

CPU de 32 bits que ejecuta instrucciones del conjunto base RISC-V (RV32I), escrito en VHDL-93 para la
tarjeta **Digilent Nexys 2** (FPGA Spartan-3E `xc3s500e-5-fg320`) con **Xilinx ISE 14.7**. Es la
versión multiciclo del CPU de un solo ciclo anterior (`RISC-VCPU`); cada instrucción se reparte en varios
ciclos de reloj y el control es una máquina de estados.

La meta a largo plazo es correr Doom (doomgeneric) con código, datos y heap en la PSRAM de 16 MB de la
tarjeta. Por ahora el CPU está terminado y probado **en simulación**.

## Estado

| Hecho | Pendiente |
|---|---|
| Camino de datos y unidad de control (FSM de 7 estados) | Síntesis del CPU completo y prueba en la tarjeta (UCF) |
| Instrucciones RV32I con acceso a palabras: tipo R, tipo I, `lw`, `sw`, las 6 ramas, `jal`, `jalr`, `lui`, `auipc` | Bytes y medias palabras (`lb`, `lh`, `sb`, `sh`…) |
| Programa de Fibonacci en la memoria, simulado en ISim | Extensión M (multiplicación y división) |
| | PSRAM, UART, VGA, cargador de programas |

## Arquitectura

Camino de datos (esquemático `main.sch`):

- **Registros intermedios:** `PC`, `OldPC`, `IR`, `A`, `B`, `ALUOut` y `MDR`. Solo `PC`, `OldPC` e `IR`
  llevan habilitación de escritura; `A`, `B`, `ALUOut` y `MDR` capturan en cada flanco. El `PC` tiene
  reset síncrono.
- **Banco de registros** (`reg_file`): 32 registros, dos lecturas combinacionales y una escritura;
  `x0` siempre vale 0.
- **ALU** (`alu`): suma, resta, desplazamientos, comparaciones con y sin signo, lógicas e igualdad.
- **Generador de inmediatos** (`immgen`): decodifica el formato I, S, B, U o J a partir del opcode.
- **Memoria única** (`memory`): 1024 palabras de 32 bits (4 KiB) para código y datos, en Block RAM con
  lectura síncrona. Su dirección sale de un mux entre `PC` y `ALUOut`.
- **Muxes:** de entrada de la ALU (`A`/`OldPC`/`PC`/0 y `B`/inmediato/4), de escritura del banco
  (`ALUOut`/`MDR`/`PC`), de entrada del `PC` y de dirección de memoria.

Unidad de control (`control_unit.vhd`): un proceso con reloj guarda el estado y otro combinacional
calcula las salidas. En una rama, `Pc_we = cmp xor cmp_neg`, con `cmp_neg = func3(0)`.

| Estado | Qué hace |
|---|---|
| 0 Fetch 0 | Pone `PC` en la memoria; calcula `PC + 4`; guarda `OldPC` |
| 1 Fetch 1 | Captura la instrucción en `IR`; `PC ← PC + 4` |
| 2 Decode | Lee `rs1` y `rs2`; calcula `OldPC + inmediato` (destino de salto) |
| 3 Execute | Operación de la ALU; en una rama decide si carga el destino en el `PC` |
| 4 Memory 0 | Presenta la dirección; en `sw` escribe |
| 5 Memory 1 | Espera el dato de la memoria (lectura síncrona); `MDR` lo captura |
| 6 Writeback | Escribe `rd`; en `jal` y `jalr` carga el `PC` |

El diagrama de estados está en `diagrama.excalidraw` (se abre en excalidraw.com).

Ciclos por instrucción (no todas duran lo mismo):

| Clase | Ciclos |
|---|---|
| R, I (ALU), `lui`, `jalr`, `sw` | 5 |
| `lw` | 7 |
| Ramas, `jal`, `auipc` | 4 |

## Archivos

| Archivo | Contenido |
|---|---|
| `main.sch` | Esquemático de nivel superior (el módulo `main`, con `CLK` y `rst`) |
| `control_unit.vhd` | FSM de control |
| `alu.vhd`, `reg_file.vhd`, `immgen.vhd`, `memory.vhd` | ALU, banco de registros, inmediatos y memoria |
| `regis.vhd` | Registro estándar; `A_reg`, `B_reg`, `ALU_output` (entidad `ALU_reg`), `IR_reg`, `OldPc_reg`, `Pc_reg` y `MDR_reg` lo envuelven |
| `mux2a1_32bits.vhd`, `mux3a1_32bits.vhd`, `cuatro.vhd` | Muxes y la constante 4 |
| `*.sym` | Símbolos de los módulos para el esquemático |
| `sim_main.cmd` | Comandos de ISim: reloj, reset y ondas con colores |
| `RISC-VCPU2.xise` | Proyecto de ISE 14.7 |

## Cómo simularlo

1. Abre `RISC-VCPU2.xise` en ISE 14.7 y deja `main` como módulo superior.
2. En las propiedades de *Simulate Behavioral Model*, activa *Use Custom Simulation Command File* y
   apunta a `sim_main.cmd`. Pon *Simulation Run Time* en 1500 us.
3. Ejecuta la simulación. Se ven el reloj, el reset, el estado de la FSM, los registros intermedios
   y el banco de registros.

`memory.vhd` trae como valor inicial un programa que calcula la sucesión de Fibonacci. Al terminar
(unos 1350 ciclos, 1.35 ms con el reloj de 1 us), el CPU se queda en el bucle final con `x5 = x6 = 49`
y `x10 = 2971215073`, `x11 = 512559680`, `x12 = 3483774753`. Para correr otro programa, cambia el
valor inicial de la señal `mem` en `memory.vhd`.

## Pruebas

- La unidad de control sola, en ISim: 2798 comprobaciones de las salidas de cada estado para todas las
  clases de instrucción, los ciclos por clase y el reset a media instrucción.
- El CPU completo, en ISim: se compara cada escritura a un registro y cada `sw` (y el ciclo exacto en
  que ocurren) contra un modelo de referencia en Python. Cero diferencias en un programa de cobertura
  de 355 instrucciones, en Fibonacci hasta fib(29) = 514229 y en 43 programas aleatorios (unas 9700
  instrucciones).
- Se comprobó que las pruebas detectan fallos metiéndole a propósito siete errores a una copia del
  RTL (por ejemplo, `srl` con el código de `sra`, o una rama que va a Writeback).

Los bancos de prueba y el modelo de referencia no forman parte de este repositorio.

## Autoría

El diseño (la arquitectura, la máquina de estados y las decisiones de implementación), el código VHDL
y los esquemáticos son trabajo original de Esteban.

Claude (Anthropic) ayudó con las pruebas de simulación (los bancos de prueba y el modelo de
referencia) y con la redacción de este README. A petición de Esteban, también dibujó el aspecto
gráfico de los símbolos de los módulos. Las conexiones de `main.sch` son de Esteban.
