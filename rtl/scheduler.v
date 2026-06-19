module scheduler
(
    input wire clk,
    input wire rst_n,
    input wire tick_10,

    output reg scene_trigger,
    output reg [2:0] scene_index
);

reg [15:0] counter;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        counter       <= 0;
        scene_trigger <= 0;
        scene_index   <= 0;
    end
    else
    begin
        scene_trigger <= 0;

        if(tick_10)
        begin
            counter <= counter + 1'b1;

            case(counter)

                100:
                begin
                    scene_index   <= 3'd1;
                    scene_trigger <= 1'b1;
                end

                300:
                begin
                    scene_index   <= 3'd2;
                    scene_trigger <= 1'b1;
                end

                500:
                begin
                    scene_index   <= 3'd3;
                    scene_trigger <= 1'b1;
                end

            endcase
        end
    end
end

endmodule