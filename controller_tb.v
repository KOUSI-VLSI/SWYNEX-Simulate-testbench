`timescale 1ns/1ps

module controller_tb;

reg reset, enable, input_a, input_b;
wire out;

controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .out(out)
);

initial begin
    $dumpfile("simulation/controller.vcd");
    $dumpvars(0, controller_tb);

    $display("Time Reset Enable A B | Expected Observed");

    reset=0; enable=1; input_a=1; input_b=1;
    #10;
    $display("T01: Expected=1 Observed=%b", out);

    reset=0; enable=0; input_a=1; input_b=1;
    #10;
    $display("T02: Expected=0 Observed=%b", out);

    reset=1; enable=1; input_a=1; input_b=1;
    #10;
    $display("T03: Expected=0 Observed=%b", out);

    reset=0; enable=1; input_a=0; input_b=1;
    #10;
    $display("T04: Expected=0 Observed=%b", out);

    reset=0; enable=1; input_a=1; input_b=0;
    #10;
    $display("T05: Expected=0 Observed=%b", out);

    reset=0; enable=1; input_a=1'bx; input_b=1;
    #10;
    $display("T06: Missing input Expected=x Observed=%b", out);

    $finish;
end

endmodule
