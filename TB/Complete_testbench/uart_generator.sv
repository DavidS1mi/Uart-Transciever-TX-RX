`ifndef uart_generator
`define uart_generator

class uart_generator;

function uart_transaction transaction_generator();
    uart_transaction tr;
    tr=new();
    if(!tr.randomize())
        $fatal(1, "Randomization failure!");
    return tr;
endfunction

endclass
`endif