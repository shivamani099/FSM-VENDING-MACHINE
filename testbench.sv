// Code your testbench here
// or browse Examples

module tb;
  reg clk, rst, coin5, coin10;
  wire dispense, change5;

  integer total;

  v_machine dut(
    clk, rst, coin5, coin10, dispense, change5
  );

  always #5 clk = ~clk;

  task insert_coin(input c5, input c10);
    begin
      @(negedge clk);
      coin5 = c5;
      coin10 = c10;

      @(negedge clk);
      coin5 = 0;
      coin10 = 0;
    end
  endtask

  initial begin
    clk = 0;
    rst = 1;
    coin5 = 0;
    coin10 = 0;
    total = 0;

    #12 rst = 0;

    // Test 1: 5 + 10
    insert_coin(1,0);
    total = 5;
    insert_coin(0,1);
    total = 15;
    #10;

    // Test 2: 5 + 5 + 5
    total = 0;
    insert_coin(1,0);
    total = 5;
    insert_coin(1,0);
    total = 10;
    insert_coin(1,0);
    total = 15;
    #10;

    // Test 3: 10 + 10
    total = 0;
    insert_coin(0,1);
    total = 10;
    insert_coin(0,1);
    total = 20;
    #10;

    $finish;
  end

  initial begin
    $monitor("Time=%0t | Total=Rs.%0d | Coin5=%b | Coin10=%b | Dispense=%b | Change=Rs.%0d",
             $time, total, coin5, coin10, dispense,
             change5 ? 5 : 0);
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars("0,tb");
  end
 
endmodule

     