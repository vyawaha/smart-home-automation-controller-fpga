module debounce
#
(
    parameter COUNT_MAX = 4
)
(
    input  wire clk,
    input  wire rst_n,
    input  wire tick,
    input  wire async_in,

    output reg  level,
    output reg  rise_pulse
);

reg sync_ff1;
reg sync_ff2;

always @(posedge clk)
begin
    sync_ff1 <= async_in;
    sync_ff2 <= sync_ff1;
end

reg [$clog2(COUNT_MAX+1)-1:0] stable_count;
reg stable_state;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        stable_count <= 0;
        stable_state <= 0;
        level        <= 0;
        rise_pulse   <= 0;
    end
    else
    begin
        rise_pulse <= 0;

        if(tick)
        begin
            if(sync_ff2 != stable_state)
            begin
                stable_count <= stable_count + 1'b1;

                if(stable_count == COUNT_MAX)
                begin
                    stable_state <= sync_ff2;
                    stable_count <= 0;
                end
            end
            else
            begin
                stable_count <= 0;
            end

            if(stable_state && !level)
            begin
                level      <= 1'b1;
                rise_pulse <= 1'b1;
            end
            else if(!stable_state)
            begin
                level <= 1'b0;
            end
        end
    end
end

endmodule