package com.gunes.tv;

import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodDetailFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ParsedSeriesData;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1", f = "VodDetailFragment.kt", i = {0, 1, 1, 2}, l = {1097, 1102, 1106, 1108}, m = "invokeSuspend", n = {"item", "item", "macOriginalId", "item"}, s = {"L$0", "L$0", "L$1", "L$0"}, v = 1)
final class VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ParsedSeriesData>, Object> {
    final /* synthetic */ int $seriesStreamId;
    final /* synthetic */ VodSource $source;
    Object L$0;
    Object L$1;
    int label;
    final /* synthetic */ VodDetailFragment this$0;

    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[VodSource.SourceType.values().length];
            try {
                iArr[VodSource.SourceType.DIZIPAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[VodSource.SourceType.MAC.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1(VodSource vodSource, VodDetailFragment vodDetailFragment, int i, Continuation<? super VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1> continuation) {
        super(2, continuation);
        this.$source = vodSource;
        this.this$0 = vodDetailFragment;
        this.$seriesStreamId = i;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1(this.$source, this.this$0, this.$seriesStreamId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ParsedSeriesData> continuation) {
        return ((VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x006f, code lost:
    
        if (r11 == r0) goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00a8, code lost:
    
        if (r11 == r0) goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00f0, code lost:
    
        if (r11 == r0) goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x0124, code lost:
    
        if (r11 == r0) goto L65;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            Method dump skipped, instruction units count: 299
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
