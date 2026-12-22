`timescale 1ns / 1ps

module digital_controller_tb;

reg A, B, C, D;
wire Y;
reg expected;
integer i;
integer errors;

digital_controller uut (
    .A(A),
    .B(B),
    .C(C),
    .D(D),
    .Y(Y)
);

initial begin
    errors = 0;
    $display("A B C D | Expected | Actual | Result");

    for (i = 0; i < 16; i = i + 1) begin
        {A, B, C, D} = i;
        expected = (i == 7) ? 1'b1 : 1'b0;
        #10;

        if (Y === expected)
            $display("%b %b %b %b | %b | %b | PASS",
                     A, B, C, D, expected, Y);
        else begin
            $display("%b %b %b %b | %b | %b | FAIL",
                     A, B, C, D, expected, Y);
            errors = errors + 1;
        end
    end

    $display("------------------------------");
    $display("Total errors = %0d", errors);

    if (errors == 0)
        $display("ALL TESTS PASSED");
    else
        $display("TEST FAILED");

    $finish;
end

endmodule