`default_nettype none

module pmu #(
    parameter  int XLEN        = arch_pkg::XLEN,
    parameter  int CLK_FREQ_HZ = arch_pkg::BoardClkHz / arch_pkg::ClkDiv,
    localparam int OffW        = arch_pkg::PmuOffW
) (
    input  wire  [OffW-1:0] off,
    output logic [XLEN-1:0] rdata,

    input wire [XLEN-1:0] ic_hits,
    input wire [XLEN-1:0] ic_misses,
    input wire [XLEN-1:0] dc_hits,
    input wire [XLEN-1:0] dc_misses
);

  if (XLEN != 32) begin : g_xlen
    $error("pmu implements RV32 only");
  end

  localparam logic [XLEN-1:0] ClkHz = XLEN'(CLK_FREQ_HZ);

  always_comb begin
    case (off)
      OffW'(0): rdata = ic_hits;
      OffW'(1): rdata = ic_misses;
      OffW'(2): rdata = dc_hits;
      OffW'(3): rdata = dc_misses;
      OffW'(4): rdata = ClkHz;
      default:  rdata = '0;
    endcase
  end

endmodule

`default_nettype wire
