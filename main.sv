`timescale 1ns / 1ps
module tap_controller(

  input TMS, TCK, TRST,
  output reg CaptureDR = 0, ShiftDR = 0, Exit1DR = 0, PauseDR = 0, Exit2DR = 0, UpdateDR = 0, 
  output reg CaptureIR = 0, ShiftIR = 0, Exit1IR = 0, PauseIR = 0, Exit2IR = 0, UpdateIR = 0
);
  
  typedef enum bit[3:0]{
    RESET      = 4'b0000,      IDLE = 4'b0001, 
    SELECT_DR  = 4'b0010, SELECT_IR = 4'b0011,
    CAPTURE_DR = 4'b0100, SHIFT_DR  = 4'b0101,
    EXIT1_DR   = 4'b0110, PAUSE_DR  = 4'b0111,
    EXIT2_DR   = 4'b1000,UPDATE_DR  = 4'b1001,
    
    CAPTURE_IR = 4'b1010, SHIFT_IR  = 4'b1011,
    EXIT1_IR   = 4'b1100, PAUSE_IR  = 4'b1101,
    EXIT2_IR   = 4'b1110, UPDATE_IR = 4'b1111
  }state_tap;
  
  state_tap state;
  
  always@(posedge TCK)begin
      if(TRST)begin
      	state <= RESET;
           CaptureDR <= 1'b0; 
           ShiftDR 	 <= 1'b0;
           Exit1DR	 <= 1'b0;
           PauseDR   <= 1'b0;
           Exit2DR   <= 1'b0;
           UpdateDR	 <= 1'b0; 
           CaptureDR <= 1'b0; 
           ShiftDR 	 <= 1'b0;
           Exit1DR	 <= 1'b0;
           PauseDR   <= 1'b0;
           Exit2DR   <= 1'b0;
           UpdateDR	 <= 1'b0; 
        end
      else begin
        case(state)
            RESET: begin
            if(TMS) state <= RESET;
            else state <= IDLE;
            end
            IDLE:begin
              if(!TMS) state <= IDLE; 
              else	 state <= SELECT_DR;
            end
            //DR
            SELECT_DR:begin
              if(TMS) state  <= SELECT_IR;
              else 	state  <= CAPTURE_DR;
            end
            CAPTURE_DR:begin
              //CaptureDR 	   <= 1'b1;
              if(!TMS) state <= SHIFT_DR;
              else 	 state <= EXIT1_DR; 
            end
            SHIFT_DR:begin
              //ShiftDR		   <= 1'b1;
              if(TMS)  state <= EXIT1_DR;
              else	 state <= SHIFT_DR;
            end
            EXIT1_DR:begin
              //Exit1DR		   <= 1'b1;
              if(TMS)  state <= UPDATE_DR;
              else	 state <= PAUSE_DR; 
            end
            PAUSE_DR:begin
              //PauseDR        <= 1'b1;
              if(TMS)  state <= EXIT2_DR;
              else	 state <= PAUSE_DR;
            end
            EXIT2_DR:begin
              //Exit2DR        <= 1'b1;
              if(TMS)  state <= UPDATE_DR;
              else 	 state <= SHIFT_DR;
            end
            UPDATE_DR:begin
             // UpdateDR       <= 1'b1;
              if(TMS)  state <= SELECT_DR;
              else     state <= IDLE;
            end
            //IR
            SELECT_IR:begin
              if(TMS)  state <= RESET;
              else	 state <= CAPTURE_IR;
            end
            CAPTURE_IR:begin
              //CaptureIR 	   <= 1'b1;
              if(!TMS) state <= SHIFT_IR;
              else 	 state <= EXIT1_IR;
            end
            SHIFT_IR:begin
              //ShiftIR		   <= 1'b1;
              if(TMS)  state <= EXIT1_IR;
              else	 state <= SHIFT_IR;
            end
            EXIT1_IR:begin
              //Exit1IR		   <= 1'b1;
              if(TMS)  state <= UPDATE_IR;
              else	 state <= PAUSE_IR; 
            end
            PAUSE_IR:begin
              //PauseIR        <= 1'b1;
              if(TMS)  state <= EXIT2_IR;
              else	 state <= PAUSE_IR;
            end
            EXIT2_IR:begin
              //Exit2IR        <= 1'b1;
              if(TMS)  state <= UPDATE_IR;
              else 	 state <= SHIFT_IR;
            end
            UPDATE_IR:begin
              //UpdateIR       <= 1'b1;
              if(TMS)  state <= SELECT_DR;
              else     state <= IDLE;
            end
        endcase
      end
  end
  
  always@(posedge TCK)begin 
    case(state)
      CAPTURE_DR: CaptureDR = 1'b1;
      SHIFT_DR:   ShiftDR   = 1'b1;
      EXIT1_DR:   Exit1DR   = 1'b1;
      PAUSE_DR:   PauseDR   = 1'b1;
      EXIT2_DR:   Exit2DR   = 1'b1;
      UPDATE_DR:  UpdateDR  = 1'b1;
      CAPTURE_IR: CaptureIR = 1'b1;
      SHIFT_IR:   ShiftIR   = 1'b1;
      EXIT1_IR:   Exit1IR   = 1'b1;
      PAUSE_IR:   PauseIR   = 1'b1;
      EXIT2_IR:   Exit2IR   = 1'b1;
      UPDATE_IR:  UpdateIR  = 1'b1;
    endcase
  end
  
endmodule