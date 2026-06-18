module mmu(
    input  [15:0] virtual_addr,
    input         access_type,      // 0=Read, 1=Write
    input         enable,

    output reg [15:0] physical_addr,
    output reg        page_fault,
    output reg        protection_fault,
    output reg        translation_valid

);

    // --------------------------------------------------
    // Page Table Definition
    // --------------------------------------------------
    //
    // [10]    Valid Bit
    // [9]     Read Permission
    // [8]     Write Permission
    // [7:0]   Physical Frame Number
    //
    // --------------------------------------------------

reg [10:0] page_table [0:255];



integer i;


wire [7:0] vpn;
wire [7:0] offset;

assign vpn    = virtual_addr[15:8];
assign offset = virtual_addr[7:0];

reg valid_bit;
reg read_perm;
reg write_perm;
reg [7:0] frame_number;


initial begin

    for(i=0;i<256;i=i+1)
        page_table[i] = 11'b0;

    // Example Page Table Entries

    page_table[8'h12] = {1'b1,1'b1,1'b1,8'hA5};

    page_table[8'h20] = {1'b1,1'b1,1'b0,8'hB2};

    page_table[8'h30] = 11'b0;

    // -----------------------
    // TLB Initialization
    // -----------------------

end
   always @(*) begin

    physical_addr      = 16'h0000;
    page_fault         = 1'b0;
    protection_fault   = 1'b0;
    translation_valid  = 1'b0;

    if(enable) begin

        valid_bit    = page_table[vpn][10];
        read_perm    = page_table[vpn][9];
        write_perm   = page_table[vpn][8];
        frame_number = page_table[vpn][7:0];

        if(valid_bit == 0) begin

            page_fault = 1'b1;

        end

        else begin

            if(access_type == 1'b0) begin

                if(read_perm) begin

                    physical_addr =
                    {frame_number, offset};

                    translation_valid = 1'b1;

                end

                else begin

                    protection_fault = 1'b1;

                end

            end

            else begin

                if(write_perm) begin

                    physical_addr =
                    {frame_number, offset};

                    translation_valid = 1'b1;

                end

                else begin

                    protection_fault = 1'b1;

                end

            end

        end

    end

end

endmodule