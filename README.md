# SystemVerilog Logger

A lightweight, hierarchical logging utility for SystemVerilog designs and testbenches. This logger provides familiar log levels (DEBUG, INFO, WARNING, ERROR, FATAL) with runtime filtering capabilities to help manage simulation output and debug complex designs.

## Features

- **Hierarchical Log Levels**: DEBUG → INFO → WARNING → ERROR → FATAL
- **Runtime Level Control**: Change log verbosity during simulation
- **Timestamp Integration**: Automatic simulation time inclusion in log messages
- **Static Class Design**: No instantiation required, use anywhere in your design
- **Convenience Methods**: Direct access functions for each log level
- **Simulation Control**: FATAL level automatically terminates simulation

## Quick Start

```systemverilog
// Set desired log level (optional, defaults to INFO)
logger::set_log_level(DEBUG);

// Use throughout your design
logger::info("Starting test sequence");
logger::debug("Processing data packet");
logger::warning("Unexpected condition detected");
logger::error("Test assertion failed");
logger::fatal("Critical error - stopping simulation");
```

## Repository Structure

```
├── src/
│   ├── rtl/
│   │   └── sv_logger.sv              # Logger class implementation
│   └── tb/
│       └── sv_logger_smoke_tb.sv     # Example testbench and usage demo
├── sv_logger.core                    # FuseSoC core file
└── README.md                         # This file
```

## Installation

### Using FuseSoC

Add this repository as a library to your FuseSoC configuration:

```bash
fusesoc library add --sync-type git --global midi-cores https://github.com/midimaster21b/rtl-core-library.git
```

Then include it as a dependency in your core file:

```yaml
dependencies:
  - midimaster21b:utils:sv_logger
```

### Manual Integration

Simply copy `src/rtl/sv_logger.sv` into your project and include it in your compilation flow.

## Usage Examples

### Basic Logging

```systemverilog
module my_testbench;
    initial begin
	logger::info("Test started");

	// Your test logic here
	if (error_condition) begin
	    logger::error("Test failed at step 5");
	end else begin
	    logger::info("Test passed");
	end
    end
endmodule
```

### Dynamic Log Level Control

```systemverilog
initial begin
    // Start with minimal logging
    logger::set_log_level(WARNING);

    // During debug phase, increase verbosity
    logger::set_log_level(DEBUG);
    logger::debug("Detailed trace information");

    // Return to normal operation
    logger::set_log_level(INFO);
end
```

### Formatted Messages

```systemverilog
for (int i = 0; i < 10; i++) begin
    logger::info($sformatf("Processing packet %0d of %0d", i+1, 10));
end
```

## Log Levels

| Level   | Purpose | Visibility |
|---------|---------|------------|
| DEBUG   | Detailed trace information | Lowest priority, filtered by default |
| INFO    | General information messages | Default level, always shown |
| WARNING | Unexpected but non-fatal conditions | Always shown |
| ERROR   | Error conditions that don't stop execution | Always shown |
| FATAL   | Critical errors that terminate simulation | Always shown, calls `$fatal()` |

## API Reference

### Core Functions

- `logger::set_log_level(log_level_t level)` - Set the minimum log level to display
- `logger::log(log_level_t level, string msg)` - Log a message at the specified level

### Convenience Functions

- `logger::debug(string msg)` - Log debug message
- `logger::info(string msg)` - Log info message
- `logger::warning(string msg)` - Log warning message
- `logger::error(string msg)` - Log error message
- `logger::fatal(string msg)` - Log fatal message and terminate simulation

## Running the Example

The included smoke test demonstrates all logger functionality:

```bash
# Using FuseSoC
fusesoc run --target=sim midimaster21b::sv_logger

# Using your preferred simulator directly
vlog src/rtl/sv_logger.sv src/tb/sv_logger_smoke_tb.sv
vsim -c tb_logger_example -do "run -all; quit"
```

## What's this logger good for?

While this logger works standalone and is ideal for:

- RTL designs that need internal logging
- Simple testbenches without UVM overhead
- Debug utilities and monitor modules
- Mixed-signal or analog verification

## Contributing

This logger is part of my [RTL Core Library](https://github.com/midimaster21b/rtl-core-library). Contributions, bug reports, and feature requests are welcome!

## License

[Specify your license here]

## Related Projects

- [RTL Core Library](https://github.com/midimaster21b/rtl-core-library) - Collection of reusable RTL components
- [FuseSoC](https://github.com/olofk/fusesoc) - Package manager and build tool for HDL projects

---

**Note**: This logger uses SystemVerilog's `$display`, `$warning`, `$error`, and `$fatal` system tasks. Ensure your simulator supports these features for full functionality.
