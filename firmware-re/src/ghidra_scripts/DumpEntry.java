// Ghidra headless script: dump entry-point disassembly + pseudo-C.
// Run:
//   /opt/ghidra/support/analyzeHeadless work/ghidra atj2157 \
//       -import <file.elf> -processor "ARM:LE:32:v7" \
//       -postScript DumpEntry.java -scriptPath src/ghidra_scripts -deleteProject
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;

public class DumpEntry extends GhidraScript {
    public void run() throws Exception {
        println("=== entry disasm (first 120 instrs) ===");
        InstructionIterator it = currentProgram.getListing()
            .getInstructions(currentProgram.getEntryPoint(), true);
        int n = 0;
        while (it.hasNext() && n < 120) { println(it.next().toString()); n++; }

        Function f = getFunctionAt(currentProgram.getEntryPoint());
        if (f == null) { println("entry is not a defined function"); return; }
        println("=== pseudo-C of entry ===");
        Decompiler decomp = new Decompiler();
        DecompMgrOptions opts = new DecompMgrOptions();
        opts.setProgram(currentProgram);
        opts.setDecompiler(decomp);
        opts.setFunction(f);
        DecompManager mgr = new DecompManager();
        mgr.setDecompOptions(opts);
        mgr.runDecomp(monitor);
        for (DecompResult r : mgr.getDecompResults())
            if (r.hasPseudoCode()) println(r.getPseudoCode().toString());
    }
}
