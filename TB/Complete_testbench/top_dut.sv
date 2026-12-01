`timescale 1ns / 1ps

module top_dut();
logic clk;
initial
        begin
	    clk = 0;
	forever
		    begin
		#5 clk = ~clk;
		    end
    end

UART_IF dut_top_if(
    .clk(clk)
);

transceiver dut(
    .clk(clk),            
    .rst(dut_top_if.rst),            
    .start(dut_top_if.start),          
    .data_in(dut_top_if.data_in),
    .data_out(dut_top_if.data_out),
    .valid(dut_top_if.valid),         
    .rx_pin(dut_top_if.rx_pin),        
    .tx_pin(dut_top_if.tx_pin)         
);
endmodule