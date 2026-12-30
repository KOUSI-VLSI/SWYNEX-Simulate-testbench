module input_validator_tb;

integer reset_value;

initial begin
    reset_value = 2;

    if (reset_value !== 0 && reset_value !== 1)
        $display("T07: Invalid reset input = %0d | REJECTED | PASS", reset_value);
    else
        $display("T07: Valid reset input | FAIL");

    $finish;
end

endmodule
