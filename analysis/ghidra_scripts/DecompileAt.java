import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;

public class DecompileAt extends GhidraScript
{
    @Override
    public void run() throws Exception
    {
        String[] args = getScriptArgs();
        long a = Long.parseLong(args[0].replace("0x", ""), 16);
        Address addr = toAddr(a);
        Function f = getFunctionAt(addr);
        if (f == null)
            f = createFunction(addr, null);

        DecompInterface di = new DecompInterface();
        di.openProgram(currentProgram);
        DecompileResults r = di.decompileFunction(f, 120, monitor);
        println("===== " + f.getName() + " @ " + f.getEntryPoint() + " =====");
        println(r.getDecompiledFunction().getC());
    }
}
