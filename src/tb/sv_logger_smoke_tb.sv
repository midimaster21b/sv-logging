// Example testbench using the logger
module sv_logger_smoke_tb;

   initial begin
      $display("=== Logger Example ===\n");

      // Test with default log level (INFO)
      logger::info("Starting testbench");
      logger::debug("This debug message won't be shown (below INFO level)");
      logger::warning("This is a warning message");

      #10;

      // Change log level to DEBUG to see all messages
      logger::set_log_level(DEBUG);
      logger::debug("Now debug messages are visible");
      logger::info("Processing data packet");

      #20;

      // Simulate some test scenarios
      for (int i = 0; i < 3; i++) begin
	 logger::info($sformatf("Test iteration %0d", i));

	 // Simulate a condition that might cause warnings/errors
	 if (i == 1) begin
	    logger::warning("Unexpected condition detected");
	 end

	 if (i == 2) begin
	    logger::error("Test failed for iteration 2");
	 end

	 #5;
      end

      // Change to higher log level (only errors and fatal)
      #10;
      logger::set_log_level(ERROR);
      logger::info("This info message won't be shown");
      logger::warning("This warning won't be shown");
      logger::error("But this error will be shown");

      #10;
      logger::info("Test completed successfully");

      // Uncomment the line below to see fatal message (will terminate simulation)
      // logger::fatal("Critical failure occurred");

      $finish;
   end // initial begin

   // Example of using logger in a simple ALU module
   reg [7:0] a, b;
   reg [1:0] op;
   wire [7:0] result;

   simple_alu dut (
		   .a(a),
		   .b(b),
		   .op(op),
		   .result(result)
		   );

   initial begin
      #50;
      logger::info("Starting ALU tests");

      // Test addition
      a = 8'h0F; b = 8'h01; op = 2'b00;
      #1;
      logger::info($sformatf("ADD: %0h + %0h = %0h", a, b, result));

      // Test subtraction
      a = 8'h0F; b = 8'h01; op = 2'b01;
      #1;
      logger::info($sformatf("SUB: %0h - %0h = %0h", a, b, result));

      // Test invalid operation
      op = 2'b11;
      #1;
      logger::warning($sformatf("Invalid operation code: %0b", op));
   end // initial begin

endmodule // sv_logger_smoke_tb


// Simple ALU for demonstration
module simple_alu (
		   input [7:0] a, b,
		   input [1:0] op,
		   output reg [7:0] result
		   );

   always @(*) begin
      case (op)
	2'b00: result = a + b;  // ADD
	2'b01: result = a - b;  // SUB
	2'b10: result = a & b;  // AND
	default: result = 8'hxx; // Invalid
      endcase // case (op)
   end

endmodule // simple_alu

