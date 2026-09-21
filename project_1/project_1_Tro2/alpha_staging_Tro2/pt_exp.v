`timescale 1ns / 1ps

`define FIFO_DEPTH	16
`define FIFO_BITS		4
`define FIFO_WIDTH	8
`define FIFO_OUTPUT	128


module pt_exp(
//Inputs
din,start_enc,in_buf_empty,enc_done,clk,rst,
//outputs 
dout,rd_en,enc_start
    );
	 
input clk;
input rst;
input [`FIFO_WIDTH-1:0] din;
input start_enc;
input enc_done;
input in_buf_empty;

output [`FIFO_OUTPUT-1:0] dout;
output rd_en;
output enc_start;

wire clk;
wire rst;
wire [`FIFO_WIDTH-1:0] din;
wire start_enc;
wire enc_done;
wire in_buf_empty;
wire [`FIFO_OUTPUT-1:0] dout;
wire rd_en;
reg enc_start;

reg [`FIFO_WIDTH-1:0] fifo_mem[0:`FIFO_DEPTH-1];
reg [`FIFO_BITS-1:0] wr_pointer;
reg first_block;
reg enc_in_process;
reg rd_en_reg;
reg one_loop;       // ensure encryption is run once every loop

always @(posedge clk or posedge rst) begin
	if(rst) begin
		enc_start <= 1'b0;
		enc_in_process <= 1'b0;
		one_loop <= 1'b0;
	end
	else begin
		if(enc_start)
			enc_start <= 1'b0;
		else if(wr_pointer == 0 && first_block == 1'b0 && one_loop == 1'b0) begin
			enc_start <= 1'b1;
			enc_in_process <= 1'b1;
			one_loop <= 1'b1;
		end
		else if(wr_pointer == 0 && enc_done)
			enc_in_process <= 1'b0;
		
		else if(wr_pointer == 8)
			one_loop <= 1'b0;
	end

end


//reg start_enc_reg;
reg in_buf_empty_reg;
always @(posedge clk or posedge rst)begin
	if(rst)begin
//		start_enc_reg <= 1'b0;
		in_buf_empty_reg <= 1'b0;
	end
	else begin
//		start_enc_reg <= start_enc;
		if(rd_en)
			in_buf_empty_reg <= in_buf_empty;
	end
end


wire rd_en_n = (wr_pointer == 0) && (first_block == 1'b0) && (enc_in_process == 1'b1); //(enc_done == 1'b0);
assign rd_en = ~rd_en_n && (start_enc || (in_buf_empty_reg == 1'b0 && in_buf_empty == 1'b1 && first_block == 1'b0)) && ~in_buf_empty_reg ;


reg start_rd_signal;
always @(posedge clk or posedge rst) begin
	if(rst) begin
		wr_pointer <= `FIFO_BITS'b0;
		first_block <= 1'b1;
		start_rd_signal <= 1'b0;
	end
	else begin
		if(first_block == 1'b1) begin
			if(wr_pointer == 0) begin
				if(rd_en == 1'b1 && start_rd_signal == 1'b1) begin
					wr_pointer <= wr_pointer + 1;
					first_block <= 1'b0;
				end
				else if(rd_en == 1'b1 && start_rd_signal == 1'b0)
					start_rd_signal <= 1'b1;
			end
			else
				wr_pointer <= wr_pointer + 1;
		end
		else begin
			if(wr_pointer == 0) begin
				if(rd_en) begin
					wr_pointer <= wr_pointer + 1;
				end
			end
			else
				wr_pointer <= wr_pointer + 1;
		end		
	end
end

always @(posedge clk) begin
	if(wr_pointer == 0 && rd_en)
		fifo_mem[wr_pointer] <= din;
	else if(wr_pointer != 0)
		fifo_mem[wr_pointer] <= ((rd_en == 1'b1) ? din : 8'h04);
end


//always @(posedge clk or posedge rst)
//	if(rst)
//		dout <= `FIFO_OUTPUT'h00000000000000000000000000000000;
//	else if(enc_start)
//		dout <= {fifo_mem[0], fifo_mem[1], fifo_mem[2], fifo_mem[3], fifo_mem[4], fifo_mem[5], fifo_mem[6], fifo_mem[7], fifo_mem[8], fifo_mem[9], fifo_mem[10], fifo_mem[11], fifo_mem[12], fifo_mem[13], fifo_mem[14], fifo_mem[15]};

assign dout = {fifo_mem[0], fifo_mem[1], fifo_mem[2], fifo_mem[3], fifo_mem[4], fifo_mem[5], fifo_mem[6], fifo_mem[7], fifo_mem[8], fifo_mem[9], fifo_mem[10], fifo_mem[11], fifo_mem[12], fifo_mem[13], fifo_mem[14], fifo_mem[15]};

endmodule
