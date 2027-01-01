package lx.banditsvehicles;

/** Lo llama ZombieBuddy al cargar el jar, antes de aplicar los patches. */
public final class Main {
    private Main() {}

    /**
     * Clases que se tocan. Cargadas de antes, ZombieBuddy las rehace y listo; si la primera vez que se carga una es mientras
     * rehace otra, se le escapa y el parche no se aplica, sin ningun aviso.
     */
    static final String[] TOUCHED = { "zombie.iso.IsoCell", "banditsvehicles.BanditVehicleRuntime", "banditsvehicles.VehiclePathfinder" };

    public static void main(String[] args) {
        for (String name : TOUCHED) {
            try { Class.forName(name, false, Main.class.getClassLoader()); }
            catch (ClassNotFoundException | LinkageError e) { System.out.println(Hooks.TAG + "no esta " + name + ": " + e); }
        }
    }
}
