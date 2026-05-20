module forwardingunit(IDEXRnIn, IDEXRmIn, EXMEMRd, MEMWBRd, ForwardA, ForwardB);
    input logic[4:0] IDEXRnIn, IDEXRmIn, EXMEMRd, MEMWBRd;
    output logic[1:0] ForwardA, ForwardB;


    enum { ExRnMatch, ExRmMatch, MemRnMatch, MemRmMatch, none } ps, ns;

    always_comb begin
        case (ps)
            ExRnMatch: if (IDEXRnIn == EXMEMRd) ns = ExRnMatch;
                else if (IDEXRmIn == EXMEMRd) ns = ExRmMatch;
        else if (IDEXRnIn == MEMWBRd) ns = MemRnMatch;
        else if (IDEXRmIn == MEMWBRd) ns = MemRmMatch;
        else ns = none;
            ExRmMatch: if (IDEXRnIn == EXMEMRd) ns = ExRnMatch;
                else if (IDEXRmIn == EXMEMRd) ns = ExRmMatch;
        else if (IDEXRnIn == MEMWBRd) ns = MemRnMatch;
        else if (IDEXRmIn == MEMWBRd) ns = MemRmMatch;
        else ns = none;
        MemRnMatch: if (IDEXRnIn == EXMEMRd) ns = ExRnMatch;
                else if (IDEXRmIn == EXMEMRd) ns = ExRmMatch;
        else if (IDEXRnIn == MEMWBRd) ns = MemRnMatch;
        else if (IDEXRmIn == MEMWBRd) ns = MemRmMatch;
        else ns = none;
            MemRmMatch: if (IDEXRnIn == EXMEMRd) ns = ExRnMatch;
                else if (IDEXRmIn == EXMEMRd) ns = ExRmMatch;
        else if (IDEXRnIn == MEMWBRd) ns = MemRnMatch;
        else if (IDEXRmIn == MEMWBRd) ns = MemRmMatch;
        else ns = none;
        none: if (IDEXRnIn == EXMEMRd) ns = ExRnMatch;
                else if (IDEXRmIn == EXMEMRd) ns = ExRmMatch;
        else if (IDEXRnIn == MEMWBRd) ns = MemRnMatch;
        else if (IDEXRmIn == MEMWBRd) ns = MemRmMatch;
        else ns = none;
        endcase
    end

    always_comb begin
        case (ps)
                ExRnMatch: ForwardA = 01;
                ExRmMatch: ForwardA = 10;
        MemRnMatch: ForwardB = 01;
                MemRmMatch: ForwardB = 10;
        none: ForwardA = 00, ForwardB = 00;
           endcase
    end


endmodule
