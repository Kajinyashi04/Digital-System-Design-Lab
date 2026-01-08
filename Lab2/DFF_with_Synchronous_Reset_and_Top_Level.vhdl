module DFF_Sync_Reset (
    input      clk,    // Clock input
    input      reset,  // Synchronous reset input
    input      d,      // Data input
    output reg q       // Data output
);

    always @(posedge clk)
    begin

        if (reset)
        begin
            q <= 1'b0;
        end
        else
        begin
            q <= d;
        end
    end

endmodule

module DSD_Lab1 (
    input CLOCK_50,
    input [0:0] KEY,
    input [0:0] SW,
    output [0:0] LEDR,
    output [0:0] LEDG
);

    DFF_Sync_Reset my_dff (
        .clk(CLOCK_50),      
        .reset(~KEY[0]),    
        .d(SW[0]),
        .q(LEDG[0])
    );

    assign LEDR[0] = 1'b0;

endmodule
