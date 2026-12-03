package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$saveSelection$1$result$1", f = "AddChannelToUserListFragment.kt", i = {}, l = {419}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class AddChannelToUserListFragment$saveSelection$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super SaveChannelToManagedUserM3uListResult>, Object> {
    final /* synthetic */ MainActivity $activity;
    final /* synthetic */ String $categoryName;
    final /* synthetic */ String $channelName;
    final /* synthetic */ String $listName;
    final /* synthetic */ String $sourceProviderStableId;
    int label;
    final /* synthetic */ AddChannelToUserListFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AddChannelToUserListFragment$saveSelection$1$result$1(MainActivity mainActivity, String str, String str2, AddChannelToUserListFragment addChannelToUserListFragment, String str3, String str4, Continuation<? super AddChannelToUserListFragment$saveSelection$1$result$1> continuation) {
        super(2, continuation);
        this.$activity = mainActivity;
        this.$listName = str;
        this.$categoryName = str2;
        this.this$0 = addChannelToUserListFragment;
        this.$channelName = str3;
        this.$sourceProviderStableId = str4;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new AddChannelToUserListFragment$saveSelection$1$result$1(this.$activity, this.$listName, this.$categoryName, this.this$0, this.$channelName, this.$sourceProviderStableId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super SaveChannelToManagedUserM3uListResult> continuation) {
        return ((AddChannelToUserListFragment$saveSelection$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i != 0) {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return obj;
        }
        ResultKt.throwOnFailure(obj);
        MainActivity mainActivity = this.$activity;
        SaveChannelToManagedUserM3uListRequest saveChannelToManagedUserM3uListRequest = new SaveChannelToManagedUserM3uListRequest(this.$listName, this.$categoryName, this.this$0.getContentType(), Channel.copy$default(this.this$0.getChannel(), null, this.$channelName, null, null, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, false, null, null, null, null, 8388605, null), this.$sourceProviderStableId, this.this$0.getChannel().getName());
        ManagedUserM3uListSummary managedUserM3uListSummary = this.this$0.selectedList;
        String providerId = managedUserM3uListSummary != null ? managedUserM3uListSummary.getProviderId() : null;
        this.label = 1;
        Object objSaveChannelToManagedUserM3uList = UserM3uListManagerKt.saveChannelToManagedUserM3uList(mainActivity, saveChannelToManagedUserM3uListRequest, providerId, this);
        return objSaveChannelToManagedUserM3uList == coroutine_suspended ? coroutine_suspended : objSaveChannelToManagedUserM3uList;
    }
}
