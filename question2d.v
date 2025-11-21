

`timescale 1ns/100ps
module question2d (
    output wire h,
    input wire a, b, c
);

    
    wire a_not, b_not, c_not;
    
    
    wire w1, w2, w3;



    not #(5) not_a (a_not, a);  
    not #(5) not_b (b_not, b);  
    not #(5) not_c (c_not, c); 
    
  

 
    and #(10) and_w1 (w1, a_not, b_not); 


    and #(10) and_w2 (w2, a, c_not);


    and #(10) and_w3 (w3, b, c);
    

    or #(10) final_output (h, w1, w2, w3);

endmodule