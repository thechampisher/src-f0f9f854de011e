package com.gunes.tv;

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

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2", f = "WebBrowserFragment.kt", i = {1}, l = {2376, 2379}, m = "invokeSuspend", n = {"manifest"}, s = {"L$0"}, v = 1)
final class WebBrowserFragment$configureGeckoSession$2$onPageStop$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ String $pageUrl;
    final /* synthetic */ WebBrowserFragment.BrowserTab $tab;
    Object L$0;
    int label;
    final /* synthetic */ WebBrowserFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WebBrowserFragment$configureGeckoSession$2$onPageStop$2(String str, WebBrowserFragment webBrowserFragment, WebBrowserFragment.BrowserTab browserTab, Continuation<? super WebBrowserFragment$configureGeckoSession$2$onPageStop$2> continuation) {
        super(2, continuation);
        this.$pageUrl = str;
        this.this$0 = webBrowserFragment;
        this.$tab = browserTab;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WebBrowserFragment$configureGeckoSession$2$onPageStop$2(this.$pageUrl, this.this$0, this.$tab, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((WebBrowserFragment$configureGeckoSession$2$onPageStop$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0087, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2.AnonymousClass1(r7.this$0, r7.$tab, r8, null), r7) == r0) goto L17;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r8) {
        /*
            r7 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r7.label
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L22
            if (r1 == r3) goto L1e
            if (r1 != r2) goto L16
            java.lang.Object r0 = r7.L$0
            com.gunes.tv.MHubEngine$MHubAddonManifest r0 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r0
            kotlin.ResultKt.throwOnFailure(r8)
            goto L8a
        L16:
            java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r8.<init>(r0)
            throw r8
        L1e:
            kotlin.ResultKt.throwOnFailure(r8)
            goto L35
        L22:
            kotlin.ResultKt.throwOnFailure(r8)
            com.gunes.tv.MHubEngine r8 = com.gunes.tv.MHubEngine.INSTANCE
            java.lang.String r1 = r7.$pageUrl
            r4 = r7
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r7.label = r3
            java.lang.Object r8 = r8.detectMHubSupport(r1, r4)
            if (r8 != r0) goto L35
            goto L89
        L35:
            com.gunes.tv.MHubEngine$MHubAddonManifest r8 = (com.gunes.tv.MHubEngine.MHubAddonManifest) r8
            if (r8 == 0) goto L8a
            com.gunes.tv.WebBrowserFragment r1 = r7.this$0
            java.lang.String r1 = com.gunes.tv.WebBrowserFragment.access$getTAG$p(r1)
            java.lang.String r3 = r8.getName()
            java.lang.String r4 = r8.getBaseUrl()
            java.lang.StringBuilder r5 = new java.lang.StringBuilder
            java.lang.String r6 = "📡 mHub Eklentisi tespit edildi: "
            r5.<init>(r6)
            r5.append(r3)
            java.lang.String r3 = " ("
            r5.append(r3)
            r5.append(r4)
            java.lang.String r3 = ")"
            r5.append(r3)
            java.lang.String r3 = r5.toString()
            android.util.Log.d(r1, r3)
            kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
            kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
            com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1 r3 = new com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1
            com.gunes.tv.WebBrowserFragment r4 = r7.this$0
            com.gunes.tv.WebBrowserFragment$BrowserTab r5 = r7.$tab
            r6 = 0
            r3.<init>(r4, r5, r8, r6)
            kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
            r4 = r7
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r8)
            r7.L$0 = r8
            r7.label = r2
            java.lang.Object r8 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
            if (r8 != r0) goto L8a
        L89:
            return r0
        L8a:
            kotlin.Unit r8 = kotlin.Unit.INSTANCE
            return r8
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1, reason: invalid class name */
    /* JADX INFO: compiled from: WebBrowserFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$configureGeckoSession$2$onPageStop$2$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MHubEngine.MHubAddonManifest $manifest;
        final /* synthetic */ WebBrowserFragment.BrowserTab $tab;
        int label;
        final /* synthetic */ WebBrowserFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(WebBrowserFragment webBrowserFragment, WebBrowserFragment.BrowserTab browserTab, MHubEngine.MHubAddonManifest mHubAddonManifest, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = webBrowserFragment;
            this.$tab = browserTab;
            this.$manifest = mHubAddonManifest;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, this.$tab, this.$manifest, continuation);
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
            if (this.this$0.isAdded() && Intrinsics.areEqual(this.$tab, this.this$0.getCurrentTab())) {
                this.this$0.showMHubAddDialog(this.$manifest);
            }
            return Unit.INSTANCE;
        }
    }
}
