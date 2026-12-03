package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import android.widget.ProgressBar;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.os.EnvironmentCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.common.PlaybackException;
import androidx.media3.datasource.HttpDataSource;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000T\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0007\u001a\f\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a:\u0010\u0003\u001a\u0004\u0018\u00010\u0004*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0014\b\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\nH\u0082@¢\u0006\u0002\u0010\u000b\u001a8\u0010\r\u001a\u0004\u0018\u00010\u000e*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\nH\u0082@¢\u0006\u0002\u0010\u000b\u001a\u001a\u0010\u000f\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u0006H\u0002\u001a\u001a\u0010\u0011\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u0006H\u0002\u001a0\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\n2\u0006\u0010\u0005\u001a\u00020\u00062\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\nH\u0002\u001a\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0015\u001a\u00020\u0006H\u0000\u001a\u001c\u0010\u0016\u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\bH\u0002\u001a2\u0010\u001a\u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00062\u0016\b\u0002\u0010\u001b\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\nH\u0080@¢\u0006\u0002\u0010\u001c\u001a\u001c\u0010\u001d\u001a\u00020\u00062\u0006\u0010\u0015\u001a\u00020\u00062\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001fH\u0000\u001a\u0014\u0010 \u001a\u00020!*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0006H\u0000\u001a\u0014\u0010\"\u001a\u00020!*\u00020\u00022\u0006\u0010#\u001a\u00020$H\u0000\u001a\u0014\u0010%\u001a\u00020!*\u00020\u00022\u0006\u0010#\u001a\u00020$H\u0000\u001a\u001c\u0010&\u001a\u00020!*\u00020\u00022\u0006\u0010#\u001a\u00020$2\u0006\u0010'\u001a\u00020(H\u0000\u001a\f\u0010)\u001a\u00020!*\u00020\u0002H\u0000\u001a\u001e\u0010*\u001a\u00020\u0001*\u00020\u00022\u0006\u0010+\u001a\u00020\u00062\b\b\u0002\u0010,\u001a\u00020!H\u0000\u001a\u0014\u0010-\u001a\u00020\u0001*\u00020\u00022\u0006\u0010.\u001a\u00020(H\u0000\"\u000e\u0010\f\u001a\u00020\u0006X\u0082T¢\u0006\u0002\n\u0000¨\u0006/"}, d2 = {"setupVodPlayback", "", "Lcom/gunes/tv/PlayerFragment;", "resolveDirectStreamIfPossible", "Lcom/gunes/tv/DirectStreamResolution;", "pageUrl", "", "source", "Lcom/gunes/tv/VodSource;", "requestHeaders", "", "(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "FAST_IFRAME_RESOLVER_UA", "resolveDirectIframeUrlIfPossible", "Lcom/gunes/tv/DirectIframeResolution;", "findDirectIframeUrlInHtml", "html", "normalizeIframeCandidate", "candidate", "buildInitialIframeNavigationHeaders", "extractOriginForUrl", ImagesContract.URL, "resolveMacVodUrl", "vodItem", "Lcom/gunes/tv/VodItem;", "vodSource", "detectContentType", "headers", "(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "normalizeLegacyDizipalPlaybackUrl", "context", "Landroid/content/Context;", "isIframeUrl", "", "isHttpForbiddenError", "error", "Landroidx/media3/common/PlaybackException;", "isHttpRateLimitedError", "hasHttpResponseCodeError", "responseCode", "", "_isDetached", "startAutoDispatchSniffer", "targetUrl", "bypassNativeResolvers", "switchVodStreamSource", "newSourceIndex", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentVodPlaybackKt {
    private static final String FAST_IFRAME_RESOLVER_UA = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";

    public static final void setupVodPlayback(PlayerFragment playerFragment) {
        String vodStreamId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getVodSourceId() == -1 || (vodStreamId = playerFragment.getVodStreamId()) == null || vodStreamId.length() == 0) {
            PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "Film/Dizi bilgisi eksik.");
            playerFragment.getParentFragmentManager().popBackStack();
            return;
        }
        playerFragment.setFirstTimeReady$app_release(true);
        playerFragment.setInitialMediaInfoPending$app_release(true);
        playerFragment.setHasShownInitialMediaInfo$app_release(false);
        playerFragment.setCurrentVodItem$app_release(null);
        playerFragment.setCurrentVodSource$app_release(null);
        playerFragment.setVodAvailableSources$app_release(CollectionsKt.emptyList());
        playerFragment.setCurrentVodSourceIndex$app_release(0);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        Job vodPlaybackJob = playerFragment.getVodPlaybackJob();
        if (vodPlaybackJob != null) {
            Job.DefaultImpls.cancel$default(vodPlaybackJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setVodPlaybackJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), Dispatchers.getIO(), null, new AnonymousClass1(playerFragment, playerFragment.beginPlaybackRequest$app_release(true), null), 2, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1", f = "PlayerFragmentVodPlayback.kt", i = {0, 0, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12, 12, 12, 12, 12, 13, 13, 13, 13, 13, 13, 13, 13, 13}, l = {48, 49, 54, 73, 77, 111, 122, 145, 152, 173, 191, 194, 208, 217}, m = "invokeSuspend", n = {"currentPlaybackStreamId", "mainVodItemStreamId", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "mainAct", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "mainAct", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "epHash", "mainActivity", ImagesContract.URL, "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "resolvedIframeEntryUrl", "lower", "isHtmlContent", "isMacPlayUrl", "hasVideoExtension", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "resolvedIframeEntryUrl", "requestHeaders", "isHtmlContent", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "resolvedIframeEntryUrl", "requestHeaders", "directResolution", "isHtmlContent", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "resolvedIframeEntryUrl", "requestHeaders", "directResolution", "isHtmlContent", "currentPlaybackStreamId", "mainVodItemStreamId", "vodItem", "vodSource", "generatedUrl", "migratedUrl", "resolvedIframeEntryUrl", "requestHeaders", "isHtmlContent"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "Z$0", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $requestId;
        final /* synthetic */ PlayerFragment $this_setupVodPlayback;
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        boolean Z$0;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$WhenMappings */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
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
        AnonymousClass1(PlayerFragment playerFragment, long j, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_setupVodPlayback = playerFragment;
            this.$requestId = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_setupVodPlayback, this.$requestId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x03af  */
        /* JADX WARN: Code duplicated, block: B:103:0x03b4  */
        /* JADX WARN: Code duplicated, block: B:111:0x03c4  */
        /* JADX WARN: Code duplicated, block: B:112:0x03c9  */
        /* JADX WARN: Code duplicated, block: B:155:0x0458 A[PHI: r2 r5 r14 r15
          0x0458: PHI (r2v34 com.gunes.tv.VodSource) = 
          (r2v22 com.gunes.tv.VodSource)
          (r2v22 com.gunes.tv.VodSource)
          (r2v22 com.gunes.tv.VodSource)
          (r2v22 com.gunes.tv.VodSource)
          (r2v22 com.gunes.tv.VodSource)
          (r2v29 com.gunes.tv.VodSource)
          (r2v36 com.gunes.tv.VodSource)
          (r2v36 com.gunes.tv.VodSource)
          (r2v36 com.gunes.tv.VodSource)
         binds: [B:71:0x0338, B:73:0x0340, B:75:0x0348, B:80:0x0358, B:116:0x03dd, B:114:0x03cd, B:144:0x043c, B:146:0x0442, B:154:0x0455] A[DONT_GENERATE, DONT_INLINE]
          0x0458: PHI (r5v21 java.lang.String) = 
          (r5v8 java.lang.String)
          (r5v8 java.lang.String)
          (r5v8 java.lang.String)
          (r5v8 java.lang.String)
          (r5v8 java.lang.String)
          (r5v18 java.lang.String)
          (r5v23 java.lang.String)
          (r5v23 java.lang.String)
          (r5v23 java.lang.String)
         binds: [B:71:0x0338, B:73:0x0340, B:75:0x0348, B:80:0x0358, B:116:0x03dd, B:114:0x03cd, B:144:0x043c, B:146:0x0442, B:154:0x0455] A[DONT_GENERATE, DONT_INLINE]
          0x0458: PHI (r14v25 com.gunes.tv.VodItem) = 
          (r14v15 com.gunes.tv.VodItem)
          (r14v15 com.gunes.tv.VodItem)
          (r14v15 com.gunes.tv.VodItem)
          (r14v15 com.gunes.tv.VodItem)
          (r14v15 com.gunes.tv.VodItem)
          (r14v22 com.gunes.tv.VodItem)
          (r14v27 com.gunes.tv.VodItem)
          (r14v27 com.gunes.tv.VodItem)
          (r14v27 com.gunes.tv.VodItem)
         binds: [B:71:0x0338, B:73:0x0340, B:75:0x0348, B:80:0x0358, B:116:0x03dd, B:114:0x03cd, B:144:0x043c, B:146:0x0442, B:154:0x0455] A[DONT_GENERATE, DONT_INLINE]
          0x0458: PHI (r15v16 java.lang.String) = 
          (r15v9 java.lang.String)
          (r15v9 java.lang.String)
          (r15v9 java.lang.String)
          (r15v9 java.lang.String)
          (r15v9 java.lang.String)
          (r15v13 java.lang.String)
          (r15v18 java.lang.String)
          (r15v18 java.lang.String)
          (r15v18 java.lang.String)
         binds: [B:71:0x0338, B:73:0x0340, B:75:0x0348, B:80:0x0358, B:116:0x03dd, B:114:0x03cd, B:144:0x043c, B:146:0x0442, B:154:0x0455] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:157:0x0460  */
        /* JADX WARN: Code duplicated, block: B:160:0x0477  */
        /* JADX WARN: Code duplicated, block: B:163:0x0494  */
        /* JADX WARN: Code duplicated, block: B:165:0x0497  */
        /* JADX WARN: Code duplicated, block: B:167:0x049a A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:168:0x049c A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:169:0x049e  */
        /* JADX WARN: Code duplicated, block: B:172:0x04c2  */
        /* JADX WARN: Code duplicated, block: B:174:0x04ca  */
        /* JADX WARN: Code duplicated, block: B:176:0x04d0  */
        /* JADX WARN: Code duplicated, block: B:177:0x04d8  */
        /* JADX WARN: Code duplicated, block: B:179:0x04e6  */
        /* JADX WARN: Code duplicated, block: B:181:0x04ec  */
        /* JADX WARN: Code duplicated, block: B:184:0x04f7  */
        /* JADX WARN: Code duplicated, block: B:185:0x04fa  */
        /* JADX WARN: Code duplicated, block: B:187:0x04fd  */
        /* JADX WARN: Code duplicated, block: B:191:0x050b  */
        /* JADX WARN: Code duplicated, block: B:194:0x0515 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:202:0x0564  */
        /* JADX WARN: Code duplicated, block: B:206:0x058b  */
        /* JADX WARN: Code duplicated, block: B:209:0x0594  */
        /* JADX WARN: Code duplicated, block: B:211:0x059a  */
        /* JADX WARN: Code duplicated, block: B:214:0x05a4  */
        /* JADX WARN: Code duplicated, block: B:215:0x05a7  */
        /* JADX WARN: Code duplicated, block: B:217:0x05b3  */
        /* JADX WARN: Code duplicated, block: B:225:0x05d5 A[ADDED_TO_REGION, REMOVE] */
        /* JADX WARN: Code duplicated, block: B:228:0x05df  */
        /* JADX WARN: Code duplicated, block: B:231:0x05ef  */
        /* JADX WARN: Code duplicated, block: B:232:0x0623  */
        /* JADX WARN: Code duplicated, block: B:235:0x0674  */
        /* JADX WARN: Code duplicated, block: B:238:0x069b  */
        /* JADX WARN: Code duplicated, block: B:241:0x06ab  */
        /* JADX WARN: Code duplicated, block: B:243:0x06b3  */
        /* JADX WARN: Code duplicated, block: B:245:0x06bf  */
        /* JADX WARN: Code duplicated, block: B:246:0x06c6  */
        /* JADX WARN: Code duplicated, block: B:252:0x0729  */
        /* JADX WARN: Code duplicated, block: B:254:0x0731  */
        /* JADX WARN: Code duplicated, block: B:259:0x0793  */
        /* JADX WARN: Code duplicated, block: B:261:0x07a0  */
        /* JADX WARN: Code duplicated, block: B:263:0x07bc  */
        /* JADX WARN: Code duplicated, block: B:268:0x07d3  */
        /* JADX WARN: Code duplicated, block: B:271:0x07de  */
        /* JADX WARN: Code duplicated, block: B:283:0x0817  */
        /* JADX WARN: Code duplicated, block: B:285:0x081a A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:292:0x0869  */
        /* JADX WARN: Code duplicated, block: B:293:0x087e  */
        /* JADX WARN: Code duplicated, block: B:296:0x088a  */
        /* JADX WARN: Code duplicated, block: B:300:0x08a0  */
        /* JADX WARN: Code duplicated, block: B:303:0x08aa  */
        /* JADX WARN: Code duplicated, block: B:305:0x08ad  */
        /* JADX WARN: Code duplicated, block: B:308:0x08bb  */
        /* JADX WARN: Code duplicated, block: B:311:0x08c5  */
        /* JADX WARN: Code duplicated, block: B:313:0x08c8  */
        /* JADX WARN: Code duplicated, block: B:316:0x08d6  */
        /* JADX WARN: Code duplicated, block: B:319:0x08e0  */
        /* JADX WARN: Code duplicated, block: B:321:0x08e3  */
        /* JADX WARN: Code duplicated, block: B:324:0x08f1  */
        /* JADX WARN: Code duplicated, block: B:326:0x08fa  */
        /* JADX WARN: Code duplicated, block: B:327:0x08fc  */
        /* JADX WARN: Code duplicated, block: B:329:0x08ff  */
        /* JADX WARN: Code duplicated, block: B:331:0x0908  */
        /* JADX WARN: Code duplicated, block: B:334:0x0943  */
        /* JADX WARN: Code duplicated, block: B:337:0x0952  */
        /* JADX WARN: Code duplicated, block: B:344:0x09dd  */
        /* JADX WARN: Code duplicated, block: B:349:0x0a39  */
        /* JADX WARN: Code duplicated, block: B:354:0x0a8f  */
        /* JADX WARN: Code duplicated, block: B:48:0x0294  */
        /* JADX WARN: Code duplicated, block: B:52:0x02b4  */
        /* JADX WARN: Code duplicated, block: B:55:0x02c2  */
        /* JADX WARN: Code duplicated, block: B:57:0x02c5  */
        /* JADX WARN: Code duplicated, block: B:58:0x02c7 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:89:0x038f  */
        /* JADX WARN: Code duplicated, block: B:90:0x0394  */
        /* JADX WARN: Code duplicated, block: B:98:0x03a4  */
        /* JADX WARN: Code duplicated, block: B:99:0x03a9  */
        /* JADX WARN: Code restructure failed: missing block: B:118:0x03fa, code lost:
        
            if (r8 == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:248:0x0722, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass2(r28.$this_setupVodPlayback, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:255:0x078c, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass3(r28.$this_setupVodPlayback, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:340:0x09d6, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass4(r28.$this_setupVodPlayback, r28.$requestId, r21, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:345:0x0a32, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass5(r28.$this_setupVodPlayback, r28.$requestId, r10, r11, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:350:0x0a89, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass6(r28.$this_setupVodPlayback, r28.$requestId, r9, r10, r11, r12, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:355:0x0af0, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.C01551(r28.$this_setupVodPlayback, null), r28) == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:42:0x027f, code lost:
        
            if (r11 == r1) goto L356;
         */
        /* JADX WARN: Code restructure failed: missing block: B:49:0x02a9, code lost:
        
            if (r11 == r1) goto L356;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:231:0x05ef, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:232:0x0623, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:254:0x0731, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:261:0x07a0, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:354:0x0a8f, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r13v19 */
        /* JADX WARN: Type inference failed for: r3v60, types: [int] */
        /* JADX WARN: Type inference failed for: r3v80 */
        /* JADX WARN: Type inference failed for: r3v81 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r29) throws java.io.IOException {
            /*
                Method dump skipped, instruction units count: 2840
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$1", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01551 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01551(PlayerFragment playerFragment, Continuation<? super C01551> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01551(this.$this_setupVodPlayback, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01551) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_setupVodPlayback, "Film/Dizi bulunamadı.");
                this.$this_setupVodPlayback.getParentFragmentManager().popBackStack();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$0(PlayerFragment playerFragment, List list) {
            playerFragment.setVodAvailableSources$app_release(list);
            playerFragment.setCurrentVodSourceIndex$app_release(0);
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), Dispatchers.getMain(), null, new PlayerFragmentVodPlaybackKt$setupVodPlayback$1$generatedUrl$1$1(playerFragment, null), 2, null);
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$2", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PlayerFragment playerFragment, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$this_setupVodPlayback, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_setupVodPlayback, "MAC stream URL alınamadı.");
                this.$this_setupVodPlayback.getParentFragmentManager().popBackStack();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$3", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(PlayerFragment playerFragment, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.$this_setupVodPlayback, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_setupVodPlayback, "Yayın akışı çözülemedi.");
                this.$this_setupVodPlayback.getParentFragmentManager().popBackStack();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ DirectStreamResolution $directResolution;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(PlayerFragment playerFragment, long j, DirectStreamResolution directStreamResolution, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
                this.$requestId = j;
                this.$directResolution = directStreamResolution;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.$this_setupVodPlayback, this.$requestId, this.$directResolution, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupVodPlayback.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragment playerFragment = this.$this_setupVodPlayback;
                String currentChannelName = playerFragment.getCurrentChannelName();
                if (currentChannelName == null) {
                    currentChannelName = "";
                }
                PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, currentChannelName);
                PlayerFragmentIframeKt.setupPlayerWithIframeHeaders(this.$this_setupVodPlayback, this.$directResolution.getStreamUrl(), this.$directResolution.getHeaders(), this.$directResolution.getSubtitles(), this.$directResolution.getFormat());
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $migratedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ Ref.ObjectRef<String> $resolvedIframeEntryUrl;
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(PlayerFragment playerFragment, long j, Ref.ObjectRef<String> objectRef, String str, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
                this.$requestId = j;
                this.$resolvedIframeEntryUrl = objectRef;
                this.$migratedUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.$this_setupVodPlayback, this.$requestId, this.$resolvedIframeEntryUrl, this.$migratedUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupVodPlayback.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                String str = this.$resolvedIframeEntryUrl.element;
                if (str == null) {
                    str = this.$migratedUrl;
                }
                Log.d(this.$this_setupVodPlayback.getTAG_PLAYER(), "🔄 [Web Fallback] WebBrowserFragment Otomatik Devir Modu başlatılıyor: " + str);
                PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$default(this.$this_setupVodPlayback, str, false, 2, null);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass6 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $currentPlaybackStreamId;
            final /* synthetic */ String $migratedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_setupVodPlayback;
            final /* synthetic */ VodItem $vodItem;
            final /* synthetic */ VodSource $vodSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass6(PlayerFragment playerFragment, long j, String str, VodSource vodSource, VodItem vodItem, String str2, Continuation<? super AnonymousClass6> continuation) {
                super(2, continuation);
                this.$this_setupVodPlayback = playerFragment;
                this.$requestId = j;
                this.$migratedUrl = str;
                this.$vodSource = vodSource;
                this.$vodItem = vodItem;
                this.$currentPlaybackStreamId = str2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass6(this.$this_setupVodPlayback, this.$requestId, this.$migratedUrl, this.$vodSource, this.$vodItem, this.$currentPlaybackStreamId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                String mediaHubTmdbId;
                Integer intOrNull;
                Integer intOrNull2;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupVodPlayback.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                Log.d(this.$this_setupVodPlayback.getTAG_PLAYER(), "▶️ Direkt video modu başlatılıyor: " + this.$migratedUrl);
                PlayerFragment playerFragment = this.$this_setupVodPlayback;
                String currentChannelName = playerFragment.getCurrentChannelName();
                if (currentChannelName == null) {
                    currentChannelName = "";
                }
                PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, currentChannelName);
                if (this.$vodSource.getSourceType() == VodSource.SourceType.MEDIAHUB && (mediaHubTmdbId = VodStreamIdsKt.parseMediaHubTmdbId(this.$vodItem.getStreamId())) != null) {
                    if (Intrinsics.areEqual(this.$vodItem.getType(), "series")) {
                        String strExtractEpisodeId = VodStreamIdsKt.extractEpisodeId(this.$currentPlaybackStreamId);
                        if (strExtractEpisodeId == null) {
                            strExtractEpisodeId = "1_1";
                        }
                        List listSplit$default = StringsKt.split$default((CharSequence) strExtractEpisodeId, new String[]{"_"}, false, 0, 6, (Object) null);
                        String str = (String) CollectionsKt.getOrNull(listSplit$default, 0);
                        int iIntValue = 1;
                        int iIntValue2 = (str == null || (intOrNull2 = StringsKt.toIntOrNull(str)) == null) ? 1 : intOrNull2.intValue();
                        String str2 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                        if (str2 != null && (intOrNull = StringsKt.toIntOrNull(str2)) != null) {
                            iIntValue = intOrNull.intValue();
                        }
                        mediaHubTmdbId = mediaHubTmdbId + ":" + iIntValue2 + ":" + iIntValue;
                    }
                    BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this.$this_setupVodPlayback), Dispatchers.getIO(), null, new C01561(this.$vodSource, this.$vodItem, mediaHubTmdbId, this.$this_setupVodPlayback, this.$requestId, null), 2, null);
                }
                PlayerFragmentSetupKt.setupPlayer$default(this.$this_setupVodPlayback, this.$migratedUrl, null, null, 6, null);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1, reason: invalid class name and collision with other inner class name */
            /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
            @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
            @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1", f = "PlayerFragmentVodPlayback.kt", i = {1, 1}, l = {235, 244}, m = "invokeSuspend", n = {"mhubSubs", "extractedList"}, s = {"L$0", "L$1"}, v = 1)
            static final class C01561 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                final /* synthetic */ String $formattedItemId;
                final /* synthetic */ long $requestId;
                final /* synthetic */ PlayerFragment $this_setupVodPlayback;
                final /* synthetic */ VodItem $vodItem;
                final /* synthetic */ VodSource $vodSource;
                Object L$0;
                Object L$1;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                C01561(VodSource vodSource, VodItem vodItem, String str, PlayerFragment playerFragment, long j, Continuation<? super C01561> continuation) {
                    super(2, continuation);
                    this.$vodSource = vodSource;
                    this.$vodItem = vodItem;
                    this.$formattedItemId = str;
                    this.$this_setupVodPlayback = playerFragment;
                    this.$requestId = j;
                }

                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                    return new C01561(this.$vodSource, this.$vodItem, this.$formattedItemId, this.$this_setupVodPlayback, this.$requestId, continuation);
                }

                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                    return ((C01561) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                }

                /* JADX WARN: Code restructure failed: missing block: B:23:0x00c3, code lost:
                
                    if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass6.C01561.C01571(r14.$this_setupVodPlayback, r14.$requestId, r12, null), r14) == r0) goto L24;
                 */
                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct add '--show-bad-code' argument
                */
                public final java.lang.Object invokeSuspend(java.lang.Object r15) {
                    /*
                        Method dump skipped, instruction units count: 201
                        To view this dump add '--comments-level debug' option
                    */
                    throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentVodPlaybackKt.AnonymousClass1.AnonymousClass6.C01561.invokeSuspend(java.lang.Object):java.lang.Object");
                }

                /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1, reason: invalid class name and collision with other inner class name */
                /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
                @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
                @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
                static final class C01571 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                    final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $extractedList;
                    final /* synthetic */ long $requestId;
                    final /* synthetic */ PlayerFragment $this_setupVodPlayback;
                    int label;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    C01571(PlayerFragment playerFragment, long j, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super C01571> continuation) {
                        super(2, continuation);
                        this.$this_setupVodPlayback = playerFragment;
                        this.$requestId = j;
                        this.$extractedList = list;
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                        return new C01571(this.$this_setupVodPlayback, this.$requestId, this.$extractedList, continuation);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                        return ((C01571) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Object invokeSuspend(Object obj) {
                        IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        if (this.label != 0) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        ResultKt.throwOnFailure(obj);
                        if (this.$this_setupVodPlayback.isPlaybackRequestActive$app_release(this.$requestId) && this.$this_setupVodPlayback.isPlayerInitialized$app_release()) {
                            this.$this_setupVodPlayback.setDirectSubtitles$app_release(this.$extractedList);
                            Log.d("MediaHubVod", this.$extractedList.size() + " adet mHub altyazısı oynatıcıya yüklendi.");
                        }
                        return Unit.INSTANCE;
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/DirectStreamResolution;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2", f = "PlayerFragmentVodPlayback.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {286, 300, 334}, m = "invokeSuspend", n = {"$this$withContext", "candidate", "lowerPageUrl", "$this$withContext", "candidate", "lowerPageUrl", "$this$withContext", "candidate", "lowerPageUrl", "$this$invokeSuspend_u24lambda_u240", "requestBuilder", "response", "iframeUrl", "html", "$i$a$-runCatching-PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2$1", "$i$a$-use-PlayerFragmentVodPlaybackKt$resolveDirectStreamIfPossible$2$1$7"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$5", "L$6", "L$7", "L$8", "I$0", "I$1"}, v = 1)
    static final class C06542 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super DirectStreamResolution>, Object> {
        final /* synthetic */ String $pageUrl;
        final /* synthetic */ Map<String, String> $requestHeaders;
        final /* synthetic */ PlayerFragment $this_resolveDirectStreamIfPossible;
        int I$0;
        int I$1;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06542(String str, Map<String, String> map, PlayerFragment playerFragment, Continuation<? super C06542> continuation) {
            super(2, continuation);
            this.$pageUrl = str;
            this.$requestHeaders = map;
            this.$this_resolveDirectStreamIfPossible = playerFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06542 c06542 = new C06542(this.$pageUrl, this.$requestHeaders, this.$this_resolveDirectStreamIfPossible, continuation);
            c06542.L$0 = obj;
            return c06542;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super DirectStreamResolution> continuation) {
            return ((C06542) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:114:0x02e6  */
        /* JADX WARN: Code duplicated, block: B:120:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:40:0x0175  */
        /* JADX WARN: Code duplicated, block: B:42:0x0189  */
        /* JADX WARN: Code restructure failed: missing block: B:25:0x010d, code lost:
        
            if (r0 == r7) goto L97;
         */
        /* JADX WARN: Code restructure failed: missing block: B:96:0x02a8, code lost:
        
            if (r0 == r7) goto L97;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r2v1 */
        /* JADX WARN: Type inference failed for: r2v21, types: [java.io.Closeable] */
        /* JADX WARN: Type inference failed for: r2v22, types: [java.io.Closeable] */
        /* JADX WARN: Type inference failed for: r2v26 */
        /* JADX WARN: Type inference failed for: r2v27 */
        /* JADX WARN: Type inference failed for: r2v28 */
        /* JADX WARN: Type inference failed for: r2v29 */
        /* JADX WARN: Type inference failed for: r2v30 */
        /* JADX WARN: Type inference failed for: r2v31 */
        /* JADX WARN: Type inference failed for: r3v1, types: [java.io.Closeable] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 744
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentVodPlaybackKt.C06542.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    static /* synthetic */ Object resolveDirectStreamIfPossible$default(PlayerFragment playerFragment, String str, VodSource vodSource, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        return resolveDirectStreamIfPossible(playerFragment, str, vodSource, map, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object resolveDirectStreamIfPossible(PlayerFragment playerFragment, String str, VodSource vodSource, Map<String, String> map, Continuation<? super DirectStreamResolution> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06542(str, map, playerFragment, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/DirectIframeResolution;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$resolveDirectIframeUrlIfPossible$2", f = "PlayerFragmentVodPlayback.kt", i = {0, 0}, l = {364}, m = "invokeSuspend", n = {"$this$withContext", "lowerPageUrl"}, s = {"L$0", "L$1"}, v = 1)
    static final class C06532 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super DirectIframeResolution>, Object> {
        final /* synthetic */ String $pageUrl;
        final /* synthetic */ Map<String, String> $requestHeaders;
        final /* synthetic */ PlayerFragment $this_resolveDirectIframeUrlIfPossible;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06532(String str, Map<String, String> map, PlayerFragment playerFragment, Continuation<? super C06532> continuation) {
            super(2, continuation);
            this.$pageUrl = str;
            this.$requestHeaders = map;
            this.$this_resolveDirectIframeUrlIfPossible = playerFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06532 c06532 = new C06532(this.$pageUrl, this.$requestHeaders, this.$this_resolveDirectIframeUrlIfPossible, continuation);
            c06532.L$0 = obj;
            return c06532;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super DirectIframeResolution> continuation) {
            return ((C06532) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            Object objExtractAndDecryptFromDizipalPage;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String lowerCase = this.$pageUrl.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String str = lowerCase;
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "dizipal", false, 2, (Object) null)) {
                    this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(lowerCase);
                    this.label = 1;
                    objExtractAndDecryptFromDizipalPage = DizipalResolver.INSTANCE.extractAndDecryptFromDizipalPage(this.$pageUrl, this.$requestHeaders, this);
                    if (objExtractAndDecryptFromDizipalPage == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) "iframe.php", false, 2, (Object) null)) {
                        return null;
                    }
                    String str2 = this.$pageUrl;
                    Map<String, String> map = this.$requestHeaders;
                    PlayerFragment playerFragment = this.$this_resolveDirectIframeUrlIfPossible;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        Request.Builder builder = new Request.Builder().url(str2).get();
                        String str3 = map.get("User-Agent");
                        if (str3 == null) {
                            str3 = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";
                        }
                        Request.Builder builderAddHeader = builder.addHeader("User-Agent", str3).addHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                        String str4 = map.get(HttpHeaders.ACCEPT_LANGUAGE);
                        if (str4 == null) {
                            str4 = "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7";
                        }
                        Request.Builder builderAddHeader2 = builderAddHeader.addHeader(HttpHeaders.ACCEPT_LANGUAGE, str4).addHeader("Cache-Control", "no-cache");
                        String str5 = map.get(HttpHeaders.COOKIE);
                        if (str5 != null) {
                            if (StringsKt.isBlank(str5)) {
                                str5 = null;
                            }
                            if (str5 != null) {
                                builderAddHeader2.addHeader(HttpHeaders.COOKIE, str5);
                            }
                        }
                        String str6 = map.get(HttpHeaders.REFERER);
                        if (str6 != null) {
                            if (StringsKt.isBlank(str6)) {
                                str6 = null;
                            }
                            if (str6 != null) {
                                builderAddHeader2.addHeader(HttpHeaders.REFERER, str6);
                            }
                        }
                        String str7 = map.get(HttpHeaders.ORIGIN);
                        if (str7 != null) {
                            if (StringsKt.isBlank(str7)) {
                                str7 = null;
                            }
                            if (str7 != null) {
                                builderAddHeader2.addHeader(HttpHeaders.ORIGIN, str7);
                            }
                        }
                        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader2.build()).execute();
                        try {
                            Response response = responseExecute;
                            if (response.getIsSuccessful()) {
                                ResponseBody responseBodyBody = response.body();
                                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                if (strString == null) {
                                    strString = "";
                                }
                                if (StringsKt.isBlank(strString)) {
                                    Log.d(playerFragment.getTAG_PLAYER(), "Hızlı iframe çözümü boş HTML döndü: " + str2);
                                } else {
                                    String strFindDirectIframeUrlInHtml = PlayerFragmentVodPlaybackKt.findDirectIframeUrlInHtml(str2, strString);
                                    String str8 = strFindDirectIframeUrlInHtml;
                                    if (str8 != null && !StringsKt.isBlank(str8)) {
                                        Map mapBuildInitialIframeNavigationHeaders = PlayerFragmentVodPlaybackKt.buildInitialIframeNavigationHeaders(str2, map);
                                        Log.d(playerFragment.getTAG_PLAYER(), "⚡ Direkt iframe bulundu: " + StringsKt.take(strFindDirectIframeUrlInHtml, 180));
                                        DirectIframeResolution directIframeResolution = new DirectIframeResolution(strFindDirectIframeUrlInHtml, mapBuildInitialIframeNavigationHeaders);
                                        CloseableKt.closeFinally(responseExecute, null);
                                        objM11376constructorimpl = Result.m11376constructorimpl(directIframeResolution);
                                        PlayerFragment playerFragment2 = this.$this_resolveDirectIframeUrlIfPossible;
                                        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                        if (thM11379exceptionOrNullimpl == null) {
                                            return objM11376constructorimpl;
                                        }
                                        Log.d(playerFragment2.getTAG_PLAYER(), "Hızlı iframe çözümü hata verdi: " + thM11379exceptionOrNullimpl.getMessage());
                                        return null;
                                    }
                                    Log.d(playerFragment.getTAG_PLAYER(), "Hızlı iframe çözümü iframe bulamadı: " + str2);
                                }
                            } else {
                                Log.d(playerFragment.getTAG_PLAYER(), "Hızlı iframe çözümü başarısız: HTTP " + response.code() + " -> " + str2);
                            }
                            CloseableKt.closeFinally(responseExecute, null);
                            return null;
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(responseExecute, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                objExtractAndDecryptFromDizipalPage = obj;
            }
            String str9 = (String) objExtractAndDecryptFromDizipalPage;
            String str10 = str9;
            if (str10 == null || StringsKt.isBlank(str10)) {
                return null;
            }
            Log.d(this.$this_resolveDirectIframeUrlIfPossible.getTAG_PLAYER(), "⚡ Dizipal direkt iframe çözüldü: " + str9);
            Map mutableMap = MapsKt.toMutableMap(this.$requestHeaders);
            mutableMap.put(HttpHeaders.REFERER, this.$pageUrl);
            return new DirectIframeResolution(str9, mutableMap);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object resolveDirectIframeUrlIfPossible(PlayerFragment playerFragment, String str, VodSource vodSource, Map<String, String> map, Continuation<? super DirectIframeResolution> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06532(str, map, playerFragment, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String findDirectIframeUrlInHtml(String str, String str2) {
        Object obj;
        String strNormalizeIframeCandidate;
        String strExtractScxIframeUrlFromHtml = RapidVidResolver.INSTANCE.extractScxIframeUrlFromHtml(str2);
        if (strExtractScxIframeUrlFromHtml != null) {
            Log.d("PlayerFragmentLog", "⚡ SCX (ROT13+Base64) içinden direkt iframe çözüldü: " + strExtractScxIframeUrlFromHtml);
            return strExtractScxIframeUrlFromHtml;
        }
        Document document = Jsoup.parse(str2, str);
        Intrinsics.checkNotNullExpressionValue(document, "parse(...)");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{"src", "data-src", "data-lazy-src", "data-original", "data-frame", "data-url"}).iterator();
        while (true) {
            obj = null;
            if (!it.hasNext()) {
                break;
            }
            String str3 = (String) it.next();
            Elements<Element> elementsSelect = document.select("iframe[" + str3 + "]");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            for (Element element : elementsSelect) {
                String strAbsUrl = element.absUrl(str3);
                Intrinsics.checkNotNull(strAbsUrl);
                if (StringsKt.isBlank(strAbsUrl)) {
                    strAbsUrl = null;
                }
                if (strAbsUrl != null) {
                    linkedHashSet.add(strAbsUrl);
                }
                String strAttr = element.attr(str3);
                Intrinsics.checkNotNull(strAttr);
                if (StringsKt.isBlank(strAttr)) {
                    strAttr = null;
                }
                if (strAttr != null && (strNormalizeIframeCandidate = normalizeIframeCandidate(str, strAttr)) != null) {
                    linkedHashSet.add(strNormalizeIframeCandidate);
                }
            }
        }
        String str4 = str2;
        Iterator it2 = Regex.findAll$default(new Regex("(?:\"|')((?:https?:)?//[^\"']*iframe\\.php\\?v=[^\"']+|/[^\"']*iframe\\.php\\?v=[^\"']+|iframe\\.php\\?v=[^\"']+)(?:\"|')"), str4, 0, 2, null).iterator();
        while (it2.hasNext()) {
            String strNormalizeIframeCandidate2 = normalizeIframeCandidate(str, ((MatchResult) it2.next()).getGroupValues().get(1));
            if (strNormalizeIframeCandidate2 != null) {
                linkedHashSet.add(strNormalizeIframeCandidate2);
            }
        }
        Iterator it3 = Regex.findAll$default(new Regex("(?:\"|')((?:https?:)?//[^\"']*(?:rapidvid|rapidrame|vidmoly|closeload|fembed|streamtape)[^\"']*)(?:\"|')", RegexOption.IGNORE_CASE), str4, 0, 2, null).iterator();
        while (it3.hasNext()) {
            String strNormalizeIframeCandidate3 = normalizeIframeCandidate(str, ((MatchResult) it3.next()).getGroupValues().get(1));
            if (strNormalizeIframeCandidate3 != null) {
                linkedHashSet.add(strNormalizeIframeCandidate3);
            }
        }
        for (Object obj2 : linkedHashSet) {
            String lowerCase = ((String) obj2).toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (!StringsKt.endsWith$default(lowerCase, ".js", false, 2, (Object) null)) {
                String str5 = lowerCase;
                if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) ".js?", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".css", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) ".css?", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".webp", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ico", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) "/assets/js/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) "/static/js/", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str5, (CharSequence) "iframe.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "/iframe.php?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "dplayer", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "/player/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "video/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "rapidrame", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "rapidvid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "/vod/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "closeload", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "fembed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "streamtape", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str5, (CharSequence) "stream", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) ".js", false, 2, (Object) null)))) {
                    obj = obj2;
                    break;
                }
            }
        }
        return (String) obj;
    }

    private static final String normalizeIframeCandidate(String str, String str2) {
        Object objM11376constructorimpl;
        String strRemoveSuffix = StringsKt.removeSuffix(StringsKt.removePrefix(StringsKt.removeSuffix(StringsKt.removePrefix(StringsKt.trim((CharSequence) str2).toString(), (CharSequence) "\""), (CharSequence) "\""), (CharSequence) "'"), (CharSequence) "'");
        if (StringsKt.isBlank(strRemoveSuffix)) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            if (!StringsKt.startsWith(strRemoveSuffix, "http://", true) && !StringsKt.startsWith(strRemoveSuffix, "https://", true)) {
                if (StringsKt.startsWith$default(strRemoveSuffix, "//", false, 2, (Object) null)) {
                    strRemoveSuffix = new URL(str).getProtocol() + ":" + strRemoveSuffix;
                } else {
                    strRemoveSuffix = new URL(new URL(str), strRemoveSuffix).toString();
                    Intrinsics.checkNotNullExpressionValue(strRemoveSuffix, "toString(...)");
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(strRemoveSuffix);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Map<String, String> buildInitialIframeNavigationHeaders(String str, Map<String, String> map) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String str2 = map.get("User-Agent");
        String str3 = str2;
        if (str3 == null || StringsKt.isBlank(str3) || StringsKt.contains((CharSequence) str3, (CharSequence) "Windows NT", true)) {
            str2 = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";
        }
        linkedHashMap.put("User-Agent", str2);
        linkedHashMap.put(HttpHeaders.REFERER, str);
        String strExtractOriginForUrl = extractOriginForUrl(str);
        if (strExtractOriginForUrl != null) {
            linkedHashMap.put(HttpHeaders.ORIGIN, strExtractOriginForUrl);
        }
        String str4 = map.get(HttpHeaders.COOKIE);
        if (str4 != null) {
            if (StringsKt.isBlank(str4)) {
                str4 = null;
            }
            if (str4 != null) {
                linkedHashMap.put(HttpHeaders.COOKIE, str4);
            }
        }
        String str5 = map.get(HttpHeaders.ACCEPT_LANGUAGE);
        if (str5 != null) {
            String str6 = StringsKt.isBlank(str5) ? null : str5;
            if (str6 != null) {
                linkedHashMap.put(HttpHeaders.ACCEPT_LANGUAGE, str6);
            }
        }
        return linkedHashMap;
    }

    public static final String extractOriginForUrl(String url) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(url, "url");
        try {
            Result.Companion companion = Result.INSTANCE;
            URL url2 = new URL(url);
            StringBuilder sb = new StringBuilder();
            sb.append(url2.getProtocol());
            sb.append("://");
            sb.append(url2.getHost());
            if (url2.getPort() != -1 && url2.getPort() != url2.getDefaultPort()) {
                sb.append(":");
                sb.append(url2.getPort());
            }
            objM11376constructorimpl = Result.m11376constructorimpl(sb.toString());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        return (String) objM11376constructorimpl;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String resolveMacVodUrl(PlayerFragment playerFragment, VodItem vodItem, VodSource vodSource) {
        Object objM11376constructorimpl;
        Object obj;
        String strOptString;
        String str;
        String strRemovePrefix;
        String string;
        int i;
        String string2;
        String strString;
        JSONObject jSONObjectOptJSONObject;
        Map<String, String> dizipalEpisodeUrlCache$app_release;
        String strString2;
        String string3;
        String strString3;
        String macAddress = vodSource.getMacAddress();
        if (macAddress == null) {
            macAddress = "";
        }
        String userAgent = vodSource.getUserAgent();
        if (userAgent == null) {
            userAgent = "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
        }
        String serverUrl = vodSource.getServerUrl();
        if (serverUrl == null) {
            serverUrl = "";
        }
        String playbackUrl = vodItem.getPlaybackUrl();
        if (playbackUrl == null) {
            playbackUrl = "";
        }
        String vodStreamId = playerFragment.getVodStreamId();
        boolean z = vodStreamId != null && StringsKt.startsWith$default(vodStreamId, "mac_series_cmd:", false, 2, (Object) null);
        String str2 = HttpHeaders.REFERER;
        String str3 = serverUrl;
        boolean z2 = z;
        if (!z && !StringsKt.startsWith$default(playbackUrl, "mac_cmd:", false, 2, (Object) null) && !StringsKt.startsWith$default(playbackUrl, "mac_series:", false, 2, (Object) null)) {
            if (!StringsKt.startsWith$default(playbackUrl, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                return "";
            }
            String platform = vodItem.getPlatform();
            Map<String, String> mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("User-Agent", userAgent));
            String str4 = platform;
            if (str4 != null && !StringsKt.isBlank(str4)) {
                mapMutableMapOf.put(HttpHeaders.COOKIE, platform);
            }
            String referer = vodSource.getReferer();
            if (referer != null) {
                String str5 = !StringsKt.isBlank(referer) ? referer : null;
                if (str5 != null) {
                    mapMutableMapOf.put(HttpHeaders.REFERER, str5);
                    Unit unit = Unit.INSTANCE;
                    Unit unit2 = Unit.INSTANCE;
                }
            }
            playerFragment.setVodHeaders$app_release(mapMutableMapOf);
            return playbackUrl;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            OkHttpClient okHttpClientBuild = new OkHttpClient.Builder().connectTimeout(10L, TimeUnit.SECONDS).readTimeout(15L, TimeUnit.SECONDS).build();
            List<String> listBuildPortalCandidatesFromUrl = MainActivityMacVodKt.buildPortalCandidatesFromUrl(str3);
            Map mapMutableMapOf2 = MapsKt.mutableMapOf(TuplesKt.to("User-Agent", userAgent), TuplesKt.to(HttpHeaders.COOKIE, "mac=" + macAddress));
            String referer2 = vodSource.getReferer();
            if (referer2 != null) {
                if (StringsKt.isBlank(referer2)) {
                    referer2 = null;
                }
                if (referer2 != null) {
                    mapMutableMapOf2.put(HttpHeaders.REFERER, referer2);
                    Unit unit3 = Unit.INSTANCE;
                    Unit unit4 = Unit.INSTANCE;
                }
            }
            Iterator<String> it = listBuildPortalCandidatesFromUrl.iterator();
            while (true) {
                Iterator<String> it2 = it;
                if (!it.hasNext()) {
                    strOptString = "";
                    str = strOptString;
                    break;
                }
                String next = it2.next();
                Map map = mapMutableMapOf2;
                try {
                    Request.Builder builderUrl = new Request.Builder().url(next + "?action=handshake&type=stb&token=&JsHttpRequest=1-xml");
                    for (Iterator it3 = map.entrySet().iterator(); it3.hasNext(); it3 = it3) {
                        Map.Entry entry = (Map.Entry) it3.next();
                        builderUrl.addHeader((String) entry.getKey(), (String) entry.getValue());
                    }
                    Response responseExecute = okHttpClientBuild.newCall(builderUrl.build()).execute();
                    ResponseBody responseBodyBody = responseExecute.body();
                    if (responseBodyBody == null || (strString3 = responseBodyBody.string()) == null) {
                        strString3 = "";
                    }
                    responseExecute.close();
                    JSONObject jSONObjectOptJSONObject2 = new JSONObject(strString3).optJSONObject("js");
                    if (jSONObjectOptJSONObject2 == null || (strOptString = jSONObjectOptJSONObject2.optString("token", "")) == null) {
                        strOptString = "";
                    }
                    if (!StringsKt.isBlank(strOptString)) {
                        str = next;
                        break;
                    }
                    it = it2;
                    mapMutableMapOf2 = map;
                } catch (Exception unused) {
                }
            }
            try {
                if (StringsKt.isBlank(strOptString)) {
                    Log.e("MAC_VOD", "Handshake token boş.");
                    string = "";
                    str2 = string;
                } else {
                    String strTake = StringsKt.take(strOptString, 10);
                    StringBuilder sb = new StringBuilder();
                    String str6 = "";
                    try {
                        sb.append("Playback handshake OK: ");
                        sb.append(str);
                        sb.append(", token: ");
                        sb.append(strTake);
                        sb.append("...");
                        Log.d("MAC_VOD", sb.toString());
                        Map<String, String> mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to("User-Agent", userAgent), TuplesKt.to(HttpHeaders.COOKIE, "mac=" + macAddress + "; token=" + strOptString), TuplesKt.to("Authorization", "Bearer " + strOptString));
                        String referer3 = vodSource.getReferer();
                        if (referer3 != null) {
                            if (StringsKt.isBlank(referer3)) {
                                referer3 = null;
                            }
                            if (referer3 != null) {
                                mapMutableMapOf3.put(HttpHeaders.REFERER, referer3);
                                Unit unit5 = Unit.INSTANCE;
                                Unit unit6 = Unit.INSTANCE;
                            }
                        }
                        String vodStreamId2 = playerFragment.getVodStreamId();
                        if (vodStreamId2 == null) {
                            vodStreamId2 = str6;
                        }
                        boolean z3 = VodStreamIdsKt.extractEpisodeId(vodStreamId2) != null;
                        String str7 = "vod";
                        String str8 = SessionDescription.SUPPORTED_SDP_VERSION;
                        if (z2) {
                            String vodStreamId3 = playerFragment.getVodStreamId();
                            Intrinsics.checkNotNull(vodStreamId3);
                            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(vodStreamId3, (CharSequence) "mac_series_cmd:"), new String[]{":"}, false, 0, 6, (Object) null);
                            String str9 = (String) CollectionsKt.getOrNull(listSplit$default, 0);
                            if (str9 == null) {
                                str9 = str6;
                            }
                            String str10 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                            if (str10 == null) {
                                str10 = SessionDescription.SUPPORTED_SDP_VERSION;
                            }
                            String str11 = (String) CollectionsKt.getOrNull(listSplit$default, 2);
                            if (str11 != null) {
                                str8 = str11;
                            }
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_SERIES_ID, str9);
                            Integer intOrNull = StringsKt.toIntOrNull(str10);
                            jSONObject.put("season_num", intOrNull != null ? intOrNull.intValue() : 0);
                            jSONObject.put("type", "series");
                            String string4 = jSONObject.toString();
                            Intrinsics.checkNotNullExpressionValue(string4, "toString(...)");
                            byte[] bytes = string4.getBytes(Charsets.UTF_8);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                            strRemovePrefix = Base64.encodeToString(bytes, 2);
                            Intrinsics.checkNotNull(strRemovePrefix);
                            Integer.valueOf(Log.d("MAC_VOD", "mac_series_cmd parse: movieId=" + str9 + ", season=" + str10 + ", ep=" + str8));
                            str2 = str6;
                        } else {
                            boolean z4 = z3;
                            if (StringsKt.startsWith$default(playbackUrl, "mac_series:", false, 2, (Object) null) && z4) {
                                String vodStreamId4 = playerFragment.getVodStreamId();
                                if (vodStreamId4 == null) {
                                    vodStreamId4 = str6;
                                }
                                String strExtractEpisodeId = VodStreamIdsKt.extractEpisodeId(vodStreamId4);
                                if (strExtractEpisodeId == null) {
                                    strExtractEpisodeId = str6;
                                }
                                String strRemovePrefix2 = StringsKt.removePrefix(playbackUrl, (CharSequence) "mac_series:");
                                FragmentActivity activity = playerFragment.getActivity();
                                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                                String str12 = (mainActivity == null || (dizipalEpisodeUrlCache$app_release = mainActivity.getDizipalEpisodeUrlCache$app_release()) == null) ? null : dizipalEpisodeUrlCache$app_release.get(strExtractEpisodeId);
                                if (str12 != null) {
                                    if (StringsKt.startsWith$default(str12, "mac_series_cmd:", false, 2, (Object) null)) {
                                        List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str12, (CharSequence) "mac_series_cmd:"), new String[]{":"}, false, 0, 6, (Object) null);
                                        String str13 = (String) CollectionsKt.getOrNull(listSplit$default2, 0);
                                        if (str13 == null) {
                                            str13 = str6;
                                        }
                                        String str14 = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
                                        if (str14 == null) {
                                            str14 = SessionDescription.SUPPORTED_SDP_VERSION;
                                        }
                                        String str15 = (String) CollectionsKt.getOrNull(listSplit$default2, 2);
                                        str8 = str15 == null ? SessionDescription.SUPPORTED_SDP_VERSION : str15;
                                        JSONObject jSONObject2 = new JSONObject();
                                        jSONObject2.put(TvContractCompat.ProgramColumns.COLUMN_SERIES_ID, str13);
                                        Integer intOrNull2 = StringsKt.toIntOrNull(str14);
                                        jSONObject2.put("season_num", intOrNull2 != null ? intOrNull2.intValue() : 0);
                                        jSONObject2.put("type", "series");
                                        String string5 = jSONObject2.toString();
                                        Intrinsics.checkNotNullExpressionValue(string5, "toString(...)");
                                        byte[] bytes2 = string5.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
                                        string2 = Base64.encodeToString(bytes2, 2);
                                        Log.d("MAC_VOD", "Cache'den mac_series_cmd çözümlendi: episodeId=" + strExtractEpisodeId + ", ep=" + str8);
                                        Intrinsics.checkNotNull(string2);
                                        str7 = "vod";
                                        str2 = str6;
                                    } else {
                                        i = 1;
                                    }
                                    strRemovePrefix = string2;
                                    Unit unit7 = Unit.INSTANCE;
                                } else {
                                    i = 1;
                                }
                                int i2 = i;
                                string2 = str6;
                                while (true) {
                                    if (i2 <= 100 && StringsKt.isBlank(string2)) {
                                        Request.Builder builderUrl2 = new Request.Builder().url(str + "?action=get_ordered_list&type=series&movie_id=" + strRemovePrefix2 + "&season_id=0&p=" + i2 + "&JsHttpRequest=1-xml");
                                        for (Map.Entry<String, String> entry2 : mapMutableMapOf3.entrySet()) {
                                            builderUrl2.addHeader(entry2.getKey(), entry2.getValue());
                                        }
                                        Response responseExecute2 = okHttpClientBuild.newCall(builderUrl2.build()).execute();
                                        ResponseBody responseBodyBody2 = responseExecute2.body();
                                        if (responseBodyBody2 == null || (strString = responseBodyBody2.string()) == null) {
                                            strString = str6;
                                        }
                                        responseExecute2.close();
                                        if (StringsKt.isBlank(strString) || (jSONObjectOptJSONObject = new JSONObject(strString).optJSONObject("js")) == null) {
                                            break;
                                        }
                                        int iOptInt = jSONObjectOptJSONObject.optInt("total_items", 0);
                                        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("data");
                                        if (jSONArrayOptJSONArray != null) {
                                            int length = jSONArrayOptJSONArray.length();
                                            int i3 = 0;
                                            while (true) {
                                                if (i3 >= length) {
                                                    str2 = str6;
                                                    break;
                                                }
                                                JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(i3);
                                                if (jSONObjectOptJSONObject3 != null && Intrinsics.areEqual(jSONObjectOptJSONObject3.optString("id"), strExtractEpisodeId)) {
                                                    str2 = str6;
                                                    String strOptString2 = jSONObjectOptJSONObject3.optString("cmd", str2);
                                                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                                    string2 = StringsKt.trim((CharSequence) strOptString2).toString();
                                                    break;
                                                }
                                                i3++;
                                                str6 = str6;
                                            }
                                            if (jSONArrayOptJSONArray.length() == 0 || jSONArrayOptJSONArray.length() * i2 >= iOptInt) {
                                                break;
                                            }
                                            i2++;
                                            str6 = str2;
                                        }
                                    }
                                    str2 = str6;
                                    break;
                                }
                                if (StringsKt.isBlank(string2)) {
                                    Log.e("MAC_VOD", "Episode cmd bulunamadı: id=" + strExtractEpisodeId);
                                    string = str2;
                                } else {
                                    str8 = strExtractEpisodeId;
                                    str7 = "series";
                                    strRemovePrefix = string2;
                                    Unit unit8 = Unit.INSTANCE;
                                }
                            } else {
                                str2 = str6;
                                if (StringsKt.startsWith$default(playbackUrl, "mac_cmd:", false, 2, (Object) null)) {
                                    strRemovePrefix = StringsKt.removePrefix(playbackUrl, (CharSequence) "mac_cmd:");
                                    str7 = Intrinsics.areEqual(vodItem.getType(), "series") ? "series" : "vod";
                                    Unit unit9 = Unit.INSTANCE;
                                    str8 = SessionDescription.SUPPORTED_SDP_VERSION;
                                } else {
                                    string = str2;
                                }
                            }
                        }
                        String str16 = str + "?action=create_link&type=" + str7 + "&cmd=" + URLEncoder.encode(strRemovePrefix, "UTF-8") + "&series=" + str8 + "&JsHttpRequest=1-xml";
                        Log.d("MAC_VOD", "create_link: " + str16);
                        Request.Builder builderUrl3 = new Request.Builder().url(str16);
                        for (Map.Entry<String, String> entry3 : mapMutableMapOf3.entrySet()) {
                            builderUrl3.addHeader(entry3.getKey(), entry3.getValue());
                        }
                        Response responseExecute3 = okHttpClientBuild.newCall(builderUrl3.build()).execute();
                        ResponseBody responseBodyBody3 = responseExecute3.body();
                        if (responseBodyBody3 == null || (strString2 = responseBodyBody3.string()) == null) {
                            strString2 = str2;
                        }
                        responseExecute3.close();
                        JSONObject jSONObjectOptJSONObject4 = new JSONObject(strString2).optJSONObject("js");
                        if (jSONObjectOptJSONObject4 == null || (string = jSONObjectOptJSONObject4.optString(ImagesContract.URL, str2)) == null) {
                            string = str2;
                        }
                        if (StringsKt.isBlank(string)) {
                            if (jSONObjectOptJSONObject4 == null || (string3 = jSONObjectOptJSONObject4.optString("cmd", str2)) == null) {
                                string3 = str2;
                            }
                            if (StringsKt.startsWith$default(string3, "ffmpeg ", false, 2, (Object) null)) {
                                string3 = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string3, "ffmpeg ", (String) null, 2, (Object) null)).toString();
                            } else if (StringsKt.startsWith$default(string3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                string3 = StringsKt.trim((CharSequence) string3).toString();
                            }
                            string = string3;
                        } else if (StringsKt.startsWith$default(string, "ffmpeg ", false, 2, (Object) null)) {
                            string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string, "ffmpeg ", (String) null, 2, (Object) null)).toString();
                        }
                        Log.d("MAC_VOD", "create_link çözümlenen URL: " + string);
                        playerFragment.setVodHeaders$app_release(mapMutableMapOf3);
                    } catch (Throwable th) {
                        th = th;
                        str2 = str6;
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                }
                objM11376constructorimpl = Result.m11376constructorimpl(string);
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            str2 = "";
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl == null) {
            obj = objM11376constructorimpl;
        } else {
            Log.e("MAC_VOD", "create_link hatası: " + thM11379exceptionOrNullimpl.getMessage());
            obj = str2;
        }
        return (String) obj;
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$detectContentType$2, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$detectContentType$2", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {TypedValues.TransitionType.TYPE_AUTO_TRANSITION}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ PlayerFragment $this_detectContentType;
        final /* synthetic */ String $url;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$detectContentType$2$WhenMappings */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[MediaSourceType.values().length];
                try {
                    iArr[MediaSourceType.IFRAME.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[MediaSourceType.HLS.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[MediaSourceType.DASH.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[MediaSourceType.PROGRESSIVE.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                try {
                    iArr[MediaSourceType.UNKNOWN.ordinal()] = 5;
                } catch (NoSuchFieldError unused5) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, PlayerFragment playerFragment, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
            this.$this_detectContentType = playerFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$url, this.$headers, this.$this_detectContentType, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    FormatDetector formatDetector = FormatDetector.INSTANCE;
                    String str = this.$url;
                    Map<String, String> vodHeaders$app_release = this.$headers;
                    if (vodHeaders$app_release == null) {
                        vodHeaders$app_release = this.$this_detectContentType.getVodHeaders$app_release();
                    }
                    this.label = 1;
                    obj = formatDetector.detectFormat(str, vodHeaders$app_release, this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                MediaSourceType mediaSourceType = (MediaSourceType) obj;
                Log.d("PlayerFragmentVod", "🔍 Link Analizi (FormatDetector): " + this.$url + " -> " + mediaSourceType);
                int i2 = WhenMappings.$EnumSwitchMapping$0[mediaSourceType.ordinal()];
                if (i2 == 1) {
                    return "html";
                }
                if (i2 == 2 || i2 == 3 || i2 == 4) {
                    return "video";
                }
                if (i2 == 5) {
                    return EnvironmentCompat.MEDIA_UNKNOWN;
                }
                throw new NoWhenBranchMatchedException();
            } catch (Exception e) {
                Log.e("PlayerFragmentVod", "Link analizi hatası: " + e.getMessage());
                return EnvironmentCompat.MEDIA_UNKNOWN;
            }
        }
    }

    public static final Object detectContentType(PlayerFragment playerFragment, String str, Map<String, String> map, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, playerFragment, null), continuation);
    }

    public static /* synthetic */ Object detectContentType$default(PlayerFragment playerFragment, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        return detectContentType(playerFragment, str, map, continuation);
    }

    public static /* synthetic */ String normalizeLegacyDizipalPlaybackUrl$default(String str, Context context, int i, Object obj) {
        if ((i & 2) != 0) {
            context = null;
        }
        return normalizeLegacyDizipalPlaybackUrl(str, context);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x006c  */
    public static final String normalizeLegacyDizipalPlaybackUrl(String url, Context context) {
        String str;
        Object objM11376constructorimpl;
        String string;
        Intrinsics.checkNotNullParameter(url, "url");
        String string2 = StringsKt.trim((CharSequence) url).toString();
        String str2 = string2;
        if (StringsKt.isBlank(str2)) {
            return string2;
        }
        if (StringsKt.contains((CharSequence) str2, (CharSequence) "/wp-json/oembed/1.0/embed", true)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                String queryParameter = Uri.parse(string2).getQueryParameter(ImagesContract.URL);
                if (queryParameter == null || (string = StringsKt.trim((CharSequence) queryParameter).toString()) == null || (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true))) {
                    string = null;
                }
                objM11376constructorimpl = Result.m11376constructorimpl(string);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            str = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
            if (str == null) {
                str = string2;
            }
        } else {
            str = string2;
        }
        String strMigrateUrl = DomainSequenceManager.INSTANCE.migrateUrl(context, str);
        if (!Intrinsics.areEqual(strMigrateUrl, string2)) {
            Log.d("PlayerFragmentVod", "♻️ Dizipal URL güncellendi: " + string2 + " -> " + strMigrateUrl);
        }
        return strMigrateUrl;
    }

    public static final boolean isIframeUrl(PlayerFragment playerFragment, String url) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        MediaSourceType mediaSourceTypeGuessFormatFromUrlStrict = FormatDetector.INSTANCE.guessFormatFromUrlStrict(url);
        if (mediaSourceTypeGuessFormatFromUrlStrict == MediaSourceType.HLS || mediaSourceTypeGuessFormatFromUrlStrict == MediaSourceType.DASH || mediaSourceTypeGuessFormatFromUrlStrict == MediaSourceType.PROGRESSIVE) {
            return false;
        }
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "?embed=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "iframe.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/video/embed/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hdfilmcehennemi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "filmmodu", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "fullhdfilm", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "hdfilmizle", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dizipal", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dizigom", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sezonlukdizi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sinefy", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "filmakinesi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "webteizle", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "diziroll", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dizibox", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dizioz", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vidmoly", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidrame", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "doodstream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "streamtape", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "streamwish", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "filemoon", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vidsrc", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "superembed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "2embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "smashystream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "autoembed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "zstream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/movies/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/series/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/film/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/dizi/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/watch/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/media/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "tmdb-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "imdb-", false, 2, (Object) null)) {
            return true;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "/player/", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) ".html", false, 2, (Object) null);
    }

    public static final boolean isHttpForbiddenError(PlayerFragment playerFragment, PlaybackException error) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(error, "error");
        return hasHttpResponseCodeError(playerFragment, error, TypedValues.CycleType.TYPE_ALPHA);
    }

    public static final boolean isHttpRateLimitedError(PlayerFragment playerFragment, PlaybackException error) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(error, "error");
        return hasHttpResponseCodeError(playerFragment, error, 429);
    }

    public static final boolean hasHttpResponseCodeError(PlayerFragment playerFragment, PlaybackException error, int i) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(error, "error");
        Throwable cause = error.getCause();
        for (int i2 = 0; cause != null && i2 < 5; i2++) {
            if (cause instanceof HttpDataSource.InvalidResponseCodeException) {
                return ((HttpDataSource.InvalidResponseCodeException) cause).responseCode == i;
            }
            String message = cause.getMessage();
            if (message == null) {
                message = "";
            }
            String str = message;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) String.valueOf(i), false, 2, (Object) null)) {
                if (!StringsKt.contains$default((CharSequence) str, (CharSequence) ("Response code: " + i), false, 2, (Object) null)) {
                    cause = cause.getCause();
                }
            }
            return true;
        }
        return false;
    }

    public static final boolean _isDetached(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            return !playerFragment.isAdded() || playerFragment.isDetached() || playerFragment.getActivity() == null;
        } catch (Exception unused) {
        }
    }

    public static /* synthetic */ void startAutoDispatchSniffer$default(PlayerFragment playerFragment, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        startAutoDispatchSniffer(playerFragment, str, z);
    }

    /* JADX WARN: Code duplicated, block: B:61:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:63:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:65:0x0101 A[PHI: r0
      0x0101: PHI (r0v26 java.lang.String) = (r0v22 java.lang.String), (r0v32 java.lang.String) binds: [B:64:0x00ff, B:59:0x00f2] A[DONT_GENERATE, DONT_INLINE]] */
    public static final void startAutoDispatchSniffer(final PlayerFragment playerFragment, String targetUrl, boolean z) {
        String str;
        String webPageUrl;
        String str2;
        Set<Map.Entry<String, String>> setEntrySet;
        Object next;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(targetUrl, "targetUrl");
        String currentChannelName = playerFragment.getCurrentChannelName();
        if (currentChannelName == null) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            currentChannelName = currentVodItem != null ? currentVodItem.getName() : null;
            if (currentChannelName == null && (currentChannelName = playerFragment.getIframeTitle()) == null) {
                currentChannelName = "";
            }
        }
        String str3 = currentChannelName;
        String vodPosterUrl = playerFragment.getVodPosterUrl();
        if (vodPosterUrl != null) {
            str = vodPosterUrl;
        } else {
            VodItem currentVodItem2 = playerFragment.getCurrentVodItem();
            if (currentVodItem2 != null) {
                vodPosterUrl = currentVodItem2.getPosterUrl();
                str = vodPosterUrl;
            } else {
                str = null;
            }
        }
        int vodSourceId = playerFragment.getVodSourceId() != -1 ? playerFragment.getVodSourceId() : -1;
        String vodStreamId = playerFragment.getVodStreamId();
        String vodTmdbId = playerFragment.getVodTmdbId();
        if (vodTmdbId == null) {
            vodTmdbId = playerFragment.getIframeTmdbId();
        }
        String str4 = vodTmdbId;
        String vodImdbId = playerFragment.getVodImdbId();
        if (vodImdbId == null) {
            vodImdbId = playerFragment.getIframeImdbId();
        }
        String str5 = vodImdbId;
        Integer vodEpisodeNumber = playerFragment.getVodEpisodeNumber();
        if (vodEpisodeNumber == null) {
            vodEpisodeNumber = playerFragment.getIframeSeason();
        }
        Integer num = vodEpisodeNumber;
        Integer vodEpisodeNumber2 = playerFragment.getVodEpisodeNumber();
        if (vodEpisodeNumber2 == null) {
            vodEpisodeNumber2 = playerFragment.getIframeEpisode();
        }
        Integer num2 = vodEpisodeNumber2;
        if (playerFragment.isPlayerInitialized$app_release()) {
            try {
                playerFragment.getPlayer$app_release().stop();
                playerFragment.getPlayer$app_release().clearMediaItems();
            } catch (Exception e) {
                Log.e(playerFragment.getTAG_PLAYER(), "startAutoDispatchSniffer: Player durdurulurken hata: " + e.getMessage());
            }
        }
        Map<String, String> iframeHeaders$app_release = playerFragment.getIframeHeaders$app_release();
        if (iframeHeaders$app_release == null || (setEntrySet = iframeHeaders$app_release.entrySet()) == null) {
            webPageUrl = playerFragment.getWebPageUrl();
            if (webPageUrl == null && StringsKt.startsWith(webPageUrl, ProxyConfig.MATCH_HTTP, true)) {
                str2 = webPageUrl;
            } else {
                str2 = null;
            }
        } else {
            Iterator<T> it = setEntrySet.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
            Map.Entry entry = (Map.Entry) next;
            if (entry != null && (webPageUrl = (String) entry.getValue()) != null) {
                if (!StringsKt.startsWith(webPageUrl, ProxyConfig.MATCH_HTTP, true)) {
                    webPageUrl = null;
                }
                if (webPageUrl != null) {
                    str2 = webPageUrl;
                } else {
                    webPageUrl = playerFragment.getWebPageUrl();
                    if (webPageUrl == null) {
                    }
                    str2 = null;
                }
            } else {
                webPageUrl = playerFragment.getWebPageUrl();
                if (webPageUrl == null) {
                }
                str2 = null;
            }
        }
        final WebBrowserFragment webBrowserFragmentNewInstanceForAutoDispatch = WebBrowserFragment.INSTANCE.newInstanceForAutoDispatch(targetUrl, str3, str, playerFragment.getVodStartPositionMs(), vodSourceId, vodStreamId, str4, str5, num, num2, playerFragment.getPlaybackOrigin(), z, str2);
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        webBrowserFragmentNewInstanceForAutoDispatch.setOnAutoDispatchSubtitleFound(new Function1() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$3(playerFragment, playerFragment, objectRef, (IframeVideoExtractor.ExtractedSubtitle) obj);
            }
        });
        webBrowserFragmentNewInstanceForAutoDispatch.setOnAutoDispatchStreamResolved(new Function4() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function4
            public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
                return PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$4(playerFragment, objectRef, webBrowserFragmentNewInstanceForAutoDispatch, playerFragment, (String) obj, (Map) obj2, (List) obj3, (MediaSourceType) obj4);
            }
        });
        webBrowserFragmentNewInstanceForAutoDispatch.setOnAutoDispatchCanceled(new Function0() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$5(playerFragment, objectRef);
            }
        });
        OnBackPressedCallback tvBackCallback = playerFragment.getTvBackCallback();
        if (tvBackCallback != null) {
            tvBackCallback.setEnabled(false);
        }
        playerFragment.getParentFragmentManager().beginTransaction().hide(playerFragment).add(R.id.main_content, webBrowserFragmentNewInstanceForAutoDispatch, "auto_dispatch_browser").commitAllowingStateLoss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit startAutoDispatchSniffer$lambda$3(final PlayerFragment playerFragment, final PlayerFragment playerFragment2, final Ref.ObjectRef objectRef, final IframeVideoExtractor.ExtractedSubtitle newSub) {
        Intrinsics.checkNotNullParameter(newSub, "newSub");
        FragmentActivity activity = playerFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$3$0(playerFragment, playerFragment2, newSub, objectRef);
                }
            });
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v7, types: [T, com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda5, java.lang.Runnable] */
    public static final void startAutoDispatchSniffer$lambda$3$0(final PlayerFragment playerFragment, PlayerFragment playerFragment2, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle, final Ref.ObjectRef objectRef) {
        if (playerFragment.isAdded()) {
            Log.d(playerFragment2.getTAG_PLAYER(), "💬 [AutoDispatch] Sonradan yakalanan harici altyazı bağlandı: " + extractedSubtitle.getLabel() + " (" + extractedSubtitle.getLanguage() + ")");
            List<IframeVideoExtractor.ExtractedSubtitle> mutableList = CollectionsKt.toMutableList((Collection) playerFragment.getDirectSubtitles$app_release());
            Iterator<IframeVideoExtractor.ExtractedSubtitle> it = mutableList.iterator();
            int i = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                }
                IframeVideoExtractor.ExtractedSubtitle next = it.next();
                if (StringsKt.equals(next.getUrl(), extractedSubtitle.getUrl(), true) || (StringsKt.equals(next.getLanguage(), extractedSubtitle.getLanguage(), true) && StringsKt.equals(next.getLabel(), extractedSubtitle.getLabel(), true))) {
                    break;
                } else {
                    i++;
                }
            }
            if (i >= 0) {
                mutableList.set(i, extractedSubtitle);
            } else {
                mutableList.add(extractedSubtitle);
            }
            playerFragment.setDirectSubtitles$app_release(mutableList);
            Runnable runnable = (Runnable) objectRef.element;
            if (runnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(runnable);
            }
            ?? r7 = new Runnable() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$3$0$2(objectRef, playerFragment);
                }
            };
            objectRef.element = r7;
            playerFragment.getPlaybackUpdateHandler().postDelayed(r7, 180L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAutoDispatchSniffer$lambda$3$0$2(Ref.ObjectRef objectRef, PlayerFragment playerFragment) {
        objectRef.element = null;
        if (playerFragment.isAdded() && playerFragment.isSubtitleManagerInitialized$app_release()) {
            SubtitleManager.setAvailableExternalSubtitles$default(playerFragment.getSubtitleManager$app_release(), playerFragment.getDirectSubtitles$app_release(), null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit startAutoDispatchSniffer$lambda$4(final PlayerFragment playerFragment, final Ref.ObjectRef objectRef, final WebBrowserFragment webBrowserFragment, final PlayerFragment playerFragment2, final String streamUrl, final Map headers, final List subtitles, final MediaSourceType format) {
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(format, "format");
        FragmentActivity activity = playerFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$4$0(playerFragment, objectRef, webBrowserFragment, playerFragment2, streamUrl, headers, subtitles, format);
                }
            });
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAutoDispatchSniffer$lambda$4$0(PlayerFragment playerFragment, Ref.ObjectRef objectRef, WebBrowserFragment webBrowserFragment, PlayerFragment playerFragment2, String str, Map map, List list, MediaSourceType mediaSourceType) {
        if (playerFragment.isAdded()) {
            Runnable runnable = (Runnable) objectRef.element;
            if (runnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(runnable);
            }
            objectRef.element = null;
            if (!playerFragment.getParentFragmentManager().isStateSaved()) {
                FragmentTransaction fragmentTransactionBeginTransaction = playerFragment.getParentFragmentManager().beginTransaction();
                Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction, "beginTransaction(...)");
                if (webBrowserFragment.isAdded()) {
                    fragmentTransactionBeginTransaction.remove(webBrowserFragment);
                }
                fragmentTransactionBeginTransaction.show(playerFragment).commitAllowingStateLoss();
            }
            Log.d(playerFragment2.getTAG_PLAYER(), "🎬 [AutoDispatch] Akış başarıyla devralındı, ExoPlayer başlatılıyor: " + StringsKt.take(str, 120));
            OnBackPressedCallback tvBackCallback = playerFragment.getTvBackCallback();
            if (tvBackCallback != null) {
                tvBackCallback.setEnabled(true);
            }
            PlayerFragmentIframeKt.setupPlayerWithIframeHeaders(playerFragment, str, map, list, mediaSourceType);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit startAutoDispatchSniffer$lambda$5(final PlayerFragment playerFragment, final Ref.ObjectRef objectRef) {
        FragmentActivity activity = playerFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$lambda$5$0(playerFragment, objectRef);
                }
            });
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAutoDispatchSniffer$lambda$5$0(PlayerFragment playerFragment, Ref.ObjectRef objectRef) {
        if (playerFragment.isAdded()) {
            Runnable runnable = (Runnable) objectRef.element;
            if (runnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(runnable);
            }
            objectRef.element = null;
            OnBackPressedCallback tvBackCallback = playerFragment.getTvBackCallback();
            if (tvBackCallback != null) {
                tvBackCallback.setEnabled(true);
            }
            if (playerFragment.getParentFragmentManager().getBackStackEntryCount() > 0) {
                playerFragment.getParentFragmentManager().popBackStack();
            } else {
                playerFragment.getParentFragmentManager().beginTransaction().remove(playerFragment).commitAllowingStateLoss();
            }
        }
    }

    public static final void switchVodStreamSource(PlayerFragment playerFragment, int i) {
        VodSource currentVodSource;
        MHubEngine.MHubSourceItem mHubSourceItem;
        String str;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null || (currentVodSource = playerFragment.getCurrentVodSource()) == null || (mHubSourceItem = (MHubEngine.MHubSourceItem) CollectionsKt.getOrNull(playerFragment.getVodAvailableSources$app_release(), i)) == null) {
            return;
        }
        if (i == playerFragment.getCurrentVodSourceIndex()) {
            Toast.makeText(context, "Seçilen kaynak zaten oynatılıyor.", 0).show();
            return;
        }
        playerFragment.setCurrentVodSourceIndex$app_release(i);
        PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
        String str2 = "";
        if (mHubSourceItem.getLanguages().isEmpty()) {
            str = "";
        } else {
            String upperCase = CollectionsKt.joinToString$default(mHubSourceItem.getLanguages(), ", ", null, null, 0, null, null, 62, null).toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            str = " [" + upperCase + "]";
        }
        String quality = mHubSourceItem.getQuality();
        if (quality != null && !StringsKt.isBlank(quality)) {
            str2 = " (" + mHubSourceItem.getQuality() + ")";
        }
        Toast.makeText(context, "Kaynak değiştiriliyor: " + (mHubSourceItem.getName() + str2 + str), 0).show();
        long currentPosition = playerFragment.isPlayerInitialized$app_release() ? playerFragment.getPlayer$app_release().getCurrentPosition() : 0L;
        if (currentPosition > 0) {
            playerFragment.setVodStartPositionMs$app_release(currentPosition);
        }
        if (playerFragment.isPlayerInitialized$app_release()) {
            try {
                playerFragment.getPlayer$app_release().stop();
                playerFragment.getPlayer$app_release().clearMediaItems();
            } catch (Exception e) {
                Log.e(playerFragment.getTAG_PLAYER(), "switchVodStreamSource: Player durdurulurken hata: " + e.getMessage());
            }
        }
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        Job vodPlaybackJob = playerFragment.getVodPlaybackJob();
        if (vodPlaybackJob != null) {
            Job.DefaultImpls.cancel$default(vodPlaybackJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setVodPlaybackJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), Dispatchers.getIO(), null, new C06551(currentVodSource, mHubSourceItem, context, playerFragment, playerFragment.beginPlaybackRequest$app_release(true), null), 2, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1", f = "PlayerFragmentVodPlayback.kt", i = {1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5}, l = {992, 1002, 1008, 1010, 1023, AnalyticsListener.EVENT_AUDIO_TRACK_INITIALIZED}, m = "invokeSuspend", n = {"resolvedUrl", "migratedUrl", "lower", "isHtml", "hasVideoExtension", "resolvedUrl", "migratedUrl", "isHtml", "resolvedUrl", "migratedUrl", "directResolution", "isHtml", "resolvedUrl", "migratedUrl", "directResolution", "isHtml", "resolvedUrl", "migratedUrl", "isHtml"}, s = {"L$0", "L$1", "L$2", "Z$0", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "L$2", "I$0", "L$0", "L$1", "L$2", "I$0", "L$0", "L$1", "I$0"}, v = 1)
    static final class C06551 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $ctx;
        final /* synthetic */ long $requestId;
        final /* synthetic */ MHubEngine.MHubSourceItem $targetSource;
        final /* synthetic */ PlayerFragment $this_switchVodStreamSource;
        final /* synthetic */ VodSource $vodSource;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06551(VodSource vodSource, MHubEngine.MHubSourceItem mHubSourceItem, Context context, PlayerFragment playerFragment, long j, Continuation<? super C06551> continuation) {
            super(2, continuation);
            this.$vodSource = vodSource;
            this.$targetSource = mHubSourceItem;
            this.$ctx = context;
            this.$this_switchVodStreamSource = playerFragment;
            this.$requestId = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06551(this.$vodSource, this.$targetSource, this.$ctx, this.$this_switchVodStreamSource, this.$requestId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06551) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:17:0x009e  */
        /* JADX WARN: Code duplicated, block: B:27:0x00dc  */
        /* JADX WARN: Code duplicated, block: B:29:0x00df  */
        /* JADX WARN: Code duplicated, block: B:38:0x0114  */
        /* JADX WARN: Code duplicated, block: B:41:0x0136  */
        /* JADX WARN: Code duplicated, block: B:44:0x0140  */
        /* JADX WARN: Code duplicated, block: B:51:0x0182  */
        /* JADX WARN: Code duplicated, block: B:56:0x01b8  */
        /* JADX WARN: Code restructure failed: missing block: B:30:0x0100, code lost:
        
            if (r5 == r1) goto L58;
         */
        /* JADX WARN: Code restructure failed: missing block: B:47:0x017c, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.C06551.C01581(r17.$this_switchVodStreamSource, r17.$requestId, r14, null), r17) == r1) goto L58;
         */
        /* JADX WARN: Code restructure failed: missing block: B:52:0x01b2, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.C06551.AnonymousClass2(r17.$this_switchVodStreamSource, r17.$requestId, r9, null), r17) == r1) goto L58;
         */
        /* JADX WARN: Code restructure failed: missing block: B:57:0x01e5, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentVodPlaybackKt.C06551.AnonymousClass3(r17.$this_switchVodStreamSource, r17.$requestId, r9, null), r17) == r1) goto L58;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:17:0x009e, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r16v0 */
        /* JADX WARN: Type inference failed for: r3v0 */
        /* JADX WARN: Type inference failed for: r3v1, types: [int] */
        /* JADX WARN: Type inference failed for: r3v3 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 510
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentVodPlaybackKt.C06551.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$1", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01581 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ DirectStreamResolution $directResolution;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_switchVodStreamSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01581(PlayerFragment playerFragment, long j, DirectStreamResolution directStreamResolution, Continuation<? super C01581> continuation) {
                super(2, continuation);
                this.$this_switchVodStreamSource = playerFragment;
                this.$requestId = j;
                this.$directResolution = directStreamResolution;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01581(this.$this_switchVodStreamSource, this.$requestId, this.$directResolution, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01581) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_switchVodStreamSource.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragmentIframeKt.setupPlayerWithIframeHeaders(this.$this_switchVodStreamSource, this.$directResolution.getStreamUrl(), this.$directResolution.getHeaders(), this.$directResolution.getSubtitles(), this.$directResolution.getFormat());
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$2", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $migratedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_switchVodStreamSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PlayerFragment playerFragment, long j, String str, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$this_switchVodStreamSource = playerFragment;
                this.$requestId = j;
                this.$migratedUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$this_switchVodStreamSource, this.$requestId, this.$migratedUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_switchVodStreamSource.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                Log.d(this.$this_switchVodStreamSource.getTAG_PLAYER(), "🔄 [Web Fallback] mHub kaynak WebBrowserFragment ile açılıyor: " + this.$migratedUrl);
                PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$default(this.$this_switchVodStreamSource, this.$migratedUrl, false, 2, null);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$switchVodStreamSource$1$3", f = "PlayerFragmentVodPlayback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $migratedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_switchVodStreamSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(PlayerFragment playerFragment, long j, String str, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$this_switchVodStreamSource = playerFragment;
                this.$requestId = j;
                this.$migratedUrl = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.$this_switchVodStreamSource, this.$requestId, this.$migratedUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_switchVodStreamSource.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                this.$this_switchVodStreamSource.setPlayUrl$app_release(this.$migratedUrl);
                PlayerFragmentSetupKt.setupPlayer$default(this.$this_switchVodStreamSource, this.$migratedUrl, null, null, 6, null);
                return Unit.INSTANCE;
            }
        }
    }
}
