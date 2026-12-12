`ifndef uart_observation
`define uart_observation

class uart_observation;
    logic tx_start;
    logic [7:0] tx_data;
    logic tx_parity;
    logic tx_stop;
    logic [7:0] data_out;
    logic valid;
endclass

`endif