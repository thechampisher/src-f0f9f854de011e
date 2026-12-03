package com.gunes.tv;

import java.io.IOException;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import okhttp3.Call;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "resp", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {978}, m = "invokeSuspend", n = {"resp", "bytes", "text", "finalUrl", "ct", "variantRel", "variantAbs", "varCall", "remaining"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0"}, v = 1)
final class ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1 extends SuspendLambda implements Function2<Response, Continuation<? super Boolean>, Object> {
    final /* synthetic */ Ref.ObjectRef<byte[]> $cachedManifestBytes;
    final /* synthetic */ Ref.ObjectRef<String> $cachedManifestCt;
    final /* synthetic */ Ref.ObjectRef<String> $cachedManifestUrl;
    final /* synthetic */ Ref.ObjectRef<String> $effectiveUrl;
    final /* synthetic */ Ref.ObjectRef<Map<String, String>> $headers;
    final /* synthetic */ Ref.ObjectRef<String> $segmentTargetUrl;
    final /* synthetic */ long $startMs;
    final /* synthetic */ long $timeoutMs;
    final /* synthetic */ Ref.ObjectRef<byte[]> $variantBytesToRefresh;
    final /* synthetic */ Ref.ObjectRef<String> $variantCtToRefresh;
    final /* synthetic */ Ref.ObjectRef<String> $variantUrlToRefresh;
    long J$0;
    /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1(Ref.ObjectRef<String> objectRef, Ref.ObjectRef<String> objectRef2, Ref.ObjectRef<byte[]> objectRef3, Ref.ObjectRef<String> objectRef4, long j, long j2, Ref.ObjectRef<Map<String, String>> objectRef5, Ref.ObjectRef<String> objectRef6, Ref.ObjectRef<String> objectRef7, Ref.ObjectRef<byte[]> objectRef8, Ref.ObjectRef<String> objectRef9, Continuation<? super ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1> continuation) {
        super(2, continuation);
        this.$effectiveUrl = objectRef;
        this.$cachedManifestUrl = objectRef2;
        this.$cachedManifestBytes = objectRef3;
        this.$cachedManifestCt = objectRef4;
        this.$timeoutMs = j;
        this.$startMs = j2;
        this.$headers = objectRef5;
        this.$segmentTargetUrl = objectRef6;
        this.$variantUrlToRefresh = objectRef7;
        this.$variantBytesToRefresh = objectRef8;
        this.$variantCtToRefresh = objectRef9;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1 channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1 = new ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1(this.$effectiveUrl, this.$cachedManifestUrl, this.$cachedManifestBytes, this.$cachedManifestCt, this.$timeoutMs, this.$startMs, this.$headers, this.$segmentTargetUrl, this.$variantUrlToRefresh, this.$variantBytesToRefresh, this.$variantCtToRefresh, continuation);
        channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1.L$0 = obj;
        return channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Response response, Continuation<? super Boolean> continuation) {
        return ((ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v2, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v3, types: [T, byte[], java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v3, types: [T, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v1, types: [T, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IOException {
        boolean z;
        Response response = (Response) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (!response.getIsSuccessful()) {
                return Boxing.boxBoolean(false);
            }
            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
            ResponseBody responseBodyBody = response.body();
            ?? boundedBytes = channelStreamHealthManager.readBoundedBytes(responseBodyBody != null ? responseBodyBody.byteStream() : null, 524288);
            if (boundedBytes.length == 0) {
                return Boxing.boxBoolean(false);
            }
            String str = new String((byte[]) boundedBytes, Charsets.UTF_8);
            String str2 = str;
            if (!StringsKt.contains((CharSequence) str2, (CharSequence) "#EXTM3U", true)) {
                return Boxing.boxBoolean(false);
            }
            ?? url = response.request().url().getUrl();
            ?? Header$default = Response.header$default(response, "Content-Type", null, 2, null);
            SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(url, boundedBytes, Header$default);
            if (!Intrinsics.areEqual((Object) url, this.$effectiveUrl.element)) {
                SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(this.$effectiveUrl.element, boundedBytes, Header$default);
            }
            this.$cachedManifestUrl.element = url;
            this.$cachedManifestBytes.element = boundedBytes;
            this.$cachedManifestCt.element = Header$default;
            if (StringsKt.contains((CharSequence) str2, (CharSequence) "#EXT-X-STREAM-INF", true)) {
                String strExtractFirstPlaylistCandidate = ChannelStreamHealthManager.INSTANCE.extractFirstPlaylistCandidate(str);
                if (strExtractFirstPlaylistCandidate != null) {
                    String strResolveRelativeUrl = ChannelStreamHealthManager.INSTANCE.resolveRelativeUrl(url, strExtractFirstPlaylistCandidate);
                    long jCurrentElapsedRealtimeMs$app_release = this.$timeoutMs - (ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - this.$startMs);
                    if (jCurrentElapsedRealtimeMs$app_release > 350) {
                        Call callNewCall = ChannelStreamHealthManager.INSTANCE.getProbeClient().newCall(ChannelStreamHealthManager.buildRequest$default(ChannelStreamHealthManager.INSTANCE, strResolveRelativeUrl, this.$headers.element, null, 4, null));
                        this.L$0 = SpillingKt.nullOutSpilledVariable(response);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(boundedBytes);
                        this.L$2 = SpillingKt.nullOutSpilledVariable(str);
                        this.L$3 = SpillingKt.nullOutSpilledVariable(url);
                        this.L$4 = SpillingKt.nullOutSpilledVariable(Header$default);
                        this.L$5 = SpillingKt.nullOutSpilledVariable(strExtractFirstPlaylistCandidate);
                        this.L$6 = SpillingKt.nullOutSpilledVariable(strResolveRelativeUrl);
                        this.L$7 = SpillingKt.nullOutSpilledVariable(callNewCall);
                        this.J$0 = jCurrentElapsedRealtimeMs$app_release;
                        this.label = 1;
                        if (ChannelStreamHealthManager.INSTANCE.executeCancelable(callNewCall, new AnonymousClass1(this.$variantUrlToRefresh, this.$variantBytesToRefresh, this.$variantCtToRefresh, this.$segmentTargetUrl, null), this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    return Boxing.boxBoolean(z);
                }
                z = true;
                return Boxing.boxBoolean(z);
            }
            this.$segmentTargetUrl.element = ChannelStreamHealthManager.INSTANCE.extractLastMediaSegmentUrl(str, url);
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        z = true;
        return Boxing.boxBoolean(z);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "varResp", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<Response, Continuation<? super Unit>, Object> {
        final /* synthetic */ Ref.ObjectRef<String> $segmentTargetUrl;
        final /* synthetic */ Ref.ObjectRef<byte[]> $variantBytesToRefresh;
        final /* synthetic */ Ref.ObjectRef<String> $variantCtToRefresh;
        final /* synthetic */ Ref.ObjectRef<String> $variantUrlToRefresh;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Ref.ObjectRef<String> objectRef, Ref.ObjectRef<byte[]> objectRef2, Ref.ObjectRef<String> objectRef3, Ref.ObjectRef<String> objectRef4, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$variantUrlToRefresh = objectRef;
            this.$variantBytesToRefresh = objectRef2;
            this.$variantCtToRefresh = objectRef3;
            this.$segmentTargetUrl = objectRef4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$variantUrlToRefresh, this.$variantBytesToRefresh, this.$variantCtToRefresh, this.$segmentTargetUrl, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(Response response, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v5, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v7, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r7v5, types: [T, byte[]] */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            Response response = (Response) this.L$0;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            if (response.getIsSuccessful()) {
                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                ResponseBody responseBodyBody = response.body();
                ?? boundedBytes = channelStreamHealthManager.readBoundedBytes(responseBodyBody != null ? responseBodyBody.byteStream() : null, 524288);
                String str = new String((byte[]) boundedBytes, Charsets.UTF_8);
                if (StringsKt.contains((CharSequence) str, (CharSequence) "#EXTM3U", true)) {
                    ?? url = response.request().url().getUrl();
                    ?? Header$default = Response.header$default(response, "Content-Type", null, 2, null);
                    SharedPlaybackSegmentCache.INSTANCE.putManifestOrResource(url, boundedBytes, Header$default);
                    this.$variantUrlToRefresh.element = url;
                    this.$variantBytesToRefresh.element = boundedBytes;
                    this.$variantCtToRefresh.element = Header$default;
                    this.$segmentTargetUrl.element = ChannelStreamHealthManager.INSTANCE.extractLastMediaSegmentUrl(str, url);
                }
            }
            return Unit.INSTANCE;
        }
    }
}
