package com.gunes.tv;

import android.content.Context;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: UserChannelListViewerFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/UserChannelListChannelEntry;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.UserChannelListViewerFragment$loadListContent$1$entries$1", f = "UserChannelListViewerFragment.kt", i = {}, l = {151}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class UserChannelListViewerFragment$loadListContent$1$entries$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends UserChannelListChannelEntry>>, Object> {
    int label;
    final /* synthetic */ UserChannelListViewerFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    UserChannelListViewerFragment$loadListContent$1$entries$1(UserChannelListViewerFragment userChannelListViewerFragment, Continuation<? super UserChannelListViewerFragment$loadListContent$1$entries$1> continuation) {
        super(2, continuation);
        this.this$0 = userChannelListViewerFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new UserChannelListViewerFragment$loadListContent$1$entries$1(this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends UserChannelListChannelEntry>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<UserChannelListChannelEntry>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<UserChannelListChannelEntry>> continuation) {
        return ((UserChannelListViewerFragment$loadListContent$1$entries$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Context contextRequireContext = this.this$0.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        this.label = 1;
        Object objLoadUserChannelListEntries = UserChannelListsDatabaseKt.loadUserChannelListEntries(contextRequireContext, this.this$0.listId, this);
        return objLoadUserChannelListEntries == coroutine_suspended ? coroutine_suspended : objLoadUserChannelListEntries;
    }
}
