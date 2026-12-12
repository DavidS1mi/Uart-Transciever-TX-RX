`ifndef Uart_transaction
`define Uart_transaction

typedef enum {Uart_tx, Uart_rx, Uart_tx_rx} uart_op;
class uart_transaction;
    rand uart_op op;
    rand logic [7:0] data_tx;
    rand logic [7:0] data_rx;

    function new(uart_op op = Uart_tx, logic [7:0] data_tx = 8'b0, logic [7:0] data_rx = 8'b0);
        this.op = op;
        this.data_tx = data_tx;
        this.data_rx = data_rx;
    endfunction
    function void print(); 
		$display("[%0t] op=%s data_tx=0x%02h data_rx=0x%02h", $time, op.name(), data_tx, data_rx);
	endfunction
endclass
`endif