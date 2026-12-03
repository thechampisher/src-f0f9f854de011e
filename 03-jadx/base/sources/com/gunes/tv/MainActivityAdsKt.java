package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import com.google.android.gms.ads.AdError;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.FullScreenContentCallback;
import com.google.android.gms.ads.LoadAdError;
import com.google.android.gms.ads.OnUserEarnedRewardListener;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import com.google.android.gms.ads.interstitial.InterstitialAdLoadCallback;
import com.google.android.gms.ads.rewarded.RewardItem;
import com.google.android.gms.ads.rewarded.RewardedAd;
import com.google.android.gms.ads.rewarded.RewardedAdLoadCallback;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivityAds.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0010\u001a\f\u0010\u0014\u001a\u00020\u0011*\u00020\u0015H\u0002\u001a\f\u0010\u0016\u001a\u00020\u0017*\u00020\u0015H\u0002\u001a\f\u0010\u0018\u001a\u00020\u0017*\u00020\u0015H\u0002\u001a\f\u0010\u0019\u001a\u00020\u0017*\u00020\u0015H\u0003\u001a\u0014\u0010\u001a\u001a\u00020\u0017*\u00020\u00152\u0006\u0010\u001b\u001a\u00020\bH\u0003\u001a\f\u0010\u001c\u001a\u00020\u0017*\u00020\u0015H\u0007\u001a\u0016\u0010\u001d\u001a\u00020\u0017*\u00020\u00152\b\b\u0002\u0010\u001e\u001a\u00020\u0011H\u0001\u001a\f\u0010\u001f\u001a\u00020\u0017*\u00020\u0015H\u0001\u001a\f\u0010 \u001a\u00020\u0017*\u00020\u0015H\u0007\u001a\f\u0010!\u001a\u00020\u0017*\u00020\u0015H\u0001\u001a\f\u0010\"\u001a\u00020\u0017*\u00020\u0015H\u0001\u001a\f\u0010#\u001a\u00020\u0017*\u00020\u0015H\u0001\u001a\u0016\u0010$\u001a\u00020\u0017*\u00020\u00152\b\b\u0002\u0010%\u001a\u00020\u0011H\u0001\u001a\f\u0010&\u001a\u00020\u0017*\u00020\u0015H\u0001\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0005X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000b\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\f\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\r\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000e\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000f\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000\"\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000\"\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000\"\u000e\u0010\u0013\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"INTERSTITIAL_AD_UNIT_ID", "", "REWARDED_AD_UNIT_ID_FOR_SUPPORT", "REWARDED_AD_UNIT_ID_FOR_DISABLE_ADS", "CLICK_THRESHOLD", "", "AD_PREFETCH_TRIGGER", "AD_EXPIRY_MS", "", "AD_PREFETCH_REFRESH_MS", "INTERSTITIAL_RETRY_COOLDOWN_MS", "STARTUP_PROMO_COOLDOWN_MS", "INTERSTITIAL_HOST_LAUNCH_DELAY_MS", "INTERSTITIAL_PLAYER_WAIT_RETRY_MS", "INTERSTITIAL_PLAYER_WAIT_TIMEOUT_MS", "lastInterstitialLoadAttemptAt", "isRewardedSupportLoading", "", "isRewardedDisableLoading", "isInterstitialHostLaunchInProgress", "adIsValid", "Lcom/gunes/tv/MainActivity;", "clearExpiredInterstitialIfNeeded", "", "resetInterstitialCounterAfterShow", "showInterstitialAdWithHost", "showInterstitialAdWithHostWhenPlayerReady", "waitStartedAtMs", "onChannelPlayed", "showInternalPromoAd", "resetCounter", "maybeShowStartupInternalPromoAd", "showSupportAd", "loadMobileAds", "loadAdPreferences", "saveClickCount", "loadInterstitialAd", "force", "loadRewardedAdForSupport", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityAdsKt {
    private static final long AD_EXPIRY_MS = 3600000;
    private static final long AD_PREFETCH_REFRESH_MS = 3300000;
    private static final int AD_PREFETCH_TRIGGER = 5;
    public static final int CLICK_THRESHOLD = 8;
    private static final String INTERSTITIAL_AD_UNIT_ID = "ca-app-pub-8301598296331010/5728618219";
    private static final long INTERSTITIAL_HOST_LAUNCH_DELAY_MS = 400;
    private static final long INTERSTITIAL_PLAYER_WAIT_RETRY_MS = 150;
    private static final long INTERSTITIAL_PLAYER_WAIT_TIMEOUT_MS = 4000;
    private static final long INTERSTITIAL_RETRY_COOLDOWN_MS = 5000;
    private static final String REWARDED_AD_UNIT_ID_FOR_DISABLE_ADS = "ca-app-pub-8301598296331010/7866292398";
    private static final String REWARDED_AD_UNIT_ID_FOR_SUPPORT = "ca-app-pub-8301598296331010/1584883719";
    private static final long STARTUP_PROMO_COOLDOWN_MS = 36000000;
    private static boolean isInterstitialHostLaunchInProgress;
    private static boolean isRewardedDisableLoading;
    private static boolean isRewardedSupportLoading;
    private static long lastInterstitialLoadAttemptAt;

    /* JADX INFO: compiled from: MainActivityAds.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[InterstitialPipReadiness.values().length];
            try {
                iArr[InterstitialPipReadiness.READY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[InterstitialPipReadiness.WAITING_FOR_PLAYER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[InterstitialPipReadiness.INELIGIBLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private static final boolean adIsValid(MainActivity mainActivity) {
        return mainActivity.getInterstitialAd() != null && System.currentTimeMillis() - mainActivity.getAdLoadedAt() < AD_EXPIRY_MS;
    }

    private static final void clearExpiredInterstitialIfNeeded(MainActivity mainActivity) {
        if (mainActivity.getInterstitialAd() == null || adIsValid(mainActivity)) {
            return;
        }
        mainActivity.setInterstitialAd$app_release(null);
        mainActivity.setAdLoadedAt$app_release(0L);
    }

    private static final void resetInterstitialCounterAfterShow(MainActivity mainActivity) {
        mainActivity.setClickCount$app_release(0);
        saveClickCount(mainActivity);
        mainActivity.setAdPending$app_release(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInterstitialAdWithHost(MainActivity mainActivity) {
        if (isInterstitialHostLaunchInProgress) {
            Log.d("AdMob", "Interstitial host akisi zaten devam ediyor");
        } else {
            isInterstitialHostLaunchInProgress = true;
            showInterstitialAdWithHostWhenPlayerReady(mainActivity, SystemClock.elapsedRealtime());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInterstitialAdWithHostWhenPlayerReady(final MainActivity mainActivity, final long j) {
        InterstitialAd interstitialAd = mainActivity.getInterstitialAd();
        if (interstitialAd == null) {
            isInterstitialHostLaunchInProgress = false;
            if (mainActivity.getIsAdLoading()) {
                return;
            }
            loadInterstitialAd$default(mainActivity, false, 1, null);
            return;
        }
        InterstitialPipReadiness interstitialPipReadiness = MainActivityPictureInPictureKt.interstitialPipReadiness(mainActivity);
        int i = WhenMappings.$EnumSwitchMapping$0[interstitialPipReadiness.ordinal()];
        if (i != 1) {
            if (i == 2) {
                long jElapsedRealtime = SystemClock.elapsedRealtime() - j;
                if (jElapsedRealtime < INTERSTITIAL_PLAYER_WAIT_TIMEOUT_MS) {
                    Log.d("AdMob", "Reklam icin player PiP hazirligi bekleniyor: " + jElapsedRealtime + TranslateLanguage.MALAY);
                    mainActivity.getWindow().getDecorView().postDelayed(new Runnable() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda13
                        @Override // java.lang.Runnable
                        public final void run() {
                            MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady(mainActivity, j);
                        }
                    }, 150L);
                    return;
                }
                Log.d("AdMob", "Reklam icin player bekleme suresi doldu, PiP olmadan devam: readiness=" + interstitialPipReadiness);
            } else {
                if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                Log.d("AdMob", "Reklam icin PiP uygun degil, beklemeden devam");
            }
        }
        mainActivity.setInterstitialAd$app_release(null);
        mainActivity.setAdLoadedAt$app_release(0L);
        boolean z = mainActivity.isInPictureInPictureMode() || MainActivityPictureInPictureKt.enterPlayerPictureInPictureForInterstitialAd(mainActivity);
        Log.d("AdMob", "Reklam host oncesi PiP denemesi: " + z);
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (z && playerFragment != null) {
            MainActivityPictureInPictureKt.ensurePlaybackUnmuted(playerFragment);
        }
        HostedInterstitialAdBridge.INSTANCE.offer(new HostedInterstitialAd(interstitialAd, new Function0() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady$lambda$2(mainActivity);
            }
        }, new Function0() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady$lambda$3(mainActivity);
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady$lambda$4(mainActivity, (AdError) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady$lambda$5(mainActivity, (Throwable) obj);
            }
        }));
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                MainActivityAdsKt.showInterstitialAdWithHostWhenPlayerReady$lambda$6(mainActivity);
            }
        };
        if (z) {
            mainActivity.getWindow().getDecorView().postDelayed(runnable, INTERSTITIAL_HOST_LAUNCH_DELAY_MS);
        } else {
            mainActivity.getWindow().getDecorView().post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInterstitialAdWithHostWhenPlayerReady$lambda$2(MainActivity mainActivity) {
        Log.d("AdMob", "Reklam gosterildi");
        resetInterstitialCounterAfterShow(mainActivity);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInterstitialAdWithHostWhenPlayerReady$lambda$3(MainActivity mainActivity) {
        isInterstitialHostLaunchInProgress = false;
        Log.d("AdMob", "Reklam kapandi");
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment != null) {
            MainActivityPictureInPictureKt.ensurePlaybackUnmuted(playerFragment);
        }
        MainActivityPictureInPictureKt.expandPlayerFromPictureInPictureIfNeeded(mainActivity);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInterstitialAdWithHostWhenPlayerReady$lambda$4(MainActivity mainActivity, AdError adError) {
        Intrinsics.checkNotNullParameter(adError, "adError");
        isInterstitialHostLaunchInProgress = false;
        mainActivity.setAdPending$app_release(true);
        Log.d("AdMob", "Reklam gosterilemedi: " + adError.getMessage());
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment != null) {
            MainActivityPictureInPictureKt.ensurePlaybackUnmuted(playerFragment);
        }
        MainActivityPictureInPictureKt.expandPlayerFromPictureInPictureIfNeeded(mainActivity);
        loadInterstitialAd$default(mainActivity, false, 1, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInterstitialAdWithHostWhenPlayerReady$lambda$5(MainActivity mainActivity, Throwable error) {
        Intrinsics.checkNotNullParameter(error, "error");
        isInterstitialHostLaunchInProgress = false;
        mainActivity.setAdPending$app_release(true);
        Log.w("AdMob", "Reklam host show cagrisi basarisiz: " + error.getMessage(), error);
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment != null) {
            MainActivityPictureInPictureKt.ensurePlaybackUnmuted(playerFragment);
        }
        MainActivityPictureInPictureKt.expandPlayerFromPictureInPictureIfNeeded(mainActivity);
        loadInterstitialAd$default(mainActivity, false, 1, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInterstitialAdWithHostWhenPlayerReady$lambda$6(MainActivity mainActivity) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            Intent intent = new Intent(mainActivity, (Class<?>) InterstitialAdHostActivity.class);
            intent.addFlags(268500992);
            mainActivity.startActivity(intent);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            isInterstitialHostLaunchInProgress = false;
            HostedInterstitialAdBridge.INSTANCE.clear();
            mainActivity.setAdPending$app_release(true);
            Log.w("AdMob", "Reklam host activity acilamadi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
            PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
            if (playerFragment != null) {
                MainActivityPictureInPictureKt.ensurePlaybackUnmuted(playerFragment);
            }
            MainActivityPictureInPictureKt.expandPlayerFromPictureInPictureIfNeeded(mainActivity);
            loadInterstitialAd$default(mainActivity, false, 1, null);
        }
    }

    public static final void onChannelPlayed(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        MainActivity mainActivity2 = mainActivity;
        if (VpnHelperKt.isTvDevice(mainActivity2)) {
            MainActivityTvHomeKt.refreshRecentLiveChannels(mainActivity);
            BuildersKt__Builders_commonKt.launch$default(GunesTvApp.INSTANCE.getProcessScope(), Dispatchers.getIO(), null, new C06011(mainActivity.getApplicationContext(), null), 2, null);
        }
        if (mainActivity.getIsAdsDisabled()) {
            return;
        }
        if (mainActivity.getIsAdPending()) {
            if (adIsValid(mainActivity)) {
                Log.d("AdMob", "Askidaki reklam hazir, hemen gosteriliyor");
                showInterstitialAdWithHost(mainActivity);
                return;
            }
            clearExpiredInterstitialIfNeeded(mainActivity);
            if (mainActivity.getIsAdLoading() || mainActivity.getInterstitialAd() != null) {
                return;
            }
            Log.d("AdMob", "Askidaki reklam yok, yeniden yukleme denemesi");
            loadInterstitialAd(mainActivity, true);
            return;
        }
        if (mainActivity.getClickCount() < 8) {
            mainActivity.setClickCount$app_release(mainActivity.getClickCount() + 1);
            saveClickCount(mainActivity);
        }
        Log.d("Ads", "Kanal degistirildi, sayac: " + mainActivity.getClickCount());
        if (mainActivity.getClickCount() == 5) {
            Log.d("AdMob", "Sayac 6: interstitial prefetch");
            loadInterstitialAd$default(mainActivity, false, 1, null);
        }
        if (mainActivity.getClickCount() == 7) {
            if (mainActivity.getInterstitialAd() != null && System.currentTimeMillis() - mainActivity.getAdLoadedAt() > AD_PREFETCH_REFRESH_MS) {
                Log.d("AdMob", "Sayac 9: reklam eski, yenileniyor");
                mainActivity.setInterstitialAd$app_release(null);
                mainActivity.setAdLoadedAt$app_release(0L);
                loadInterstitialAd(mainActivity, true);
            } else if (mainActivity.getInterstitialAd() == null && !mainActivity.getIsAdLoading()) {
                Log.d("AdMob", "Sayac 9: reklam yok, safety-net yukleme");
                loadInterstitialAd(mainActivity, true);
            }
        }
        if (mainActivity.getClickCount() >= 8) {
            if (adIsValid(mainActivity)) {
                Log.d("AdMob", "Sayac 10: AdMob reklam gosteriliyor");
                showInterstitialAdWithHost(mainActivity);
            } else if (VpnHelperKt.isTvDevice(mainActivity2)) {
                Log.d("AdMob", "Sayac 10: TV cihazi, dahili promo gosteriliyor");
                showInternalPromoAd$default(mainActivity, false, 1, null);
            } else {
                Log.d("AdMob", "Sayac 10: Mobil cihazda AdMob hazir degil, askiya aliniyor ve yukleniyor");
                mainActivity.setAdPending$app_release(true);
                loadInterstitialAd(mainActivity, true);
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityAdsKt$onChannelPlayed$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityAds.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityAdsKt$onChannelPlayed$1", f = "MainActivityAds.kt", i = {}, l = {176, 177}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06011 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06011(Context context, Continuation<? super C06011> continuation) {
            super(2, continuation);
            this.$appContext = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06011(this.$appContext, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06011) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x003d, code lost:
        
            if (com.gunes.tv.TvHomeRefreshPersistenceKt.refreshRecentLiveChannelsFromStorage(r6, r5) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
            /*
                r5 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r5.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r6)
                goto L40
            L12:
                java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r6.<init>(r0)
                throw r6
            L1a:
                kotlin.ResultKt.throwOnFailure(r6)
                goto L2f
            L1e:
                kotlin.ResultKt.throwOnFailure(r6)
                r6 = r5
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r5.label = r3
                r3 = 300(0x12c, double:1.48E-321)
                java.lang.Object r6 = kotlinx.coroutines.DelayKt.delay(r3, r6)
                if (r6 != r0) goto L2f
                goto L3f
            L2f:
                android.content.Context r6 = r5.$appContext
                kotlin.jvm.internal.Intrinsics.checkNotNull(r6)
                r1 = r5
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r5.label = r2
                java.lang.Object r6 = com.gunes.tv.TvHomeRefreshPersistenceKt.refreshRecentLiveChannelsFromStorage(r6, r1)
                if (r6 != r0) goto L40
            L3f:
                return r0
            L40:
                kotlin.Unit r6 = kotlin.Unit.INSTANCE
                return r6
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityAdsKt.C06011.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static /* synthetic */ void showInternalPromoAd$default(MainActivity mainActivity, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        showInternalPromoAd(mainActivity, z);
    }

    public static final void showInternalPromoAd(final MainActivity mainActivity, final boolean z) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        mainActivity.getAdPrefs$app_release().edit().putLong("last_internal_promo_shown_at", System.currentTimeMillis()).apply();
        MainActivity mainActivity2 = mainActivity;
        View viewInflate = LayoutInflater.from(mainActivity2).inflate(R.layout.dialog_internal_promo_ad, (ViewGroup) null);
        final Button button = (Button) viewInflate.findViewById(R.id.btn_promo_subscribe);
        final Button button2 = (Button) viewInflate.findViewById(R.id.btn_promo_subscribe_yearly);
        Button button3 = (Button) viewInflate.findViewById(R.id.btn_promo_close);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.tv_promo_price_info);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity2).setView(viewInflate).setCancelable(true).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        BillingManager.queryAllSubscriptionPlans$default(BillingManager.INSTANCE.getInstance(mainActivity2), false, new Function1() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityAdsKt.showInternalPromoAd$lambda$0(mainActivity, button, button2, textView, (BillingManager.SubscriptionPlansInfo) obj);
            }
        }, 1, null);
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda7
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return MainActivityAdsKt.showInternalPromoAd$lambda$1(view, i, keyEvent);
            }
        };
        button.setOnKeyListener(onKeyListener);
        if (button2 != null) {
            button2.setOnKeyListener(onKeyListener);
        }
        button3.setOnKeyListener(onKeyListener);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityAdsKt.showInternalPromoAd$lambda$3(alertDialogCreate, z, mainActivity, view);
            }
        });
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivityAdsKt.showInternalPromoAd$lambda$4(alertDialogCreate, z, mainActivity, view);
                }
            });
        }
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityAdsKt.showInternalPromoAd$lambda$5(alertDialogCreate, z, mainActivity, view);
            }
        });
        alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MainActivityAdsKt.showInternalPromoAd$lambda$6(z, mainActivity, dialogInterface);
            }
        });
        alertDialogCreate.show();
        button.post(new Runnable() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                button.requestFocus();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInternalPromoAd$lambda$0(MainActivity mainActivity, Button button, Button button2, TextView textView, BillingManager.SubscriptionPlansInfo plans) {
        String str;
        String str2;
        Intrinsics.checkNotNullParameter(plans, "plans");
        String string = mainActivity.getString(R.string.promo_ad_button_subscribe_monthly);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        String string2 = mainActivity.getString(R.string.promo_ad_button_subscribe_yearly);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        String monthlyFormattedPrice = plans.getMonthlyFormattedPrice();
        if (monthlyFormattedPrice != null && !StringsKt.isBlank(monthlyFormattedPrice)) {
            str = string + " (" + plans.getMonthlyFormattedPrice() + ")";
        } else {
            str = string;
        }
        button.setText(str);
        if (button2 != null) {
            String yearlyFormattedPrice = plans.getYearlyFormattedPrice();
            if (yearlyFormattedPrice != null && !StringsKt.isBlank(yearlyFormattedPrice)) {
                str2 = string2 + " (" + plans.getYearlyFormattedPrice() + ")";
            } else {
                str2 = string2;
            }
            button2.setText(str2);
        }
        String monthlyFormattedPrice2 = plans.getMonthlyFormattedPrice();
        String str3 = null;
        if (monthlyFormattedPrice2 == null || StringsKt.isBlank(monthlyFormattedPrice2)) {
            monthlyFormattedPrice2 = null;
        }
        String yearlyFormattedPrice2 = plans.getYearlyFormattedPrice();
        if (yearlyFormattedPrice2 != null && !StringsKt.isBlank(yearlyFormattedPrice2)) {
            str3 = yearlyFormattedPrice2;
        }
        List listListOfNotNull = CollectionsKt.listOfNotNull((Object[]) new String[]{monthlyFormattedPrice2, str3});
        if (!listListOfNotNull.isEmpty()) {
            textView.setText(mainActivity.getString(R.string.promo_ad_price_format, new Object[]{CollectionsKt.joinToString$default(listListOfNotNull, "  •  ", null, null, 0, null, null, 62, null)}));
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean showInternalPromoAd$lambda$1(View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 1) {
            return false;
        }
        if (i != 23 && i != 66 && i != 160) {
            return false;
        }
        view.performClick();
        return true;
    }

    private static final void showInternalPromoAd$startSelectedSubscription(AlertDialog alertDialog, boolean z, final MainActivity mainActivity, BillingManager.SubscriptionPlan subscriptionPlan) {
        alertDialog.dismiss();
        if (z) {
            resetInterstitialCounterAfterShow(mainActivity);
        }
        BillingManager.INSTANCE.getInstance(mainActivity).launchSubscriptionFlow(mainActivity, subscriptionPlan, new Function2() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityAdsKt.showInternalPromoAd$startSelectedSubscription$lambda$2(mainActivity, ((Boolean) obj).booleanValue(), (String) obj2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showInternalPromoAd$startSelectedSubscription$lambda$2(MainActivity mainActivity, boolean z, String str) {
        if (str != null) {
            Toast.makeText(mainActivity, str, 1).show();
        }
        if (z) {
            mainActivity.setAdsDisabled$app_release(true);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInternalPromoAd$lambda$3(AlertDialog alertDialog, boolean z, MainActivity mainActivity, View view) {
        showInternalPromoAd$startSelectedSubscription(alertDialog, z, mainActivity, BillingManager.SubscriptionPlan.MONTHLY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInternalPromoAd$lambda$4(AlertDialog alertDialog, boolean z, MainActivity mainActivity, View view) {
        showInternalPromoAd$startSelectedSubscription(alertDialog, z, mainActivity, BillingManager.SubscriptionPlan.YEARLY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInternalPromoAd$lambda$5(AlertDialog alertDialog, boolean z, MainActivity mainActivity, View view) {
        alertDialog.dismiss();
        if (z) {
            resetInterstitialCounterAfterShow(mainActivity);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showInternalPromoAd$lambda$6(boolean z, MainActivity mainActivity, DialogInterface dialogInterface) {
        if (z) {
            resetInterstitialCounterAfterShow(mainActivity);
        }
    }

    public static final void maybeShowStartupInternalPromoAd(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        loadAdPreferences(mainActivity);
        if (mainActivity.getIsAdsDisabled()) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - mainActivity.getAdPrefs$app_release().getLong("last_internal_promo_shown_at", 0L);
        if (jCurrentTimeMillis >= STARTUP_PROMO_COOLDOWN_MS) {
            Log.d("Ads", "Açılış dahili promo gösteriliyor (10 saat cooldown yenileniyor)");
            showInternalPromoAd(mainActivity, false);
            return;
        }
        Log.d("Ads", "Açılış dahili promo cooldown aktif, gösterilmedi (kalan: " + ((STARTUP_PROMO_COOLDOWN_MS - jCurrentTimeMillis) / 60000) + " dk)");
    }

    public static final void showSupportAd(final MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (mainActivity.getRewardedAdForSupport() != null) {
            RewardedAd rewardedAdForSupport = mainActivity.getRewardedAdForSupport();
            if (rewardedAdForSupport != null) {
                rewardedAdForSupport.show(mainActivity, new OnUserEarnedRewardListener() { // from class: com.gunes.tv.MainActivityAdsKt$$ExternalSyntheticLambda0
                    @Override // com.google.android.gms.ads.OnUserEarnedRewardListener
                    public final void onUserEarnedReward(RewardItem rewardItem) {
                        MainActivityAdsKt.showSupportAd$lambda$0(mainActivity, rewardItem);
                    }
                });
                return;
            }
            return;
        }
        Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_rewarded_ad_not_ready), 0).show();
        loadRewardedAdForSupport(mainActivity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSupportAd$lambda$0(MainActivity mainActivity, RewardItem rewardItem) {
        Intrinsics.checkNotNullParameter(rewardItem, "<unused var>");
        mainActivity.getAdPrefs$app_release().edit().putBoolean("hasSupporterBadge", true).apply();
        Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_support_thanks), 1).show();
    }

    public static final void loadMobileAds(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        loadAdPreferences(mainActivity);
        if (mainActivity.getIsAdsDisabled()) {
            return;
        }
        if (mainActivity.getClickCount() >= 5 || mainActivity.getIsAdPending()) {
            loadInterstitialAd$default(mainActivity, false, 1, null);
        }
    }

    public static final void loadAdPreferences(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        mainActivity.setClickCount$app_release(RangesKt.coerceIn(mainActivity.getAdPrefs$app_release().getInt("clickCount", 0), 0, 8));
        mainActivity.setAdsDisabled$app_release(mainActivity.getAdPrefs$app_release().getBoolean("isAdsDisabled", false) || BillingManager.INSTANCE.isSubscribed(mainActivity));
    }

    public static final void saveClickCount(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        SharedPreferences.Editor editorEdit = mainActivity.getAdPrefs$app_release().edit();
        editorEdit.putInt("clickCount", mainActivity.getClickCount());
        editorEdit.apply();
    }

    public static /* synthetic */ void loadInterstitialAd$default(MainActivity mainActivity, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        loadInterstitialAd(mainActivity, z);
    }

    public static final void loadInterstitialAd(final MainActivity mainActivity, boolean z) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (mainActivity.getInterstitialAd() != null || mainActivity.getIsAdsDisabled() || mainActivity.getIsAdLoading()) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!z && jCurrentTimeMillis - lastInterstitialLoadAttemptAt < 5000) {
            Log.d("AdMob", "Interstitial yukleme cooldown aktif, istek atlanadi");
            return;
        }
        lastInterstitialLoadAttemptAt = jCurrentTimeMillis;
        mainActivity.setAdLoading$app_release(true);
        AdRequest adRequestBuild = new AdRequest.Builder().build();
        Intrinsics.checkNotNullExpressionValue(adRequestBuild, "build(...)");
        InterstitialAd.load(mainActivity, INTERSTITIAL_AD_UNIT_ID, adRequestBuild, new InterstitialAdLoadCallback() { // from class: com.gunes.tv.MainActivityAdsKt.loadInterstitialAd.1
            @Override // com.google.android.gms.ads.AdLoadCallback
            public void onAdLoaded(InterstitialAd ad) {
                Intrinsics.checkNotNullParameter(ad, "ad");
                mainActivity.setAdLoading$app_release(false);
                mainActivity.setInterstitialAd$app_release(ad);
                mainActivity.setAdLoadedAt$app_release(System.currentTimeMillis());
                Log.d("AdMob", "Interstitial yuklendi. Pending: " + mainActivity.getIsAdPending());
                if (mainActivity.getIsAdPending()) {
                    Log.d("AdMob", "Askidaki reklam yuklendi, hemen gosteriliyor");
                    MainActivityAdsKt.showInterstitialAdWithHost(mainActivity);
                }
            }

            @Override // com.google.android.gms.ads.AdLoadCallback
            public void onAdFailedToLoad(LoadAdError error) {
                Intrinsics.checkNotNullParameter(error, "error");
                mainActivity.setAdLoading$app_release(false);
                mainActivity.setInterstitialAd$app_release(null);
                mainActivity.setAdLoadedAt$app_release(0L);
                Log.d("AdMob", "Interstitial yuklenemedi: " + error.getMessage());
                if (mainActivity.getIsAdPending()) {
                    Log.d("AdMob", "Pending korunuyor, sonraki etkilesimde tekrar denenecek");
                }
            }
        });
    }

    public static final void loadRewardedAdForSupport(final MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (mainActivity.getRewardedAdForSupport() != null || mainActivity.getIsAdsDisabled() || isRewardedSupportLoading) {
            return;
        }
        isRewardedSupportLoading = true;
        AdRequest adRequestBuild = new AdRequest.Builder().build();
        Intrinsics.checkNotNullExpressionValue(adRequestBuild, "build(...)");
        RewardedAd.load(mainActivity, REWARDED_AD_UNIT_ID_FOR_SUPPORT, adRequestBuild, new RewardedAdLoadCallback() { // from class: com.gunes.tv.MainActivityAdsKt.loadRewardedAdForSupport.1
            @Override // com.google.android.gms.ads.AdLoadCallback
            public void onAdLoaded(RewardedAd ad) {
                Intrinsics.checkNotNullParameter(ad, "ad");
                MainActivityAdsKt.isRewardedSupportLoading = false;
                mainActivity.setRewardedAdForSupport$app_release(ad);
                RewardedAd rewardedAdForSupport = mainActivity.getRewardedAdForSupport();
                if (rewardedAdForSupport != null) {
                    final MainActivity mainActivity2 = mainActivity;
                    rewardedAdForSupport.setFullScreenContentCallback(new FullScreenContentCallback() { // from class: com.gunes.tv.MainActivityAdsKt$loadRewardedAdForSupport$1$onAdLoaded$1
                        @Override // com.google.android.gms.ads.FullScreenContentCallback
                        public void onAdShowedFullScreenContent() {
                        }

                        @Override // com.google.android.gms.ads.FullScreenContentCallback
                        public void onAdDismissedFullScreenContent() {
                            mainActivity2.setRewardedAdForSupport$app_release(null);
                            MainActivityAdsKt.loadRewardedAdForSupport(mainActivity2);
                        }

                        @Override // com.google.android.gms.ads.FullScreenContentCallback
                        public void onAdFailedToShowFullScreenContent(AdError adError) {
                            Intrinsics.checkNotNullParameter(adError, "adError");
                            mainActivity2.setRewardedAdForSupport$app_release(null);
                            MainActivityAdsKt.loadRewardedAdForSupport(mainActivity2);
                        }
                    });
                }
            }

            @Override // com.google.android.gms.ads.AdLoadCallback
            public void onAdFailedToLoad(LoadAdError error) {
                Intrinsics.checkNotNullParameter(error, "error");
                MainActivityAdsKt.isRewardedSupportLoading = false;
                mainActivity.setRewardedAdForSupport$app_release(null);
            }
        });
    }
}
