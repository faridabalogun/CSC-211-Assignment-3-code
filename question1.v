
`timescale 1ns/100ps

module question1(
    output f,
    input a, b, c, d
);

    wire c_not, w1,w2,w3;
    
    not #(5) u1 (c_not, c);

    nand #(12) u2 (w1, a, b);

    nand #(12) u3 (w2, w1, c_not);

    or #(10) u4 (w3, c, d);

    xor #(15) u5 (f, w3, w2);

endmodule
