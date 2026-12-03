package org.mozilla.geckoview;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
public class ContentBlockingController {
    private static final String LOGTAG = "GeckoContentBlocking";

    public static class Event {
        public static final int ALLOWED_TRACKING_CONTENT = 32;
        public static final int BLOCKED_CRYPTOMINING_CONTENT = 2048;
        public static final int BLOCKED_EMAILTRACKING_CONTENT = 4194304;
        public static final int BLOCKED_FINGERPRINTING_CONTENT = 64;
        public static final int BLOCKED_SOCIALTRACKING_CONTENT = 65536;
        public static final int BLOCKED_SUSPICIOUS_FINGERPRINTING = 4;
        public static final int BLOCKED_TRACKING_CONTENT = 4096;
        public static final int BLOCKED_UNSAFE_CONTENT = 16384;
        public static final int COOKIES_BLOCKED_ALL = 1073741824;
        public static final int COOKIES_BLOCKED_BY_PERMISSION = 268435456;
        public static final int COOKIES_BLOCKED_FOREIGN = 128;
        public static final int COOKIES_BLOCKED_SOCIALTRACKER = 16777216;
        public static final int COOKIES_BLOCKED_TRACKER = 536870912;
        public static final int COOKIES_LOADED = 32768;
        public static final int COOKIES_LOADED_SOCIALTRACKER = 524288;
        public static final int COOKIES_LOADED_TRACKER = 262144;
        public static final int COOKIES_PARTITIONED_FOREIGN = Integer.MIN_VALUE;
        public static final int LOADED_CRYPTOMINING_CONTENT = 2097152;
        public static final int LOADED_EMAILTRACKING_LEVEL_1_CONTENT = 8388608;
        public static final int LOADED_EMAILTRACKING_LEVEL_2_CONTENT = 256;
        public static final int LOADED_FINGERPRINTING_CONTENT = 1024;
        public static final int LOADED_LEVEL_1_TRACKING_CONTENT = 8192;
        public static final int LOADED_LEVEL_2_TRACKING_CONTENT = 1048576;
        public static final int LOADED_SOCIALTRACKING_CONTENT = 131072;
        public static final int PURGED_BOUNCETRACKER = 7;
        public static final int REPLACED_TRACKING_CONTENT = 16;

        protected Event() {
        }
    }

    public static class LogEntry {
        public final List<BlockingData> blockingData;
        public final String origin;

        public static class BlockingData {
            public final boolean blocked;
            public final int category;
            public final int count;

            @Retention(RetentionPolicy.SOURCE)
            public @interface LogEvent {
            }

            BlockingData(GeckoBundle geckoBundle) {
                this.category = geckoBundle.getInt("category");
                this.blocked = geckoBundle.getBoolean("blocked");
                this.count = geckoBundle.getInt("count");
            }

            protected BlockingData() {
                this.category = 4096;
                this.blocked = false;
                this.count = 0;
            }
        }

        LogEntry(GeckoBundle geckoBundle) {
            this.origin = geckoBundle.getString("origin");
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("blockData");
            ArrayList arrayList = new ArrayList(bundleArray.length);
            for (GeckoBundle geckoBundle2 : bundleArray) {
                arrayList.add(new BlockingData(geckoBundle2));
            }
            this.blockingData = Collections.unmodifiableList(arrayList);
        }

        protected LogEntry() {
            this.origin = null;
            this.blockingData = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<LogEntry> logFromBundle(GeckoBundle geckoBundle) {
        GeckoBundle[] bundleArray = geckoBundle.getBundleArray("log");
        ArrayList arrayList = new ArrayList(bundleArray.length);
        for (GeckoBundle geckoBundle2 : bundleArray) {
            arrayList.add(new LogEntry(geckoBundle2));
        }
        return Collections.unmodifiableList(arrayList);
    }

    public GeckoResult<List<LogEntry>> getLog(GeckoSession geckoSession) {
        return geckoSession.getEventDispatcher().queryBundle("ContentBlocking:RequestLog").map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.ContentBlockingController$$ExternalSyntheticLambda0
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.logFromBundle((GeckoBundle) obj);
            }
        });
    }
}
