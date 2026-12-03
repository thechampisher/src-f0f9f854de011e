package com.gunes.tv;

import android.os.SystemClock;
import android.util.Log;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.common.PlaybackException;
import androidx.media3.datasource.HttpDataSource;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: PlayerFragmentIframe.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\u001a\u0016\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\b\b\u0002\u0010\u0003\u001a\u00020\u0004H\u0000\u001aD\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\t2\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000b2\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0000\u001a\"\u0010\u000f\u001a\u0004\u0018\u00010\u0010*\u00020\u00022\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\tH\u0000\u001a\f\u0010\u0011\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u0014\u001a\u00020\u0004*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0016H\u0000\u001a\u0012\u0010\u0017\u001a\u00020\u00042\b\u0010\u0015\u001a\u0004\u0018\u00010\u0018H\u0002\"\u000e\u0010\u0012\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"setupIframePlayback", "", "Lcom/gunes/tv/PlayerFragment;", "bypassCache", "", "setupPlayerWithIframeHeaders", "videoUrl", "", "headers", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "detectedFormat", "Lcom/gunes/tv/MediaSourceType;", "ensureIframeProxyServer", "Lcom/gunes/tv/HlsProxyServer;", "stopIframeProxyServer", "IFRAME_TOKEN_REFRESH_COOLDOWN_MS", "", "maybeRefreshExpiredIframeTokenAfterPlaybackError", "error", "Landroidx/media3/common/PlaybackException;", "isIframeTokenExpiredHttpError", "", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentIframeKt {
    private static final long IFRAME_TOKEN_REFRESH_COOLDOWN_MS = 20000;

    public static /* synthetic */ void setupIframePlayback$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        setupIframePlayback(playerFragment, z);
    }

    public static final void setupIframePlayback(PlayerFragment playerFragment, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        String iframeUrl = playerFragment.getIframeUrl();
        String str = iframeUrl;
        if (str == null || StringsKt.isBlank(str)) {
            String string = playerFragment.getString(R.string.player_iframe_url_empty);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, string);
            playerFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Log.d(playerFragment.getTAG_PLAYER(), "🔄 [Web Fallback] Iframe link doğrudan Web Bölümü (AutoDispatch) ile açılıyor: " + iframeUrl);
        Job playbackSetupJob = playerFragment.getPlaybackSetupJob();
        if (playbackSetupJob != null) {
            Job.DefaultImpls.cancel$default(playbackSetupJob, (CancellationException) null, 1, (Object) null);
        }
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(8);
        }
        TextView tvIframeLoadingMessage = playerFragment.getTvIframeLoadingMessage();
        if (tvIframeLoadingMessage != null) {
            tvIframeLoadingMessage.setVisibility(8);
        }
        PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$default(playerFragment, iframeUrl, false, 2, null);
    }

    public static /* synthetic */ void setupPlayerWithIframeHeaders$default(PlayerFragment playerFragment, String str, Map map, List list, MediaSourceType mediaSourceType, int i, Object obj) {
        if ((i & 4) != 0) {
            list = CollectionsKt.emptyList();
        }
        if ((i & 8) != 0) {
            mediaSourceType = null;
        }
        setupPlayerWithIframeHeaders(playerFragment, str, map, list, mediaSourceType);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:56:0x010b  */
    public static final void setupPlayerWithIframeHeaders(PlayerFragment playerFragment, String videoUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, MediaSourceType mediaSourceType) {
        boolean z;
        boolean z2;
        String proxyUrl$default;
        String iframeUrl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(videoUrl, "videoUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        if (playerFragment.getIsDownloadOnly()) {
            PlayerFragmentSetupKt.handleDownloadInterception(playerFragment, videoUrl, headers, subtitles);
            return;
        }
        Log.d(playerFragment.getTAG_PLAYER(), "setupPlayerWithIframeHeaders | URL: " + StringsKt.take(videoUrl, 200));
        if (!subtitles.isEmpty()) {
            playerFragment.setDirectSubtitles$app_release(subtitles);
        }
        String str = headers.get("WebPageUrl");
        if (str != null) {
            playerFragment.setWebPageUrl$app_release(str);
        }
        String str2 = headers.get("IframeUrl");
        if (str2 != null) {
            playerFragment.setIframeUrl$app_release(str2);
        }
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        TextView tvIframeLoadingMessage = playerFragment.getTvIframeLoadingMessage();
        if (tvIframeLoadingMessage != null) {
            tvIframeLoadingMessage.setVisibility(8);
        }
        Job playbackSetupJob = playerFragment.getPlaybackSetupJob();
        if (playbackSetupJob != null) {
            Job.DefaultImpls.cancel$default(playbackSetupJob, (CancellationException) null, 1, (Object) null);
        }
        long jBeginPlaybackRequest$app_release$default = PlayerFragment.beginPlaybackRequest$app_release$default(playerFragment, false, 1, null);
        if (mediaSourceType != MediaSourceType.HLS) {
            String str3 = videoUrl;
            if (StringsKt.contains((CharSequence) str3, (CharSequence) ".m3u8", true) || StringsKt.contains((CharSequence) str3, (CharSequence) "/hls/", true)) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = true;
        }
        if (playerFragment.getVodSourceId() == -1 && playerFragment.getCurrentVodItem() == null && playerFragment.getCurrentVodSource() == null && playerFragment.getVodStreamId() == null && !Intrinsics.areEqual(playerFragment.getPlaybackOrigin(), "origin_vod") && ((iframeUrl = playerFragment.getIframeUrl()) == null || !StringsKt.contains((CharSequence) iframeUrl, (CharSequence) "dizipal", true))) {
            String str4 = videoUrl;
            z2 = StringsKt.contains((CharSequence) str4, (CharSequence) "dizipal", true) || StringsKt.contains((CharSequence) str4, (CharSequence) "master.txt", true) || StringsKt.contains((CharSequence) str4, (CharSequence) "playlist.txt", true) || StringsKt.contains((CharSequence) str4, (CharSequence) "playmix.uno", true);
        }
        HlsProxyServer hlsProxyServerEnsureIframeProxyServer = (!z || z2) ? null : ensureIframeProxyServer(playerFragment, headers);
        IframeVideoExtractor iframeExtractor = playerFragment.getIframeExtractor();
        if (iframeExtractor != null) {
            IframeVideoExtractorWebViewKt.enterHeadlessSessionMode(iframeExtractor);
        }
        if (hlsProxyServerEnsureIframeProxyServer != null) {
            proxyUrl$default = HlsProxyServer.getProxyUrl$default(hlsProxyServerEnsureIframeProxyServer, videoUrl, null, 2, null);
            Log.d(playerFragment.getTAG_PLAYER(), "🚀 Canlı iframe akışı HlsProxyServer üzerinden yönlendirildi: " + proxyUrl$default);
        } else {
            Log.d(playerFragment.getTAG_PLAYER(), "⚡ Video akışı doğrudan native ExoPlayer motoruna bağlandı (VOD/Direct): " + videoUrl);
            proxyUrl$default = videoUrl;
        }
        playerFragment.setPlaybackSetupJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new AnonymousClass3(mediaSourceType, playerFragment, videoUrl, headers, jBeginPlaybackRequest$app_release$default, proxyUrl$default, subtitles, null), 3, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentIframe.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3", f = "PlayerFragmentIframe.kt", i = {1, 2}, l = {90, 95, 101}, m = "invokeSuspend", n = {"resolvedFormat", "e"}, s = {"L$0", "L$0"}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MediaSourceType $detectedFormat;
        final /* synthetic */ String $effectiveUrl;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ long $requestId;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
        final /* synthetic */ PlayerFragment $this_setupPlayerWithIframeHeaders;
        final /* synthetic */ String $videoUrl;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(MediaSourceType mediaSourceType, PlayerFragment playerFragment, String str, Map<String, String> map, long j, String str2, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$detectedFormat = mediaSourceType;
            this.$this_setupPlayerWithIframeHeaders = playerFragment;
            this.$videoUrl = str;
            this.$headers = map;
            this.$requestId = j;
            this.$effectiveUrl = str2;
            this.$subtitles = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$detectedFormat, this.$this_setupPlayerWithIframeHeaders, this.$videoUrl, this.$headers, this.$requestId, this.$effectiveUrl, this.$subtitles, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:30:0x00c2, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentIframeKt.AnonymousClass3.AnonymousClass1(r16.$this_setupPlayerWithIframeHeaders, r16.$requestId, r16.$effectiveUrl, r12, r16.$headers, r16.$subtitles, null), r16) == r3) goto L34;
         */
        /* JADX WARN: Code restructure failed: missing block: B:33:0x0107, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentIframeKt.AnonymousClass3.AnonymousClass2(r16.$this_setupPlayerWithIframeHeaders, r16.$requestId, r16.$effectiveUrl, r16.$headers, r16.$subtitles, null), r16) == r3) goto L34;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                Method dump skipped, instruction units count: 269
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentIframeKt.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentIframe.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1", f = "PlayerFragmentIframe.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $effectiveUrl;
            final /* synthetic */ Map<String, String> $headers;
            final /* synthetic */ long $requestId;
            final /* synthetic */ MediaSourceType $resolvedFormat;
            final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
            final /* synthetic */ PlayerFragment $this_setupPlayerWithIframeHeaders;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(PlayerFragment playerFragment, long j, String str, MediaSourceType mediaSourceType, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$this_setupPlayerWithIframeHeaders = playerFragment;
                this.$requestId = j;
                this.$effectiveUrl = str;
                this.$resolvedFormat = mediaSourceType;
                this.$headers = map;
                this.$subtitles = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$this_setupPlayerWithIframeHeaders, this.$requestId, this.$effectiveUrl, this.$resolvedFormat, this.$headers, this.$subtitles, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayerWithIframeHeaders.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragmentSetupKt.setupPlayerWithFormat(this.$this_setupPlayerWithIframeHeaders, this.$effectiveUrl, this.$resolvedFormat, this.$headers, null, this.$subtitles);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$2, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentIframe.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$2", f = "PlayerFragmentIframe.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $effectiveUrl;
            final /* synthetic */ Map<String, String> $headers;
            final /* synthetic */ long $requestId;
            final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
            final /* synthetic */ PlayerFragment $this_setupPlayerWithIframeHeaders;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PlayerFragment playerFragment, long j, String str, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$this_setupPlayerWithIframeHeaders = playerFragment;
                this.$requestId = j;
                this.$effectiveUrl = str;
                this.$headers = map;
                this.$subtitles = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$this_setupPlayerWithIframeHeaders, this.$requestId, this.$effectiveUrl, this.$headers, this.$subtitles, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayerWithIframeHeaders.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragmentSetupKt.setupPlayerWithFormat(this.$this_setupPlayerWithIframeHeaders, this.$effectiveUrl, MediaSourceType.HLS, this.$headers, null, this.$subtitles);
                return Unit.INSTANCE;
            }
        }
    }

    public static final HlsProxyServer ensureIframeProxyServer(PlayerFragment playerFragment, Map<String, String> headers) {
        HlsProxyServer iframeProxyServer;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (playerFragment.getIframeProxyServer() != null && (iframeProxyServer = playerFragment.getIframeProxyServer()) != null && iframeProxyServer.getIsRunning()) {
            HlsProxyServer iframeProxyServer2 = playerFragment.getIframeProxyServer();
            if (iframeProxyServer2 != null) {
                iframeProxyServer2.updateHeaders(headers);
            }
            return playerFragment.getIframeProxyServer();
        }
        stopIframeProxyServer(playerFragment);
        HlsProxyServer hlsProxyServer = new HlsProxyServer(8088, headers);
        if (!hlsProxyServer.startServer()) {
            return null;
        }
        playerFragment.setIframeProxyServer$app_release(hlsProxyServer);
        return hlsProxyServer;
    }

    public static final void stopIframeProxyServer(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            HlsProxyServer iframeProxyServer = playerFragment.getIframeProxyServer();
            if (iframeProxyServer != null) {
                iframeProxyServer.stopServer();
            }
        } catch (Exception e) {
            Log.w(playerFragment.getTAG_PLAYER(), "Iframe proxy durdurma hatası: " + e.getMessage());
        }
        playerFragment.setIframeProxyServer$app_release(null);
    }

    public static final boolean maybeRefreshExpiredIframeTokenAfterPlaybackError(PlayerFragment playerFragment, PlaybackException error) {
        String iframeUrl;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(error, "error");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe") && (iframeUrl = playerFragment.getIframeUrl()) != null) {
            if (StringsKt.isBlank(iframeUrl)) {
                iframeUrl = null;
            }
            if (iframeUrl == null || !isIframeTokenExpiredHttpError(error)) {
                return false;
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (jElapsedRealtime - playerFragment.getLastIframeTokenRefreshAtMs() < 20000) {
                Log.w(playerFragment.getTAG_PLAYER(), "Iframe token yenileme cooldown aktif, varsayılan hata akışına dönülüyor: " + iframeUrl);
                return false;
            }
            playerFragment.setLastIframeTokenRefreshAtMs$app_release(jElapsedRealtime);
            if (playerFragment.isPlayerInitialized$app_release()) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(playerFragment.getPlayer$app_release().getCurrentPosition()));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = 0L;
                }
                long jLongValue = ((Number) objM11376constructorimpl).longValue();
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(playerFragment.getPlayer$app_release().getDuration()));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = 0L;
                }
                long jLongValue2 = ((Number) objM11376constructorimpl2).longValue();
                if (jLongValue > 1500 && jLongValue2 > 0) {
                    playerFragment.setVodStartPositionMs$app_release(jLongValue);
                    Log.d(playerFragment.getTAG_PLAYER(), "🔄 Iframe token yenileme öncesi VOD pozisyonu kaydedildi: " + jLongValue + TranslateLanguage.MALAY);
                }
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    playerFragment.getPlayer$app_release().stop();
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th3) {
                    Result.Companion companion6 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th3));
                }
            }
            IframeResolverPipeline iframeResolverPipeline = IframeResolverPipeline.INSTANCE;
            String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
            if (activeResolvedPlaybackUrl == null) {
                activeResolvedPlaybackUrl = playerFragment.getPlayUrl();
            }
            iframeResolverPipeline.invalidateCachedStream(iframeUrl, activeResolvedPlaybackUrl);
            Log.w(playerFragment.getTAG_PLAYER(), "🔄 Iframe akış token süresi doldu (401/403/410), arka planda taze token çıkarılıyor: " + iframeUrl);
            setupIframePlayback(playerFragment, true);
            return true;
        }
        return false;
    }

    private static final boolean isIframeTokenExpiredHttpError(Throwable th) {
        while (th != null) {
            if (th instanceof HttpDataSource.InvalidResponseCodeException) {
                HttpDataSource.InvalidResponseCodeException invalidResponseCodeException = (HttpDataSource.InvalidResponseCodeException) th;
                if (invalidResponseCodeException.responseCode == 401 || invalidResponseCodeException.responseCode == 403 || invalidResponseCodeException.responseCode == 404 || invalidResponseCodeException.responseCode == 410) {
                    return true;
                }
            }
            th = th.getCause();
        }
        return false;
    }
}
