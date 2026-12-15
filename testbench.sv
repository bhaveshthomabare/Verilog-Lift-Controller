`timescale 1ns/1ps

module lift_tb;

reg clk, dl;
reg [1:0] cf, rf;
wire m, u, d, b;
integer i, j;

// Instantiate the lift controller
lift uut (
    .b(b),
    .m(m),
    .u(u),
    .d(d),
    .clk(clk),
    .dl(dl),
    .rf(rf),
    .cf(cf)
);

// Generate clock
initial
begin
    clk = 0;
    forever #10 clk = ~clk;
end

// Save waveform data
initial
begin
    $dumpfile("lift_controller.vcd");
    $dumpvars(0, lift_tb);
end

// Apply test cases
initial
begin
    dl = 0;
    cf = 0;
    rf = 0;

    @(posedge clk);
    #1;
    $display("DL=0 | B=%b M=%b U=%b D=%b", b, m, u, d);

    dl = 1;

    // Test all 16 current-floor/requested-floor combinations
    for (i = 0; i < 4; i = i + 1)
    begin
        for (j = 0; j < 4; j = j + 1)
        begin
            @(negedge clk);
            cf = i;
            rf = j;

            @(posedge clk);
            #1;
            $display(
                "Time=%0t | CF=%0d | RF=%0d | B=%b | M=%b | U=%b | D=%b",
                $time, cf, rf, b, m, u, d
            );
        end
    end

    $display("Lift Controller test sequence completed.");
    #10;
    $finish;
end

endmodule
