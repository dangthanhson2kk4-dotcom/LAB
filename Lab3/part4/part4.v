module part4 (
    input D,
    input Clock,
    output Qa,
    output Qb,
    output Qc
);
    reg qa_reg, qb_reg, qc_reg;

    // Gated D Latch (Level-sensitive)
    always @(D, Clock) begin
        if (Clock)
            qa_reg = D;
    end
    assign Qa = qa_reg;

    // Positive-edge Triggered D Flip-Flop
    always @(posedge Clock) begin
        qb_reg <= D;
    end
    assign Qb = qb_reg;

    // Negative-edge Triggered D Flip-Flop
    always @(negedge Clock) begin
        qc_reg <= D;
    end
    assign Qc = qc_reg;

endmodule