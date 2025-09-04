// Logger class definition with log levels
typedef enum {DEBUG, INFO, WARNING, ERROR, FATAL} log_level_t;

class logger;
   static log_level_t current_level = INFO;  // Default log level

   // Main logging function
   static function void log(log_level_t level, string msg);
      if (level >= current_level) begin
	 case (level)
	   DEBUG:   $display("[DEBUG] %0t: %s", $time, msg);
	   INFO:    $display("[INFO]  %0t: %s", $time, msg);
	   WARNING: $display("[WARN]  %0t: %s", $time, msg);
	   ERROR:   $display("[ERROR] %0t: %s", $time, msg);
	   FATAL:   begin
	      $display("[FATAL] %0t: %s", $time, msg);
	      $fatal(1);  // Terminate simulation
	   end
	 endcase // case (level)
      end // if (level >= current_level)
   endfunction // log

   // Convenience functions for each log level
   static function void debug(string msg);
      log(DEBUG, msg);
   endfunction // debug

   static function void info(string msg);
      log(INFO, msg);
   endfunction // info

   static function void warning(string msg);
      log(WARNING, msg);
   endfunction // warning

   static function void error(string msg);
      log(ERROR, msg);
   endfunction // error

   static function void fatal(string msg);
      log(FATAL, msg);
   endfunction // fatal

   // Function to set log level
   static function void set_log_level(log_level_t level);
      current_level = level;
      $display("Log level set to: %s", level.name());
   endfunction // set_log_level
endclass // logger
