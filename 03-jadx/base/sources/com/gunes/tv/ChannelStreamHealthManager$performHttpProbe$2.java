package com.gunes.tv;

import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/StreamHealthRecord;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$performHttpProbe$2", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7}, l = {1183, 1191, 1207, 1218, 1258, 1288, 1301, 1324}, m = "invokeSuspend", n = {"$this$withContext", "cleanUrl", "baseHeaders", "cacheKey", "koolResult", "startMs", "$this$withContext", "cleanUrl", "baseHeaders", "cacheKey", "koolResult", "effectiveUrl", "mergedHeaders", "startMs", "$this$withContext", "cleanUrl", "baseHeaders", "cacheKey", "koolResult", "effectiveUrl", "mergedHeaders", "outcome", "startMs", "$this$withContext", "cleanUrl", "baseHeaders", "cacheKey", "koolResult", "effectiveUrl", "mergedHeaders", "outcome", "refreshed", "refreshedUrl", "startMs", "$this$withContext", "cleanUrl", "baseHeaders", "cachedIframe", "cachedHeaders", "startMs", "isStalkerOrXtream", "$this$withContext", "cleanUrl", "baseHeaders", "startMs", "isStalkerOrXtream", "isDedicatedNative", "$this$withContext", "cleanUrl", "baseHeaders", "effectiveDirectUrl", "startMs", "isStalkerOrXtream", "isDedicatedNative", "$this$withContext", "cleanUrl", "baseHeaders", "effectiveDirectUrl", "directOutcome", "startMs", "isStalkerOrXtream", "isDedicatedNative"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "J$0", "I$0", "L$0", "L$1", "L$2", "J$0", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "J$0", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "J$0", "I$0", "I$1"}, v = 1)
final class ChannelStreamHealthManager$performHttpProbe$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super StreamHealthRecord>, Object> {
    final /* synthetic */ boolean $allowDeepResolve;
    final /* synthetic */ Channel $channel;
    final /* synthetic */ boolean $measureSegmentSpeed;
    final /* synthetic */ Map<String, String> $providerHeaders;
    final /* synthetic */ String $providerId;
    final /* synthetic */ ChannelStreamSource $source;
    int I$0;
    int I$1;
    long J$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$performHttpProbe$2(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, String str, boolean z, boolean z2, Continuation<? super ChannelStreamHealthManager$performHttpProbe$2> continuation) {
        super(2, continuation);
        this.$source = channelStreamSource;
        this.$channel = channel;
        this.$providerHeaders = map;
        this.$providerId = str;
        this.$allowDeepResolve = z;
        this.$measureSegmentSpeed = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ChannelStreamHealthManager$performHttpProbe$2 channelStreamHealthManager$performHttpProbe$2 = new ChannelStreamHealthManager$performHttpProbe$2(this.$source, this.$channel, this.$providerHeaders, this.$providerId, this.$allowDeepResolve, this.$measureSegmentSpeed, continuation);
        channelStreamHealthManager$performHttpProbe$2.L$0 = obj;
        return channelStreamHealthManager$performHttpProbe$2;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super StreamHealthRecord> continuation) {
        return ((ChannelStreamHealthManager$performHttpProbe$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:107:0x042a  */
    /* JADX WARN: Code duplicated, block: B:115:0x0456  */
    /* JADX WARN: Code duplicated, block: B:117:0x047c  */
    /* JADX WARN: Code duplicated, block: B:127:0x04b8  */
    /* JADX WARN: Code duplicated, block: B:130:0x04c1  */
    /* JADX WARN: Code duplicated, block: B:131:0x04c3  */
    /* JADX WARN: Code duplicated, block: B:134:0x04c9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:139:0x0511  */
    /* JADX WARN: Code duplicated, block: B:141:0x0516  */
    /* JADX WARN: Code duplicated, block: B:142:0x051d  */
    /* JADX WARN: Code duplicated, block: B:146:0x0555  */
    /* JADX WARN: Code duplicated, block: B:149:0x0564  */
    /* JADX WARN: Code duplicated, block: B:150:0x056c  */
    /* JADX WARN: Code duplicated, block: B:152:0x0570  */
    /* JADX WARN: Code duplicated, block: B:154:0x0574  */
    /* JADX WARN: Code duplicated, block: B:156:0x058a  */
    /* JADX WARN: Code duplicated, block: B:157:0x058d  */
    /* JADX WARN: Code duplicated, block: B:159:0x05a3  */
    /* JADX WARN: Code duplicated, block: B:164:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:166:0x0492 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0207  */
    /* JADX WARN: Code duplicated, block: B:47:0x024b  */
    /* JADX WARN: Code duplicated, block: B:50:0x025c  */
    /* JADX WARN: Code duplicated, block: B:56:0x0273  */
    /* JADX WARN: Code duplicated, block: B:64:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:68:0x0355  */
    /* JADX WARN: Code duplicated, block: B:73:0x035d  */
    /* JADX WARN: Code duplicated, block: B:75:0x0364  */
    /* JADX WARN: Code duplicated, block: B:77:0x0368  */
    /* JADX WARN: Code duplicated, block: B:79:0x0383  */
    /* JADX WARN: Code duplicated, block: B:81:0x0389  */
    /* JADX WARN: Code duplicated, block: B:83:0x0393  */
    /* JADX WARN: Code duplicated, block: B:95:0x03d3  */
    /* JADX WARN: Code restructure failed: missing block: B:160:0x05e6, code lost:
    
        if (r0 == r3) goto L161;
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x034e, code lost:
    
        if (r0 == r3) goto L161;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v19, types: [int] */
    /* JADX WARN: Type inference failed for: r10v22 */
    /* JADX WARN: Type inference failed for: r10v25 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v26 */
    /* JADX WARN: Type inference failed for: r4v27, types: [int] */
    /* JADX WARN: Type inference failed for: r4v31 */
    /* JADX WARN: Type inference failed for: r4v32 */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v17, types: [int] */
    /* JADX WARN: Type inference failed for: r5v21 */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r45) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1544
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelStreamHealthManager$performHttpProbe$2.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final KoolPlaybackResolveResult invokeSuspend$lambda$0(String str, String str2) {
        return KoolResolverKt.resolveKoolPlaybackUrl$default(str, str2, false, true, 4, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final KoolPlaybackResolveResult invokeSuspend$lambda$1(String str, String str2) {
        return KoolResolverKt.resolveKoolPlaybackUrl(str, str2, true, true);
    }
}
