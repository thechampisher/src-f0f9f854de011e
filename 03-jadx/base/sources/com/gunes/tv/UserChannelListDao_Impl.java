package com.gunes.tv;

import androidx.room.EntityDeleteOrUpdateAdapter;
import androidx.room.EntityInsertAdapter;
import androidx.room.RoomDatabase;
import androidx.room.util.DBUtil;
import androidx.room.util.SQLiteConnectionUtil;
import androidx.room.util.SQLiteStatementUtil;
import androidx.sqlite.SQLiteConnection;
import androidx.sqlite.SQLiteStatement;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;

/* JADX INFO: compiled from: UserChannelListDao_Impl.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\b\n\u0002\b\r\b\u0001\u0018\u0000 ;2\u00020\u0001:\u0001;B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\bH\u0096@¢\u0006\u0002\u0010\u0012J\u0016\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nH\u0096@¢\u0006\u0002\u0010\u0016J\"\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00100\u00182\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\b0\u0018H\u0096@¢\u0006\u0002\u0010\u001aJ\"\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00100\u00182\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\n0\u0018H\u0096@¢\u0006\u0002\u0010\u001aJ\u0016\u0010\u001d\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nH\u0096@¢\u0006\u0002\u0010\u0016J\u001c\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u001f0\u00182\u0006\u0010 \u001a\u00020!H\u0096@¢\u0006\u0002\u0010\"J\u001c\u0010#\u001a\b\u0012\u0004\u0012\u00020!0\u00182\u0006\u0010$\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020\n0\u00182\u0006\u0010$\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010%J \u0010'\u001a\u0004\u0018\u00010\b2\u0006\u0010(\u001a\u00020!2\u0006\u0010 \u001a\u00020!H\u0096@¢\u0006\u0002\u0010)J(\u0010*\u001a\u0004\u0018\u00010\n2\u0006\u0010$\u001a\u00020\u00102\u0006\u0010+\u001a\u00020!2\u0006\u0010,\u001a\u00020!H\u0096@¢\u0006\u0002\u0010-J \u0010.\u001a\u0004\u0018\u00010/2\u0006\u0010$\u001a\u00020\u00102\u0006\u00100\u001a\u00020!H\u0096@¢\u0006\u0002\u00101J\u0014\u00102\u001a\b\u0012\u0004\u0012\u00020\b0\u0018H\u0096@¢\u0006\u0002\u00103J\u0014\u00104\u001a\b\u0012\u0004\u0012\u00020\n0\u0018H\u0096@¢\u0006\u0002\u00103J\u001e\u00105\u001a\u00020\u00142\u0006\u0010$\u001a\u00020\u00102\u0006\u00106\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u00107J\u0016\u00108\u001a\u00020/2\u0006\u0010$\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010%J\u000e\u00109\u001a\u00020/H\u0096@¢\u0006\u0002\u00103J\u000e\u0010:\u001a\u00020/H\u0096@¢\u0006\u0002\u00103R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\n0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\b\u0012\u0004\u0012\u00020\n0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006<"}, d2 = {"Lcom/gunes/tv/UserChannelListDao_Impl;", "Lcom/gunes/tv/UserChannelListDao;", "__db", "Landroidx/room/RoomDatabase;", "<init>", "(Landroidx/room/RoomDatabase;)V", "__insertAdapterOfUserChannelListEntity", "Landroidx/room/EntityInsertAdapter;", "Lcom/gunes/tv/UserChannelListEntity;", "__insertAdapterOfUserChannelListItemEntity", "Lcom/gunes/tv/UserChannelListItemEntity;", "__insertAdapterOfUserChannelListEntity_1", "__insertAdapterOfUserChannelListItemEntity_1", "__updateAdapterOfUserChannelListItemEntity", "Landroidx/room/EntityDeleteOrUpdateAdapter;", "insertList", "", "list", "(Lcom/gunes/tv/UserChannelListEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItem", "", "item", "(Lcom/gunes/tv/UserChannelListItemEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertLists", "", "lists", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItems", FirebaseAnalytics.Param.ITEMS, "updateItem", "getListSummaries", "Lcom/gunes/tv/UserChannelListSummary;", "contentType", "", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getCategoryNames", "listId", "(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsForList", "getListByName", "name", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemByIdentity", "sourceProviderId", "channelId", "(JLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getMaxItemOrder", "", "categoryName", "(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllLists", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllItems", "updateListTimestamp", "updatedAt", "(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deleteList", "clearAllItems", "clearAllLists", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UserChannelListDao_Impl implements UserChannelListDao {
    private final RoomDatabase __db;
    private final EntityInsertAdapter<UserChannelListEntity> __insertAdapterOfUserChannelListEntity;
    private final EntityInsertAdapter<UserChannelListEntity> __insertAdapterOfUserChannelListEntity_1;
    private final EntityInsertAdapter<UserChannelListItemEntity> __insertAdapterOfUserChannelListItemEntity;
    private final EntityInsertAdapter<UserChannelListItemEntity> __insertAdapterOfUserChannelListItemEntity_1;
    private final EntityDeleteOrUpdateAdapter<UserChannelListItemEntity> __updateAdapterOfUserChannelListItemEntity;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public UserChannelListDao_Impl(RoomDatabase __db) {
        Intrinsics.checkNotNullParameter(__db, "__db");
        this.__db = __db;
        this.__insertAdapterOfUserChannelListEntity = new EntityInsertAdapter<UserChannelListEntity>() { // from class: com.gunes.tv.UserChannelListDao_Impl.1
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR ABORT INTO `user_channel_lists` (`id`,`name`,`content_type`,`created_at`,`updated_at`) VALUES (nullif(?, 0),?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, UserChannelListEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10177bindText(2, entity.getName());
                statement.mo10177bindText(3, entity.getContentType());
                statement.mo10175bindLong(4, entity.getCreatedAt());
                statement.mo10175bindLong(5, entity.getUpdatedAt());
            }
        };
        this.__insertAdapterOfUserChannelListItemEntity = new EntityInsertAdapter<UserChannelListItemEntity>() { // from class: com.gunes.tv.UserChannelListDao_Impl.2
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR ABORT INTO `user_channel_list_items` (`id`,`list_id`,`source_provider_id`,`channel_id`,`channel_name`,`channel_logo`,`channel_url`,`category_name`,`item_order`,`channel_json`,`created_at`,`updated_at`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, UserChannelListItemEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10175bindLong(2, entity.getListId());
                statement.mo10177bindText(3, entity.getSourceProviderId());
                statement.mo10177bindText(4, entity.getChannelId());
                statement.mo10177bindText(5, entity.getChannelName());
                String channelLogo = entity.getChannelLogo();
                if (channelLogo == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, channelLogo);
                }
                statement.mo10177bindText(7, entity.getChannelUrl());
                statement.mo10177bindText(8, entity.getCategoryName());
                statement.mo10175bindLong(9, entity.getItemOrder());
                statement.mo10177bindText(10, entity.getChannelJson());
                statement.mo10175bindLong(11, entity.getCreatedAt());
                statement.mo10175bindLong(12, entity.getUpdatedAt());
            }
        };
        this.__insertAdapterOfUserChannelListEntity_1 = new EntityInsertAdapter<UserChannelListEntity>() { // from class: com.gunes.tv.UserChannelListDao_Impl.3
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `user_channel_lists` (`id`,`name`,`content_type`,`created_at`,`updated_at`) VALUES (nullif(?, 0),?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, UserChannelListEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10177bindText(2, entity.getName());
                statement.mo10177bindText(3, entity.getContentType());
                statement.mo10175bindLong(4, entity.getCreatedAt());
                statement.mo10175bindLong(5, entity.getUpdatedAt());
            }
        };
        this.__insertAdapterOfUserChannelListItemEntity_1 = new EntityInsertAdapter<UserChannelListItemEntity>() { // from class: com.gunes.tv.UserChannelListDao_Impl.4
            @Override // androidx.room.EntityInsertAdapter
            protected String createQuery() {
                return "INSERT OR REPLACE INTO `user_channel_list_items` (`id`,`list_id`,`source_provider_id`,`channel_id`,`channel_name`,`channel_logo`,`channel_url`,`category_name`,`item_order`,`channel_json`,`created_at`,`updated_at`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?,?,?)";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityInsertAdapter
            public void bind(SQLiteStatement statement, UserChannelListItemEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10175bindLong(2, entity.getListId());
                statement.mo10177bindText(3, entity.getSourceProviderId());
                statement.mo10177bindText(4, entity.getChannelId());
                statement.mo10177bindText(5, entity.getChannelName());
                String channelLogo = entity.getChannelLogo();
                if (channelLogo == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, channelLogo);
                }
                statement.mo10177bindText(7, entity.getChannelUrl());
                statement.mo10177bindText(8, entity.getCategoryName());
                statement.mo10175bindLong(9, entity.getItemOrder());
                statement.mo10177bindText(10, entity.getChannelJson());
                statement.mo10175bindLong(11, entity.getCreatedAt());
                statement.mo10175bindLong(12, entity.getUpdatedAt());
            }
        };
        this.__updateAdapterOfUserChannelListItemEntity = new EntityDeleteOrUpdateAdapter<UserChannelListItemEntity>() { // from class: com.gunes.tv.UserChannelListDao_Impl.5
            @Override // androidx.room.EntityDeleteOrUpdateAdapter
            protected String createQuery() {
                return "UPDATE OR ABORT `user_channel_list_items` SET `id` = ?,`list_id` = ?,`source_provider_id` = ?,`channel_id` = ?,`channel_name` = ?,`channel_logo` = ?,`channel_url` = ?,`category_name` = ?,`item_order` = ?,`channel_json` = ?,`created_at` = ?,`updated_at` = ? WHERE `id` = ?";
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // androidx.room.EntityDeleteOrUpdateAdapter
            public void bind(SQLiteStatement statement, UserChannelListItemEntity entity) {
                Intrinsics.checkNotNullParameter(statement, "statement");
                Intrinsics.checkNotNullParameter(entity, "entity");
                statement.mo10175bindLong(1, entity.getId());
                statement.mo10175bindLong(2, entity.getListId());
                statement.mo10177bindText(3, entity.getSourceProviderId());
                statement.mo10177bindText(4, entity.getChannelId());
                statement.mo10177bindText(5, entity.getChannelName());
                String channelLogo = entity.getChannelLogo();
                if (channelLogo == null) {
                    statement.mo10176bindNull(6);
                } else {
                    statement.mo10177bindText(6, channelLogo);
                }
                statement.mo10177bindText(7, entity.getChannelUrl());
                statement.mo10177bindText(8, entity.getCategoryName());
                statement.mo10175bindLong(9, entity.getItemOrder());
                statement.mo10177bindText(10, entity.getChannelJson());
                statement.mo10175bindLong(11, entity.getCreatedAt());
                statement.mo10175bindLong(12, entity.getUpdatedAt());
                statement.mo10175bindLong(13, entity.getId());
            }
        };
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object insertList(final UserChannelListEntity userChannelListEntity, Continuation<? super Long> continuation) {
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Long.valueOf(UserChannelListDao_Impl.insertList$lambda$0(this.f$0, userChannelListEntity, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final long insertList$lambda$0(UserChannelListDao_Impl userChannelListDao_Impl, UserChannelListEntity userChannelListEntity, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        return userChannelListDao_Impl.__insertAdapterOfUserChannelListEntity.insertAndReturnId(_connection, userChannelListEntity);
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object insertItem(final UserChannelListItemEntity userChannelListItemEntity, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.insertItem$lambda$0(this.f$0, userChannelListItemEntity, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit insertItem$lambda$0(UserChannelListDao_Impl userChannelListDao_Impl, UserChannelListItemEntity userChannelListItemEntity, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        userChannelListDao_Impl.__insertAdapterOfUserChannelListItemEntity.insert(_connection, userChannelListItemEntity);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object insertLists(final List<UserChannelListEntity> list, Continuation<? super List<Long>> continuation) {
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.insertLists$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List insertLists$lambda$0(UserChannelListDao_Impl userChannelListDao_Impl, List list, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        return userChannelListDao_Impl.__insertAdapterOfUserChannelListEntity_1.insertAndReturnIdsList(_connection, list);
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object insertItems(final List<UserChannelListItemEntity> list, Continuation<? super List<Long>> continuation) {
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.insertItems$lambda$0(this.f$0, list, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List insertItems$lambda$0(UserChannelListDao_Impl userChannelListDao_Impl, List list, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        return userChannelListDao_Impl.__insertAdapterOfUserChannelListItemEntity_1.insertAndReturnIdsList(_connection, list);
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object updateItem(final UserChannelListItemEntity userChannelListItemEntity, Continuation<? super Unit> continuation) {
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.updateItem$lambda$0(this.f$0, userChannelListItemEntity, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit updateItem$lambda$0(UserChannelListDao_Impl userChannelListDao_Impl, UserChannelListItemEntity userChannelListItemEntity, SQLiteConnection _connection) throws Exception {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        userChannelListDao_Impl.__updateAdapterOfUserChannelListItemEntity.handle(_connection, userChannelListItemEntity);
        return Unit.INSTANCE;
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getListSummaries(final String str, Continuation<? super List<UserChannelListSummary>> continuation) {
        final String str2 = "\n        SELECT l.id,\n               l.name,\n               l.content_type,\n               l.updated_at,\n               COUNT(i.id) AS item_count\n        FROM user_channel_lists l\n        LEFT JOIN user_channel_list_items i ON i.list_id = l.id\n        WHERE l.content_type = ?\n        GROUP BY l.id\n        ORDER BY l.updated_at DESC, l.name COLLATE NOCASE ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getListSummaries$lambda$0(str2, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getListSummaries$lambda$0(String str, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new UserChannelListSummary(sQLiteStatementPrepare.getLong(0), sQLiteStatementPrepare.getText(1), sQLiteStatementPrepare.getText(2), sQLiteStatementPrepare.getLong(3), (int) sQLiteStatementPrepare.getLong(4)));
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getCategoryNames(final long j, Continuation<? super List<String>> continuation) {
        final String str = "\n        SELECT DISTINCT category_name\n        FROM user_channel_list_items\n        WHERE list_id = ?\n        ORDER BY category_name COLLATE NOCASE ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getCategoryNames$lambda$0(str, j, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getCategoryNames$lambda$0(String str, long j, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(sQLiteStatementPrepare.getText(0));
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getItemsForList(final long j, Continuation<? super List<UserChannelListItemEntity>> continuation) {
        final String str = "\n        SELECT *\n        FROM user_channel_list_items\n        WHERE list_id = ?\n        ORDER BY category_name COLLATE NOCASE ASC,\n                 item_order ASC,\n                 channel_name COLLATE NOCASE ASC\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getItemsForList$lambda$0(str, j, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getItemsForList$lambda$0(String str, long j, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "list_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_provider_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_id");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_logo");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_url");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category_name");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "item_order");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_json");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "created_at");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new UserChannelListItemEntity(sQLiteStatementPrepare.getLong(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.getText(columnIndexOrThrow8), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow9), sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.getLong(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getListByName(final String str, final String str2, Continuation<? super UserChannelListEntity> continuation) {
        final String str3 = "\n        SELECT *\n        FROM user_channel_lists\n        WHERE name = ? AND content_type = ?\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getListByName$lambda$0(str3, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final UserChannelListEntity getListByName$lambda$0(String str, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10177bindText(1, str2);
            sQLiteStatementPrepare.mo10177bindText(2, str3);
            return sQLiteStatementPrepare.step() ? new UserChannelListEntity(sQLiteStatementPrepare.getLong(SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id")), sQLiteStatementPrepare.getText(SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name")), sQLiteStatementPrepare.getText(SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, FirebaseAnalytics.Param.CONTENT_TYPE)), sQLiteStatementPrepare.getLong(SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "created_at")), sQLiteStatementPrepare.getLong(SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at"))) : null;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getItemByIdentity(final long j, final String str, final String str2, Continuation<? super UserChannelListItemEntity> continuation) {
        final String str3 = "\n        SELECT *\n        FROM user_channel_list_items\n        WHERE list_id = ?\n          AND source_provider_id = ?\n          AND channel_id = ?\n        LIMIT 1\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getItemByIdentity$lambda$0(str3, j, str, str2, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final UserChannelListItemEntity getItemByIdentity$lambda$0(String str, long j, String str2, String str3, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            sQLiteStatementPrepare.mo10177bindText(3, str3);
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "list_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_provider_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_id");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_logo");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_url");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category_name");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "item_order");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_json");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "created_at");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at");
            UserChannelListItemEntity userChannelListItemEntity = null;
            if (sQLiteStatementPrepare.step()) {
                userChannelListItemEntity = new UserChannelListItemEntity(sQLiteStatementPrepare.getLong(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.getText(columnIndexOrThrow8), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow9), sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.getLong(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12));
            }
            return userChannelListItemEntity;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getMaxItemOrder(final long j, final String str, Continuation<? super Integer> continuation) {
        final String str2 = "\n        SELECT MAX(item_order)\n        FROM user_channel_list_items\n        WHERE list_id = ?\n          AND category_name = ?\n        ";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getMaxItemOrder$lambda$0(str2, j, str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Integer getMaxItemOrder$lambda$0(String str, long j, String str2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.mo10177bindText(2, str2);
            Integer numValueOf = null;
            if (sQLiteStatementPrepare.step() && !sQLiteStatementPrepare.isNull(0)) {
                numValueOf = Integer.valueOf((int) sQLiteStatementPrepare.getLong(0));
            }
            return numValueOf;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getAllLists(Continuation<? super List<UserChannelListEntity>> continuation) {
        final String str = "SELECT * FROM user_channel_lists ORDER BY id ASC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getAllLists$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllLists$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "name");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, FirebaseAnalytics.Param.CONTENT_TYPE);
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "created_at");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new UserChannelListEntity(sQLiteStatementPrepare.getLong(columnIndexOrThrow), sQLiteStatementPrepare.getText(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getLong(columnIndexOrThrow4), sQLiteStatementPrepare.getLong(columnIndexOrThrow5)));
            }
            sQLiteStatementPrepare.close();
            return arrayList;
        } catch (Throwable th) {
            sQLiteStatementPrepare.close();
            throw th;
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object getAllItems(Continuation<? super List<UserChannelListItemEntity>> continuation) {
        final String str = "SELECT * FROM user_channel_list_items ORDER BY list_id ASC, category_name ASC, item_order ASC";
        return DBUtil.performSuspending(this.__db, true, false, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.getAllItems$lambda$0(str, (SQLiteConnection) obj);
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List getAllItems$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            int columnIndexOrThrow = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "id");
            int columnIndexOrThrow2 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "list_id");
            int columnIndexOrThrow3 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "source_provider_id");
            int columnIndexOrThrow4 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_id");
            int columnIndexOrThrow5 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_name");
            int columnIndexOrThrow6 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_logo");
            int columnIndexOrThrow7 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_url");
            int columnIndexOrThrow8 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "category_name");
            int columnIndexOrThrow9 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "item_order");
            int columnIndexOrThrow10 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "channel_json");
            int columnIndexOrThrow11 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "created_at");
            int columnIndexOrThrow12 = SQLiteStatementUtil.getColumnIndexOrThrow(sQLiteStatementPrepare, "updated_at");
            ArrayList arrayList = new ArrayList();
            while (sQLiteStatementPrepare.step()) {
                arrayList.add(new UserChannelListItemEntity(sQLiteStatementPrepare.getLong(columnIndexOrThrow), sQLiteStatementPrepare.getLong(columnIndexOrThrow2), sQLiteStatementPrepare.getText(columnIndexOrThrow3), sQLiteStatementPrepare.getText(columnIndexOrThrow4), sQLiteStatementPrepare.getText(columnIndexOrThrow5), sQLiteStatementPrepare.isNull(columnIndexOrThrow6) ? null : sQLiteStatementPrepare.getText(columnIndexOrThrow6), sQLiteStatementPrepare.getText(columnIndexOrThrow7), sQLiteStatementPrepare.getText(columnIndexOrThrow8), (int) sQLiteStatementPrepare.getLong(columnIndexOrThrow9), sQLiteStatementPrepare.getText(columnIndexOrThrow10), sQLiteStatementPrepare.getLong(columnIndexOrThrow11), sQLiteStatementPrepare.getLong(columnIndexOrThrow12)));
            }
            return arrayList;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object updateListTimestamp(final long j, final long j2, Continuation<? super Unit> continuation) {
        final String str = "UPDATE user_channel_lists SET updated_at = ? WHERE id = ?";
        Object objPerformSuspending = DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListDao_Impl.updateListTimestamp$lambda$0(str, j2, j, (SQLiteConnection) obj);
            }
        }, continuation);
        return objPerformSuspending == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPerformSuspending : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit updateListTimestamp$lambda$0(String str, long j, long j2, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.mo10175bindLong(2, j2);
            sQLiteStatementPrepare.step();
            return Unit.INSTANCE;
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object deleteList(final long j, Continuation<? super Integer> continuation) {
        final String str = "DELETE FROM user_channel_lists WHERE id = ?";
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Integer.valueOf(UserChannelListDao_Impl.deleteList$lambda$0(str, j, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int deleteList$lambda$0(String str, long j, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.mo10175bindLong(1, j);
            sQLiteStatementPrepare.step();
            return SQLiteConnectionUtil.getTotalChangedRows(_connection);
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object clearAllItems(Continuation<? super Integer> continuation) {
        final String str = "DELETE FROM user_channel_list_items";
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Integer.valueOf(UserChannelListDao_Impl.clearAllItems$lambda$0(str, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int clearAllItems$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return SQLiteConnectionUtil.getTotalChangedRows(_connection);
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    @Override // com.gunes.tv.UserChannelListDao
    public Object clearAllLists(Continuation<? super Integer> continuation) {
        final String str = "DELETE FROM user_channel_lists";
        return DBUtil.performSuspending(this.__db, false, true, new Function1() { // from class: com.gunes.tv.UserChannelListDao_Impl$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Integer.valueOf(UserChannelListDao_Impl.clearAllLists$lambda$0(str, (SQLiteConnection) obj));
            }
        }, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int clearAllLists$lambda$0(String str, SQLiteConnection _connection) {
        Intrinsics.checkNotNullParameter(_connection, "_connection");
        SQLiteStatement sQLiteStatementPrepare = _connection.prepare(str);
        try {
            sQLiteStatementPrepare.step();
            return SQLiteConnectionUtil.getTotalChangedRows(_connection);
        } finally {
            sQLiteStatementPrepare.close();
        }
    }

    /* JADX INFO: compiled from: UserChannelListDao_Impl.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00060\u0005¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/UserChannelListDao_Impl$Companion;", "", "<init>", "()V", "getRequiredConverters", "", "Lkotlin/reflect/KClass;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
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
