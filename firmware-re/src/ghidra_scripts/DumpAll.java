// Ghidra headless script: dump every function's disassembly and pseudo-C.
// Run:
//   /opt/ghidra/support/analyzeHeadless work/ghidra drv -import <file.elf> \
//       -processor "ARM:LE:32:v7" -postScript DumpAll.java -scriptPath src/ghidra_scripts
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;

public class DumpAll extends GhidraScript {
    public void run() throws Exception {
        DecompInterface decomp = new DecompInterface();
        decomp.openProgram(currentProgram);
        FunctionIterator fit = currentProgram.getFunctionManager().getFunctions(true);
        while (fit.hasNext()) {
            Function f = fit.next();
            println("=== " + f.getName() + " @ " + f.getEntryPoint() + " ===");
            InstructionIterator it = currentProgram.getListing().getInstructions(f.getBody(), true);
            while (it.hasNext()) println(it.next().toString());
            DecompileResults r = decomp.decompileFunction(f, 60, monitor);
            if (r.decompileCompleted()) println(r.getDecompiledFunction().getC());
        }
    }
}
