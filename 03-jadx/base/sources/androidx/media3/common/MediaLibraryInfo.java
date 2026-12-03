package androidx.media3.common;

import java.util.HashSet;

/* JADX INFO: loaded from: classes6.dex */
public final class MediaLibraryInfo {
    public static final int INTERFACE_VERSION = 10;
    public static final String TAG = "AndroidXMedia3";
    public static final boolean TRACE_ENABLED = true;
    public static final String VERSION = "1.11.1";
    public static final int VERSION_INT = 1011001300;
    public static final String VERSION_SLASHY = "AndroidXMedia3/1.11.1";
    private static boolean enableWorkarounds = true;
    private static final HashSet<String> registeredModules = new HashSet<>();
    private static String registeredModulesString = "media3.common";

    public static boolean enableWorkarounds() {
        return enableWorkarounds;
    }

    public static void setEnableWorkarounds(boolean z) {
        enableWorkarounds = z;
    }

    private MediaLibraryInfo() {
    }

    public static synchronized String registeredModules() {
        return registeredModulesString;
    }

    public static synchronized void registerModule(String str) {
        if (registeredModules.add(str)) {
            registeredModulesString += ", " + str;
        }
    }
}
