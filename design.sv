module lift (
    output reg b, m, u, d,
    input clk, dl,
    input [1:0] cf, rf
);

always @(posedge clk)
begin
    if (dl == 0)
    begin
        b <= 1;
        m <= 0;
        u <= 0;
        d <= 0;
    end
    else if (cf > rf)
    begin
        b <= 0;
        m <= 1;
        u <= 0;
        d <= 1;
    end
    else if (cf < rf)
    begin
        b <= 0;
        m <= 1;
        u <= 1;
        d <= 0;
    end
    else
    begin
        b <= 0;
        m <= 0;
        u <= 0;
        d <= 0;
    end
end

endmodule
