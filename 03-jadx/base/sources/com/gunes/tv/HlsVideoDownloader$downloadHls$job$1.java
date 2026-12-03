package com.gunes.tv;

import android.app.Notification;
import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.BufferedOutputStream;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: HlsVideoDownloader.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1", f = "HlsVideoDownloader.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {351}, m = "invokeSuspend", n = {"$this$launch", TypedValues.AttributesType.S_TARGET, "offlineDir", "analysis", "defaultQuality", "effectiveVideoUrl", "effectiveVideoCodec", "audioTracksToDownload", "totalDownloadedBytes", "lastSpeedCalcTime", "lastSpeedCalcBytes", "currentSpeedText", "lastUiUpdateTime", "uiLock", "progressCallback", "completedVideoSegs", "totalVideoSegs", "completedAudioTracks", "currentAudioSegs", "currentAudioTotalSegs", "reportCombinedProgress", "videoResult", "downloadedAudios", "effectiveBandwidth", "hasAudioRenditions", "audioTrackCount"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "L$18", "L$19", "L$20", "L$21", "L$22", "J$0", "I$0", "I$1"}, v = 1)
final class HlsVideoDownloader$downloadHls$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ NotificationCompat.Builder $builder;
    final /* synthetic */ Context $context;
    final /* synthetic */ String $fileName;
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ String $m3u8Url;
    final /* synthetic */ int $notificationId;
    final /* synthetic */ NotificationManagerCompat $notificationManager;
    final /* synthetic */ Function0<Unit> $onComplete;
    final /* synthetic */ String $posterUrl;
    final /* synthetic */ Long $selectedBandwidth;
    final /* synthetic */ String $selectedQualityLabel;
    final /* synthetic */ String $selectedVideoCodec;
    final /* synthetic */ String $selectedVideoPlaylistUrl;
    final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
    final /* synthetic */ String $title;
    int I$0;
    int I$1;
    long J$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$10;
    Object L$11;
    Object L$12;
    Object L$13;
    Object L$14;
    Object L$15;
    Object L$16;
    Object L$17;
    Object L$18;
    Object L$19;
    Object L$2;
    Object L$20;
    Object L$21;
    Object L$22;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    HlsVideoDownloader$downloadHls$job$1(Context context, String str, String str2, String str3, String str4, Long l, List<IframeVideoExtractor.ExtractedSubtitle> list, String str5, Map<String, String> map, NotificationManagerCompat notificationManagerCompat, int i, Function0<Unit> function0, NotificationCompat.Builder builder, String str6, String str7, Continuation<? super HlsVideoDownloader$downloadHls$job$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$title = str;
        this.$selectedVideoPlaylistUrl = str2;
        this.$m3u8Url = str3;
        this.$selectedVideoCodec = str4;
        this.$selectedBandwidth = l;
        this.$subtitles = list;
        this.$fileName = str5;
        this.$headers = map;
        this.$notificationManager = notificationManagerCompat;
        this.$notificationId = i;
        this.$onComplete = function0;
        this.$builder = builder;
        this.$selectedQualityLabel = str6;
        this.$posterUrl = str7;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        HlsVideoDownloader$downloadHls$job$1 hlsVideoDownloader$downloadHls$job$1 = new HlsVideoDownloader$downloadHls$job$1(this.$context, this.$title, this.$selectedVideoPlaylistUrl, this.$m3u8Url, this.$selectedVideoCodec, this.$selectedBandwidth, this.$subtitles, this.$fileName, this.$headers, this.$notificationManager, this.$notificationId, this.$onComplete, this.$builder, this.$selectedQualityLabel, this.$posterUrl, continuation);
        hlsVideoDownloader$downloadHls$job$1.L$0 = obj;
        return hlsVideoDownloader$downloadHls$job$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((HlsVideoDownloader$downloadHls$job$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:152:0x05d4  */
    /* JADX WARN: Code duplicated, block: B:155:0x05de  */
    /* JADX WARN: Code duplicated, block: B:158:0x05f0 A[Catch: Exception -> 0x0613, all -> 0x06f9, TryCatch #7 {Exception -> 0x0613, blocks: (B:141:0x057b, B:143:0x0597, B:145:0x05a5, B:150:0x05bd, B:153:0x05d6, B:156:0x05e0, B:158:0x05f0, B:160:0x05f7, B:146:0x05ae, B:149:0x05b5), top: B:246:0x057b }] */
    /* JADX WARN: Code duplicated, block: B:159:0x05f5  */
    /* JADX WARN: Code duplicated, block: B:173:0x06cd A[PHI: r0
      0x06cd: PHI (r0v26 kotlin.jvm.functions.Function0<kotlin.Unit>) = (r0v16 kotlin.jvm.functions.Function0<kotlin.Unit>), (r0v121 kotlin.jvm.functions.Function0<kotlin.Unit>) binds: [B:224:0x0804, B:172:0x06cb] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:198:0x0704 A[Catch: all -> 0x06f9, TryCatch #12 {all -> 0x06f9, all -> 0x07dd, blocks: (B:6:0x0070, B:95:0x0435, B:97:0x044b, B:99:0x0451, B:102:0x0467, B:104:0x0475, B:106:0x0483, B:108:0x0495, B:121:0x04eb, B:133:0x053e, B:135:0x0544, B:136:0x0548, B:141:0x057b, B:143:0x0597, B:145:0x05a5, B:150:0x05bd, B:153:0x05d6, B:156:0x05e0, B:158:0x05f0, B:160:0x05f7, B:164:0x062c, B:166:0x0654, B:168:0x068a, B:169:0x068d, B:170:0x069a, B:196:0x0700, B:198:0x0704, B:201:0x071c, B:205:0x0748, B:209:0x076a, B:210:0x0796, B:213:0x07c7, B:222:0x07e7, B:221:0x07de, B:212:0x079e, B:146:0x05ae, B:149:0x05b5, B:163:0x0614, B:140:0x0563, B:129:0x051d, B:131:0x0529, B:127:0x0511, B:109:0x04a5, B:111:0x04bd, B:113:0x04c3, B:115:0x04cd, B:117:0x04d4, B:119:0x04de, B:180:0x06e1, B:181:0x06e8, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:82:0x0238, B:84:0x0315, B:85:0x0365, B:87:0x038d, B:89:0x03a6, B:91:0x03ac, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0, B:214:0x07c9, B:216:0x07d1, B:218:0x07d9), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:212:0x079e A[Catch: all -> 0x06f9, TRY_ENTER, TryCatch #12 {all -> 0x06f9, all -> 0x07dd, blocks: (B:6:0x0070, B:95:0x0435, B:97:0x044b, B:99:0x0451, B:102:0x0467, B:104:0x0475, B:106:0x0483, B:108:0x0495, B:121:0x04eb, B:133:0x053e, B:135:0x0544, B:136:0x0548, B:141:0x057b, B:143:0x0597, B:145:0x05a5, B:150:0x05bd, B:153:0x05d6, B:156:0x05e0, B:158:0x05f0, B:160:0x05f7, B:164:0x062c, B:166:0x0654, B:168:0x068a, B:169:0x068d, B:170:0x069a, B:196:0x0700, B:198:0x0704, B:201:0x071c, B:205:0x0748, B:209:0x076a, B:210:0x0796, B:213:0x07c7, B:222:0x07e7, B:221:0x07de, B:212:0x079e, B:146:0x05ae, B:149:0x05b5, B:163:0x0614, B:140:0x0563, B:129:0x051d, B:131:0x0529, B:127:0x0511, B:109:0x04a5, B:111:0x04bd, B:113:0x04c3, B:115:0x04cd, B:117:0x04d4, B:119:0x04de, B:180:0x06e1, B:181:0x06e8, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:82:0x0238, B:84:0x0315, B:85:0x0365, B:87:0x038d, B:89:0x03a6, B:91:0x03ac, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0, B:214:0x07c9, B:216:0x07d1, B:218:0x07d9), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:216:0x07d1 A[Catch: all -> 0x07dd, Merged into TryCatch #12 {all -> 0x06f9, all -> 0x07dd, blocks: (B:6:0x0070, B:95:0x0435, B:97:0x044b, B:99:0x0451, B:102:0x0467, B:104:0x0475, B:106:0x0483, B:108:0x0495, B:121:0x04eb, B:133:0x053e, B:135:0x0544, B:136:0x0548, B:141:0x057b, B:143:0x0597, B:145:0x05a5, B:150:0x05bd, B:153:0x05d6, B:156:0x05e0, B:158:0x05f0, B:160:0x05f7, B:164:0x062c, B:166:0x0654, B:168:0x068a, B:169:0x068d, B:170:0x069a, B:196:0x0700, B:198:0x0704, B:201:0x071c, B:205:0x0748, B:209:0x076a, B:210:0x0796, B:213:0x07c7, B:222:0x07e7, B:221:0x07de, B:212:0x079e, B:146:0x05ae, B:149:0x05b5, B:163:0x0614, B:140:0x0563, B:129:0x051d, B:131:0x0529, B:127:0x0511, B:109:0x04a5, B:111:0x04bd, B:113:0x04c3, B:115:0x04cd, B:117:0x04d4, B:119:0x04de, B:180:0x06e1, B:181:0x06e8, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:82:0x0238, B:84:0x0315, B:85:0x0365, B:87:0x038d, B:89:0x03a6, B:91:0x03ac, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0, B:214:0x07c9, B:216:0x07d1, B:218:0x07d9), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:217:0x07d8  */
    /* JADX WARN: Code duplicated, block: B:51:0x01a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x01a2 A[Catch: all -> 0x06f9, Exception -> 0x06fc, TryCatch #11 {Exception -> 0x06fc, blocks: (B:6:0x0070, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x01a7 A[Catch: all -> 0x06f9, Exception -> 0x06fc, TryCatch #11 {Exception -> 0x06fc, blocks: (B:6:0x0070, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x01ba A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:62:0x01bc A[Catch: all -> 0x06f9, Exception -> 0x06fc, TryCatch #11 {Exception -> 0x06fc, blocks: (B:6:0x0070, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:72:0x01db A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x01dd A[Catch: all -> 0x06f9, Exception -> 0x06fc, TryCatch #11 {Exception -> 0x06fc, blocks: (B:6:0x0070, B:12:0x00ae, B:17:0x00ca, B:32:0x0142, B:33:0x014f, B:35:0x0155, B:37:0x016c, B:41:0x017e, B:43:0x0182, B:44:0x018d, B:46:0x0193, B:54:0x01a9, B:56:0x01ad, B:64:0x01c3, B:66:0x01c7, B:71:0x01d6, B:76:0x01e5, B:77:0x020c, B:79:0x0212, B:80:0x0220, B:73:0x01dd, B:62:0x01bc, B:52:0x01a2, B:53:0x01a7, B:21:0x00e0, B:23:0x0102, B:31:0x0119, B:16:0x00c0), top: B:254:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:75:0x01e3  */
    /* JADX WARN: Instruction removed from duplicated block: B:212:0x079e, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v30 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v37 */
    /* JADX WARN: Type inference failed for: r2v38, types: [kotlin.jvm.internal.Ref$ObjectRef] */
    /* JADX WARN: Type inference failed for: r2v41 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v61 */
    /* JADX WARN: Type inference failed for: r2v7, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v39, types: [java.lang.Boolean, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v43 */
    /* JADX WARN: Type inference failed for: r3v44 */
    /* JADX WARN: Type inference failed for: r3v48, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v56 */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v18, types: [T, com.gunes.tv.HlsVideoDownloader$OutputTarget] */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v20 */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v42 */
    /* JADX WARN: Type inference failed for: r8v43 */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ?? r2;
        ?? BoxBoolean;
        ?? r8;
        Ref.ObjectRef objectRef;
        Context context;
        Function0<Unit> function0;
        HlsVideoDownloader.OutputTarget outputTarget;
        ?? r10;
        Object objM11376constructorimpl;
        long j;
        HlsVideoDownloader.HlsManifestAnalysis hlsManifestAnalysis;
        Object next;
        long j2;
        long bandwidth;
        String str;
        Object obj2;
        Ref.ObjectRef objectRef2;
        File file;
        List list;
        Object obj3;
        Object obj4;
        String str2;
        File file2;
        HlsVideoDownloader.VideoQualityOption videoQualityOption;
        long j3;
        Uri mediaUri;
        Uri uriFromFile;
        File file3;
        File file4;
        String str3;
        String str4;
        long length;
        CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    objectRef = new Ref.ObjectRef();
                    HlsVideoDownloader.INSTANCE.cleanOrphanTempFiles(this.$context);
                    VideoDownloadManager.INSTANCE.cleanOfflineHlsDir(this.$context, this.$title);
                    File offlineHlsDir = VideoDownloadManager.INSTANCE.getOfflineHlsDir(this.$context, this.$title);
                    offlineHlsDir.mkdirs();
                    String str5 = this.$m3u8Url;
                    Map<String, String> map = this.$headers;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str5, map));
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    String str6 = this.$m3u8Url;
                    Long l = this.$selectedBandwidth;
                    String str7 = this.$selectedVideoCodec;
                    String str8 = this.$selectedVideoPlaylistUrl;
                    Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl == null) {
                        j = 0;
                    } else {
                        j = 0;
                        Log.w("HlsVideoDownloader", "Master manifesto analizi başarısız oldu (" + thM11379exceptionOrNullimpl.getMessage() + "), doğrudan tekil akış olarak indirilecek.");
                        objM11376constructorimpl = new HlsVideoDownloader.HlsManifestAnalysis(str6, CollectionsKt.listOf(new HlsVideoDownloader.VideoQualityOption("Otomatik", 720, l != null ? l.longValue() : 2500000L, str7 == null ? "avc1.64001f,mp4a.40.2" : str7, str8 == null ? str6 : str8, null, null, 500)), CollectionsKt.emptyList(), CollectionsKt.emptyList(), 5400.0d, false, 32, null);
                    }
                    hlsManifestAnalysis = (HlsVideoDownloader.HlsManifestAnalysis) objM11376constructorimpl;
                    Iterator it = hlsManifestAnalysis.getQualities().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        videoQualityOption = (HlsVideoDownloader.VideoQualityOption) next;
                        if (StringsKt.contains((CharSequence) videoQualityOption.getCodecs(), (CharSequence) "avc", true)) {
                            break;
                        }
                    } while (!StringsKt.contains((CharSequence) videoQualityOption.getCodecs(), (CharSequence) "h264", true));
                    HlsVideoDownloader.VideoQualityOption videoQualityOption2 = (HlsVideoDownloader.VideoQualityOption) next;
                    if (videoQualityOption2 == null) {
                        videoQualityOption2 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysis.getQualities());
                    }
                    HlsVideoDownloader.VideoQualityOption videoQualityOption3 = videoQualityOption2;
                    String playlistUrl = this.$selectedVideoPlaylistUrl;
                    if (playlistUrl != null) {
                        if (StringsKt.isBlank(playlistUrl)) {
                            playlistUrl = null;
                        }
                        if (playlistUrl == null) {
                            if (videoQualityOption3 != null) {
                                playlistUrl = videoQualityOption3.getPlaylistUrl();
                            } else {
                                playlistUrl = this.$m3u8Url;
                            }
                        }
                    } else if (videoQualityOption3 != null) {
                        playlistUrl = videoQualityOption3.getPlaylistUrl();
                    } else {
                        playlistUrl = this.$m3u8Url;
                    }
                    String codecs = this.$selectedVideoCodec;
                    if (codecs != null) {
                        if (StringsKt.isBlank(codecs)) {
                            codecs = null;
                        }
                        if (codecs == null) {
                            if (videoQualityOption3 != null) {
                                codecs = videoQualityOption3.getCodecs();
                            } else {
                                codecs = "avc1.64001f,mp4a.40.2";
                            }
                        }
                    } else if (videoQualityOption3 != null) {
                        codecs = videoQualityOption3.getCodecs();
                    } else {
                        codecs = "avc1.64001f,mp4a.40.2";
                    }
                    Long l2 = this.$selectedBandwidth;
                    if (l2 != null) {
                        if (l2.longValue() <= j) {
                            l2 = null;
                        }
                        if (l2 != null) {
                            bandwidth = l2.longValue();
                        } else if (videoQualityOption3 != null) {
                            bandwidth = videoQualityOption3.getBandwidth();
                        } else {
                            j2 = 2500000;
                        }
                        j2 = bandwidth;
                    } else if (videoQualityOption3 != null) {
                        bandwidth = videoQualityOption3.getBandwidth();
                        j2 = bandwidth;
                    } else {
                        j2 = 2500000;
                    }
                    List<HlsVideoDownloader.AudioTrackOption> audioTracks = hlsManifestAnalysis.getAudioTracks();
                    final boolean z = !audioTracks.isEmpty();
                    int size = audioTracks.size();
                    List<HlsVideoDownloader.AudioTrackOption> list2 = audioTracks;
                    ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                    Iterator it2 = list2.iterator();
                    while (it2.hasNext()) {
                        arrayList.add(((HlsVideoDownloader.AudioTrackOption) it2.next()).getName());
                    }
                    ArrayList arrayList2 = arrayList;
                    int size2 = this.$subtitles.size() + hlsManifestAnalysis.getSubtitleTracks().size();
                    StringBuilder sb = new StringBuilder();
                    str = "build(...)";
                    try {
                        sb.append("🎬 İndirme Planı -> Video: ");
                        sb.append(playlistUrl);
                        sb.append(" | Ses Dilleri (");
                        sb.append(size);
                        sb.append("): ");
                        sb.append(arrayList2);
                        sb.append(" | Altyazılar: ");
                        sb.append(size2);
                        Log.i("HlsVideoDownloader", sb.toString());
                        final AtomicLong atomicLong = new AtomicLong(j);
                        final Ref.LongRef longRef = new Ref.LongRef();
                        longRef.element = System.currentTimeMillis();
                        final Ref.LongRef longRef2 = new Ref.LongRef();
                        final Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
                        objectRef3.element = "Hesaplanıyor...";
                        final Ref.LongRef longRef3 = new Ref.LongRef();
                        final Object obj5 = new Object();
                        final String str9 = this.$title;
                        final NotificationCompat.Builder builder = this.$builder;
                        final NotificationManagerCompat notificationManagerCompat = this.$notificationManager;
                        final int i2 = this.$notificationId;
                        final Function3 function3 = new Function3() { // from class: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0
                            @Override // kotlin.jvm.functions.Function3
                            public final Object invoke(Object obj6, Object obj7, Object obj8) {
                                return HlsVideoDownloader$downloadHls$job$1.invokeSuspend$lambda$8(obj5, longRef, atomicLong, longRef2, objectRef3, longRef3, str9, builder, notificationManagerCompat, i2, ((Integer) obj6).intValue(), ((Integer) obj7).intValue(), ((Integer) obj8).intValue());
                            }
                        };
                        objectRef.element = HlsVideoDownloader.INSTANCE.openOutputTarget(this.$context, this.$fileName);
                        final AtomicInteger atomicInteger = new AtomicInteger(0);
                        final AtomicInteger atomicInteger2 = new AtomicInteger(1);
                        final AtomicInteger atomicInteger3 = new AtomicInteger(0);
                        final AtomicInteger atomicInteger4 = new AtomicInteger(0);
                        final AtomicInteger atomicInteger5 = new AtomicInteger(1);
                        final int size3 = audioTracks.size();
                        Function0 function1 = new Function0() { // from class: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda1
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() {
                                return HlsVideoDownloader$downloadHls$job$1.invokeSuspend$lambda$9(atomicInteger, atomicInteger2, z, size3, atomicInteger3, atomicInteger4, atomicInteger5, function3);
                            }
                        };
                        Ref.ObjectRef objectRef4 = new Ref.ObjectRef();
                        ArrayList arrayList3 = new ArrayList();
                        if (hlsManifestAnalysis.isProgressive()) {
                            Log.i("HlsVideoDownloader", "📦 Doğrudan (Progressive) video dosyası indiriliyor: " + playlistUrl);
                            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(((HlsVideoDownloader.OutputTarget) objectRef.element).getStream(), 524288);
                            Map<String, String> map2 = this.$headers;
                            HlsVideoDownloader.INSTANCE.downloadProgressiveToStream(playlistUrl, map2, bufferedOutputStream, this.$title, atomicLong, new Function3() { // from class: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2
                                @Override // kotlin.jvm.functions.Function3
                                public final Object invoke(Object obj6, Object obj7, Object obj8) {
                                    return HlsVideoDownloader$downloadHls$job$1.invokeSuspend$lambda$10$0(function3, ((Integer) obj6).intValue(), ((Integer) obj7).intValue(), ((Integer) obj8).intValue());
                                }
                            });
                            bufferedOutputStream.flush();
                            Unit unit = Unit.INSTANCE;
                            obj4 = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
                            objectRef2 = objectRef4;
                            file = offlineHlsDir;
                            list = arrayList3;
                            r8 = map2;
                        } else {
                            String str10 = playlistUrl;
                            try {
                                AnonymousClass3 anonymousClass3 = new AnonymousClass3(z, objectRef4, str10, objectRef, this.$headers, this.$title, atomicLong, this.$m3u8Url, atomicInteger2, atomicInteger, function1, this.$selectedQualityLabel, videoQualityOption3, audioTracks, offlineHlsDir, atomicInteger4, atomicInteger5, atomicInteger3, arrayList3, null);
                                objectRef2 = objectRef4;
                                file = offlineHlsDir;
                                list = arrayList3;
                                AnonymousClass3 anonymousClass4 = anonymousClass3;
                                obj3 = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
                                try {
                                    this.L$0 = coroutineScope;
                                    this.L$1 = objectRef;
                                    this.L$2 = file;
                                    this.L$3 = hlsManifestAnalysis;
                                    this.L$4 = SpillingKt.nullOutSpilledVariable(videoQualityOption3);
                                    this.L$5 = SpillingKt.nullOutSpilledVariable(str10);
                                    this.L$6 = codecs;
                                    this.L$7 = SpillingKt.nullOutSpilledVariable(audioTracks);
                                    this.L$8 = SpillingKt.nullOutSpilledVariable(atomicLong);
                                    this.L$9 = SpillingKt.nullOutSpilledVariable(longRef);
                                    this.L$10 = SpillingKt.nullOutSpilledVariable(longRef2);
                                    this.L$11 = SpillingKt.nullOutSpilledVariable(objectRef3);
                                    this.L$12 = SpillingKt.nullOutSpilledVariable(longRef3);
                                    this.L$13 = SpillingKt.nullOutSpilledVariable(obj5);
                                    this.L$14 = SpillingKt.nullOutSpilledVariable(function3);
                                    this.L$15 = SpillingKt.nullOutSpilledVariable(atomicInteger);
                                    this.L$16 = SpillingKt.nullOutSpilledVariable(atomicInteger2);
                                    this.L$17 = SpillingKt.nullOutSpilledVariable(atomicInteger3);
                                    this.L$18 = SpillingKt.nullOutSpilledVariable(atomicInteger4);
                                    this.L$19 = SpillingKt.nullOutSpilledVariable(atomicInteger5);
                                    this.L$20 = SpillingKt.nullOutSpilledVariable(function1);
                                    this.L$21 = objectRef2;
                                    this.L$22 = list;
                                    this.J$0 = j2;
                                    this.I$0 = z ? 1 : 0;
                                    this.I$1 = size3;
                                    r8 = 1;
                                    this.label = 1;
                                    obj4 = obj3;
                                    if (CoroutineScopeKt.coroutineScope(anonymousClass4, this) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                } catch (Exception e) {
                                    e = e;
                                    obj2 = obj3;
                                    r2 = str;
                                    BoxBoolean = obj2;
                                    r8 = 0;
                                    if (!(e instanceof CancellationException) || Intrinsics.areEqual(HlsVideoDownloader.cancellationFlags.get(this.$title), Boxing.boxBoolean(true))) {
                                        Log.i("HlsVideoDownloader", "⏹️ İndirme başarıyla iptal edildi, temizleniyor: " + this.$title);
                                        this.$notificationManager.cancel(this.$notificationId);
                                        VideoDownloadManager.INSTANCE.updateStatus(this.$title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                                    } else {
                                        Log.e("HlsVideoDownloader", "HLS indirme hatası: " + e.getMessage(), e);
                                        VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
                                        String str11 = this.$title;
                                        String str12 = this.$title;
                                        String localizedMessage = e.getLocalizedMessage();
                                        String str13 = "Bağlantı koptu";
                                        if (localizedMessage == null) {
                                            localizedMessage = "Bağlantı koptu";
                                        }
                                        videoDownloadManager.updateStatus(str11, new VideoDownloadManager.DownloadStatus.Failed(str12, localizedMessage));
                                        NotificationCompat.Builder contentTitle = new NotificationCompat.Builder(this.$context, (String) BoxBoolean).setContentTitle("İndirme Başarısız");
                                        String str14 = this.$title;
                                        String localizedMessage2 = e.getLocalizedMessage();
                                        if (localizedMessage2 != null) {
                                            str13 = localizedMessage2;
                                        }
                                        Notification notificationBuild = contentTitle.setContentText(str14 + ": " + str13).setSmallIcon(R.drawable.ic_file_download).setAutoCancel(true).build();
                                        Intrinsics.checkNotNullExpressionValue(notificationBuild, r2);
                                        try {
                                            this.$notificationManager.notify(this.$notificationId, notificationBuild);
                                        } catch (SecurityException unused) {
                                        }
                                    }
                                    context = this.$context;
                                    Result.Companion companion3 = Result.INSTANCE;
                                    outputTarget = (HlsVideoDownloader.OutputTarget) objectRef.element;
                                    if (outputTarget != null) {
                                        outputTarget.finish(context, false);
                                        r10 = Unit.INSTANCE;
                                    } else {
                                        r10 = r8;
                                    }
                                    Result.m11376constructorimpl(r10);
                                    VideoDownloadManager.INSTANCE.cleanOfflineHlsDir(this.$context, this.$title);
                                    HlsVideoDownloader.activeJobs.remove(this.$title);
                                    HlsVideoDownloader.cancellationFlags.remove(this.$title);
                                    function0 = this.$onComplete;
                                    if (function0 != null) {
                                        function0.invoke();
                                    }
                                    return Unit.INSTANCE;
                                }
                            } catch (Exception e2) {
                                e = e2;
                                obj2 = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
                                objectRef = objectRef;
                                r2 = str;
                                BoxBoolean = obj2;
                                r8 = 0;
                                if (!(e instanceof CancellationException)) {
                                    Log.i("HlsVideoDownloader", "⏹️ İndirme başarıyla iptal edildi, temizleniyor: " + this.$title);
                                    this.$notificationManager.cancel(this.$notificationId);
                                    VideoDownloadManager.INSTANCE.updateStatus(this.$title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                                } else {
                                    Log.i("HlsVideoDownloader", "⏹️ İndirme başarıyla iptal edildi, temizleniyor: " + this.$title);
                                    this.$notificationManager.cancel(this.$notificationId);
                                    VideoDownloadManager.INSTANCE.updateStatus(this.$title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                                }
                                context = this.$context;
                                Result.Companion companion4 = Result.INSTANCE;
                                outputTarget = (HlsVideoDownloader.OutputTarget) objectRef.element;
                                if (outputTarget != null) {
                                    outputTarget.finish(context, false);
                                    r10 = Unit.INSTANCE;
                                } else {
                                    r10 = r8;
                                }
                                Result.m11376constructorimpl(r10);
                                VideoDownloadManager.INSTANCE.cleanOfflineHlsDir(this.$context, this.$title);
                                HlsVideoDownloader.activeJobs.remove(this.$title);
                                HlsVideoDownloader.cancellationFlags.remove(this.$title);
                                function0 = this.$onComplete;
                                if (function0 != null) {
                                    function0.invoke();
                                }
                                return Unit.INSTANCE;
                            }
                        }
                        str2 = codecs;
                        r2 = objectRef2;
                        file2 = file;
                        obj3 = obj4;
                    } catch (Exception e3) {
                        e = e3;
                        obj2 = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    j2 = this.J$0;
                    list = (List) this.L$22;
                    Ref.ObjectRef objectRef5 = (Ref.ObjectRef) this.L$21;
                    String str15 = (String) this.L$6;
                    hlsManifestAnalysis = (HlsVideoDownloader.HlsManifestAnalysis) this.L$3;
                    file2 = (File) this.L$2;
                    objectRef = (Ref.ObjectRef) this.L$1;
                    ResultKt.throwOnFailure(obj);
                    coroutineScope = coroutineScope;
                    str2 = str15;
                    str = "build(...)";
                    obj3 = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
                    r2 = objectRef5;
                }
                List list3 = list;
                long j4 = j2;
                Object obj6 = HlsVideoDownloader.cancellationFlags.get(this.$title);
                BoxBoolean = Boxing.boxBoolean(true);
                try {
                    if (Intrinsics.areEqual(obj6, (Object) BoxBoolean) || !CoroutineScopeKt.isActive(coroutineScope)) {
                        throw new CancellationException("Kullanıcı tarafından iptal edildi");
                    }
                    ((HlsVideoDownloader.OutputTarget) objectRef.element).finish(this.$context, true);
                    if (((HlsVideoDownloader.OutputTarget) objectRef.element).getFile() != null && ((HlsVideoDownloader.OutputTarget) objectRef.element).getFile().exists() && ((HlsVideoDownloader.OutputTarget) objectRef.element).getFile().canRead() && ((HlsVideoDownloader.OutputTarget) objectRef.element).getFile().length() > 0) {
                        uriFromFile = Uri.fromFile(((HlsVideoDownloader.OutputTarget) objectRef.element).getFile());
                        j3 = 0;
                    } else {
                        File file5 = new File(new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), VideoDownloadManager.DOWNLOAD_FOLDER_NAME), this.$fileName);
                        if (file5.exists() && file5.canRead()) {
                            j3 = 0;
                            if (file5.length() > 0) {
                                mediaUri = Uri.fromFile(file5);
                            }
                            uriFromFile = mediaUri;
                        } else {
                            j3 = 0;
                        }
                        mediaUri = ((HlsVideoDownloader.OutputTarget) objectRef.element).getMediaUri();
                        if (mediaUri == null) {
                            mediaUri = Uri.fromFile(((HlsVideoDownloader.OutputTarget) objectRef.element).getFile());
                        }
                        uriFromFile = mediaUri;
                    }
                    HlsVideoDownloader.PlaylistDownloadResult playlistDownloadResult = (HlsVideoDownloader.PlaylistDownloadResult) r2.element;
                    try {
                        try {
                            try {
                                try {
                                    try {
                                        if (hlsManifestAnalysis.isProgressive()) {
                                            try {
                                                Result.Companion companion5 = Result.INSTANCE;
                                                FilesKt.writeText(new File(file2, "progressive.ok"), "ok", Charsets.UTF_8);
                                                Result.m11376constructorimpl(Unit.INSTANCE);
                                            } catch (Throwable th2) {
                                                Result.Companion companion6 = Result.INSTANCE;
                                                Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                            }
                                        } else {
                                            if (playlistDownloadResult != null && !playlistDownloadResult.getSegments().isEmpty()) {
                                                HlsVideoDownloader hlsVideoDownloader = HlsVideoDownloader.INSTANCE;
                                                String string = uriFromFile.toString();
                                                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                                                File file6 = file2;
                                                hlsVideoDownloader.writeLocalOfflineHlsPackage(file6, string, playlistDownloadResult, list3, str2, j4);
                                                file3 = file6;
                                            }
                                            r8 = 0;
                                            HlsVideoDownloader.INSTANCE.downloadAndSaveAllSubtitles(this.$context, hlsManifestAnalysis.getSubtitleTracks(), this.$subtitles, this.$headers, StringsKt.substringBeforeLast$default(this.$fileName, ".", (String) null, 2, (Object) null), file3);
                                            file4 = new File(new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), VideoDownloadManager.DOWNLOAD_FOLDER_NAME), this.$fileName);
                                            if ((((HlsVideoDownloader.OutputTarget) objectRef.element).getFile() == null && ((HlsVideoDownloader.OutputTarget) objectRef.element).getFile().exists()) || !file4.exists()) {
                                                file4 = ((HlsVideoDownloader.OutputTarget) objectRef.element).getFile();
                                            }
                                            JSONObject jSONObject = new JSONObject();
                                            String str16 = this.$title;
                                            str3 = this.$posterUrl;
                                            str4 = this.$selectedQualityLabel;
                                            String str17 = this.$fileName;
                                            jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, str16);
                                            if (str3 == null) {
                                                str3 = "";
                                            }
                                            jSONObject.put("posterUrl", str3);
                                            if (str4 == null) {
                                                str4 = "Otomatik";
                                            }
                                            jSONObject.put("quality", str4);
                                            jSONObject.put("downloadedAt", System.currentTimeMillis());
                                            if (file4 != null) {
                                                length = file4.length();
                                            } else {
                                                length = j3;
                                            }
                                            jSONObject.put("fileSizeBytes", length);
                                            jSONObject.put("fileName", str17);
                                            File file7 = new File(file3, "metadata.json");
                                            String string2 = jSONObject.toString();
                                            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                                            FilesKt.writeText(file7, string2, Charsets.UTF_8);
                                            VideoDownloadManager videoDownloadManager2 = VideoDownloadManager.INSTANCE;
                                            String str18 = this.$title;
                                            String str19 = this.$title;
                                            Intrinsics.checkNotNull(uriFromFile);
                                            videoDownloadManager2.updateStatus(str18, new VideoDownloadManager.DownloadStatus.Completed(str19, uriFromFile, ((HlsVideoDownloader.OutputTarget) objectRef.element).getDisplayPath()));
                                            this.$notificationManager.cancel(this.$notificationId);
                                            BoxBoolean = obj3;
                                            Notification notificationBuild2 = new NotificationCompat.Builder(this.$context, (String) BoxBoolean).setContentTitle("İndirme Tamamlandı").setContentText(this.$title + " (İndirilenler/GunesTV klasörüne kaydedildi)").setSmallIcon(R.drawable.ic_file_download).setAutoCancel(true).build();
                                            Intrinsics.checkNotNullExpressionValue(notificationBuild2, str);
                                            this.$notificationManager.notify(HlsVideoDownloader.notificationIdGen.incrementAndGet(), notificationBuild2);
                                            Log.i("HlsVideoDownloader", "✅ HLS indirme sıfır birleştirme beklemesiyle tamamlandı: " + ((HlsVideoDownloader.OutputTarget) objectRef.element).getDisplayPath());
                                            HlsVideoDownloader.activeJobs.remove(this.$title);
                                            HlsVideoDownloader.cancellationFlags.remove(this.$title);
                                            function0 = this.$onComplete;
                                            if (function0 != null) {
                                                function0.invoke();
                                            }
                                            return Unit.INSTANCE;
                                        }
                                        HlsVideoDownloader.INSTANCE.downloadAndSaveAllSubtitles(this.$context, hlsManifestAnalysis.getSubtitleTracks(), this.$subtitles, this.$headers, StringsKt.substringBeforeLast$default(this.$fileName, ".", (String) null, 2, (Object) null), file3);
                                    } catch (Exception e4) {
                                        Log.w("HlsVideoDownloader", "Altyazı kaydetme uyarısı: " + e4.getMessage());
                                    }
                                    file4 = new File(new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), VideoDownloadManager.DOWNLOAD_FOLDER_NAME), this.$fileName);
                                    if (((HlsVideoDownloader.OutputTarget) objectRef.element).getFile() == null) {
                                    }
                                    JSONObject jSONObject2 = new JSONObject();
                                    String str110 = this.$title;
                                    str3 = this.$posterUrl;
                                    str4 = this.$selectedQualityLabel;
                                    String str111 = this.$fileName;
                                    jSONObject2.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, str110);
                                    if (str3 == null) {
                                        str3 = "";
                                    }
                                    jSONObject2.put("posterUrl", str3);
                                    if (str4 == null) {
                                        str4 = "Otomatik";
                                    }
                                    jSONObject2.put("quality", str4);
                                    jSONObject2.put("downloadedAt", System.currentTimeMillis());
                                    if (file4 != null) {
                                        length = file4.length();
                                    } else {
                                        length = j3;
                                    }
                                    jSONObject2.put("fileSizeBytes", length);
                                    jSONObject2.put("fileName", str111);
                                    File file8 = new File(file3, "metadata.json");
                                    String string3 = jSONObject2.toString();
                                    Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
                                    FilesKt.writeText(file8, string3, Charsets.UTF_8);
                                } catch (Exception e5) {
                                    Log.w("HlsVideoDownloader", "metadata.json yazma uyarısı: " + e5.getMessage());
                                }
                                this.$notificationManager.notify(HlsVideoDownloader.notificationIdGen.incrementAndGet(), notificationBuild2);
                            } catch (SecurityException unused2) {
                            }
                            Notification notificationBuild3 = new NotificationCompat.Builder(this.$context, (String) BoxBoolean).setContentTitle("İndirme Tamamlandı").setContentText(this.$title + " (İndirilenler/GunesTV klasörüne kaydedildi)").setSmallIcon(R.drawable.ic_file_download).setAutoCancel(true).build();
                            Intrinsics.checkNotNullExpressionValue(notificationBuild3, str);
                            Log.i("HlsVideoDownloader", "✅ HLS indirme sıfır birleştirme beklemesiyle tamamlandı: " + ((HlsVideoDownloader.OutputTarget) objectRef.element).getDisplayPath());
                            HlsVideoDownloader.activeJobs.remove(this.$title);
                            HlsVideoDownloader.cancellationFlags.remove(this.$title);
                            function0 = this.$onComplete;
                            if (function0 != null) {
                                function0.invoke();
                            }
                        } catch (Exception e6) {
                            e = e6;
                            r2 = str;
                            if (!(e instanceof CancellationException)) {
                                Log.i("HlsVideoDownloader", "⏹️ İndirme başarıyla iptal edildi, temizleniyor: " + this.$title);
                                this.$notificationManager.cancel(this.$notificationId);
                                VideoDownloadManager.INSTANCE.updateStatus(this.$title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                            } else {
                                Log.i("HlsVideoDownloader", "⏹️ İndirme başarıyla iptal edildi, temizleniyor: " + this.$title);
                                this.$notificationManager.cancel(this.$notificationId);
                                VideoDownloadManager.INSTANCE.updateStatus(this.$title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
                            }
                            context = this.$context;
                            Result.Companion companion7 = Result.INSTANCE;
                            outputTarget = (HlsVideoDownloader.OutputTarget) objectRef.element;
                            if (outputTarget != null) {
                                outputTarget.finish(context, false);
                                r10 = Unit.INSTANCE;
                            } else {
                                r10 = r8;
                            }
                            Result.m11376constructorimpl(r10);
                            VideoDownloadManager.INSTANCE.cleanOfflineHlsDir(this.$context, this.$title);
                            HlsVideoDownloader.activeJobs.remove(this.$title);
                            HlsVideoDownloader.cancellationFlags.remove(this.$title);
                            function0 = this.$onComplete;
                            if (function0 != null) {
                            }
                            return Unit.INSTANCE;
                        }
                        VideoDownloadManager videoDownloadManager3 = VideoDownloadManager.INSTANCE;
                        String str112 = this.$title;
                        String str113 = this.$title;
                        Intrinsics.checkNotNull(uriFromFile);
                        videoDownloadManager3.updateStatus(str112, new VideoDownloadManager.DownloadStatus.Completed(str113, uriFromFile, ((HlsVideoDownloader.OutputTarget) objectRef.element).getDisplayPath()));
                        this.$notificationManager.cancel(this.$notificationId);
                        BoxBoolean = obj3;
                    } catch (Exception e7) {
                        e = e7;
                        BoxBoolean = obj3;
                    }
                    file3 = file2;
                    r8 = 0;
                    return Unit.INSTANCE;
                } catch (Exception e8) {
                    e = e8;
                }
            } catch (Exception e9) {
                e = e9;
                r2 = "build(...)";
                BoxBoolean = VideoDownloadManager.DOWNLOAD_CHANNEL_ID;
            }
        } catch (Throwable th3) {
            Result.Companion companion8 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th3));
        } finally {
            HlsVideoDownloader.activeJobs.remove(this.$title);
            HlsVideoDownloader.cancellationFlags.remove(this.$title);
            Function0<Unit> function2 = this.$onComplete;
            if (function2 != null) {
                function2.invoke();
                Unit unit2 = Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v7, types: [T, java.lang.String] */
    public static final Unit invokeSuspend$lambda$8(Object obj, Ref.LongRef longRef, AtomicLong atomicLong, Ref.LongRef longRef2, Ref.ObjectRef objectRef, Ref.LongRef longRef3, String str, NotificationCompat.Builder builder, NotificationManagerCompat notificationManagerCompat, int i, int i2, int i3, int i4) {
        synchronized (obj) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - longRef.element >= 800) {
                objectRef.element = HlsVideoDownloader.INSTANCE.formatSpeed(RangesKt.coerceAtLeast((long) ((atomicLong.get() - longRef2.element) / ((jCurrentTimeMillis - longRef.element) / 1000.0d)), 0L));
                longRef.element = jCurrentTimeMillis;
                longRef2.element = atomicLong.get();
            }
            if (jCurrentTimeMillis - longRef3.element >= 350 || i2 >= 100) {
                longRef3.element = jCurrentTimeMillis;
                VideoDownloadManager.INSTANCE.updateStatus(str, new VideoDownloadManager.DownloadStatus.Downloading(str, i2, (String) objectRef.element, i3, RangesKt.coerceAtLeast(i4, 1)));
                builder.setProgress(100, i2, false).setContentText("%" + i2 + " (" + objectRef.element + ") [" + i3 + "/" + i4 + "]");
                try {
                    notificationManagerCompat.notify(i, builder.build());
                } catch (SecurityException unused) {
                }
            }
            Unit unit = Unit.INSTANCE;
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$9(AtomicInteger atomicInteger, AtomicInteger atomicInteger2, boolean z, int i, AtomicInteger atomicInteger3, AtomicInteger atomicInteger4, AtomicInteger atomicInteger5, Function3 function3) {
        int iCoerceIn;
        int i2 = atomicInteger.get();
        int iCoerceAtLeast = RangesKt.coerceAtLeast(atomicInteger2.get(), 1);
        double d = ((double) i2) / ((double) iCoerceAtLeast);
        if (z && i > 0) {
            iCoerceIn = RangesKt.coerceIn((int) (((d * 0.85d) + (RangesKt.coerceIn((((double) atomicInteger3.get()) + (((double) atomicInteger4.get()) / ((double) RangesKt.coerceAtLeast(atomicInteger5.get(), 1)))) / ((double) i), FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, 1.0d) * 0.14d)) * ((double) 100)), 0, 99);
        } else {
            iCoerceIn = RangesKt.coerceIn((int) (d * ((double) 99)), 0, 99);
        }
        function3.invoke(Integer.valueOf(iCoerceIn), Integer.valueOf(i2), Integer.valueOf(iCoerceAtLeast));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$10$0(Function3 function3, int i, int i2, int i3) {
        function3.invoke(Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(RangesKt.coerceAtLeast(i3, 1)));
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3, reason: invalid class name */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3", f = "HlsVideoDownloader.kt", i = {0, 0, 0, 1, 1, 1}, l = {445, 446}, m = "invokeSuspend", n = {"$this$coroutineScope", "videoDeferred", "audioDeferred", "$this$coroutineScope", "videoDeferred", "audioDeferred"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ List<HlsVideoDownloader.AudioTrackOption> $audioTracksToDownload;
        final /* synthetic */ AtomicInteger $completedAudioTracks;
        final /* synthetic */ AtomicInteger $completedVideoSegs;
        final /* synthetic */ AtomicInteger $currentAudioSegs;
        final /* synthetic */ AtomicInteger $currentAudioTotalSegs;
        final /* synthetic */ HlsVideoDownloader.VideoQualityOption $defaultQuality;
        final /* synthetic */ List<HlsVideoDownloader.DownloadedAudioTrackResult> $downloadedAudios;
        final /* synthetic */ String $effectiveVideoUrl;
        final /* synthetic */ boolean $hasAudioRenditions;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $m3u8Url;
        final /* synthetic */ File $offlineDir;
        final /* synthetic */ Function0<Unit> $reportCombinedProgress;
        final /* synthetic */ String $selectedQualityLabel;
        final /* synthetic */ Ref.ObjectRef<HlsVideoDownloader.OutputTarget> $target;
        final /* synthetic */ String $title;
        final /* synthetic */ AtomicLong $totalDownloadedBytes;
        final /* synthetic */ AtomicInteger $totalVideoSegs;
        final /* synthetic */ Ref.ObjectRef<HlsVideoDownloader.PlaylistDownloadResult> $videoResult;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(boolean z, Ref.ObjectRef<HlsVideoDownloader.PlaylistDownloadResult> objectRef, String str, Ref.ObjectRef<HlsVideoDownloader.OutputTarget> objectRef2, Map<String, String> map, String str2, AtomicLong atomicLong, String str3, AtomicInteger atomicInteger, AtomicInteger atomicInteger2, Function0<Unit> function0, String str4, HlsVideoDownloader.VideoQualityOption videoQualityOption, List<HlsVideoDownloader.AudioTrackOption> list, File file, AtomicInteger atomicInteger3, AtomicInteger atomicInteger4, AtomicInteger atomicInteger5, List<HlsVideoDownloader.DownloadedAudioTrackResult> list2, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$hasAudioRenditions = z;
            this.$videoResult = objectRef;
            this.$effectiveVideoUrl = str;
            this.$target = objectRef2;
            this.$headers = map;
            this.$title = str2;
            this.$totalDownloadedBytes = atomicLong;
            this.$m3u8Url = str3;
            this.$totalVideoSegs = atomicInteger;
            this.$completedVideoSegs = atomicInteger2;
            this.$reportCombinedProgress = function0;
            this.$selectedQualityLabel = str4;
            this.$defaultQuality = videoQualityOption;
            this.$audioTracksToDownload = list;
            this.$offlineDir = file;
            this.$currentAudioSegs = atomicInteger3;
            this.$currentAudioTotalSegs = atomicInteger4;
            this.$completedAudioTracks = atomicInteger5;
            this.$downloadedAudios = list2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$hasAudioRenditions, this.$videoResult, this.$effectiveVideoUrl, this.$target, this.$headers, this.$title, this.$totalDownloadedBytes, this.$m3u8Url, this.$totalVideoSegs, this.$completedVideoSegs, this.$reportCombinedProgress, this.$selectedQualityLabel, this.$defaultQuality, this.$audioTracksToDownload, this.$offlineDir, this.$currentAudioSegs, this.$currentAudioTotalSegs, this.$completedAudioTracks, this.$downloadedAudios, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:20:0x00fe, code lost:
        
            if (r2 == r1) goto L21;
         */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r28) {
            /*
                Method dump skipped, instruction units count: 277
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }
}
