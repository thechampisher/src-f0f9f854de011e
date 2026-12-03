package com.gunes.tv;

import android.util.Log;
import java.io.BufferedOutputStream;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: HlsVideoDownloader.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1", f = "HlsVideoDownloader.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {356, 383}, m = "invokeSuspend", n = {"bufferedVideoOut", "$i$a$-let-HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$1", "bufferedVideoOut", "streamEx", "freshAnalysis", "retryUrl", "$i$a$-let-HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$1"}, s = {"L$10", "I$0", "L$0", "L$1", "L$2", "L$3", "I$0"}, v = 1)
final class HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super HlsVideoDownloader.PlaylistDownloadResult>, Object> {
    final /* synthetic */ AtomicInteger $completedVideoSegs;
    final /* synthetic */ HlsVideoDownloader.VideoQualityOption $defaultQuality;
    final /* synthetic */ String $effectiveVideoUrl;
    final /* synthetic */ boolean $hasAudioRenditions;
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ String $m3u8Url;
    final /* synthetic */ Function0<Unit> $reportCombinedProgress;
    final /* synthetic */ String $selectedQualityLabel;
    final /* synthetic */ Ref.ObjectRef<HlsVideoDownloader.OutputTarget> $target;
    final /* synthetic */ String $title;
    final /* synthetic */ AtomicLong $totalDownloadedBytes;
    final /* synthetic */ AtomicInteger $totalVideoSegs;
    int I$0;
    Object L$0;
    Object L$1;
    Object L$10;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    boolean Z$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1(String str, Ref.ObjectRef<HlsVideoDownloader.OutputTarget> objectRef, Map<String, String> map, String str2, boolean z, AtomicLong atomicLong, String str3, AtomicInteger atomicInteger, AtomicInteger atomicInteger2, Function0<Unit> function0, String str4, HlsVideoDownloader.VideoQualityOption videoQualityOption, Continuation<? super HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1> continuation) {
        super(2, continuation);
        this.$effectiveVideoUrl = str;
        this.$target = objectRef;
        this.$headers = map;
        this.$title = str2;
        this.$hasAudioRenditions = z;
        this.$totalDownloadedBytes = atomicLong;
        this.$m3u8Url = str3;
        this.$totalVideoSegs = atomicInteger;
        this.$completedVideoSegs = atomicInteger2;
        this.$reportCombinedProgress = function0;
        this.$selectedQualityLabel = str4;
        this.$defaultQuality = videoQualityOption;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1(this.$effectiveVideoUrl, this.$target, this.$headers, this.$title, this.$hasAudioRenditions, this.$totalDownloadedBytes, this.$m3u8Url, this.$totalVideoSegs, this.$completedVideoSegs, this.$reportCombinedProgress, this.$selectedQualityLabel, this.$defaultQuality, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super HlsVideoDownloader.PlaylistDownloadResult> continuation) {
        return ((HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:107:0x01f8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x0227 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:111:0x021c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:114:0x020d A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:119:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x016b  */
    /* JADX WARN: Code duplicated, block: B:43:0x0187  */
    /* JADX WARN: Code duplicated, block: B:44:0x018a  */
    /* JADX WARN: Code duplicated, block: B:47:0x019c  */
    /* JADX WARN: Code duplicated, block: B:51:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:54:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:60:0x01fd  */
    /* JADX WARN: Code duplicated, block: B:62:0x0203  */
    /* JADX WARN: Code duplicated, block: B:65:0x0213  */
    /* JADX WARN: Code duplicated, block: B:73:0x022c  */
    /* JADX WARN: Code duplicated, block: B:74:0x0231  */
    /* JADX WARN: Code duplicated, block: B:76:0x023d  */
    /* JADX WARN: Code duplicated, block: B:77:0x0242  */
    /* JADX WARN: Code duplicated, block: B:79:0x0245  */
    /* JADX WARN: Code duplicated, block: B:80:0x024a  */
    /* JADX WARN: Code duplicated, block: B:83:0x0254  */
    /* JADX WARN: Code duplicated, block: B:95:0x02bf A[ADDED_TO_REGION, REMOVE] */
    /* JADX WARN: Code duplicated, block: B:96:0x02c0 A[ADDED_TO_REGION, REMOVE] */
    /* JADX WARN: Instruction removed from duplicated block: B:51:0x01b2, please report this as an issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Exception {
        final AtomicInteger atomicInteger;
        BufferedOutputStream bufferedOutputStream;
        String str;
        Map<String, String> map;
        boolean z;
        String str2;
        String str3;
        HlsVideoDownloader.VideoQualityOption videoQualityOption;
        AtomicLong atomicLong;
        final Function0<Unit> function0;
        Exception exc;
        String str4;
        final AtomicInteger atomicInteger2;
        final AtomicInteger atomicInteger3;
        String str5;
        String str6;
        BufferedOutputStream bufferedOutputStream2;
        int i;
        Map<String, String> map2;
        boolean z2;
        Object objDownloadPlaylistToStream;
        String str7;
        BufferedOutputStream bufferedOutputStream3;
        AtomicLong atomicLong2;
        Map<String, String> map3;
        String str8;
        String message;
        HlsVideoDownloader.VideoQualityOption videoQualityOption2;
        Object obj2;
        AtomicLong atomicLong3;
        String str9;
        boolean z3;
        Object obj3;
        boolean z4;
        int i2;
        String message2;
        HlsVideoDownloader.HlsManifestAnalysis hlsManifestAnalysisAnalyzeMasterManifest;
        Iterator<T> it;
        Object next;
        HlsVideoDownloader.VideoQualityOption videoQualityOption3;
        Iterator<T> it2;
        Object next2;
        HlsVideoDownloader.VideoQualityOption videoQualityOption4;
        HlsVideoDownloader.VideoQualityOption videoQualityOption5;
        String playlistUrl;
        String masterUrl;
        Object objDownloadPlaylistToStream2;
        HlsVideoDownloader.PlaylistDownloadResult playlistDownloadResult;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = this.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            Log.i("HlsVideoDownloader", "🎬 Video akışı doğrudan hedefe indiriliyor: " + this.$effectiveVideoUrl);
            BufferedOutputStream bufferedOutputStream4 = new BufferedOutputStream(this.$target.element.getStream(), 524288);
            String str10 = this.$effectiveVideoUrl;
            Map<String, String> map4 = this.$headers;
            String str11 = this.$title;
            boolean z5 = this.$hasAudioRenditions;
            AtomicLong atomicLong4 = this.$totalDownloadedBytes;
            String str12 = this.$m3u8Url;
            atomicInteger = this.$totalVideoSegs;
            final AtomicInteger atomicInteger4 = this.$completedVideoSegs;
            final Function0<Unit> function1 = this.$reportCombinedProgress;
            String str13 = this.$selectedQualityLabel;
            HlsVideoDownloader.VideoQualityOption videoQualityOption6 = this.$defaultQuality;
            try {
                HlsVideoDownloader hlsVideoDownloader = HlsVideoDownloader.INSTANCE;
                BufferedOutputStream bufferedOutputStream5 = bufferedOutputStream4;
                int i4 = z5 ? 12 : 16;
                Function2 function2 = new Function2() { // from class: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function2
                    public final Object invoke(Object obj4, Object obj5) {
                        return HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1.invokeSuspend$lambda$0$0(atomicInteger, atomicInteger4, function1, ((Integer) obj4).intValue(), ((Integer) obj5).intValue());
                    }
                };
                this.L$0 = str10;
                this.L$1 = map4;
                this.L$2 = str11;
                this.L$3 = atomicLong4;
                this.L$4 = str12;
                this.L$5 = atomicInteger;
                this.L$6 = atomicInteger4;
                this.L$7 = function1;
                this.L$8 = str13;
                this.L$9 = videoQualityOption6;
                this.L$10 = bufferedOutputStream4;
                this.Z$0 = z5;
                bufferedOutputStream = bufferedOutputStream4;
                try {
                    this.I$0 = 0;
                    this.label = 1;
                    str = str10;
                    map = map4;
                    z = z5;
                    int i5 = i4;
                    str2 = str12;
                    try {
                        objDownloadPlaylistToStream = hlsVideoDownloader.downloadPlaylistToStream(str, map, bufferedOutputStream5, str11, i5, atomicLong4, function2, this);
                        if (objDownloadPlaylistToStream == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str7 = str11;
                        videoQualityOption = videoQualityOption6;
                        atomicInteger3 = atomicInteger4;
                        str5 = str13;
                        bufferedOutputStream3 = bufferedOutputStream;
                        atomicLong2 = atomicLong4;
                        function0 = function1;
                        map3 = map;
                        z2 = z;
                        str8 = str;
                        i = 0;
                        playlistDownloadResult = (HlsVideoDownloader.PlaylistDownloadResult) objDownloadPlaylistToStream;
                    } catch (Exception e) {
                        e = e;
                        str3 = str11;
                        videoQualityOption = videoQualityOption6;
                        atomicLong = atomicLong4;
                        function0 = function1;
                        exc = e;
                        str4 = str;
                        atomicInteger2 = atomicInteger;
                        atomicInteger3 = atomicInteger4;
                        str5 = str13;
                        str6 = str2;
                        bufferedOutputStream2 = bufferedOutputStream;
                        i = 0;
                        map2 = map;
                        z2 = z;
                        message = exc.getMessage();
                        boolean z6 = z2;
                        if (message != null) {
                            videoQualityOption2 = videoQualityOption;
                            obj2 = coroutine_suspended;
                            atomicLong3 = atomicLong;
                            str9 = str3;
                            obj3 = null;
                            z4 = false;
                            i2 = 2;
                            z3 = true;
                            if (StringsKt.contains$default((CharSequence) message, (CharSequence) "404", false, 2, (Object) null)) {
                            }
                            if (!Intrinsics.areEqual(str4, str6)) {
                                Log.w("HlsVideoDownloader", "⚠️ Video akış URL'si 404/403 verdi (" + str4 + "). Master manifesto yeniden çözümleniyor...");
                                HlsVideoDownloader.manifestAnalysisCache.remove(str6);
                                hlsManifestAnalysisAnalyzeMasterManifest = HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str6, map2);
                                it = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                do {
                                    if (!it.hasNext()) {
                                        next = null;
                                        break;
                                    }
                                    next = it.next();
                                } while (!Intrinsics.areEqual(((HlsVideoDownloader.VideoQualityOption) next).getLabel(), str5));
                                videoQualityOption3 = (HlsVideoDownloader.VideoQualityOption) next;
                                if (videoQualityOption3 != null) {
                                    it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                    while (true) {
                                        if (!it2.hasNext()) {
                                            next2 = null;
                                            break;
                                        }
                                        next2 = it2.next();
                                        HlsVideoDownloader.VideoQualityOption videoQualityOption7 = (HlsVideoDownloader.VideoQualityOption) next2;
                                        if (videoQualityOption2 == null) {
                                        }
                                    }
                                    videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption4 != null) {
                                        masterUrl = videoQualityOption4.getPlaylistUrl();
                                    } else {
                                        videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                        if (videoQualityOption5 != null) {
                                            playlistUrl = videoQualityOption5.getPlaylistUrl();
                                        } else {
                                            playlistUrl = null;
                                        }
                                        if (playlistUrl == null) {
                                            masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                        } else {
                                            masterUrl = playlistUrl;
                                        }
                                    }
                                } else {
                                    it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                    while (true) {
                                        if (!it2.hasNext()) {
                                            next2 = null;
                                            break;
                                        }
                                        next2 = it2.next();
                                        HlsVideoDownloader.VideoQualityOption videoQualityOption8 = (HlsVideoDownloader.VideoQualityOption) next2;
                                        if (videoQualityOption2 == null) {
                                        }
                                    }
                                    videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption4 != null) {
                                        masterUrl = videoQualityOption4.getPlaylistUrl();
                                    } else {
                                        videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                        if (videoQualityOption5 != null) {
                                            playlistUrl = videoQualityOption5.getPlaylistUrl();
                                        } else {
                                            playlistUrl = null;
                                        }
                                        if (playlistUrl == null) {
                                            masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                        } else {
                                            masterUrl = playlistUrl;
                                        }
                                    }
                                }
                                if (StringsKt.isBlank(masterUrl)) {
                                    throw exc;
                                }
                                throw exc;
                            }
                            throw exc;
                        }
                        videoQualityOption2 = videoQualityOption;
                        obj2 = coroutine_suspended;
                        atomicLong3 = atomicLong;
                        str9 = str3;
                        z3 = true;
                        obj3 = null;
                        z4 = false;
                        i2 = 2;
                        message2 = exc.getMessage();
                        if (message2 != null) {
                            throw exc;
                        }
                        throw exc;
                    }
                } catch (Exception e2) {
                    e = e2;
                    str = str10;
                    map = map4;
                    z = z5;
                    str2 = str12;
                    str3 = str11;
                    videoQualityOption = videoQualityOption6;
                    atomicLong = atomicLong4;
                    function0 = function1;
                    exc = e;
                    str4 = str;
                    atomicInteger2 = atomicInteger;
                    atomicInteger3 = atomicInteger4;
                    str5 = str13;
                    str6 = str2;
                    bufferedOutputStream2 = bufferedOutputStream;
                    i = 0;
                    map2 = map;
                    z2 = z;
                    message = exc.getMessage();
                    boolean z7 = z2;
                    if (message != null) {
                        videoQualityOption2 = videoQualityOption;
                        obj2 = coroutine_suspended;
                        atomicLong3 = atomicLong;
                        str9 = str3;
                        obj3 = null;
                        z4 = false;
                        i2 = 2;
                        z3 = true;
                        if (StringsKt.contains$default((CharSequence) message, (CharSequence) "404", false, 2, (Object) null)) {
                        }
                        if (!Intrinsics.areEqual(str4, str6)) {
                            Log.w("HlsVideoDownloader", "⚠️ Video akış URL'si 404/403 verdi (" + str4 + "). Master manifesto yeniden çözümleniyor...");
                            HlsVideoDownloader.manifestAnalysisCache.remove(str6);
                            hlsManifestAnalysisAnalyzeMasterManifest = HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str6, map2);
                            it = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                            do {
                                if (!it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!Intrinsics.areEqual(((HlsVideoDownloader.VideoQualityOption) next).getLabel(), str5));
                            videoQualityOption3 = (HlsVideoDownloader.VideoQualityOption) next;
                            if (videoQualityOption3 != null) {
                                it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        next2 = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    HlsVideoDownloader.VideoQualityOption videoQualityOption9 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption2 == null) {
                                    }
                                }
                                videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                if (videoQualityOption4 != null) {
                                    masterUrl = videoQualityOption4.getPlaylistUrl();
                                } else {
                                    videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                    if (videoQualityOption5 != null) {
                                        playlistUrl = videoQualityOption5.getPlaylistUrl();
                                    } else {
                                        playlistUrl = null;
                                    }
                                    if (playlistUrl == null) {
                                        masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                    } else {
                                        masterUrl = playlistUrl;
                                    }
                                }
                            } else {
                                it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        next2 = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    HlsVideoDownloader.VideoQualityOption videoQualityOption10 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption2 == null) {
                                    }
                                }
                                videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                if (videoQualityOption4 != null) {
                                    masterUrl = videoQualityOption4.getPlaylistUrl();
                                } else {
                                    videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                    if (videoQualityOption5 != null) {
                                        playlistUrl = videoQualityOption5.getPlaylistUrl();
                                    } else {
                                        playlistUrl = null;
                                    }
                                    if (playlistUrl == null) {
                                        masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                    } else {
                                        masterUrl = playlistUrl;
                                    }
                                }
                            }
                            if (StringsKt.isBlank(masterUrl)) {
                                throw exc;
                            }
                            throw exc;
                        }
                        throw exc;
                    }
                    videoQualityOption2 = videoQualityOption;
                    obj2 = coroutine_suspended;
                    atomicLong3 = atomicLong;
                    str9 = str3;
                    z3 = true;
                    obj3 = null;
                    z4 = false;
                    i2 = 2;
                    message2 = exc.getMessage();
                    if (message2 != null) {
                        throw exc;
                    }
                    throw exc;
                }
            } catch (Exception e3) {
                e = e3;
                bufferedOutputStream = bufferedOutputStream4;
            }
        } else if (i3 == 1) {
            i = this.I$0;
            z2 = this.Z$0;
            bufferedOutputStream3 = (BufferedOutputStream) this.L$10;
            videoQualityOption = (HlsVideoDownloader.VideoQualityOption) this.L$9;
            str5 = (String) this.L$8;
            function0 = (Function0) this.L$7;
            atomicInteger3 = (AtomicInteger) this.L$6;
            AtomicInteger atomicInteger5 = (AtomicInteger) this.L$5;
            String str14 = (String) this.L$4;
            AtomicLong atomicLong5 = (AtomicLong) this.L$3;
            String str15 = (String) this.L$2;
            Map<String, String> map5 = (Map) this.L$1;
            str8 = (String) this.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                objDownloadPlaylistToStream = obj;
                atomicInteger = atomicInteger5;
                str2 = str14;
                atomicLong2 = atomicLong5;
                str7 = str15;
                map3 = map5;
                try {
                    playlistDownloadResult = (HlsVideoDownloader.PlaylistDownloadResult) objDownloadPlaylistToStream;
                } catch (Exception e4) {
                    AtomicInteger atomicInteger6 = atomicInteger;
                    bufferedOutputStream2 = bufferedOutputStream3;
                    atomicInteger2 = atomicInteger6;
                    exc = e4;
                    map2 = map3;
                    str4 = str8;
                    str3 = str7;
                    atomicLong = atomicLong2;
                    str6 = str2;
                    message = exc.getMessage();
                    boolean z8 = z2;
                    if (message != null) {
                        videoQualityOption2 = videoQualityOption;
                        obj2 = coroutine_suspended;
                        atomicLong3 = atomicLong;
                        str9 = str3;
                        obj3 = null;
                        z4 = false;
                        i2 = 2;
                        z3 = true;
                        if (StringsKt.contains$default((CharSequence) message, (CharSequence) "404", false, 2, (Object) null)) {
                        }
                        if (!Intrinsics.areEqual(str4, str6)) {
                            Log.w("HlsVideoDownloader", "⚠️ Video akış URL'si 404/403 verdi (" + str4 + "). Master manifesto yeniden çözümleniyor...");
                            HlsVideoDownloader.manifestAnalysisCache.remove(str6);
                            hlsManifestAnalysisAnalyzeMasterManifest = HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str6, map2);
                            it = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                            do {
                                if (!it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!Intrinsics.areEqual(((HlsVideoDownloader.VideoQualityOption) next).getLabel(), str5));
                            videoQualityOption3 = (HlsVideoDownloader.VideoQualityOption) next;
                            if (videoQualityOption3 != null) {
                                it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        next2 = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    HlsVideoDownloader.VideoQualityOption videoQualityOption11 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption2 == null) {
                                    }
                                }
                                videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                if (videoQualityOption4 != null) {
                                    masterUrl = videoQualityOption4.getPlaylistUrl();
                                } else {
                                    videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                    if (videoQualityOption5 != null) {
                                        playlistUrl = videoQualityOption5.getPlaylistUrl();
                                    } else {
                                        playlistUrl = null;
                                    }
                                    if (playlistUrl == null) {
                                        masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                    } else {
                                        masterUrl = playlistUrl;
                                    }
                                }
                            } else {
                                it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        next2 = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    HlsVideoDownloader.VideoQualityOption videoQualityOption12 = (HlsVideoDownloader.VideoQualityOption) next2;
                                    if (videoQualityOption2 == null) {
                                    }
                                }
                                videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                                if (videoQualityOption4 != null) {
                                    masterUrl = videoQualityOption4.getPlaylistUrl();
                                } else {
                                    videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                    if (videoQualityOption5 != null) {
                                        playlistUrl = videoQualityOption5.getPlaylistUrl();
                                    } else {
                                        playlistUrl = null;
                                    }
                                    if (playlistUrl == null) {
                                        masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                    } else {
                                        masterUrl = playlistUrl;
                                    }
                                }
                            }
                            if (StringsKt.isBlank(masterUrl)) {
                                throw exc;
                            }
                            throw exc;
                        }
                        throw exc;
                    }
                    videoQualityOption2 = videoQualityOption;
                    obj2 = coroutine_suspended;
                    atomicLong3 = atomicLong;
                    str9 = str3;
                    z3 = true;
                    obj3 = null;
                    z4 = false;
                    i2 = 2;
                    message2 = exc.getMessage();
                    if (message2 != null) {
                        throw exc;
                    }
                    throw exc;
                }
            } catch (Exception e5) {
                exc = e5;
                bufferedOutputStream2 = bufferedOutputStream3;
                atomicInteger2 = atomicInteger5;
                str6 = str14;
                atomicLong = atomicLong5;
                str3 = str15;
                map2 = map5;
                str4 = str8;
                message = exc.getMessage();
                boolean z9 = z2;
                if (message != null) {
                    videoQualityOption2 = videoQualityOption;
                    obj2 = coroutine_suspended;
                    atomicLong3 = atomicLong;
                    str9 = str3;
                    obj3 = null;
                    z4 = false;
                    i2 = 2;
                    z3 = true;
                    if (StringsKt.contains$default((CharSequence) message, (CharSequence) "404", false, 2, (Object) null)) {
                    }
                    if (!Intrinsics.areEqual(str4, str6)) {
                        Log.w("HlsVideoDownloader", "⚠️ Video akış URL'si 404/403 verdi (" + str4 + "). Master manifesto yeniden çözümleniyor...");
                        HlsVideoDownloader.manifestAnalysisCache.remove(str6);
                        hlsManifestAnalysisAnalyzeMasterManifest = HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str6, map2);
                        it = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!Intrinsics.areEqual(((HlsVideoDownloader.VideoQualityOption) next).getLabel(), str5));
                        videoQualityOption3 = (HlsVideoDownloader.VideoQualityOption) next;
                        if (videoQualityOption3 != null || (masterUrl = videoQualityOption3.getPlaylistUrl()) == null) {
                            it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                            while (true) {
                                if (!it2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = it2.next();
                                HlsVideoDownloader.VideoQualityOption videoQualityOption13 = (HlsVideoDownloader.VideoQualityOption) next2;
                                if (videoQualityOption2 == null && videoQualityOption13.getHeight() == videoQualityOption2.getHeight()) {
                                    break;
                                }
                            }
                            videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                            if (videoQualityOption4 != null) {
                                masterUrl = videoQualityOption4.getPlaylistUrl();
                            } else {
                                videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                                if (videoQualityOption5 != null) {
                                    playlistUrl = videoQualityOption5.getPlaylistUrl();
                                } else {
                                    playlistUrl = null;
                                }
                                if (playlistUrl == null) {
                                    masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                                } else {
                                    masterUrl = playlistUrl;
                                }
                            }
                        }
                        if (StringsKt.isBlank(masterUrl) && !Intrinsics.areEqual(masterUrl, str4)) {
                            Log.i("HlsVideoDownloader", "🔄 Yenilenen taze video akışıyla indirme tekrar deneniyor: " + masterUrl);
                            HlsVideoDownloader hlsVideoDownloader2 = HlsVideoDownloader.INSTANCE;
                            BufferedOutputStream bufferedOutputStream6 = bufferedOutputStream2;
                            int i6 = z9 ? 12 : 16;
                            Function2 function3 = new Function2() { // from class: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1
                                @Override // kotlin.jvm.functions.Function2
                                public final Object invoke(Object obj4, Object obj5) {
                                    return HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1.invokeSuspend$lambda$0$3(atomicInteger2, atomicInteger3, function0, ((Integer) obj4).intValue(), ((Integer) obj5).intValue());
                                }
                            };
                            this.L$0 = bufferedOutputStream2;
                            this.L$1 = SpillingKt.nullOutSpilledVariable(exc);
                            this.L$2 = SpillingKt.nullOutSpilledVariable(hlsManifestAnalysisAnalyzeMasterManifest);
                            this.L$3 = SpillingKt.nullOutSpilledVariable(masterUrl);
                            this.L$4 = null;
                            this.L$5 = null;
                            this.L$6 = null;
                            this.L$7 = null;
                            this.L$8 = null;
                            this.L$9 = null;
                            this.L$10 = null;
                            this.I$0 = i;
                            this.label = 2;
                            objDownloadPlaylistToStream2 = hlsVideoDownloader2.downloadPlaylistToStream(masterUrl, map2, bufferedOutputStream6, str9, i6, atomicLong3, function3, this);
                            Object obj4 = obj2;
                            if (objDownloadPlaylistToStream2 == obj4) {
                                return obj4;
                            }
                            playlistDownloadResult = (HlsVideoDownloader.PlaylistDownloadResult) objDownloadPlaylistToStream2;
                            bufferedOutputStream3 = bufferedOutputStream2;
                            bufferedOutputStream3.flush();
                            return playlistDownloadResult;
                        }
                        throw exc;
                    }
                    throw exc;
                }
                videoQualityOption2 = videoQualityOption;
                obj2 = coroutine_suspended;
                atomicLong3 = atomicLong;
                str9 = str3;
                z3 = true;
                obj3 = null;
                z4 = false;
                i2 = 2;
                message2 = exc.getMessage();
                if (message2 != null || StringsKt.contains$default(message2, "403", z4, i2, obj3) != z3) {
                    throw exc;
                }
                if (!Intrinsics.areEqual(str4, str6)) {
                    Log.w("HlsVideoDownloader", "⚠️ Video akış URL'si 404/403 verdi (" + str4 + "). Master manifesto yeniden çözümleniyor...");
                    HlsVideoDownloader.manifestAnalysisCache.remove(str6);
                    hlsManifestAnalysisAnalyzeMasterManifest = HlsVideoDownloader.INSTANCE.analyzeMasterManifest(str6, map2);
                    it = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!Intrinsics.areEqual(((HlsVideoDownloader.VideoQualityOption) next).getLabel(), str5));
                    videoQualityOption3 = (HlsVideoDownloader.VideoQualityOption) next;
                    if (videoQualityOption3 != null) {
                        it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                            HlsVideoDownloader.VideoQualityOption videoQualityOption14 = (HlsVideoDownloader.VideoQualityOption) next2;
                            if (videoQualityOption2 == null) {
                            }
                        }
                        videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                        if (videoQualityOption4 != null) {
                            masterUrl = videoQualityOption4.getPlaylistUrl();
                        } else {
                            videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                            if (videoQualityOption5 != null) {
                                playlistUrl = videoQualityOption5.getPlaylistUrl();
                            } else {
                                playlistUrl = null;
                            }
                            if (playlistUrl == null) {
                                masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                            } else {
                                masterUrl = playlistUrl;
                            }
                        }
                    } else {
                        it2 = hlsManifestAnalysisAnalyzeMasterManifest.getQualities().iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                            HlsVideoDownloader.VideoQualityOption videoQualityOption15 = (HlsVideoDownloader.VideoQualityOption) next2;
                            if (videoQualityOption2 == null) {
                            }
                        }
                        videoQualityOption4 = (HlsVideoDownloader.VideoQualityOption) next2;
                        if (videoQualityOption4 != null) {
                            masterUrl = videoQualityOption4.getPlaylistUrl();
                        } else {
                            videoQualityOption5 = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) hlsManifestAnalysisAnalyzeMasterManifest.getQualities());
                            if (videoQualityOption5 != null) {
                                playlistUrl = videoQualityOption5.getPlaylistUrl();
                            } else {
                                playlistUrl = null;
                            }
                            if (playlistUrl == null) {
                                masterUrl = hlsManifestAnalysisAnalyzeMasterManifest.getMasterUrl();
                            } else {
                                masterUrl = playlistUrl;
                            }
                        }
                    }
                    if (StringsKt.isBlank(masterUrl)) {
                        throw exc;
                    }
                    throw exc;
                }
                throw exc;
            }
        } else {
            if (i3 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            BufferedOutputStream bufferedOutputStream7 = (BufferedOutputStream) this.L$0;
            ResultKt.throwOnFailure(obj);
            bufferedOutputStream2 = bufferedOutputStream7;
            objDownloadPlaylistToStream2 = obj;
            playlistDownloadResult = (HlsVideoDownloader.PlaylistDownloadResult) objDownloadPlaylistToStream2;
            bufferedOutputStream3 = bufferedOutputStream2;
        }
        bufferedOutputStream3.flush();
        return playlistDownloadResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0$0(AtomicInteger atomicInteger, AtomicInteger atomicInteger2, Function0 function0, int i, int i2) {
        atomicInteger.set(i2);
        atomicInteger2.set(i);
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0$3(AtomicInteger atomicInteger, AtomicInteger atomicInteger2, Function0 function0, int i, int i2) {
        atomicInteger.set(i2);
        atomicInteger2.set(i);
        function0.invoke();
        return Unit.INSTANCE;
    }
}
