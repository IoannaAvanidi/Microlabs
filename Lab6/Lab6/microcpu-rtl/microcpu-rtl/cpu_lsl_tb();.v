module MCPU_LSL_tb();


reg reset, clk;

//this is our top-level module
//here we are creating an instance about MCPU module
MCPU cpuinst (clk, reset);


initial begin
  reset=1; //set the reset input to 1
  #10  reset=0; //and after 10ps set the reset to zero
end

//here we are just having the clock every 5ps 
always begin
  #5 clk=0; 
  #5 clk=1; 
end


/********OUR ASSEMBLER*****/

integer file, i;
reg[cpuinst.WORD_SIZE-1:0] memi;
parameter  [cpuinst.OPERAND_SIZE-1:0]  R0  = 0; //4'b0000
parameter  [cpuinst.OPERAND_SIZE-1:0]  R1  = 1; //4'b0001
parameter  [cpuinst.OPERAND_SIZE-1:0]  R2  = 2; //4'b0010
initial
begin

    //initialize our registers
    for(i=0;i<256;i=i+1)
    begin
      cpuinst.raminst.mem[i]=0;
    end
    cpuinst.regfileinst.R[0]=0;
    cpuinst.regfileinst.R[1]=0;
    cpuinst.regfileinst.R[2]=0;    
    
    // --- AM 4977 ---
    // High Byte: 19 (00010011), Low Byte: 113 (01110001)
    i=0;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R1, 8'b00001000};   // R1=8 (shift amount)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R2, 8'b00010011};   // R2=19 (High Byte)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_LSL, R0, R2, R1};                 // R0 = 19 << 8 = 4864
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R2, 8'b01110001};   // R2=113 (Low Byte)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_OR, R0, R0, R2};                  // R0 = 4864 | 113 = 4977

    // --- AM 5123 ---
    // High Byte: 20 (00010100), Low Byte: 3 (00000011)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R1, 8'b00001000};   // R1=8 (shift amount)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R2, 8'b00010100};   // R2=20 (High Byte)
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_LSL, R0, R2, R1};                 // R0 = 20 << 8 = 5120
    i=i+1;  cpuinst.raminst.mem[i]={cpuinst.OP_SHORT_TO_REG, R2, 8'b00000011};   // R2=3 (Low Byte)
    i=i+1; cpuinst.raminst.mem[i]={cpuinst.OP_OR, R0, R0, R2}; 
end

endmodule