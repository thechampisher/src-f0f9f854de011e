package com.gunes.tv;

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
import com.google.android.gms.common.internal.ImagesContract;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KClass;

/* JADX INFO: compiled from: LiveChannelCacheDatabase_Impl.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0001\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0007\u001a\u00020\bH\u0014J\b\u0010\t\u001a\u00020\nH\u0014J\b\u0010\u000b\u001a\u00020\fH\u0016J\"\u0010\r\u001a\u001c\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000f\u0012\u000e\u0012\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000f0\u00100\u000eH\u0014J\u0016\u0010\u0011\u001a\u0010\u0012\f\u0012\n\u0012\u0006\b\u0001\u0012\u00020\u00130\u000f0\u0012H\u0016J*\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\u00102\u001a\u0010\u0016\u001a\u0016\u0012\f\u0012\n\u0012\u0006\b\u0001\u0012\u00020\u00130\u000f\u0012\u0004\u0012\u00020\u00130\u000eH\u0016J\b\u0010\u0017\u001a\u00020\u0006H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDatabase_Impl;", "Lcom/gunes/tv/LiveChannelCacheDatabase;", "<init>", "()V", "_liveChannelCacheDao", "Lkotlin/Lazy;", "Lcom/gunes/tv/LiveChannelCacheDao;", "createOpenDelegate", "Landroidx/room/RoomOpenDelegate;", "createInvalidationTracker", "Landroidx/room/InvalidationTracker;", "clearAllTables", "", "getRequiredTypeConverterClasses", "", "Lkotlin/reflect/KClass;", "", "getRequiredAutoMigrationSpecClasses", "", "Landroidx/room/migration/AutoMigrationSpec;", "createAutoMigrations", "Landroidx/room/migration/Migration;", "autoMigrationSpecs", "liveChannelCacheDao", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LiveChannelCacheDatabase_Impl extends LiveChannelCacheDatabase {
    public static final int $stable = 8;
    private final Lazy<LiveChannelCacheDao> _liveChannelCacheDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.LiveChannelCacheDatabase_Impl$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return LiveChannelCacheDatabase_Impl._liveChannelCacheDao$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: Access modifiers changed from: private */
    public static final LiveChannelCacheDao_Impl _liveChannelCacheDao$lambda$0(LiveChannelCacheDatabase_Impl liveChannelCacheDatabase_Impl) {
        return new LiveChannelCacheDao_Impl(liveChannelCacheDatabase_Impl);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // androidx.room.RoomDatabase
    public RoomOpenDelegate createOpenDelegate() {
        return new RoomOpenDelegate() { // from class: com.gunes.tv.LiveChannelCacheDatabase_Impl$createOpenDelegate$_openDelegate$1
            @Override // androidx.room.RoomOpenDelegate
            public void onCreate(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void onPostMigrate(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
            }

            {
                super(2, "3cdcce7ba37e946aa9e2ccd2ba03348f", "29f02a88298e5368e5551077613f639e");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void createAllTables(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `live_channel_cache_meta` (`provider_id` TEXT NOT NULL, `headers_json` TEXT, `updated_at` INTEGER NOT NULL, PRIMARY KEY(`provider_id`))");
                SQLite.execSQL(connection, "CREATE TABLE IF NOT EXISTS `live_channel_cache_items` (`provider_id` TEXT NOT NULL, `position` INTEGER NOT NULL, `channel_id` TEXT NOT NULL, `name` TEXT NOT NULL, `url` TEXT NOT NULL, `country` TEXT NOT NULL, `p` INTEGER NOT NULL, `logo` TEXT, `category` TEXT NOT NULL, `user_agent` TEXT, `referrer` TEXT, `origin` TEXT, `stream_type` TEXT, `youtube_channel_id` TEXT, `tvg_id` TEXT, `group_name` TEXT, `cookie` TEXT, `drm_license_type` TEXT, `drm_license_url` TEXT, `drm_key_request_properties_json` TEXT, `is_favorite` INTEGER NOT NULL, `mac_portal_url` TEXT, `backup_sources_json` TEXT, PRIMARY KEY(`provider_id`, `position`))");
                SQLite.execSQL(connection, RoomMasterTable.CREATE_QUERY);
                SQLite.execSQL(connection, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, '3cdcce7ba37e946aa9e2ccd2ba03348f')");
            }

            @Override // androidx.room.RoomOpenDelegate
            public void dropAllTables(SQLiteConnection connection) {
                Intrinsics.checkNotNullParameter(connection, "connection");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `live_channel_cache_meta`");
                SQLite.execSQL(connection, "DROP TABLE IF EXISTS `live_channel_cache_items`");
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
                linkedHashMap.put("provider_id", new TableInfo.Column("provider_id", "TEXT", true, 1, null, 1));
                linkedHashMap.put("headers_json", new TableInfo.Column("headers_json", "TEXT", false, 0, null, 1));
                linkedHashMap.put("updated_at", new TableInfo.Column("updated_at", "INTEGER", true, 0, null, 1));
                TableInfo tableInfo = new TableInfo("live_channel_cache_meta", linkedHashMap, new LinkedHashSet(), new LinkedHashSet());
                TableInfo tableInfo2 = TableInfo.INSTANCE.read(connection, "live_channel_cache_meta");
                if (!tableInfo.equals(tableInfo2)) {
                    return new RoomOpenDelegate.ValidationResult(false, "live_channel_cache_meta(com.gunes.tv.LiveChannelCacheMetaEntity).\n Expected:\n" + tableInfo + "\n Found:\n" + tableInfo2);
                }
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                linkedHashMap2.put("provider_id", new TableInfo.Column("provider_id", "TEXT", true, 1, null, 1));
                linkedHashMap2.put("position", new TableInfo.Column("position", "INTEGER", true, 2, null, 1));
                linkedHashMap2.put("channel_id", new TableInfo.Column("channel_id", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("name", new TableInfo.Column("name", "TEXT", true, 0, null, 1));
                linkedHashMap2.put(ImagesContract.URL, new TableInfo.Column(ImagesContract.URL, "TEXT", true, 0, null, 1));
                linkedHashMap2.put("country", new TableInfo.Column("country", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("p", new TableInfo.Column("p", "INTEGER", true, 0, null, 1));
                linkedHashMap2.put(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, new TableInfo.Column(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "TEXT", false, 0, null, 1));
                linkedHashMap2.put("category", new TableInfo.Column("category", "TEXT", true, 0, null, 1));
                linkedHashMap2.put("user_agent", new TableInfo.Column("user_agent", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("referrer", new TableInfo.Column("referrer", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("origin", new TableInfo.Column("origin", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("stream_type", new TableInfo.Column("stream_type", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("youtube_channel_id", new TableInfo.Column("youtube_channel_id", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("tvg_id", new TableInfo.Column("tvg_id", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("group_name", new TableInfo.Column("group_name", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("cookie", new TableInfo.Column("cookie", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("drm_license_type", new TableInfo.Column("drm_license_type", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("drm_license_url", new TableInfo.Column("drm_license_url", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("drm_key_request_properties_json", new TableInfo.Column("drm_key_request_properties_json", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("is_favorite", new TableInfo.Column("is_favorite", "INTEGER", true, 0, null, 1));
                linkedHashMap2.put("mac_portal_url", new TableInfo.Column("mac_portal_url", "TEXT", false, 0, null, 1));
                linkedHashMap2.put("backup_sources_json", new TableInfo.Column("backup_sources_json", "TEXT", false, 0, null, 1));
                TableInfo tableInfo3 = new TableInfo("live_channel_cache_items", linkedHashMap2, new LinkedHashSet(), new LinkedHashSet());
                TableInfo tableInfo4 = TableInfo.INSTANCE.read(connection, "live_channel_cache_items");
                if (!tableInfo3.equals(tableInfo4)) {
                    return new RoomOpenDelegate.ValidationResult(false, "live_channel_cache_items(com.gunes.tv.LiveChannelCacheItemEntity).\n Expected:\n" + tableInfo3 + "\n Found:\n" + tableInfo4);
                }
                return new RoomOpenDelegate.ValidationResult(true, null);
            }
        };
    }

    @Override // androidx.room.RoomDatabase
    protected InvalidationTracker createInvalidationTracker() {
        return new InvalidationTracker(this, new LinkedHashMap(), new LinkedHashMap(), "live_channel_cache_meta", "live_channel_cache_items");
    }

    @Override // androidx.room.RoomDatabase
    public void clearAllTables() {
        super.performClear(false, "live_channel_cache_meta", "live_channel_cache_items");
    }

    @Override // androidx.room.RoomDatabase
    protected Map<KClass<?>, List<KClass<?>>> getRequiredTypeConverterClasses() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put(Reflection.getOrCreateKotlinClass(LiveChannelCacheDao.class), LiveChannelCacheDao_Impl.INSTANCE.getRequiredConverters());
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

    @Override // com.gunes.tv.LiveChannelCacheDatabase
    public LiveChannelCacheDao liveChannelCacheDao() {
        return this._liveChannelCacheDao.getValue();
    }
}
