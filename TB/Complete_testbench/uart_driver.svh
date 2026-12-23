`ifndef uart_driver
`define uart_driver
localparam int baud_rate = 5209;
task automatic drive_transaction(uart_transaction tr);
logic [10:0] packet;
case(tr.op)
    Uart_tx: begin
        @(negedge clk);
        start = 1'b1;
        data_in = tr.data_tx;
        @(negedge clk);
        start = 1'b0;
        repeat (11* baud_rate +10) @(posedge clk);
    end
    Uart_rx:begin
        packet = {1'b1, ^tr.data_rx, tr.data_rx, 1'b0};
        for(int i = 0; i<11; i++) begin
        @(negedge clk);
        rx_pin = packet[i];
        repeat(baud_rate) @(posedge clk);
        end
        @(negedge clk);
        rx_pin = 1'b1;
        repeat(10) @(posedge clk);
    end
    Uart_tx_rx: begin 
        packet = {1'b1, ^tr.data_rx, tr.data_rx, 1'b0};
        fork
            begin
       @(negedge clk);
        start = 1'b1;
        data_in = tr.data_tx;
        @(negedge clk);
        start = 1'b0;
        repeat (11* baud_rate +10) @(posedge clk);
            end
            begin
        for(int i = 0; i<11; i++) begin
        @(negedge clk);
        rx_pin = packet[i];
        repeat(baud_rate) @(posedge clk);
        end
        @(negedge clk);
        rx_pin = 1'b1;
        repeat(10) @(posedge clk);
            end
        join
    end
endcase
endtask


`endif