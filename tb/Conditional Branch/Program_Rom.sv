`timescale 1ns/100ps
module Program_Rom(
	input	logic [31:0] Rom_addr,
	output	logic [31:0] Rom_data
);    
  
    always_comb begin
        case (Rom_addr)
			32'h0  : Rom_data = 32'h00000093;	//addi	x1, x0, 0	
			32'h4  : Rom_data = 32'h00800113;	//addi	x2, x0, 8	
			32'h8  : Rom_data = 32'h00300193;	//addi	x3, x0, 3
			32'hc  : Rom_data = 32'hfff00213;	//addi	x4, x0, -1	
			32'h10 : Rom_data = 32'hf9c00293;	//addi	x5, x0, -100	
			32'h14 : Rom_data = 32'h02100663;	//beq 	x0, x1, equal
			32'h18 : Rom_data = 32'h00100593;	//addi	x11, x0, 1
			32'h1c : Rom_data = 32'h02730663;	//beq	x6, x7, end
			32'h20 : Rom_data = 32'h00100513;	//addi	x10, x0, 1
			32'h24 : Rom_data = 32'hfe527ae3;	//bgeu	x4, x5, unsigned_greater_or_equal
			32'h28 : Rom_data = 32'h00100493;	//addi	x9, x0, 1
			32'h2c : Rom_data = 32'hfe42eae3;	//bltu	x5, x4, unsigned_less_than
			32'h30 : Rom_data = 32'h00100413;	//addi	x8, x0, 1
			32'h34 : Rom_data = 32'hfe515ae3;	//bge	x2, x5, greater_or_equal
			32'h38 : Rom_data = 32'h00100393;	//addi	x7, x0, 1
			32'h3C : Rom_data = 32'hfe024ae3;	//blt	x4, x0, less_than
			32'h40 : Rom_data = 32'h00100313;	//addi	x6, x0, 1 
			32'h44 : Rom_data = 32'hfe201ae3;	//bne	x0, x2, not_equal
			32'h48 : Rom_data = 32'h00100613;	//addi	x12, x0, 1
            default: Rom_data = 32'h00000013;   //NOP
        endcase
    end
endmodule

