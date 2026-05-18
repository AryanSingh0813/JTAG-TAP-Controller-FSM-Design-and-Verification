`timescale 1ns / 1ps

module tb;
  
  reg TMS, TCK, TRST;
  wire CaptureDR, ShiftDR, Exit1DR, PauseDR, Exit2DR, UpdateDR; 
  wire CaptureIR, ShiftIR, Exit1IR, PauseIR, Exit2IR, UpdateIR;
  
  tap_controller dut(
    TMS, TCK, TRST,
    CaptureDR, ShiftDR, Exit1DR, PauseDR, Exit2DR, UpdateDR, 
    CaptureIR, ShiftIR, Exit1IR, PauseIR, Exit2IR, UpdateIR
  );
  
  function string state_name;
    input [3:0] state;
    begin
      case(state)
        4'b0000: state_name = "RESET";
        4'b0001: state_name = "IDLE";
        4'b0010: state_name = "SELECT_DR";
        4'b0011: state_name = "SELECT_IR";
        4'b0100: state_name = "CAPTURE_DR";
        4'b0101: state_name = "SHIFT_DR";
        4'b0110: state_name = "EXIT1_DR";
        4'b0111: state_name = "PAUSE_DR";
        4'b1000: state_name = "EXIT2_DR";
        4'b1001: state_name = "UPDATE_DR";
        4'b1010: state_name = "CAPTURE_IR";
        4'b1011: state_name = "SHIFT_IR";
        4'b1100: state_name = "EXIT1_IR";
        4'b1101: state_name = "PAUSE_IR";
        4'b1110: state_name = "EXIT2_IR";
        4'b1111: state_name = "UPDATE_IR";
        default: state_name = "UNKNOWN";
      endcase
    end
  endfunction
  
  initial begin
    TCK = 1'b0;
  end
  
  always #10 TCK <= ~TCK;
  
  initial begin
    //RESET
    TRST = 1'b1; TMS = 1'b0;
    repeat(2) @(posedge TCK);
    TRST = 1'b0;
    TMS = 1'b0;
    @(posedge TCK);
    $display("State : %0d(%s)", dut.state, state_name(dut.state));

    
    //IDLE
    TMS = 1'b1;
    @(posedge TCK);
    $display("State : %0d(%s)", dut.state, state_name(dut.state));
    
  //DR
    
    $display("DR : 010111011");
    
    //0
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
     
    //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
    //0
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
    
     //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
     
      //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
      //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
      //0
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
    
      //1
		 //AGAIN AT DR
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
      //1
    	 //GOES TO IR
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state)); 
    
   //IR
	
    $display("IR:010111001");
    
    //0
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
     
    //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
    //0
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
    
     //1
    TMS = 1'b1;
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
     
      //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
      //1
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state));
    
      //0
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
    
      //0
    TMS = 1'b0; 
    @(posedge TCK);
    $display("State : %0d(%s) 0", dut.state, state_name(dut.state));
    
      //1 
    TMS = 1'b1; 
    @(posedge TCK);
    $display("State : %0d(%s) 1", dut.state, state_name(dut.state)); 
	
    #10;
    $finish();
    
  end
 
  
endmodule