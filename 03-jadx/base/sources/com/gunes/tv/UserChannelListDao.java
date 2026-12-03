package com.gunes.tv;

import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0012\ba\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u0006\u0010\u0005\u001a\u00020\u0006H§@¢\u0006\u0002\u0010\u0007J\u001c\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00060\u00032\u0006\u0010\t\u001a\u00020\nH§@¢\u0006\u0002\u0010\u000bJ\u001c\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u00032\u0006\u0010\t\u001a\u00020\nH§@¢\u0006\u0002\u0010\u000bJ \u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006H§@¢\u0006\u0002\u0010\u0011J\u0016\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u000fH§@¢\u0006\u0002\u0010\u0014J(\u0010\u0015\u001a\u0004\u0018\u00010\r2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0006H§@¢\u0006\u0002\u0010\u0018J \u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u001b\u001a\u00020\u0006H§@¢\u0006\u0002\u0010\u001cJ\u0016\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\rH§@¢\u0006\u0002\u0010 J\u0016\u0010!\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\rH§@¢\u0006\u0002\u0010 J\u001e\u0010\"\u001a\u00020\u001e2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010#\u001a\u00020\nH§@¢\u0006\u0002\u0010$J\u0016\u0010%\u001a\u00020\u001a2\u0006\u0010\t\u001a\u00020\nH§@¢\u0006\u0002\u0010\u000bJ\u0014\u0010&\u001a\b\u0012\u0004\u0012\u00020\u000f0\u0003H§@¢\u0006\u0002\u0010'J\u0014\u0010(\u001a\b\u0012\u0004\u0012\u00020\r0\u0003H§@¢\u0006\u0002\u0010'J\"\u0010)\u001a\b\u0012\u0004\u0012\u00020\n0\u00032\f\u0010*\u001a\b\u0012\u0004\u0012\u00020\u000f0\u0003H§@¢\u0006\u0002\u0010+J\"\u0010,\u001a\b\u0012\u0004\u0012\u00020\n0\u00032\f\u0010-\u001a\b\u0012\u0004\u0012\u00020\r0\u0003H§@¢\u0006\u0002\u0010+J\u000e\u0010.\u001a\u00020\u001aH§@¢\u0006\u0002\u0010'J\u000e\u0010/\u001a\u00020\u001aH§@¢\u0006\u0002\u0010'¨\u00060À\u0006\u0003"}, d2 = {"Lcom/gunes/tv/UserChannelListDao;", "", "getListSummaries", "", "Lcom/gunes/tv/UserChannelListSummary;", "contentType", "", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getCategoryNames", "listId", "", "(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemsForList", "Lcom/gunes/tv/UserChannelListItemEntity;", "getListByName", "Lcom/gunes/tv/UserChannelListEntity;", "name", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertList", "list", "(Lcom/gunes/tv/UserChannelListEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItemByIdentity", "sourceProviderId", "channelId", "(JLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getMaxItemOrder", "", "categoryName", "(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItem", "", "item", "(Lcom/gunes/tv/UserChannelListItemEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "updateItem", "updateListTimestamp", "updatedAt", "(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deleteList", "getAllLists", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllItems", "insertLists", "lists", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItems", FirebaseAnalytics.Param.ITEMS, "clearAllItems", "clearAllLists", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface UserChannelListDao {
    Object clearAllItems(Continuation<? super Integer> continuation);

    Object clearAllLists(Continuation<? super Integer> continuation);

    Object deleteList(long j, Continuation<? super Integer> continuation);

    Object getAllItems(Continuation<? super List<UserChannelListItemEntity>> continuation);

    Object getAllLists(Continuation<? super List<UserChannelListEntity>> continuation);

    Object getCategoryNames(long j, Continuation<? super List<String>> continuation);

    Object getItemByIdentity(long j, String str, String str2, Continuation<? super UserChannelListItemEntity> continuation);

    Object getItemsForList(long j, Continuation<? super List<UserChannelListItemEntity>> continuation);

    Object getListByName(String str, String str2, Continuation<? super UserChannelListEntity> continuation);

    Object getListSummaries(String str, Continuation<? super List<UserChannelListSummary>> continuation);

    Object getMaxItemOrder(long j, String str, Continuation<? super Integer> continuation);

    Object insertItem(UserChannelListItemEntity userChannelListItemEntity, Continuation<? super Unit> continuation);

    Object insertItems(List<UserChannelListItemEntity> list, Continuation<? super List<Long>> continuation);

    Object insertList(UserChannelListEntity userChannelListEntity, Continuation<? super Long> continuation);

    Object insertLists(List<UserChannelListEntity> list, Continuation<? super List<Long>> continuation);

    Object updateItem(UserChannelListItemEntity userChannelListItemEntity, Continuation<? super Unit> continuation);

    Object updateListTimestamp(long j, long j2, Continuation<? super Unit> continuation);
}
