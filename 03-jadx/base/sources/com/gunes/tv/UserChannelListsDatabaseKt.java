package com.gunes.tv;

import android.content.Context;
import androidx.mediarouter.media.GlobalMediaRouter;
import com.google.gson.Gson;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0012\u0010\u0000\u001a\u00020\u00012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0001H\u0000\u001a$\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0002\u001a\u00020\u0001H\u0080@¢\u0006\u0002\u0010\b\u001a$\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@¢\u0006\u0002\u0010\f\u001a$\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000e0\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@¢\u0006\u0002\u0010\f\u001a\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@¢\u0006\u0002\u0010\f\u001a\u001e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u0013H\u0081@¢\u0006\u0002\u0010\u0014¨\u0006\u0015"}, d2 = {"normalizeLiveContentType", "", "contentType", "loadUserChannelLists", "", "Lcom/gunes/tv/UserChannelListSummary;", "context", "Landroid/content/Context;", "(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadUserChannelCategories", "listId", "", "(Landroid/content/Context;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadUserChannelListEntries", "Lcom/gunes/tv/UserChannelListChannelEntry;", "deleteUserChannelList", "", "saveChannelToUserList", "request", "Lcom/gunes/tv/SaveChannelToUserListRequest;", "(Landroid/content/Context;Lcom/gunes/tv/SaveChannelToUserListRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class UserChannelListsDatabaseKt {

    /* JADX INFO: renamed from: com.gunes.tv.UserChannelListsDatabaseKt$deleteUserChannelList$1, reason: invalid class name */
    /* JADX INFO: compiled from: UserChannelListsDatabase.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserChannelListsDatabaseKt", f = "UserChannelListsDatabase.kt", i = {0, 0}, l = {291}, m = "deleteUserChannelList", n = {"context", "listId"}, s = {"L$0", "J$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        long J$0;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserChannelListsDatabaseKt.deleteUserChannelList(null, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.UserChannelListsDatabaseKt$loadUserChannelListEntries$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: UserChannelListsDatabase.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserChannelListsDatabaseKt", f = "UserChannelListsDatabase.kt", i = {0, 0, 0}, l = {GlobalMediaRouter.CallbackHandler.MSG_ROUTE_DISCONNECTED}, m = "loadUserChannelListEntries", n = {"context", "gson", "listId"}, s = {"L$0", "L$1", "J$0"}, v = 1)
    static final class C06901 extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C06901(Continuation<? super C06901> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserChannelListsDatabaseKt.loadUserChannelListEntries(null, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.UserChannelListsDatabaseKt$saveChannelToUserList$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: UserChannelListsDatabase.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserChannelListsDatabaseKt", f = "UserChannelListsDatabase.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}, l = {310, 311, 328, 336, 337, 352, 356, 366}, m = "saveChannelToUserList", n = {"context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "now", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "now", "$i$a$-run-UserChannelListsDatabaseKt$saveChannelToUserList$list$1", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "now", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "existingItem", "channelJson", "now", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "existingItem", "channelJson", "now", "nextOrder", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "existingItem", "channelJson", "now", "nextOrder", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "existingItem", "channelJson", "now", "context", "request", "dao", "gson", "normalizedType", "listName", "categoryName", "sourceProviderId", "list", "existingItem", "channelJson", "now"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0"}, v = 1)
    static final class C06911 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C06911(Continuation<? super C06911> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserChannelListsDatabaseKt.saveChannelToUserList(null, null, this);
        }
    }

    public static final String normalizeLiveContentType(String str) {
        return StringsKt.equals(str, "radio", true) ? "radio" : "tv";
    }

    public static final Object loadUserChannelLists(Context context, String str, Continuation<? super List<UserChannelListSummary>> continuation) {
        return UserChannelListDatabase.INSTANCE.getDatabase(context).userChannelListDao().getListSummaries(normalizeLiveContentType(str), continuation);
    }

    public static final Object loadUserChannelCategories(Context context, long j, Continuation<? super List<String>> continuation) {
        return UserChannelListDatabase.INSTANCE.getDatabase(context).userChannelListDao().getCategoryNames(j, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public static final Object loadUserChannelListEntries(Context context, long j, Continuation<? super List<UserChannelListChannelEntry>> continuation) {
        C06901 c06901;
        Gson gson;
        Object itemsForList;
        Object objM11376constructorimpl;
        if (continuation instanceof C06901) {
            c06901 = (C06901) continuation;
            if ((c06901.label & Integer.MIN_VALUE) != 0) {
                c06901.label -= Integer.MIN_VALUE;
            } else {
                c06901 = new C06901(continuation);
            }
        } else {
            c06901 = new C06901(continuation);
        }
        Object obj = c06901.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06901.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            gson = new Gson();
            UserChannelListDao userChannelListDao = UserChannelListDatabase.INSTANCE.getDatabase(context).userChannelListDao();
            c06901.L$0 = SpillingKt.nullOutSpilledVariable(context);
            c06901.L$1 = gson;
            c06901.J$0 = j;
            c06901.label = 1;
            itemsForList = userChannelListDao.getItemsForList(j, c06901);
            if (itemsForList == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = c06901.J$0;
            Gson gson2 = (Gson) c06901.L$1;
            ResultKt.throwOnFailure(obj);
            gson = gson2;
            itemsForList = obj;
        }
        ArrayList arrayList = new ArrayList();
        for (UserChannelListItemEntity userChannelListItemEntity : (Iterable) itemsForList) {
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl((Channel) gson.fromJson(userChannelListItemEntity.getChannelJson(), Channel.class));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            UserChannelListChannelEntry userChannelListChannelEntry = null;
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            Channel channel = (Channel) objM11376constructorimpl;
            if (channel != null) {
                Channel channelCopy$default = Channel.copy$default(channel, null, null, null, null, userChannelListItemEntity.getItemOrder(), null, userChannelListItemEntity.getCategoryName(), null, null, null, null, null, null, null, null, null, null, null, false, null, null, null, null, 8388527, null);
                if (channelCopy$default != null) {
                    userChannelListChannelEntry = new UserChannelListChannelEntry(userChannelListItemEntity.getId(), userChannelListItemEntity.getListId(), userChannelListItemEntity.getCategoryName(), userChannelListItemEntity.getItemOrder(), channelCopy$default);
                }
            }
            if (userChannelListChannelEntry != null) {
                arrayList.add(userChannelListChannelEntry);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object deleteUserChannelList(Context context, long j, Continuation<? super Boolean> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objDeleteList = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objDeleteList);
            UserChannelListDao userChannelListDao = UserChannelListDatabase.INSTANCE.getDatabase(context).userChannelListDao();
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(context);
            anonymousClass1.J$0 = j;
            anonymousClass1.label = 1;
            objDeleteList = userChannelListDao.deleteList(j, anonymousClass1);
            if (objDeleteList == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = anonymousClass1.J$0;
            ResultKt.throwOnFailure(objDeleteList);
        }
        return Boxing.boxBoolean(((Number) objDeleteList).intValue() > 0);
    }

    /* JADX WARN: Code duplicated, block: B:42:0x028a  */
    /* JADX WARN: Code duplicated, block: B:45:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:47:0x02dc  */
    /* JADX WARN: Code duplicated, block: B:51:0x031f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0339  */
    /* JADX WARN: Code duplicated, block: B:57:0x0376  */
    /* JADX WARN: Code duplicated, block: B:60:0x038d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0392  */
    /* JADX WARN: Code duplicated, block: B:65:0x041a  */
    /* JADX WARN: Code duplicated, block: B:71:0x047f  */
    /* JADX WARN: Code duplicated, block: B:74:0x04fc  */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x0476, code lost:
    
        if (r15.updateListTimestamp(r17, r36, r7) == r1) goto L77;
     */
    /* JADX WARN: Code restructure failed: missing block: B:76:0x0557, code lost:
    
        if (r2.updateListTimestamp(r18, r5, r7) == r1) goto L77;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object saveChannelToUserList(android.content.Context r38, com.gunes.tv.SaveChannelToUserListRequest r39, kotlin.coroutines.Continuation<? super java.lang.Boolean> r40) {
        /*
            Method dump skipped, instruction units count: 1422
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.UserChannelListsDatabaseKt.saveChannelToUserList(android.content.Context, com.gunes.tv.SaveChannelToUserListRequest, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
