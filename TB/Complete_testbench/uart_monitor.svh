`ifndef uart_monitor
`define uart_monitor

task automatic uart_monitor(input uart_op op, output uart_observation obs);
    localparam int baud_rate = 5209;
    obs = new();

    case (op)
        Uart_tx: begin
            bit found = 1'b0;

            for (int t = 0; t < 100; t++) begin
                @(negedge clk);
                if (tx_pin === 1'b0) begin
                    found = 1'b1;
                    break;
                end
            end

            if (found) begin
                repeat (baud_rate / 2) @(negedge clk);
                obs.tx_start = tx_pin;

                for (int i = 0; i < 8; i++) begin
                    repeat (baud_rate) @(negedge clk);
                    obs.tx_data[i] = tx_pin;
                end

                repeat (baud_rate) @(negedge clk);
                obs.tx_parity = tx_pin;

                repeat (baud_rate) @(negedge clk);
                obs.tx_stop = tx_pin;
            end
        end

        Uart_rx: begin
            obs.valid    = 1'b0;
            obs.data_out = 8'hxx;

            for (int t = 0; t <= 11 * baud_rate + 20; t++) begin
                @(negedge clk);
                if (valid === 1'b1) begin
                    obs.valid    = valid;
                    obs.data_out = data_out;
                    break;
                end
            end
        end

        Uart_tx_rx: begin
            fork
                begin
                    bit found = 1'b0;

                    for (int t = 0; t < 100; t++) begin
                        @(negedge clk);
                        if (tx_pin === 1'b0) begin
                            found = 1'b1;
                            break;
                        end
                    end

                    if (found) begin
                        repeat (baud_rate / 2) @(negedge clk);
                        obs.tx_start = tx_pin;

                        for (int i = 0; i < 8; i++) begin
                            repeat (baud_rate) @(negedge clk);
                            obs.tx_data[i] = tx_pin;
                        end

                        repeat (baud_rate) @(negedge clk);
                        obs.tx_parity = tx_pin;

                        repeat (baud_rate) @(negedge clk);
                        obs.tx_stop = tx_pin;
                    end
                end

                begin
                    obs.valid    = 1'b0;
                    obs.data_out = 8'hxx;

                    for (int t = 0; t <= 11 * baud_rate + 20; t++) begin
                        @(negedge clk);
                        if (valid === 1'b1) begin
                            obs.valid    = valid;
                            obs.data_out = data_out;
                            break;
                        end
                    end
                end
            join
        end
    endcase
endtask

`endif