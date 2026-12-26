`timescale 1ns/1ps

module testbench;
  logic clk, rst;
  int   errors;

  riscv_single_cycle dut (
    .clk(clk),
    .rst(rst)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  task check(input string name, input logic [31:0] actual, input logic [31:0] expected);
    if (actual === expected)
      $display("PASS  %s = %0d", name, actual);
    else begin
      $display("FAIL  %s = %0d, beklenen %0d", name, actual, expected);
      errors = errors + 1;
    end
  endtask

  always @(negedge clk) begin
    if (!rst)
      $display("t=%0t PC=%0d instr=%h alu=%0d zero=%b pc_src=%b reg_write=%b mem_write=%b",
               $time, dut.pc, dut.instr, dut.alu_result, dut.zero,
               dut.pc_src, dut.reg_write, dut.mem_write);
  end

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);

    errors = 0;
    rst = 1'b1;
    #12 rst = 1'b0;

    repeat (8) @(posedge clk);
    #1;

    check("x1", dut.u_rf.regs[1], 32'd10);
    check("x2", dut.u_rf.regs[2], 32'd6);
    check("x3", dut.u_rf.regs[3], 32'd16);
    check("x4", dut.u_rf.regs[4], 32'd4);
    check("x5", dut.u_rf.regs[5], 32'd16);
    check("x6", dut.u_rf.regs[6], 32'd0);
    check("x7", dut.u_rf.regs[7], 32'd20);
    check("RAM[4]", dut.u_dmem.ram[1], 32'd16);
    check("PC", dut.pc, 32'd36);

    if (errors == 0)
      $display("TUM TESTLER BASARILI");
    else
      $display("%0d TEST BASARISIZ", errors);

    $finish;
  end
endmodule
