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

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2", f = "WebBrowserFragment.kt", i = {1}, l = {2278, 2280}, m = "invokeSuspend", n = {"manifest"}, s = {"L$0"}, v = 1)
final class WebBrowserFragment$configureGeckoSession$1$onLoadError$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ String $targetUri;
    Object L$0;
    int label;
    final /* synthetic */ WebBrowserFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WebBrowserFragment$configureGeckoSession$1$onLoadError$2(String str, WebBrowserFragment webBrowserFragment, Continuation<? super WebBrowserFragment$configureGeckoSession$1$onLoadError$2> continuation) {
        super(2, continuation);
        this.$targetUri = str;
        this.this$0 = webBrowserFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WebBrowserFragment$configureGeckoSession$1$onLoadError$2(this.$targetUri, this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((WebBrowserFragment$configureGeckoSession$1$onLoadError$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0058, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2.AnonymousClass1(r6.this$0, r7, null), r6) == r0) goto L17;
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
            if (r1 == 0) goto L22
            if (r1 == r3) goto L1e
            if (r1 != r2) goto L16
            java.lang.Object r0 = r6.L$0
            com.gunes.tv.MHubEngine$MHubAddonManifest r0 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r0
            kotlin.ResultKt.throwOnFailure(r7)
            goto L5b
        L16:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r0)
            throw r7
        L1e:
            kotlin.ResultKt.throwOnFailure(r7)
            goto L35
        L22:
            kotlin.ResultKt.throwOnFailure(r7)
            com.gunes.tv.MHubEngine r7 = com.gunes.tv.MHubEngine.INSTANCE
            java.lang.String r1 = r6.$targetUri
            r4 = r6
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r6.label = r3
            java.lang.Object r7 = r7.detectMHubSupport(r1, r4)
            if (r7 != r0) goto L35
            goto L5a
        L35:
            com.gunes.tv.MHubEngine$MHubAddonManifest r7 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r7
            if (r7 == 0) goto L5b
            kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
            kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
            com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2$1 r3 = new com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2$1
            com.gunes.tv.WebBrowserFragment r4 = r6.this$0
            r5 = 0
            r3.<init>(r4, r7, r5)
            kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
            r4 = r6
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
            r6.L$0 = r7
            r6.label = r2
            java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
            if (r7 != r0) goto L5b
        L5a:
            return r0
        L5b:
            kotlin.Unit r7 = kotlin.Unit.INSTANCE
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2$1, reason: invalid class name */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$configureGeckoSession$1$onLoadError$2$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MHubEngine.MHubAddonManifest $manifest;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(WebBrowserFragment webBrowserFragment, MHubEngine.MHubAddonManifest mHubAddonManifest, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = webBrowserFragment;
            this.$manifest = mHubAddonManifest;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, this.$manifest, continuation);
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
            if (this.this$0.isAdded()) {
                this.this$0.showMHubAddDialog(this.$manifest);
            }
            return Unit.INSTANCE;
        }
    }
}
