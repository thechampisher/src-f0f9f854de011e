package com.gunes.tv;

import androidx.room.EntityInsertAdapter;
import androidx.room.RoomDatabase;
import androidx.room.util.DBUtil;
import androidx.room.util.SQLiteStatementUtil;
import androidx.room.util.StringUtil;
import androidx.sqlite.SQLiteConnection;
import androidx.sqlite.SQLiteStatement;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;

/* JADX INFO: compiled from: LiveChannelCacheDao_Impl.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\f\b\u0001\u0018\u0000 \"2\u00020\u0001:\u0001\"B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\bH\u0096@¢\u0006\u0002\u0010\u000eJ\u001c\u0010\u000f\u001a\u00020\f2\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\n0\u0011H\u0096@¢\u0006\u0002\u0010\u0012J6\u0010\u0013\u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u00152\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\n0\u0011H\u0096@¢\u0006\u0002\u0010\u0019J\u0016\u0010\u001a\u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\b2\u0006\u0010\u0014\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u0010\u001bJ\u001c\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\n0\u00112\u0006\u0010\u0014\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u0010\u001bJ\"\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\n0\u00112\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00150\u0011H\u0096@¢\u0006\u0002\u0010\u0012J\u0016\u0010 \u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u0010\u001bJ\u0016\u0010!\u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u0010\u001bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDao_Impl;", "Lcom/gunes/tv/LiveChannelCacheDao;", "__db", "Landroidx/room/RoomDatabase;", "<init>", "(Landroidx/room/RoomDatabase;)V", "__insertAdapterOfLiveChannelCacheMetaEntity", "Landroidx/room/EntityInsertAdapter;", "Lcom/gunes/tv/LiveChannelCacheMetaEntity;", "__insertAdapterOfLiveChannelCacheItemEntity", "Lcom/gunes/tv/LiveChannelCacheItemEntity;", "upsertMeta", "", "meta", "(Lcom/gunes/tv/LiveChannelCacheMetaEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItems", FirebaseAnalytics.Param.ITEMS, "", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "replaceCache", "providerId", "", "updatedAt", "", "headersJson", "(Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deleteCache", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getMeta", "getItems", "getItemsForProviders", "providerIds", "deleteItems", "deleteMeta", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LiveChannelCacheDao_Impl implements LiveChannelCacheDao {
    private final RoomDatabase __db;
    private final EntityInsertAdapter<LiveChannelCacheItemEntity> __insertAdapterOfLiveChannelCacheItemEntity;
    private final EntityInsertAdapter<LiveChannelCacheMetaEntity> __insertAdapterOfLiveChannelCacheMetaEntity;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public LiveChannelCacheDao_Impl(RoomDatabase __db) {
        Intrinsics.checkNotNullParameter(__db, "__db");
        this.__db = __db;
        this.__insertAdapterOfLiveChannelCacheMetaEntity = new EntityInsertAdapter<LiveChannelCacheMetaEntity>() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl.1
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `live_channel_cache_meta` (`provider_id`,`headers_json`,`updated_at`) VALUES (?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, LiveChannelCacheMetaEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10177bindText(1, entity.getProviderId());
                String headersJson = entity.getHeadersJson();
                if (headersJson == null) {
                    statement.mo10176bindNull(2);
                } else {
                    statement.mo10177bindText(2, headersJson);
                }
                statement.mo10175bindLong(3, entity.getUpdatedAt());
            }
        };
        this.__insertAdapterOfLiveChannelCacheItemEntity = new EntityInsertAdapter<LiveChannelCacheItemEntity>() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl.2
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `live_channel_cache_items` (`provider_id`,`position`,`channel_id`,`name`,`url`,`country`,`p`,`logo`,`category`,`user_agent`,`referrer`,`origin`,`stream_type`,`youtube_channel_id`,`tvg_id`,`group_name`,`cookie`,`drm_license_type`,`drm_license_url`,`drm_key_request_properties_json`,`is_favorite`,`mac_portal_url`,`backup_sources_json`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, LiveChannelCacheItemEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10177bindText(1, entity.getProviderId());
                statement.mo10175bindLong(2, entity.getPosition());
                statement.mo10177bindText(3, entity.getChannelId());
                statement.mo10177bindText(4, entity.getName());
                statement.mo10177bindText(5, entity.getUrl());
                statement.mo10177bindText(6, entity.getCountry());
                statement.mo10175bindLong(7, entity.getP());
                String logo = entity.getLogo();
                if (logo == null) {
                    statement.mo10176bindNull(8);
                } else {
                    statement.mo10177bindText(8, logo);
                }
                statement.mo10177bindText(9, entity.getCategory());
                String userAgent = entity.getUserAgent();
                if (userAgent == null) {
                    statement.mo10176bindNull(10);
                } else {
                    statement.mo10177bindText(10, userAgent);
                }
                String referrer = entity.getReferrer();
                if (referrer == null) {
                    statement.mo10176bindNull(11);
                } else {
                    statement.mo10177bindText(11, referrer);
                }
                String origin = entity.getOrigin();
                if (origin == null) {
                    statement.mo10176bindNull(12);
                } else {
                    statement.mo10177bindText(12, origin);
                }
                String streamType = entity.getStreamType();
                if (streamType == null) {
                    statement.mo10176bindNull(13);
                } else {
                    statement.mo10177bindText(13, streamType);
                }
                String youtubeChannelId = entity.getYoutubeChannelId();
                if (youtubeChannelId == null) {
                    statement.mo10176bindNull(14);
                } else {
                    statement.mo10177bindText(14, youtubeChannelId);
                }
                String tvgId = entity.getTvgId();
                if (tvgId == null) {
                    statement.mo10176bindNull(15);
                } else {
                    statement.mo10177bindText(15, tvgId);
                }
                String groupName = entity.getGroupName();
                if (groupName == null) {
                    statement.mo10176bindNull(16);
                } else {
                    statement.mo10177bindText(16, groupName);
                }
                String cookie = entity.getCookie();
                if (cookie == null) {
                    statement.mo10176bindNull(17);
                } else {
                    statement.mo10177bindText(17, cookie);
                }
                String drmLicenseType = entity.getDrmLicenseType();
                if (drmLicenseType == null) {
                    statement.mo10176bindNull(18);
                } else {
                    statement.mo10177bindText(18, drmLicenseType);
                }
                String drmLicenseUrl = entity.getDrmLicenseUrl();
                if (drmLicenseUrl == null) {
                    statement.mo10176bindNull(19);
                } else {
                    statement.mo10177bindText(19, drmLicenseUrl);
                }
                String drmKeyRequestPropertiesJson = entity.getDrmKeyRequestPropertiesJson();
                if (drmKeyRequestPropertiesJson == null) {
                    statement.mo10176bindNull(20);
                } else {
                    statement.mo10177bindText(20, drmKeyRequestPropertiesJson);
                }
                statement.mo10175bindLong(21, entity.isFavorite() ? 1L : 0L);
                String macPortalUrl = entity.getMacPortalUrl();
                if (macPortalUrl == null) {
                    statement.mo10176bindNull(22);
                } else {
                    statement.mo10177bindText(22, macPortalUrl);
                }
                String backupSourcesJson = entity.getBackupSourcesJson();
                if (backupSourcesJson == null) {
                    statement.mo10176bindNull(23);
                } else {
                    statement.mo10177bindText(23, backupSourcesJson);
                }
            }
        };
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object upsertMeta(final LiveChannelCacheMetaEntity liveChannelCacheMetaEntity, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.upsertMeta$lambda$0(this.f$0, liveChannelCacheMetaEntity, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit upsertMeta$lambda$0(LiveChannelCacheDao_Impl liveChannelCacheDao_Impl, LiveChannelCacheMetaEntity liveChannelCacheMetaEntity, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        liveChannelCacheDao_Impl.__insertAdapterOfLiveChannelCacheMetaEntity.insert(_connection, liveChannelCacheMetaEntity);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object insertItems(final List<LiveChannelCacheItemEntity> list, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.insertItems$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertItems$lambda$0(LiveChannelCacheDao_Impl liveChannelCacheDao_Impl, List list, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        liveChannelCacheDao_Impl.__insertAdapterOfLiveChannelCacheItemEntity.insert(_connection, list);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.LiveChannelCacheDao_Impl$replaceCache$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LiveChannelCacheDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveChannelCacheDao_Impl$replaceCache$2", f = "LiveChannelCacheDao_Impl.kt", i = {}, l = {167}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05902 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
        final /* synthetic */ String $headersJson;
        final /* synthetic */ List<LiveChannelCacheItemEntity> $items;
        final /* synthetic */ String $providerId;
        final /* synthetic */ long $updatedAt;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05902(String str, long j, String str2, List<LiveChannelCacheItemEntity> list, Continuation<? super C05902> continuation) {
            super(1, continuation);
            this.$providerId = str;
            this.$updatedAt = j;
            this.$headersJson = str2;
            this.$items = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Continuation<?> continuation) {
            return LiveChannelCacheDao_Impl.this.new C05902(this.$providerId, this.$updatedAt, this.$headersJson, this.$items, continuation);
        }

        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Continuation<? super Unit> continuation) {
            return ((C05902) create(continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (LiveChannelCacheDao_Impl.super.replaceCache(this.$providerId, this.$updatedAt, this.$headersJson, this.$items, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object replaceCache(String str, long j, String str2, List<LiveChannelCacheItemEntity> list, Continuation<? super Unit> continuation) {
        Object objPerformInTransactionSuspending = DBUtil.performInTransactionSuspending(this.__db, new C05902(str, j, str2, list, null), continuation);
        return objPerformInTransactionSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformInTransactionSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.LiveChannelCacheDao_Impl$deleteCache$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LiveChannelCacheDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveChannelCacheDao_Impl$deleteCache$2", f = "LiveChannelCacheDao_Impl.kt", i = {}, l = {171}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05892 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
        final /* synthetic */ String $providerId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05892(String str, Continuation<? super C05892> continuation) {
            super(1, continuation);
            this.$providerId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Continuation<?> continuation) {
            return LiveChannelCacheDao_Impl.this.new C05892(this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Continuation<? super Unit> continuation) {
            return ((C05892) create(continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (LiveChannelCacheDao_Impl.super.deleteCache(this.$providerId, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object deleteCache(String str, Continuation<? super Unit> continuation) {
        Object objPerformInTransactionSuspending = DBUtil.performInTransactionSuspending(this.__db, new C05892(str, null), continuation);
        return objPerformInTransactionSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformInTransactionSuspending : Unit.INSTANCE;
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object getMeta(final String str, Continuation<? super LiveChannelCacheMetaEntity> continuation) {
        final String str2 = "SELECT * FROM live_channel_cache_meta WHERE provider_id = ? LIMIT 1";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.getMeta$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LiveChannelCacheMetaEntity getMeta$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "provider_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "headers_json");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at");
            LiveChannelCacheMetaEntity liveChannelCacheMetaEntity = null;
            String text = null;
            if (sQLiteStatementPrepare.step()) {
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow);
                if (!sQLiteStatementPrepare.isNull(columnIndexOrThrow2)) {
                    text = sQLiteStatementPrepare.getText(columnIndexOrThrow2);
                }
                liveChannelCacheMetaEntity = new LiveChannelCacheMetaEntity(text2, text, sQLiteStatementPrepare.getLong(columnIndexOrThrow3));
            }
            return liveChannelCacheMetaEntity;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object getItems(final String str, Continuation<? super List<LiveChannelCacheItemEntity>> continuation) {
        final String str2 = "SELECT * FROM live_channel_cache_items WHERE provider_id = ? ORDER BY position ASC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.getItems$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItems$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "provider_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "position");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, ImagesContract.URL);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "country");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "p");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "user_agent");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referrer");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_type");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "youtube_channel_id");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "tvg_id");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "group_name");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_license_type");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_license_url");
            int columnIndexOrThrow20 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_key_request_properties_json");
            int columnIndexOrThrow21 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "is_favorite");
            int columnIndexOrThrow22 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_portal_url");
            int columnIndexOrThrow23 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "backup_sources_json");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow);
                int i = columnIndexOrThrow13;
                int i2 = columnIndexOrThrow14;
                int i3 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow4);
                String text4 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                int i4 = columnIndexOrThrow;
                int i5 = columnIndexOrThrow2;
                int i6 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow12) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow12);
                String text11 = sQLiteStatementPrepare.isNull(i) ? null : sQLiteStatementPrepare.getText(i);
                String text12 = sQLiteStatementPrepare.isNull(i2) ? null : sQLiteStatementPrepare.getText(i2);
                int i7 = columnIndexOrThrow15;
                String text13 = sQLiteStatementPrepare.isNull(i7) ? null : sQLiteStatementPrepare.getText(i7);
                columnIndexOrThrow15 = i7;
                int i8 = columnIndexOrThrow16;
                String text14 = sQLiteStatementPrepare.isNull(i8) ? null : sQLiteStatementPrepare.getText(i8);
                columnIndexOrThrow16 = i8;
                int i9 = columnIndexOrThrow17;
                String text15 = sQLiteStatementPrepare.isNull(i9) ? null : sQLiteStatementPrepare.getText(i9);
                columnIndexOrThrow17 = i9;
                int i10 = columnIndexOrThrow18;
                String text16 = sQLiteStatementPrepare.isNull(i10) ? null : sQLiteStatementPrepare.getText(i10);
                columnIndexOrThrow18 = i10;
                int i11 = columnIndexOrThrow19;
                String text17 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow19 = i11;
                columnIndexOrThrow20 = columnIndexOrThrow20;
                String text18 = sQLiteStatementPrepare.isNull(columnIndexOrThrow20) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow20);
                int i12 = columnIndexOrThrow21;
                int i13 = columnIndexOrThrow3;
                int i14 = columnIndexOrThrow22;
                int i15 = columnIndexOrThrow23;
                arrayList.add(new LiveChannelCacheItemEntity(text, i3, text2, text3, text4, text5, i6, text6, text7, text8, text9, text10, text11, text12, text13, text14, text15, text16, text17, text18, ((int) sQLiteStatementPrepare.getLong(i12)) != 0, sQLiteStatementPrepare.isNull(i14) ? null : sQLiteStatementPrepare.getText(i14), sQLiteStatementPrepare.isNull(i15) ? null : sQLiteStatementPrepare.getText(i15)));
                columnIndexOrThrow22 = i14;
                columnIndexOrThrow23 = i15;
                columnIndexOrThrow3 = i13;
                columnIndexOrThrow13 = i;
                columnIndexOrThrow2 = i5;
                columnIndexOrThrow21 = i12;
                columnIndexOrThrow = i4;
                columnIndexOrThrow14 = i2;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object getItemsForProviders(final List<String> list, Continuation<? super List<LiveChannelCacheItemEntity>> continuation) {
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT * FROM live_channel_cache_items WHERE provider_id IN (");
        StringUtil.appendPlaceholders(sb, list.size());
        sb.append(") ORDER BY position ASC");
        final String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.getItemsForProviders$lambda$0(string, list, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsForProviders$lambda$0(String str, List list, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            Iterator it = list.iterator();
            int i = 1;
            while (it.hasNext()) {
                sQLiteStatementPrepare.mo10177bindText(i, (String) it.next());
                i++;
            }
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "provider_id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "position");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, ImagesContract.URL);
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "country");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "p");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "user_agent");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "referrer");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "origin");
            int columnIndexOrThrow13 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "stream_type");
            int columnIndexOrThrow14 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "youtube_channel_id");
            int columnIndexOrThrow15 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "tvg_id");
            int columnIndexOrThrow16 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "group_name");
            int columnIndexOrThrow17 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "cookie");
            int columnIndexOrThrow18 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_license_type");
            int columnIndexOrThrow19 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_license_url");
            int columnIndexOrThrow20 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "drm_key_request_properties_json");
            int columnIndexOrThrow21 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "is_favorite");
            int columnIndexOrThrow22 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "mac_portal_url");
            int columnIndexOrThrow23 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "backup_sources_json");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                String text = sQLiteStatementPrepare.getText(columnIndexOrThrow);
                int i2 = columnIndexOrThrow13;
                int i3 = columnIndexOrThrow14;
                int i4 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow2);
                String text2 = sQLiteStatementPrepare.getText(columnIndexOrThrow3);
                String text3 = sQLiteStatementPrepare.getText(columnIndexOrThrow4);
                String text4 = sQLiteStatementPrepare.getText(columnIndexOrThrow5);
                String text5 = sQLiteStatementPrepare.getText(columnIndexOrThrow6);
                int i5 = columnIndexOrThrow2;
                int i6 = columnIndexOrThrow3;
                int i7 = (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow7);
                String text6 = sQLiteStatementPrepare.isNull(columnIndexOrThrow8) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow8);
                String text7 = sQLiteStatementPrepare.getText(columnIndexOrThrow9);
                String text8 = sQLiteStatementPrepare.isNull(columnIndexOrThrow10) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow10);
                String text9 = sQLiteStatementPrepare.isNull(columnIndexOrThrow11) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow11);
                String text10 = sQLiteStatementPrepare.isNull(columnIndexOrThrow12) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow12);
                String text11 = sQLiteStatementPrepare.isNull(i2) ? null : sQLiteStatementPrepare.getText(i2);
                int i8 = columnIndexOrThrow;
                String text12 = sQLiteStatementPrepare.isNull(i3) ? null : sQLiteStatementPrepare.getText(i3);
                int i9 = columnIndexOrThrow15;
                String text13 = sQLiteStatementPrepare.isNull(i9) ? null : sQLiteStatementPrepare.getText(i9);
                columnIndexOrThrow15 = i9;
                int i10 = columnIndexOrThrow16;
                String text14 = sQLiteStatementPrepare.isNull(i10) ? null : sQLiteStatementPrepare.getText(i10);
                columnIndexOrThrow16 = i10;
                int i11 = columnIndexOrThrow17;
                String text15 = sQLiteStatementPrepare.isNull(i11) ? null : sQLiteStatementPrepare.getText(i11);
                columnIndexOrThrow17 = i11;
                int i12 = columnIndexOrThrow18;
                String text16 = sQLiteStatementPrepare.isNull(i12) ? null : sQLiteStatementPrepare.getText(i12);
                columnIndexOrThrow18 = i12;
                int i13 = columnIndexOrThrow19;
                String text17 = sQLiteStatementPrepare.isNull(i13) ? null : sQLiteStatementPrepare.getText(i13);
                columnIndexOrThrow19 = i13;
                columnIndexOrThrow20 = columnIndexOrThrow20;
                String text18 = sQLiteStatementPrepare.isNull(columnIndexOrThrow20) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow20);
                int i14 = columnIndexOrThrow21;
                int i15 = columnIndexOrThrow22;
                int i16 = columnIndexOrThrow23;
                arrayList.add(new LiveChannelCacheItemEntity(text, i4, text2, text3, text4, text5, i7, text6, text7, text8, text9, text10, text11, text12, text13, text14, text15, text16, text17, text18, ((int) sQLiteStatementPrepare.getLong(i14)) != 0, sQLiteStatementPrepare.isNull(i15) ? null : sQLiteStatementPrepare.getText(i15), sQLiteStatementPrepare.isNull(i16) ? null : sQLiteStatementPrepare.getText(i16)));
                columnIndexOrThrow22 = i15;
                columnIndexOrThrow23 = i16;
                columnIndexOrThrow2 = i5;
                columnIndexOrThrow13 = i2;
                columnIndexOrThrow14 = i3;
                columnIndexOrThrow3 = i6;
                columnIndexOrThrow21 = i14;
                columnIndexOrThrow = i8;
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object deleteItems(final String str, Continuation<? super Unit> continuation) {
        final String str2 = "DELETE FROM live_channel_cache_items WHERE provider_id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.deleteItems$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deleteItems$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.LiveChannelCacheDao
    public Object deleteMeta(final String str, Continuation<? super Unit> continuation) {
        final String str2 = "DELETE FROM live_channel_cache_meta WHERE provider_id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.LiveChannelCacheDao_Impl$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveChannelCacheDao_Impl.deleteMeta$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit deleteMeta$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    /* JADX INFO: compiled from: LiveChannelCacheDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00060\u0005¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDao_Impl$Companion;", "", "<init>", "()V", "getRequiredConverters", "", "Lkotlin/reflect/KClass;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final List<KClass<?>> getRequiredConverters() {
            return CollectionsKt.emptyList();
        }
    }
}
