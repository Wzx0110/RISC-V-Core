`timescale 1ns/100ps
module Program_Rom(
	input	logic [31:0] Rom_addr,
	output	logic [31:0] Rom_data
);    
  
    always_comb begin
        case (Rom_addr)
			32'h0  : Rom_data = 32'h00100093;
			32'h4  : Rom_data = 32'h00a02113;
			32'h8  : Rom_data = 32'h00f03193;
			32'hc  : Rom_data = 32'h00f0c213;
			32'h10 : Rom_data = 32'h00716293;
			32'h14 : Rom_data = 32'h0031f313;
			32'h18 : Rom_data = 32'h00221393;
			32'h1c : Rom_data = 32'h0012d413;
			32'h20 : Rom_data = 32'h40125493;
			32'h24 : Rom_data = 32'h12345537;
			32'h28 : Rom_data = 32'h20000597;
			32'h2c : Rom_data = 32'h00208633;
			32'h30 : Rom_data = 32'h404186b3;
			32'h34 : Rom_data = 32'h00b52733;
			32'h38 : Rom_data = 32'h007437b3;
			32'h3C : Rom_data = 32'h0045f833;
			32'h40 : Rom_data = 32'h00c5e8b3;
			32'h44 : Rom_data = 32'h00e6c933;
			32'h48 : Rom_data = 32'h001799b3;
			32'h4C : Rom_data = 32'h00285a33;
			32'h50 : Rom_data = 32'h4038dab3;
			32'h54 : Rom_data = 32'h00208463;
			32'h58 : Rom_data = 32'h00000b13;
			32'h5c : Rom_data = 32'h00100b13;
			32'h60 : Rom_data = 32'h00419463;
			32'h64 : Rom_data = 32'h00000b93;
			32'h68 : Rom_data = 32'h00100b93;
			32'h6c : Rom_data = 32'h0062c463;
			32'h70 : Rom_data = 32'h00000c13;
			32'h74 : Rom_data = 32'h00100c13;
			32'h78 : Rom_data = 32'h0083d463;
			32'h7c : Rom_data = 32'h00000c93;
			32'h80 : Rom_data = 32'h00100c93;
			32'h84 : Rom_data = 32'h00a4e463;
			32'h88 : Rom_data = 32'h00000d13;
			32'h8C : Rom_data = 32'h00100d13;
			32'h90 : Rom_data = 32'h00c5f463;
			32'h94 : Rom_data = 32'h00000d93;
			32'h98 : Rom_data = 32'h00100d93;
			32'h9c : Rom_data = 32'h05800e6f;
			32'ha0 : Rom_data = 32'h00730eb3;
			32'ha4 : Rom_data = 32'h00d00023;
			32'ha8 : Rom_data = 32'h00d010a3;
			32'hac : Rom_data = 32'h00d02123;
			32'hb0 : Rom_data = 32'h00002083;
			32'hb4 : Rom_data = 32'h00202103;
			32'hb8 : Rom_data = 32'h00101183;
			32'hbc : Rom_data = 32'h00105203;
			32'hc0 : Rom_data = 32'h00205283;
			32'hc4 : Rom_data = 32'h00300303;
			32'hc8 : Rom_data = 32'h00304383;
			32'hcc : Rom_data = 32'h00504403;
			32'hd0 : Rom_data = 32'h02b504b3;
			32'hd4 : Rom_data = 32'h02531633;
			32'hd8 : Rom_data = 32'h025327b3;
			32'hdC : Rom_data = 32'h02533933;
			32'he0 : Rom_data = 32'h02534ab3;
			32'he4 : Rom_data = 32'h02535c33;
			32'he8 : Rom_data = 32'h02536db3;
			32'heC : Rom_data = 32'h02537f33;
			32'hf0 : Rom_data = 32'h00c0006f;
			32'hf4 : Rom_data = 32'h00100213;
			32'hf8 : Rom_data = 32'h000e0267;
			32'hfc : Rom_data = 32'h00000013;
            default: Rom_data = 32'h00000013;   //NOP
        endcase
    end
endmodule
































































































































































































































































	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	





































































































































































