`timescale 1ns/1ps

module sequence_detector_tb;

    reg clk;
    reg rst;
    reg din;

    wire detected;

    integer errors;

    // Instantiate DUT
    sequence_detector dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .detected(detected)
    );

    // Clock generation
    initial begin
        clk = 0;

        forever #5 clk = ~clk;
    end

    // Generate waveform
    initial begin
        $dumpfile("sequence_detector.vcd");
        $dumpvars(0, sequence_detector_tb);
    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Input=%b | Detected=%b",
            $time,
            din,
            detected
        );
    end

    // Test procedure
    initial begin

        errors = 0;

        // Reset
        rst = 1;
        din = 0;

        #12;

        rst = 0;

        // ----------------------------------------
        // Test 1: 1011
        // Expected detection
        // ----------------------------------------

        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);

        if (detected !== 1'b1) begin
            $display("FAIL: Sequence 1011 was not detected");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Sequence 1011 detected");
        end

        // ----------------------------------------
        // Test 2: 1001
        // Expected: No detection
        // ----------------------------------------

        send_bit(0);
        send_bit(1);
        send_bit(0);
        send_bit(0);
        send_bit(1);

        if (detected === 1'b1) begin
            $display("FAIL: Incorrect detection for 1001");
            errors = errors + 1;
        end
        else begin
            $display("PASS: No false detection");
        end

        // ----------------------------------------
        // Test 3: 1011011
        // Overlapping detection
        // ----------------------------------------

        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);

        if (detected !== 1'b1) begin
            $display("FAIL: First 1011 not detected");
            errors = errors + 1;
        end
        else begin
            $display("PASS: First 1011 detected");
        end

        send_bit(0);
        send_bit(1);
        send_bit(1);

        if (detected !== 1'b1) begin
            $display("FAIL: Second 1011 not detected");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Second 1011 detected");
        end

        // ----------------------------------------
        // Final result
        // ----------------------------------------

        #10;

        if (errors == 0) begin
            $display("--------------------------------------");
            $display("ALL SEQUENCE DETECTOR TESTS PASSED");
            $display("--------------------------------------");
        end
        else begin
            $display("--------------------------------------");
            $display("TEST FAILED: %0d error(s)", errors);
            $display("--------------------------------------");
        end

        $finish;

    end

    // Task to send one input bit
    task send_bit;
        input bit_value;

        begin
            @(negedge clk);

            din = bit_value;

            @(posedge clk);

            #1;
        end

    endtask

endmodule