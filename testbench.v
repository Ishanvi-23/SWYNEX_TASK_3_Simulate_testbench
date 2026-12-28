module testbench;

reg reset, enable, input_a, input_b;
reg expected;
wire out;

integer j;
integer passed, failed;

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .out(out)
);

initial begin

    passed = 0;
    failed = 0;

    $display("DIGITAL CONTROLLER TESTBENCH");
    $display("------------------------------------------");
    $display("CASE | VALIDATION TYPE | EXP | OBS | STATUS");

    // All 18 test cases in one loop

    for (j = 0; j < 18; j = j + 1) begin

        // Normal practice-data validation

        if (j < 16) begin

            {reset, enable, input_a, input_b} = j;

            expected = (!reset && enable &&
                        input_a && input_b);

        end

        // Missing value validation

        else if (j == 16) begin

            reset = 0;
            enable = 1;
            input_a = 1'bx;
            input_b = 1;
            expected = 1'bx;

        end

        // Constraint validation

        else if (j == 17) begin

            reset = 0;
            enable = 1;
            input_a = 1'bz;
            input_b = 1;
            expected = 1'bx;

        end

        #10;

        // Check all test cases

        if (out === expected) begin

            passed = passed + 1;

            if (j < 16)
                $display("T%02d  | Practice Data   |  %b  |  %b  | PASS",
                         j+1, expected, out);

            else if (j == 16)
                $display("T%02d  | Missing Value   |  %b  |  %b  | PASS",
                         j+1, expected, out);

            else
                $display("T%02d  | Constraint      |  %b  |  %b  | PASS",
                         j+1, expected, out);

        end

        else begin

            failed = failed + 1;

            if (j < 16)
                $display("T%02d  | Practice Data   |  %b  |  %b  | FAIL",
                         j+1, expected, out);

            else if (j == 16)
                $display("T%02d  | Missing Value   |  %b  |  %b  | FAIL",
                         j+1, expected, out);

            else
                $display("T%02d  | Constraint      |  %b  |  %b  | FAIL",
                         j+1, expected, out);

        end

    end

    // Final validation report

    $display("------------------------------------------");
    $display("Total Tests  = %0d", passed + failed);
    $display("Passed Tests = %0d", passed);
    $display("Failed Tests = %0d", failed);
    $display("Pass Rate    = %0d%%", passed * 100 / 18);

    if (failed == 0)
        $display("RESULT: ALL VALIDATIONS SUCCESSFUL");
    else
        $display("RESULT: VALIDATION FAILED");

    $finish;

end

endmodule
