package com.gunes.tv;

import android.content.Context;
import androidx.room.Room;
import androidx.room.RoomDatabase;
import androidx.room.migration.Migration;
import androidx.sqlite.db.SupportSQLiteDatabase;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b'\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/VodDatabase;", "Landroidx/room/RoomDatabase;", "<init>", "()V", "vodDao", "Lcom/gunes/tv/VodDao;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class VodDatabase extends RoomDatabase {
    private static volatile VodDatabase INSTANCE;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final VodDatabase$Companion$MIGRATION_11_12$1 MIGRATION_11_12 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_11_12$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_source_type_category_added\nON vod_items(source_id, type, category, added_timestamp)");
        }
    };
    private static final VodDatabase$Companion$MIGRATION_12_13$1 MIGRATION_12_13 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_12_13$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("ALTER TABLE vod_items ADD COLUMN imdb_id TEXT");
        }
    };
    private static final VodDatabase$Companion$MIGRATION_13_14$1 MIGRATION_13_14 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_13_14$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_source_name\nON vod_items(source_id, name)");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_source_type_name\nON vod_items(source_id, type, name)");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_source_type_platform\nON vod_items(source_id, type, platform, category, added_timestamp)");
        }
    };
    private static final VodDatabase$Companion$MIGRATION_14_15$1 MIGRATION_14_15 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_14_15$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_playback_state_last_updated ON playback_state(last_updated)");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_source_id_stream_id ON vod_items(source_id, stream_id)");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_watchlist_items_added_timestamp ON watchlist_items(added_timestamp)");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_watchlist_items_source_id_stream_id ON watchlist_items(source_id, stream_id)");
        }
    };
    private static final VodDatabase$Companion$MIGRATION_15_16$1 MIGRATION_15_16 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_15_16$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("ALTER TABLE vod_sources ADD COLUMN poster_url TEXT");
        }
    };
    private static final VodDatabase$Companion$MIGRATION_16_17$1 MIGRATION_16_17 = new Migration() { // from class: com.gunes.tv.VodDatabase$Companion$MIGRATION_16_17$1
        @Override // androidx.room.migration.Migration
        public void migrate(SupportSQLiteDatabase database) {
            Intrinsics.checkNotNullParameter(database, "database");
            database.execSQL("ALTER TABLE vod_items ADD COLUMN search_normalized_name TEXT");
            database.execSQL("CREATE INDEX IF NOT EXISTS index_vod_items_search_norm\nON vod_items(source_id, search_normalized_name)");
            database.execSQL("UPDATE vod_items\nSET search_normalized_name = lower(\n    replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(\n        name,\n        'İ', 'i'), 'I', 'i'), 'ı', 'i'), 'ğ', 'g'), 'Ğ', 'g'), 'ü', 'u'), 'Ü', 'u'),\n        'ş', 's'), 'Ş', 's'), 'ö', 'o'), 'Ö', 'o'), 'ç', 'c'), 'Ç', 'c'), 'â', 'a')\n)\nWHERE search_normalized_name IS NULL");
        }
    };

    public abstract VodDao vodDao();

    /* JADX INFO: compiled from: Database.kt */
    @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000*\u0006\u0005\b\u000b\u000e\u0011\u0014\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u001aR\u0010\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0006R\u0010\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\tR\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\fR\u0010\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000fR\u0010\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0012R\u0010\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0015R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/VodDatabase$Companion;", "", "<init>", "()V", "MIGRATION_11_12", "com/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;", "MIGRATION_12_13", "com/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;", "MIGRATION_13_14", "com/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;", "MIGRATION_14_15", "com/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;", "MIGRATION_15_16", "com/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;", "MIGRATION_16_17", "com/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1", "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;", "INSTANCE", "Lcom/gunes/tv/VodDatabase;", "getDatabase", "context", "Landroid/content/Context;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final VodDatabase getDatabase(Context context) {
            VodDatabase vodDatabase;
            Intrinsics.checkNotNullParameter(context, "context");
            VodDatabase vodDatabase2 = VodDatabase.INSTANCE;
            if (vodDatabase2 != null) {
                return vodDatabase2;
            }
            synchronized (this) {
                Context applicationContext = context.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                vodDatabase = (VodDatabase) Room.databaseBuilder(applicationContext, VodDatabase.class, "vod_database").addMigrations(VodDatabase.MIGRATION_11_12, VodDatabase.MIGRATION_12_13, VodDatabase.MIGRATION_13_14, VodDatabase.MIGRATION_14_15, VodDatabase.MIGRATION_15_16, VodDatabase.MIGRATION_16_17).fallbackToDestructiveMigration().build();
                Companion companion = VodDatabase.INSTANCE;
                VodDatabase.INSTANCE = vodDatabase;
            }
            return vodDatabase;
        }
    }
}
