module scenes
(
    input  wire [2:0] scene_index,

    output reg [7:0] L0,
    output reg [7:0] L1,
    output reg [7:0] L2,
    output reg [7:0] L3,

    output reg [7:0] F0,
    output reg [7:0] F1,

    output reg [3:0] RELAYS
);

always @(*)
begin

    case(scene_index)

        3'd0:
        begin
            L0 = 0;
            L1 = 0;
            L2 = 0;
            L3 = 0;

            F0 = 0;
            F1 = 0;

            RELAYS = 4'b0000;
        end

        3'd1:
        begin
            L0 = 8'd50;
            L1 = 8'd30;
            L2 = 8'd20;
            L3 = 8'd10;

            F0 = 0;
            F1 = 0;

            RELAYS = 4'b0001;
        end

        3'd2:
        begin
            L0 = 8'd220;
            L1 = 8'd220;
            L2 = 8'd150;
            L3 = 8'd100;

            F0 = 8'd100;
            F1 = 8'd50;

            RELAYS = 4'b0011;
        end

        3'd3:
        begin
            L0 = 8'd10;
            L1 = 8'd10;
            L2 = 8'd0;
            L3 = 8'd0;

            F0 = 0;
            F1 = 0;

            RELAYS = 4'b0000;
        end

        default:
        begin
            L0 = 0;
            L1 = 0;
            L2 = 0;
            L3 = 0;

            F0 = 0;
            F1 = 0;

            RELAYS = 0;
        end

    endcase

end

endmodule