module basic (
  input  logic i,
  output logic o
);

  always_ff @ (posedge i) begin
    o <= ~o;
  end

endmodule
