package org.mozilla.gecko.util;

import android.content.Context;

/* JADX INFO: loaded from: classes8.dex */
public final class HardwareUtils {
    private static final String LOGTAG = "GeckoHardwareUtils";
    private static volatile boolean sInited;
    private static volatile boolean sIsLargeTablet;
    private static volatile boolean sIsSmallTablet;

    private HardwareUtils() {
    }

    public static synchronized void init(Context context) {
        if (sInited) {
            return;
        }
        int i = context.getResources().getConfiguration().screenLayout & 15;
        if (i == 4) {
            sIsLargeTablet = true;
        } else if (i == 3) {
            sIsSmallTablet = true;
        }
        sInited = true;
    }

    public static boolean isTablet(Context context) {
        if (!sInited) {
            init(context);
        }
        return sIsLargeTablet || sIsSmallTablet;
    }
}
