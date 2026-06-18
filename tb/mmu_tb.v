`timescale 1ns/1ps

module mmu_tb;

    reg [15:0] virtual_addr;
    reg access_type;
    reg enable;

    wire [15:0] physical_addr;
    wire page_fault;
    wire protection_fault;
    wire translation_valid;
    

    // Instantiate MMU

    mmu DUT (
        
        .virtual_addr(virtual_addr),
        .access_type(access_type),
        .enable(enable),

        .physical_addr(physical_addr),
        .page_fault(page_fault),
        .protection_fault(protection_fault),
        .translation_valid(translation_valid)
        
    );
     

    initial begin

        // Generate waveform file

        $dumpfile("mmu.vcd");
        $dumpvars(0, mmu_tb);

        enable = 1'b1;

       
        //------------------------------------------------
        // TEST 1 : Valid Translation
        //------------------------------------------------

        $display("=================================");
        $display("TEST 1 : VALID TRANSLATION");
        $display("=================================");

        virtual_addr = 16'h1234;
        access_type  = 1'b0;     // READ

        #10;

        $display("VA = %h", virtual_addr);
        $display("PA = %h", physical_addr);
        $display("Translation Valid = %b",
                  translation_valid);

        //------------------------------------------------
        // TEST 2 : Invalid Page
        //------------------------------------------------

        $display(" ");
        $display("=================================");
        $display("TEST 2 : PAGE FAULT");
        $display("=================================");

        virtual_addr = 16'h3010;
        access_type  = 1'b0;

        #10;

        $display("VA = %h", virtual_addr);
        $display("Page Fault = %b",
                  page_fault);

        //------------------------------------------------
        // TEST 3 : Write Protection Fault
        //------------------------------------------------

        $display(" ");
        $display("=================================");
        $display("TEST 3 : PROTECTION FAULT");
        $display("=================================");

        virtual_addr = 16'h20AA;
        access_type  = 1'b1;     // WRITE

        #10;

        $display("VA = %h", virtual_addr);
        $display("Protection Fault = %b",
                  protection_fault);

        //------------------------------------------------
        // END SIMULATION
        //------------------------------------------------

        #20;

        $display(" ");
        $display("Simulation Completed");

        $finish;

    end

endmodule