package com.gunes.tv;

import android.widget.Toast;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivityDrawer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1", f = "MainActivityDrawer.kt", i = {}, l = {492, 493}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ WatchlistItem $item;
    final /* synthetic */ MainActivity $this_showRemoveFromWatchlistDialog;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1(MainActivity mainActivity, WatchlistItem watchlistItem, Continuation<? super MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1> continuation) {
        super(2, continuation);
        this.$this_showRemoveFromWatchlistDialog = mainActivity;
        this.$item = watchlistItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1(this.$this_showRemoveFromWatchlistDialog, this.$item, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x005e, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1.AnonymousClass1(r6.$this_showRemoveFromWatchlistDialog, r6.$item, null), r6) == r0) goto L15;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r7) {
        /*
            r6 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r6.label
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L1e
            if (r1 == r3) goto L1a
            if (r1 != r2) goto L12
            kotlin.ResultKt.throwOnFailure(r7)
            goto L61
        L12:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r0)
            throw r7
        L1a:
            kotlin.ResultKt.throwOnFailure(r7)
            goto L43
        L1e:
            kotlin.ResultKt.throwOnFailure(r7)
            com.gunes.tv.MainActivity r7 = r6.$this_showRemoveFromWatchlistDialog
            com.gunes.tv.VodDatabase r7 = r7.getVodDatabase$app_release()
            com.gunes.tv.VodDao r7 = r7.vodDao()
            com.gunes.tv.WatchlistItem r1 = r6.$item
            int r1 = r1.getSourceId()
            com.gunes.tv.WatchlistItem r4 = r6.$item
            java.lang.String r4 = r4.getStreamId()
            r5 = r6
            kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
            r6.label = r3
            java.lang.Object r7 = r7.removeWatchlistItem(r1, r4, r5)
            if (r7 != r0) goto L43
            goto L60
        L43:
            kotlinx.coroutines.MainCoroutineDispatcher r7 = kotlinx.coroutines.Dispatchers.getMain()
            kotlin.coroutines.CoroutineContext r7 = (kotlin.coroutines.CoroutineContext) r7
            com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1$1 r1 = new com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1$1
            com.gunes.tv.MainActivity r3 = r6.$this_showRemoveFromWatchlistDialog
            com.gunes.tv.WatchlistItem r4 = r6.$item
            r5 = 0
            r1.<init>(r3, r4, r5)
            kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1
            r3 = r6
            kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
            r6.label = r2
            java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r7, r1, r3)
            if (r7 != r0) goto L61
        L60:
            return r0
        L61:
            kotlin.Unit r7 = kotlin.Unit.INSTANCE
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1$1", f = "MainActivityDrawer.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ WatchlistItem $item;
        final /* synthetic */ MainActivity $this_showRemoveFromWatchlistDialog;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, WatchlistItem watchlistItem, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_showRemoveFromWatchlistDialog = mainActivity;
            this.$item = watchlistItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_showRemoveFromWatchlistDialog, this.$item, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            MainActivityDrawerKt.loadDrawerWatchlist$default(this.$this_showRemoveFromWatchlistDialog, null, null, 3, null);
            MainActivityTvHomeKt.refreshWatchlistChannel(this.$this_showRemoveFromWatchlistDialog);
            MainActivity mainActivity = this.$this_showRemoveFromWatchlistDialog;
            Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_watchlist_removed_format, new Object[]{this.$item.getName()}), 0).show();
            return Unit.INSTANCE;
        }
    }
}
