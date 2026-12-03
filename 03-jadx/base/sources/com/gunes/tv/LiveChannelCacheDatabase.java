package com.gunes.tv;

import android.content.Context;
import androidx.room.Room;
import androidx.room.RoomDatabase;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b!\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDatabase;", "Landroidx/room/RoomDatabase;", "<init>", "()V", "liveChannelCacheDao", "Lcom/gunes/tv/LiveChannelCacheDao;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class LiveChannelCacheDatabase extends RoomDatabase {
    private static volatile LiveChannelCacheDatabase INSTANCE;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public abstract LiveChannelCacheDao liveChannelCacheDao();

    /* JADX INFO: compiled from: LiveChannelCacheStore.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;", "", "<init>", "()V", "INSTANCE", "Lcom/gunes/tv/LiveChannelCacheDatabase;", "getDatabase", "context", "Landroid/content/Context;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final LiveChannelCacheDatabase getDatabase(Context context) {
            LiveChannelCacheDatabase liveChannelCacheDatabase;
            Intrinsics.checkNotNullParameter(context, "context");
            LiveChannelCacheDatabase liveChannelCacheDatabase2 = LiveChannelCacheDatabase.INSTANCE;
            if (liveChannelCacheDatabase2 != null) {
                return liveChannelCacheDatabase2;
            }
            synchronized (this) {
                Context applicationContext = context.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                liveChannelCacheDatabase = (LiveChannelCacheDatabase) Room.databaseBuilder(applicationContext, LiveChannelCacheDatabase.class, "live_channel_cache_database").fallbackToDestructiveMigration().build();
                Companion companion = LiveChannelCacheDatabase.INSTANCE;
                LiveChannelCacheDatabase.INSTANCE = liveChannelCacheDatabase;
            }
            return liveChannelCacheDatabase;
        }
    }
}
