# JTAG TAP Controller FSM Design and Verification

## Overview

This project implements and verifies a **JTAG TAP (Test Access Port) Controller** based on the IEEE 1149.1 boundary-scan architecture using **SystemVerilog**.

The design models the complete **16-state TAP Controller Finite State Machine (FSM)** and demonstrates state transitions controlled through the `TMS` signal on the rising edge of `TCK`.

The verification environment validates:
- TAP state transitions
- DR (Data Register) path traversal
- IR (Instruction Register) path traversal
- Correct assertion of TAP control signals
- FSM behaviour through waveform analysis

---

## Features

- Complete IEEE 1149.1 TAP FSM implementation
- 16-state JTAG controller
- Synchronous FSM using `posedge TCK`
- Active-high asynchronous reset (`TRST`)
- Separate DR and IR scan path handling
- State decoding signals for every TAP state
- Self-observable simulation through console logs and waveforms

---

## TAP Controller States

| State | Description |
|------|-------------|
| RESET | Test Logic Reset |
| IDLE | Run-Test/Idle |
| SELECT_DR | Select Data Register Scan |
| CAPTURE_DR | Capture Data Register |
| SHIFT_DR | Shift Data Register |
| EXIT1_DR | Exit DR Shift |
| PAUSE_DR | Pause DR Scan |
| EXIT2_DR | Exit Pause DR |
| UPDATE_DR | Update Data Register |
| SELECT_IR | Select Instruction Register Scan |
| CAPTURE_IR | Capture Instruction Register |
| SHIFT_IR | Shift Instruction Register |
| EXIT1_IR | Exit IR Shift |
| PAUSE_IR | Pause IR Scan |
| EXIT2_IR | Exit Pause IR |
| UPDATE_IR | Update Instruction Register |

---

## Design Description

### Inputs

| Signal | Description |
|--------|-------------|
| `TMS`  | Test Mode Select |
| `TCK`  | Test Clock |
| `TRST` | TAP Reset |

### Outputs

### DR Path Signals
- `CaptureDR`
- `ShiftDR`
- `Exit1DR`
- `PauseDR`
- `Exit2DR`
- `UpdateDR`

### IR Path Signals
- `CaptureIR`
- `ShiftIR`
- `Exit1IR`
- `PauseIR`
- `Exit2IR`
- `UpdateIR`

---

## FSM Operation

The TAP controller transitions between states according to the value of `TMS` sampled on the rising edge of `TCK`.

Example:

```systemverilog
always @(posedge TCK) begin
    if(TRST)
        state <= RESET;
    else begin
        case(state)
            RESET:
                if(TMS) state <= RESET;
                else    state <= IDLE;

            IDLE:
                if(TMS) state <= SELECT_DR;
                else    state <= IDLE;

            ...
        endcase
    end
end
```

---

## Project Structure

```text
JTAG-TAP-Controller/
│
├── main.sv          # TAP Controller Design
├── TB.sv            # Testbench
├── README.md
├── Screenshot_1.png
├── Screenshot_2.png
```

---

## Testbench Description

The testbench performs:
1. TAP reset sequence
2. Transition to IDLE state
3. DR path traversal
4. IR path traversal
5. State monitoring using `$display`
6. Waveform dumping and analysis

Clock generation:

```systemverilog
always #10 TCK <= ~TCK;
```

Reset sequence:

```systemverilog
TRST = 1'b1;
repeat(2) @(posedge TCK);
TRST = 1'b0;
```

---

## DR Path Traversal

Applied TMS sequence:

```text
010111011
```

Observed states:

```text
SELECT_DR
CAPTURE_DR
EXIT1_DR
PAUSE_DR
EXIT2_DR
UPDATE_DR
```

---

## IR Path Traversal

Applied TMS sequence:

```text
010111001
```

Observed states:

```text
SELECT_IR
CAPTURE_IR
EXIT1_IR
PAUSE_IR
EXIT2_IR
UPDATE_IR
```

---

## Simulation

### Tools Used

| Tool | Purpose |
|------|---------|
| Vivado Simulator | RTL Simulation |
| ModelSim/QuestaSim | Verification |
| GTKWave | Waveform Analysis |

---

## Compile

```bash
vlog main.sv TB.sv
```

---

## Run Simulation

```bash
vsim tb
run -all
```

---

## Sample Console Output

```text
State : 1(IDLE)
State : 2(SELECT_DR)
DR : 010111011
State : 4(CAPTURE_DR) 0
State : 6(EXIT1_DR) 1
State : 7(PAUSE_DR) 0
State : 8(EXIT2_DR) 1
State : 9(UPDATE_DR) 1
...
IR : 010111001
State : 10(CAPTURE_IR) 0
State : 12(EXIT1_IR) 1
State : 13(PAUSE_IR) 0
State : 14(EXIT2_IR) 1
State : 15(UPDATE_IR) 1
```

---

## Waveform Results

## TAP FSM Waveform

<p align="center">
  <img src="Screenshot%202025-10-08%20014853.png" width="1000">
</p>

### Signals Observed
- `TMS`
- `TCK`
- `TRST`
- `CaptureDR`
- `ShiftDR`
- `Exit1DR`
- `PauseDR`
- `UpdateDR`
- `CaptureIR`
- `ShiftIR`
- `UpdateIR`
- `state[3:0]`

---

## Console Output Snapshot

<p align="center">
  <img src="Screenshot%202025-10-08%20014756.png" width="500">
</p>

---

## Results

- Successfully implemented the complete 16-state JTAG TAP FSM
- Verified DR and IR path transitions
- Correct state transitions observed for applied TMS patterns
- TAP control outputs asserted correctly
- Waveforms matched expected JTAG timing behaviour

---

## Learning Outcomes

- JTAG IEEE 1149.1 architecture
- FSM design in SystemVerilog
- TAP controller state transitions
- Scan chain control concepts
- RTL simulation and debugging
- Verification using waveform analysis

---

## Future Improvements

- Add full scan-chain implementation
- Integrate boundary-scan registers
- Add assertion-based verification
- Develop UVM-based verification environment
- Add randomized TMS sequence testing
- Implement instruction decoding logic

---

## License

This project is open-source and available under the MIT License.
