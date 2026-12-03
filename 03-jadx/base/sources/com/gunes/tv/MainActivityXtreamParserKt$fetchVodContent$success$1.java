package com.gunes.tv;

import android.util.Log;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: MainActivityXtreamParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1", f = "MainActivityXtreamParser.kt", i = {1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 10}, l = {144, 148, 151, 158, 159, 161, 164, 168, WebRequestError.ERROR_BAD_HSTS_CERT, 185, 196}, m = "invokeSuspend", n = {"source", "source", "existingCount", "source", "updatedSource", "existingCount", "source", "updatedSource", "existingCount", "source", "existingCount", "source", "existingCount", "source", "existingCount", "VOD_CACHE_MAX_AGE_MS", "source", "existingCount", "source", "existingCount", "VOD_CACHE_MAX_AGE_MS", "source", "existingCount"}, s = {"L$0", "L$0", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "I$0", "L$0", "I$0", "L$0", "I$0", "J$0", "L$0", "I$0", "L$0", "I$0", "J$0", "L$0", "I$0"}, v = 1)
final class MainActivityXtreamParserKt$fetchVodContent$success$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
    final /* synthetic */ boolean $forceRefresh;
    final /* synthetic */ Ref.BooleanRef $hadCachedItemsBeforeFetch;
    final /* synthetic */ int $sourceId;
    final /* synthetic */ MainActivity $this_fetchVodContent;
    final /* synthetic */ VodDao $vodDao;
    int I$0;
    long J$0;
    Object L$0;
    Object L$1;
    int label;

    /* JADX INFO: compiled from: MainActivityXtreamParser.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[VodSource.SourceType.values().length];
            try {
                iArr[VodSource.SourceType.XTREAM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[VodSource.SourceType.M3U8.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[VodSource.SourceType.DIZIPAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[VodSource.SourceType.MAC.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityXtreamParserKt$fetchVodContent$success$1(VodDao vodDao, int i, Ref.BooleanRef booleanRef, MainActivity mainActivity, boolean z, Continuation<? super MainActivityXtreamParserKt$fetchVodContent$success$1> continuation) {
        super(2, continuation);
        this.$vodDao = vodDao;
        this.$sourceId = i;
        this.$hadCachedItemsBeforeFetch = booleanRef;
        this.$this_fetchVodContent = mainActivity;
        this.$forceRefresh = z;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityXtreamParserKt$fetchVodContent$success$1(this.$vodDao, this.$sourceId, this.$hadCachedItemsBeforeFetch, this.$this_fetchVodContent, this.$forceRefresh, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
        return ((MainActivityXtreamParserKt$fetchVodContent$success$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0250  */
    /* JADX WARN: Code duplicated, block: B:102:0x025a A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:104:0x0267 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:111:0x029a A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:113:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:114:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:117:0x030e  */
    /* JADX WARN: Code duplicated, block: B:119:0x0316 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00be  */
    /* JADX WARN: Code duplicated, block: B:46:0x00c0 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d5 A[Catch: Exception -> 0x00a3, PHI: r3 r9
      0x00d5: PHI (r3v8 com.gunes.tv.VodSource) = (r3v6 com.gunes.tv.VodSource), (r3v12 com.gunes.tv.VodSource) binds: [B:47:0x00d1, B:34:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x00d5: PHI (r9v3 java.lang.Object) = (r9v2 java.lang.Object), (r9v8 java.lang.Object) binds: [B:47:0x00d1, B:34:0x0097] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:51:0x00df  */
    /* JADX WARN: Code duplicated, block: B:52:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:55:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00f6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:60:0x00fd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x00ff A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x0103 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:69:0x0124 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:70:0x0129  */
    /* JADX WARN: Code duplicated, block: B:73:0x0134 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0175 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x018e  */
    /* JADX WARN: Code duplicated, block: B:78:0x0198 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:80:0x019e A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x01a2 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:88:0x01c3 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:89:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:92:0x01d3 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x0215 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x022e  */
    /* JADX WARN: Code duplicated, block: B:98:0x0238 A[Catch: Exception -> 0x00a3, TryCatch #0 {Exception -> 0x00a3, blocks: (B:7:0x0024, B:77:0x0190, B:10:0x0031, B:67:0x0120, B:69:0x0124, B:71:0x012b, B:73:0x0134, B:13:0x003e, B:97:0x0230, B:16:0x004b, B:86:0x01bf, B:88:0x01c3, B:90:0x01ca, B:92:0x01d3, B:19:0x0058, B:101:0x0252, B:22:0x0063, B:110:0x0292, B:25:0x0072, B:118:0x030f, B:28:0x0083, B:115:0x02f1, B:31:0x008c, B:122:0x032f, B:34:0x0097, B:49:0x00d5, B:53:0x00e2, B:61:0x00ff, B:64:0x0105, B:74:0x0175, B:78:0x0198, B:79:0x019d, B:80:0x019e, B:83:0x01a4, B:94:0x0215, B:98:0x0238, B:102:0x025a, B:104:0x0267, B:107:0x0278, B:111:0x029a, B:119:0x0316, B:35:0x009d, B:43:0x00ba, B:46:0x00c0, B:40:0x00a9), top: B:128:0x0015 }] */
    /* JADX WARN: Code restructure failed: missing block: B:120:0x032c, code lost:
    
        if (r0 == r2) goto L121;
     */
    /* JADX WARN: Instruction removed from duplicated block: B:111:0x029a, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:73:0x0134, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:92:0x01d3, please report this as an issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r32) {
        /*
            Method dump skipped, instruction units count: 882
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamParser.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1$1", f = "MainActivityXtreamParser.kt", i = {}, l = {173}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchVodContent;
        final /* synthetic */ VodDao $vodDao;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_fetchVodContent = mainActivity;
            this.$source = vodSource;
            this.$vodDao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_fetchVodContent, this.$source, this.$vodDao, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.label = 1;
                    if (MainActivityMacVodKt.fetchMacVod(this.$this_fetchVodContent, this.$source, this.$vodDao, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
            } catch (Exception e) {
                Log.e("MAC_VOD", "Arka plan güncelleme hatası: " + e.getMessage());
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamParser.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1$2", f = "MainActivityXtreamParser.kt", i = {}, l = {190}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchVodContent;
        final /* synthetic */ VodDao $vodDao;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_fetchVodContent = mainActivity;
            this.$source = vodSource;
            this.$vodDao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$this_fetchVodContent, this.$source, this.$vodDao, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.label = 1;
                    if (MainActivityMediaHubVodKt.fetchMediaHubVod(this.$this_fetchVodContent, this.$source, this.$vodDao, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
            } catch (Exception e) {
                Log.e("MEDIAHUB_VOD", "Arka plan güncelleme hatası: " + e.getMessage());
            }
            return Unit.INSTANCE;
        }
    }
}
