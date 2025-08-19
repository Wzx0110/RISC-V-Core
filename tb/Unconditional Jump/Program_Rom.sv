`timescale 1ns/100ps
module Program_Rom(
	input	logic [31:0] Rom_addr,
	output	logic [31:0] Rom_data
);    
  
    always_comb begin
        case (Rom_addr)
			32'h0  : Rom_data = 32'h00100093;	//				addi x1, x0, 1
			32'h4  : Rom_data = 32'h0020a113;   //				slti x2, x1, 2
			32'h8  : Rom_data = 32'h0010f193;   //				andi x3, x1, 1
			32'hc  : Rom_data = 32'h0020e213;   //				ori x4, x1, 2
			32'h10 : Rom_data = 32'h0030c293;   //				xori x5, x1, 3
			32'h14 : Rom_data = 32'h12345337;   //				lui x6, 0x12345
			32'h18 : Rom_data = 32'h00001397;   //				auipc x7, 0x1
			32'h1c : Rom_data = 32'h00008433;   //				add x8, x1, x0
			32'h20 : Rom_data = 32'h400084b3;   //				sub x9, x1, x0
			32'h24 : Rom_data = 32'h0000f533;   //				and x10, x1, x0
			32'h28 : Rom_data = 32'h0000e5b3;   //				or x11, x1, x0
			32'h2c : Rom_data = 32'h0000c633;   //				xor x12, x1, x0
			32'h30 : Rom_data = 32'h001026b3;   //				slt x13, x0, x1
			32'h34 : Rom_data = 32'h00009733;   //				sll x14, x1, x0
			32'h38 : Rom_data = 32'h0000d7b3;   //				srl x15, x1, x0
			32'h3C : Rom_data = 32'h4000d833;   //				sra x16, x1, x0
			32'h40 : Rom_data = 32'h00108463;   //				beq x1, x1, beq_skip
			32'h44 : Rom_data = 32'h00088893;   //				addi x17, x17, 0
			32'h48 : Rom_data = 32'h00188893;   //beq_skip: 	addi x17, x17, 1
			32'h4C : Rom_data = 32'h00009463;   //				bne x1, x0, bne_skip
			32'h50 : Rom_data = 32'h00090913;   //				addi x18, x18, 0  # 若未跳過
			32'h54 : Rom_data = 32'h00190913;   //bne_skip: 	addi x18, x18, 1  # 若跳過
			32'h58 : Rom_data = 32'h00104463;   //				blt x0, x1, blt_skip
			32'h5c : Rom_data = 32'h00098993;   //				addi x19, x19, 0  # 若未跳過
			32'h60 : Rom_data = 32'h00198993;   //blt_skip: 	addi x19, x19, 1  # 若跳過
			32'h64 : Rom_data = 32'h0000d463;   //				bge x1, x0, bge_skip
			32'h68 : Rom_data = 32'h000a0a13;   //				addi x20, x20, 0  # 若未跳過
			32'h6c : Rom_data = 32'h001a0a13;   //bge_skip: 	addi x20, x20, 1  # 若跳過
			32'h70 : Rom_data = 32'h00106463;   //				bltu x0, x1, bltu_skip
			32'h74 : Rom_data = 32'h000a8a93;   //				addi x21, x21, 0  # 若未跳過
			32'h78 : Rom_data = 32'h001a8a93;   //bltu_skip:	addi x21, x21, 1  # 若跳過
			32'h7c : Rom_data = 32'h0000f463;   //				bgeu x1, x0, bgeu_skip
			32'h80 : Rom_data = 32'h000b0b13;   //				addi x22, x22, 0  # 若未跳過
			32'h84 : Rom_data = 32'h001b0b13;   //bgeu_skip: 	addi x22, x22, 1  # 若跳過
			32'h88 : Rom_data = 32'h00800bef;   //				jal x23, jump_label
			32'h8C : Rom_data = 32'h00c00bef;   //				jal x23, end
			32'h90 : Rom_data = 32'h001c0c13;   //jump_label: 	addi x24, x24, 1
			32'h94 : Rom_data = 32'h000b8ce7;   //				jalr x25, x23, 0
			32'h98 : Rom_data = 32'h00000013;   //end:			nop
            default: Rom_data = 32'h00000013;   //NOP
        endcase
    end
endmodule



















































































	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	





































































































































































