`timescale 1ns / 1ps
interface UART_IF (
    input logic clk
);
    logic rst;
    logic start;
    logic [7:0] data_in;
    logic rx_pin;


    logic [7:0] data_out;
    logic valid;
    logic tx_pin; 
    
endinterface