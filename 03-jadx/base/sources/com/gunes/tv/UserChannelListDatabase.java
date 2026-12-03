package com.gunes.tv;

import android.content.Context;
import androidx.room.Room;
import androidx.room.RoomDatabase;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b!\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/UserChannelListDatabase;", "Landroidx/room/RoomDatabase;", "<init>", "()V", "userChannelListDao", "Lcom/gunes/tv/UserChannelListDao;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class UserChannelListDatabase extends RoomDatabase {
    private static volatile UserChannelListDatabase INSTANCE;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public abstract UserChannelListDao userChannelListDao();

    /* JADX INFO: compiled from: UserChannelListsDatabase.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"Lcom/gunes/tv/UserChannelListDatabase$Companion;", "", "<init>", "()V", "INSTANCE", "Lcom/gunes/tv/UserChannelListDatabase;", "getDatabase", "context", "Landroid/content/Context;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final UserChannelListDatabase getDatabase(Context context) {
            UserChannelListDatabase userChannelListDatabase;
            Intrinsics.checkNotNullParameter(context, "context");
            UserChannelListDatabase userChannelListDatabase2 = UserChannelListDatabase.INSTANCE;
            if (userChannelListDatabase2 != null) {
                return userChannelListDatabase2;
            }
            synchronized (this) {
                Context applicationContext = context.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                userChannelListDatabase = (UserChannelListDatabase) Room.databaseBuilder(applicationContext, UserChannelListDatabase.class, "user_channel_lists_database").build();
                Companion companion = UserChannelListDatabase.INSTANCE;
                UserChannelListDatabase.INSTANCE = userChannelListDatabase;
            }
            return userChannelListDatabase;
        }
    }
}
