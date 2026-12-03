package com.gunes.tv;

import androidx.autofill.HintConstants;
import androidx.room.InvalidationTracker;
import androidx.room.RoomMasterTable;
import androidx.room.RoomOpenDelegate;
import androidx.room.migration.AutoMigrationSpec;
import androidx.room.migration.Migration;
import androidx.room.util.DBUtil;
import androidx.room.util.TableInfo;
import androidx.sqlite.SQLite;
import androidx.sqlite.SQLiteConnection;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KClass;

/* JADX INFO: compiled from: VodDatabase_Impl.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0007\u001a\u00020\bH\u0014J\b\u0010\t\u001a\u00020\nH\u0014J\b\u0010\u000b\u001a\u00020\fH\u0016J\"\u0010\r\u001a\u001c\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000f\u0012\u000e\u0012\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000f0\u00100\u000eH\u0014J\u0016\u0010\u0011\u001a\u0010\u0012\f\u0012\n\u0012\u0006\b\u0001\u0012\u00020\u00130\u000f0\u0012H\u0016J*\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\u00102\u001a\u0010\u0016\u001a\u0016\u0012\f\u0012\n\u0012\u0006\b\u0001\u0012\u00020\u00130\u000f\u0012\u0004\u0012\u00020\u00130\u000eH\u0016J\b\u0010\u0017\u001a\u00020\u0006H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/VodDatabase_Impl;", "Lcom/gunes/tv/VodDatabase;", "<init>", "()V", "_vodDao", "Lkotlin/Lazy;", "Lcom/gunes/tv/VodDao;", "createOpenDelegate", "Landroidx/room/RoomOpenDelegate;", "createInvalidationTracker", "Landroidx/room/InvalidationTracker;", "clearAllTables", "", "getRequiredTypeConverterClasses", "", "Lkotlin/reflect/KClass;", "", "getRequiredAutoMigrationSpecClasses", "", "Landroidx/room/migration/AutoMigrationSpec;", "createAutoMigrations", "Landroidx/room/migration/Migration;", "autoMigrationSpecs", "vodDao", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodDatabase_Impl extends VodDatabase {
    public static final int $stable = 8;
    private final Lazy<VodDao> _vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodDatabase_Impl$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodDatabase_Impl._vodDao$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao_Impl _vodDao$lambda$0(VodDatabase_Impl vodDatabase_Impl) {
        return new VodDao_Impl(vodDatabase_Impl);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // androidx.room.RoomDatabase
    public RoomOpenDelegate createOpenDelegate() {
        return new RoomOpenDelegate() { // from class: com.gunes.tv.VodDatabase_Impl$createOpenDelegate$_openDelegate$1
            @Override // androidx.room.RoomOpenDelegate
            public void onCreate(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void onPostMigrate(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
            }

            {
                super(17, "7dcb186c7fe60bbb1c4e25f2cc1917b2", "c77f9962a400de78b6d2b9f75b5782cf");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void createAllTables(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `vod_sources` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `name` TEXT NOT NULL, `source_type` TEXT NOT NULL, `serverUrl` TEXT NOT NULL, `userAgent` TEXT, `referer` TEXT, `origin` TEXT, `username` TEXT, `password` TEXT, `mac_address` TEXT, `cookie` TEXT, `poster_url` TEXT)");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `vod_items` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `source_id` INTEGER NOT NULL, `stream_id` TEXT NOT NULL, `stream_id_internal` INTEGER NOT NULL, `name` TEXT NOT NULL, `poster_url` TEXT, `type` TEXT NOT NULL, `category` TEXT, `plot` TEXT, `playback_url` TEXT, `container_extension` TEXT, `added_timestamp` INTEGER NOT NULL, `year` TEXT, `imdb` TEXT, `platform` TEXT, `trailer` TEXT, `cover_image_url` TEXT, `imdb_id` TEXT, `search_normalized_name` TEXT)");
                SQLite.execSQL(connection, "CREATE UNIQUE INDEX IF NOT EXISTS `index_vod_items_stream_id_source_id` ON `vod_items` (`stream_id`, `source_id`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_stream_id` ON `vod_items` (`source_id`, `stream_id`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_type_category_added_timestamp` ON `vod_items` (`source_id`, `type`, `category`, `added_timestamp`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_name` ON `vod_items` (`source_id`, `name`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_type_name` ON `vod_items` (`source_id`, `type`, `name`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_type_platform_category_added_timestamp` ON `vod_items` (`source_id`, `type`, `platform`, `category`, `added_timestamp`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_vod_items_source_id_search_normalized_name` ON `vod_items` (`source_id`, `search_normalized_name`)");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `playback_state` (`stream_id` TEXT NOT NULL, `last_position_ms` INTEGER NOT NULL, `duration_ms` INTEGER NOT NULL, `episode_number` INTEGER, `episode_title` TEXT, `last_updated` INTEGER NOT NULL, PRIMARY KEY(`stream_id`))");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_playback_state_last_updated` ON `playback_state` (`last_updated`)");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `watchlist_items` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `source_id` INTEGER NOT NULL, `stream_id` TEXT NOT NULL, `name` TEXT NOT NULL, `poster_url` TEXT, `type` TEXT NOT NULL, `added_timestamp` INTEGER NOT NULL)");
                SQLite.execSQL(connection, "CREATE UNIQUE INDEX IF NOT EXISTS `index_watchlist_items_stream_id_source_id` ON `watchlist_items` (`stream_id`, `source_id`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_watchlist_items_source_id_stream_id` ON `watchlist_items` (`source_id`, `stream_id`)");
                SQLite.execSQL(connection, "CREATE INDEX IF NOT EXISTS `index_watchlist_items_added_timestamp` ON `watchlist_items` (`added_timestamp`)");
                SQLite.execSQL(connection, RoomMasterTable.CREATE_QUERY);
                SQLite.execSQL(connection, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, '7dcb186c7fe60bbb1c4e25f2cc1917b2')");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void dropAllTables(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `vod_sources`");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `vod_items`");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `playback_state`");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `watchlist_items`");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void onOpen(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                this.this$0.internalInitInvalidationTracker(connection);
            }

            @Override // androidx.room.RoomOpenDelegate
            public void onPreMigrate(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                DBUtil.dropFtsSyncTriggers(connection);
            }

            @Override // androidx.room.RoomOpenDelegate
            public RoomOpenDelegate.ValidationResult onValidateSchema(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                linkedHashMap.put("id", new TableInfo.Column("id", "INTEGER", true, 1, null, 1));
                linkedHashMap.put("name", new TableInfo.Column("name", "TEXT", true, 0, null, 1));
                linkedHashMap.put("source_type", new TableInfo.Column("source_type", "TEXT", true, 0, null, 1));
                linkedHashMap.put("serverUrl", new TableInfo.Column("serverUrl", "TEXT", true, 0, null, 1));
                linkedHashMap.put("userAgent", new TableInfo.Column("userAgent", "TEXT", false, 0, null, 1));
                linkedHashMap.put("referer", new TableInfo.Column("referer", "TEXT", false, 0, null, 1));
                linkedHashMap.put("origin", new TableInfo.Column("origin", "TEXT", false, 0, null, 1));
                linkedHashMap.put(HintConstants.AUTOFILL_HINT_USERNAME, new TableInfo.Column(HintConstants.AUTOFILL_HINT_USERNAME, "TEXT", false, 0, null, 1));
                linkedHashMap.put(HintConstants.AUTOFILL_HINT_PASSWORD, new TableInfo.Column(HintConstants.AUTOFILL_HINT_PASSWORD, "TEXT", false, 0, null, 1));
                linkedHashMap.put("mac_address", new TableInfo.Column("mac_address", "TEXT", false, 0, null, 1));
                linkedHashMap.put("cookie", new TableInfo.Column("cookie", "TEXT", false, 0, null, 1));
                linkedHashMap.put("poster_url", new TableInfo.Column("poster_url", "TEXT", false, 0, null, 1));
                TableInfo tableInfo = new TableInfo("vod_sources", linkedHashMap, new LinkedHashSet(), new LinkedHashSet());
                TableInfo tableInfo2 = TableInfo.INSTANCE.read(connection, "vod_sources");
                if (!tableInfo.equals(tableInfo2)) {
                    return new RoomOpenDelegate.ValidationResult(false, "vod_sources(com.gunes.tv.VodSource).\n Expected:\n" + tableInfo + "\n Found:\n" + tableInfo2);
                }
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                linkedHashMap2.put("id", new TableInfo.Column("id", "INTEGER", true, 1, null, 1));
                linkedHashMap2.put("source_id", new TableInfo.Column("source_id", "INTEGER", true, 0, null, 1));
                linkedHashMap2.put("stream_id", new TableInfo.Column("stream_id", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("stream_id_internal", new TableInfo.Column("stream_id_internal", "INTEGER", true, 0, null, 1));
                linkedHashMap2.put("name", new TableInfo.Column("name", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("poster_url", new TableInfo.Column("poster_url", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("type", new TableInfo.Column("type", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("category", new TableInfo.Column("category", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("plot", new TableInfo.Column("plot", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("playback_url", new TableInfo.Column("playback_url", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("container_extension", new TableInfo.Column("container_extension", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("added_timestamp", new TableInfo.Column("added_timestamp", "INTEGER", true, 0, null, 1));
                linkedHashMap2.put("year", new TableInfo.Column("year", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("imdb", new TableInfo.Column("imdb", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("platform", new TableInfo.Column("platform", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("trailer", new TableInfo.Column("trailer", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("cover_image_url", new TableInfo.Column("cover_image_url", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("imdb_id", new TableInfo.Column("imdb_id", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("search_normalized_name", new TableInfo.Column("search_normalized_name", "TEXT", false, 0, null, 1));
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                LinkedHashSet linkedHashSet2 = new LinkedHashSet();
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_stream_id_source_id", true, CollectionsKt.listOf((Object[]) new String[]{"stream_id", "source_id"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_stream_id", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "stream_id"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_type_category_added_timestamp", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "type", "category", "added_timestamp"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC", "ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_name", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "name"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_type_name", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "type", "name"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_type_platform_category_added_timestamp", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "type", "platform", "category", "added_timestamp"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC", "ASC", "ASC", "ASC"})));
                linkedHashSet2.add(new TableInfo.Index("index_vod_items_source_id_search_normalized_name", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "search_normalized_name"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                TableInfo tableInfo3 = new TableInfo("vod_items", linkedHashMap2, linkedHashSet, linkedHashSet2);
                TableInfo tableInfo4 = TableInfo.INSTANCE.read(connection, "vod_items");
                if (!tableInfo3.equals(tableInfo4)) {
                    return new RoomOpenDelegate.ValidationResult(false, "vod_items(com.gunes.tv.VodItem).\n Expected:\n" + tableInfo3 + "\n Found:\n" + tableInfo4);
                }
                LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                linkedHashMap3.put("stream_id", new TableInfo.Column("stream_id", "TEXT", true, 1, null, 1));
                linkedHashMap3.put("last_position_ms", new TableInfo.Column("last_position_ms", "INTEGER", true, 0, null, 1));
                linkedHashMap3.put("duration_ms", new TableInfo.Column("duration_ms", "INTEGER", true, 0, null, 1));
                linkedHashMap3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, new TableInfo.Column(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, "INTEGER", false, 0, null, 1));
                linkedHashMap3.put(TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE, new TableInfo.Column(TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE, "TEXT", false, 0, null, 1));
                linkedHashMap3.put("last_updated", new TableInfo.Column("last_updated", "INTEGER", true, 0, null, 1));
                LinkedHashSet linkedHashSet3 = new LinkedHashSet();
                LinkedHashSet linkedHashSet4 = new LinkedHashSet();
                linkedHashSet4.add(new TableInfo.Index("index_playback_state_last_updated", false, CollectionsKt.listOf("last_updated"), CollectionsKt.listOf("ASC")));
                TableInfo tableInfo5 = new TableInfo("playback_state", linkedHashMap3, linkedHashSet3, linkedHashSet4);
                TableInfo tableInfo6 = TableInfo.INSTANCE.read(connection, "playback_state");
                if (!tableInfo5.equals(tableInfo6)) {
                    return new RoomOpenDelegate.ValidationResult(false, "playback_state(com.gunes.tv.PlaybackState).\n Expected:\n" + tableInfo5 + "\n Found:\n" + tableInfo6);
                }
                LinkedHashMap linkedHashMap4 = new LinkedHashMap();
                linkedHashMap4.put("id", new TableInfo.Column("id", "INTEGER", true, 1, null, 1));
                linkedHashMap4.put("source_id", new TableInfo.Column("source_id", "INTEGER", true, 0, null, 1));
                linkedHashMap4.put("stream_id", new TableInfo.Column("stream_id", "TEXT", true, 0, null, 1));
                linkedHashMap4.put("name", new TableInfo.Column("name", "TEXT", true, 0, null, 1));
                linkedHashMap4.put("poster_url", new TableInfo.Column("poster_url", "TEXT", false, 0, null, 1));
                linkedHashMap4.put("type", new TableInfo.Column("type", "TEXT", true, 0, null, 1));
                linkedHashMap4.put("added_timestamp", new TableInfo.Column("added_timestamp", "INTEGER", true, 0, null, 1));
                LinkedHashSet linkedHashSet5 = new LinkedHashSet();
                LinkedHashSet linkedHashSet6 = new LinkedHashSet();
                linkedHashSet6.add(new TableInfo.Index("index_watchlist_items_stream_id_source_id", true, CollectionsKt.listOf((Object[]) new String[]{"stream_id", "source_id"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                linkedHashSet6.add(new TableInfo.Index("index_watchlist_items_source_id_stream_id", false, CollectionsKt.listOf((Object[]) new String[]{"source_id", "stream_id"}), CollectionsKt.listOf((Object[]) new String[]{"ASC", "ASC"})));
                linkedHashSet6.add(new TableInfo.Index("index_watchlist_items_added_timestamp", false, CollectionsKt.listOf("added_timestamp"), CollectionsKt.listOf("ASC")));
                TableInfo tableInfo7 = new TableInfo("watchlist_items", linkedHashMap4, linkedHashSet5, linkedHashSet6);
                TableInfo tableInfo8 = TableInfo.INSTANCE.read(connection, "watchlist_items");
                if (!tableInfo7.equals(tableInfo8)) {
                    return new RoomOpenDelegate.ValidationResult(false, "watchlist_items(com.gunes.tv.WatchlistItem).\n Expected:\n" + tableInfo7 + "\n Found:\n" + tableInfo8);
                }
                return new RoomOpenDelegate.ValidationResult(true, null);
            }
        };
    }

    @Override // androidx.room.RoomDatabase
    protected InvalidationTracker createInvalidationTracker() {
        return new InvalidationTracker(this, new LinkedHashMap(), new LinkedHashMap(), "vod_sources", "vod_items", "playback_state", "watchlist_items");
    }

    @Override // androidx.room.RoomDatabase
    public void clearAllTables() {
        super.performClear(false, "vod_sources", "vod_items", "playback_state", "watchlist_items");
    }

    @Override // androidx.room.RoomDatabase
    protected Map<KClass<?>, List<KClass<?>>> getRequiredTypeConverterClasses() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put(Reflection.getOrCreateKotlinClass(VodDao.class), VodDao_Impl.INSTANCE.getRequiredConverters());
        return linkedHashMap;
    }

    @Override // androidx.room.RoomDatabase
    public Set<KClass<? extends AutoMigrationSpec>> getRequiredAutoMigrationSpecClasses() {
        return new LinkedHashSet();
    }

    @Override // androidx.room.RoomDatabase
    public List<Migration> createAutoMigrations(Map<KClass<? extends AutoMigrationSpec>, ? extends AutoMigrationSpec> autoMigrationSpecs) {
        Intrinsics.checkNotNullParameter(autoMigrationSpecs, "autoMigrationSpecs");
        return new ArrayList();
    }

    @Override // com.gunes.tv.VodDatabase
    public VodDao vodDao() {
        return this._vodDao.getValue();
    }
}
