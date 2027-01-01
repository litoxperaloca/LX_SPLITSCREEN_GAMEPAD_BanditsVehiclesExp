package lx.banditsvehicles;

import me.zed_0xff.zombie_buddy.Patch;
import zombie.characters.IsoPlayer;
import zombie.iso.IsoChunkMap;

/** Patches de ZombieBuddy sobre el jar de Bandits Vehicles. Los advices solo delegan en Hooks. */
public final class Patches {
    private Patches() {}

    private static final String RUNTIME = "banditsvehicles.BanditVehicleRuntime", PATHS = "banditsvehicles.VehiclePathfinder";

    // ---- la ruta de cada jugador

    @Patch(className = RUNTIME, methodName = "playerKeyFor")
    public static class RouteKey {
        @Patch.OnExit
        public static void exit(@Patch.Argument(0) Object who, @Patch.Return(readOnly = false) int key) { key = Hooks.routeKey(who, key); }
    }

    // ---- el mapa cargado que corresponde

    @Patch(className = "zombie.iso.IsoCell", methodName = "getChunkMap", strictMatch = true, warmUp = true)
    public static class OwnMap {
        @Patch.OnExit
        public static void exit(@Patch.This Object cell, @Patch.Argument(0) int wanted, @Patch.Return(readOnly = false) IsoChunkMap map) {
            if (Hooks.searching) map = Hooks.mapOf(cell, wanted, map);
        }
    }

    @Patch(className = RUNTIME, methodName = "BV_IsVehicleNearUnloadEdge")
    public static class Edge {
        @Patch.OnEnter
        public static void enter(@Patch.Argument(0) Object vehicle, @Patch.Local("lxbvMap") int before) { before = Hooks.mapBegin(vehicle); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void exit(@Patch.Local("lxbvMap") int before) { Hooks.mapEnd(before); }
    }

    /** Argumentos 5 y 6: donde esta el jugador perseguido. */
    @Patch(className = PATHS, methodName = "findStrictRoadReentrySpot")
    public static class Reentry {
        @Patch.OnEnter
        public static void enter(@Patch.Argument(5) double x, @Patch.Argument(6) double y, @Patch.Local("lxbvMap") int before) { before = Hooks.mapBegin(x, y); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void exit(@Patch.Local("lxbvMap") int before) { Hooks.mapEnd(before); }
    }

    // ---- el jugador que corresponde

    @Patch(className = RUNTIME, methodName = "findLiveLocalPlayer")
    public static class LivePlayer {
        @Patch.OnExit
        public static void exit(@Patch.Return(readOnly = false) IsoPlayer player) { player = Hooks.livePlayer(player); }
    }

    @Patch(className = RUNTIME, methodName = "onChunkRemoveFromWorldEnter")
    public static class ChunkGoes {
        @Patch.OnEnter
        public static void enter(@Patch.Argument(0) Object chunk) { Hooks.focus(chunk); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void exit() { Hooks.unfocus(); }
    }

    @Patch(className = RUNTIME, methodName = "onBaseVehicleRemoveFromWorldEnter")
    public static class VehicleGoes {
        @Patch.OnEnter
        public static void enter(@Patch.Argument(0) Object vehicle) { Hooks.focus(vehicle); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void exit() { Hooks.unfocus(); }
    }

    @Patch(className = RUNTIME, methodName = "onBaseVehicleUpdateExit")
    public static class VehicleRuns {
        @Patch.OnEnter
        public static void enter(@Patch.Argument(0) Object vehicle) { Hooks.focus(vehicle); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void exit() { Hooks.unfocus(); }
    }
}
