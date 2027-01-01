package lx.banditsvehicles;

import se.krka.kahlua.integration.annotations.LuaMethod;
import zombie.characters.IsoGameCharacter;
import zombie.characters.IsoPlayer;
import zombie.iso.IsoCell;
import zombie.iso.IsoChunk;
import zombie.iso.IsoChunkMap;
import zombie.iso.IsoWorld;
import zombie.network.GameClient;
import zombie.network.GameServer;
import zombie.vehicles.BaseVehicle;

/**
 * Bandits Vehicles con varios jugadores en la misma PC. El original supone uno solo en tres lugares:
 *  - guarda la ruta de cada jugador por su numero en linea, que en una partida propia es 1 para todos: routeKey;
 *  - mide bordes y reapariciones en el mapa cargado del jugador 1: mapBegin, mapEnd y mapOf;
 *  - decide con IsoPlayer.getInstance(), que va rotando entre los jugadores: focus, unfocus y livePlayer.
 * En linea no cambia nada. Ante cualquier error queda la respuesta del original.
 */
public final class Hooks {
    private Hooks() {}

    static final String TAG = "[LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp] ";
    private static final int NOBODY = 1000;

    private static boolean local() { return !GameClient.client && !GameServer.server; }

    @LuaMethod(name = "lxbv_isLoaded", global = true)
    public static boolean isLoaded() { return true; }

    // ---------------------------------------------------------------- avisos en console.txt, una vez cada uno

    private static int told;

    private static void once(int bit, String text) {
        if ((told & 1 << bit) != 0) return;
        told |= 1 << bit;
        System.out.println(TAG + text);
    }

    private static void failed(int bit, String what, Throwable t) { once(bit, what + ": queda como el original (" + t + ")"); }

    // ---------------------------------------------------------------- la ruta de cada jugador

    public static int routeKey(Object who, int original) {
        try {
            if (!local() || !(who instanceof IsoPlayer)) return original;
            IsoPlayer[] all = IsoPlayer.players;
            for (int i = 0; i < all.length; i++) {
                if (all[i] != who) continue;
                if (i > 0) once(0, "java: cada jugador con su propia ruta");
                return i;
            }
            return NOBODY + original; // un NPC que el juego trata como jugador: que no pise la ruta de nadie
        } catch (Throwable t) {
            failed(1, "rutas", t);
            return original;
        }
    }

    // ---------------------------------------------------------------- el mapa cargado que corresponde

    /** Lo lee el advice de IsoCell.getChunkMap antes que nada: fuera de una busqueda de este mod no hay trabajo. */
    public static boolean searching;
    private static volatile Thread searcher;
    private static int map;

    /** Empieza una busqueda alrededor de ese punto. Devuelve lo que hay que pasarle a mapEnd. */
    public static int mapBegin(double x, double y) {
        int before = searching ? map : -1;
        try {
            if (!local()) return before;
            int best = bestMap(x, y);
            if (best > 0) once(2, "java: bordes y reapariciones en el mapa de cada jugador");
            map = best;
            searcher = Thread.currentThread();
            searching = best > 0;
        } catch (Throwable t) {
            failed(3, "mapas", t);
            searching = false;
        }
        return before;
    }

    public static int mapBegin(Object at) { return at instanceof BaseVehicle v ? mapBegin(v.getX(), v.getY()) : searching ? map : -1; }

    public static void mapEnd(int before) {
        map = before;
        searching = before > 0;
    }

    public static IsoChunkMap mapOf(Object cell, int wanted, IsoChunkMap original) {
        if (wanted != 0 || Thread.currentThread() != searcher) return original;
        IsoChunkMap own = ((IsoCell) cell).chunkMap[map];
        return own != null ? own : original;
    }

    /** El mapa en el que ese punto queda mas adentro: la zona sigue cargada mientras la tenga alguno. */
    static int bestMap(double x, double y) {
        IsoCell cell = IsoWorld.instance == null ? null : IsoWorld.instance.currentCell;
        if (cell == null) return 0;
        int best = 0;
        double most = Double.NEGATIVE_INFINITY;
        for (int i = 0; i < cell.chunkMap.length; i++) {
            IsoChunkMap m = cell.chunkMap[i];
            if (m == null || m.ignore || IsoPlayer.players[i] == null) continue;
            double inside = Math.min(Math.min(x - m.getWorldXMinTiles(), m.getWorldXMaxTiles() - x),
                                     Math.min(y - m.getWorldYMinTiles(), m.getWorldYMaxTiles() - y));
            if (inside > most) { most = inside; best = i; }
        }
        return best;
    }

    // ---------------------------------------------------------------- el jugador que corresponde

    private static volatile Thread looker;
    private static double lookX, lookY;

    public static void focus(Object at) {
        try {
            if (!local()) return;
            if (at instanceof BaseVehicle v) { lookX = v.getX(); lookY = v.getY(); }
            else if (at instanceof IsoChunk c) { lookX = c.wx * 8 + 4; lookY = c.wy * 8 + 4; }
            else return;
            looker = Thread.currentThread();
        } catch (Throwable t) {
            looker = null;
        }
    }

    public static void unfocus() { looker = null; }

    public static IsoPlayer livePlayer(IsoPlayer original) {
        if (looker != Thread.currentThread()) return original;
        IsoPlayer best = nearest(lookX, lookY);
        if (best == null) return original;
        if (best != original) once(4, "java: decide con el jugador mas cercano al auto");
        return best;
    }

    /** El jugador de esta PC mas cercano, con las mismas condiciones del original: vivo, sin modo fantasma ni invisible. */
    static IsoPlayer nearest(double x, double y) {
        IsoPlayer best = null;
        double least = Double.MAX_VALUE;
        for (IsoPlayer p : IsoPlayer.players) {
            if (p == null || p.isDead() || p.isGhostMode() || p.isInvisible()) continue;
            double dx = p.getX() - x, dy = p.getY() - y, d = dx * dx + dy * dy;
            if (d < least) { least = d; best = p; }
        }
        return best;
    }

    /** Para las pruebas: la clave de un personaje cualquiera. */
    static int keyOf(IsoGameCharacter who) { return routeKey(who, 1); }
}
