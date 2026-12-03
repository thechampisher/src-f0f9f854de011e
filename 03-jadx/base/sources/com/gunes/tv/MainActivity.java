package com.gunes.tv;

import android.app.UiModeManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Button;
import android.widget.Toast;
import androidx.activity.EdgeToEdge;
import androidx.activity.OnBackPressedCallback;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.viewmodel.CreationExtras;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import com.google.android.gms.ads.rewarded.RewardedAd;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.Gson;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0098\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010%\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0006*\u0002 \u0001\b\u0007\u0018\u0000 Þ\u00012\u00020\u0001:\u0004Ý\u0001Þ\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010¢\u0001\u001a\u00030£\u00012\n\u0010¤\u0001\u001a\u0005\u0018\u00010¥\u0001H\u0015J\u0014\u0010¦\u0001\u001a\u00030£\u00012\b\u0010§\u0001\u001a\u00030¨\u0001H\u0014J\u0013\u0010\u00ad\u0001\u001a\u00020)2\b\u0010®\u0001\u001a\u00030¯\u0001H\u0016J\u0013\u0010°\u0001\u001a\u00020)2\b\u0010®\u0001\u001a\u00030¯\u0001H\u0002J\u0014\u0010±\u0001\u001a\u00030£\u00012\b\u0010®\u0001\u001a\u00030¯\u0001H\u0002J\u0012\u0010²\u0001\u001a\u00020@2\u0007\u0010³\u0001\u001a\u00020<H\u0002J\u001e\u0010´\u0001\u001a\u00020)2\u0007\u0010µ\u0001\u001a\u00020<2\n\u0010®\u0001\u001a\u0005\u0018\u00010¯\u0001H\u0016J\u001e\u0010¶\u0001\u001a\u00020)2\u0007\u0010µ\u0001\u001a\u00020<2\n\u0010®\u0001\u001a\u0005\u0018\u00010¯\u0001H\u0016J\u001e\u0010·\u0001\u001a\u00020)2\u0007\u0010µ\u0001\u001a\u00020<2\n\u0010®\u0001\u001a\u0005\u0018\u00010¯\u0001H\u0016J\n\u0010¸\u0001\u001a\u00030£\u0001H\u0014J\n\u0010¹\u0001\u001a\u00030£\u0001H\u0014J\u001d\u0010º\u0001\u001a\u00030£\u00012\u0007\u0010»\u0001\u001a\u00020)2\b\u0010¼\u0001\u001a\u00030½\u0001H\u0016J\u0013\u0010¾\u0001\u001a\u00030£\u00012\u0007\u0010¿\u0001\u001a\u00020)H\u0016J\n\u0010À\u0001\u001a\u00030£\u0001H\u0014J\n\u0010Á\u0001\u001a\u00030£\u0001H\u0002J\n\u0010Â\u0001\u001a\u00030£\u0001H\u0002J\n\u0010Ã\u0001\u001a\u00030£\u0001H\u0002J\u001d\u0010Ä\u0001\u001a\u00020)2\u0007\u0010Å\u0001\u001a\u00020<2\t\b\u0002\u0010Æ\u0001\u001a\u00020)H\u0002J\n\u0010Ç\u0001\u001a\u00030£\u0001H\u0002J\u001a\u0010È\u0001\u001a\u00030£\u00012\b\u0010É\u0001\u001a\u00030ª\u0001H\u0000¢\u0006\u0003\bÊ\u0001J\u0016\u0010Ë\u0001\u001a\u00030£\u00012\f\b\u0002\u0010Ì\u0001\u001a\u0005\u0018\u00010Í\u0001J\b\u0010Î\u0001\u001a\u00030£\u0001J\b\u0010Ï\u0001\u001a\u00030£\u0001J\b\u0010Ð\u0001\u001a\u00030£\u0001J \u0010Ñ\u0001\u001a\u00030£\u00012\u000b\b\u0002\u0010Ò\u0001\u001a\u0004\u0018\u00010@2\t\b\u0002\u0010Æ\u0001\u001a\u00020)J\b\u0010Ó\u0001\u001a\u00030£\u0001JJ\u0010Ô\u0001\u001a\u00030£\u00012\u0007\u0010Õ\u0001\u001a\u00020@2\u000b\b\u0002\u0010Ö\u0001\u001a\u0004\u0018\u00010@2\u000b\b\u0002\u0010×\u0001\u001a\u0004\u0018\u00010@2\u0012\b\u0002\u0010Ø\u0001\u001a\u000b\u0012\u0005\u0012\u00030Ù\u0001\u0018\u00010r2\t\b\u0002\u0010Ú\u0001\u001a\u00020)J\u001a\u0010Û\u0001\u001a\u00030£\u00012\u0007\u0010Ü\u0001\u001a\u00020@2\u0007\u0010×\u0001\u001a\u00020@R\u001a\u0010\u0004\u001a\u00020\u0005X\u0080.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0080.¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000fR\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0012\u0010\u0013\"\u0004\b\u0014\u0010\u0015R\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0019\"\u0004\b\u001a\u0010\u001bR\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u001f\"\u0004\b \u0010!R\u001a\u0010\"\u001a\u00020#X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010%\"\u0004\b&\u0010'R$\u0010*\u001a\u00020)2\u0006\u0010(\u001a\u00020)8@@@X\u0080\u000e¢\u0006\f\u001a\u0004\b+\u0010,\"\u0004\b-\u0010.R\u001c\u0010/\u001a\u0004\u0018\u000100X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b1\u00102\"\u0004\b3\u00104R\u001a\u00105\u001a\u000206X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b7\u00108\"\u0004\b9\u0010:R\u0014\u0010;\u001a\u00020<X\u0080D¢\u0006\b\n\u0000\u001a\u0004\b=\u0010>R\u0014\u0010?\u001a\u00020@X\u0080D¢\u0006\b\n\u0000\u001a\u0004\bA\u0010BR\u0014\u0010C\u001a\u00020<X\u0080D¢\u0006\b\n\u0000\u001a\u0004\bD\u0010>R\u001a\u0010E\u001a\u00020)X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bF\u0010,\"\u0004\bG\u0010.R\u001a\u0010H\u001a\u00020IX\u0080.¢\u0006\u000e\n\u0000\u001a\u0004\bJ\u0010K\"\u0004\bL\u0010MR\u001c\u0010N\u001a\u0004\u0018\u00010OX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bP\u0010Q\"\u0004\bR\u0010SR\u001a\u0010T\u001a\u00020<X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bU\u0010>\"\u0004\bV\u0010WR\u001a\u0010X\u001a\u00020)X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bY\u0010,\"\u0004\bZ\u0010.R\u001a\u0010[\u001a\u00020)X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\\\u0010,\"\u0004\b]\u0010.R\u001a\u0010^\u001a\u00020_X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b`\u0010a\"\u0004\bb\u0010cR\u001c\u0010d\u001a\u0004\u0018\u00010eX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bf\u0010g\"\u0004\bh\u0010iR \u0010j\u001a\b\u0012\u0004\u0012\u00020l0kX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bm\u0010n\"\u0004\bo\u0010pR \u0010q\u001a\b\u0012\u0004\u0012\u00020s0rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bt\u0010n\"\u0004\bu\u0010pR\u001c\u0010v\u001a\u0004\u0018\u00010@X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bw\u0010B\"\u0004\bx\u0010yR\u000e\u0010z\u001a\u00020)X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010{\u001a\u00020|X\u0082.¢\u0006\u0002\n\u0000R\u001a\u0010}\u001a\u00020)X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b~\u0010,\"\u0004\b\u007f\u0010.R!\u0010\u0080\u0001\u001a\u00030\u0081\u00018BX\u0082\u0084\u0002¢\u0006\u0010\n\u0006\b\u0084\u0001\u0010\u0085\u0001\u001a\u0006\b\u0082\u0001\u0010\u0083\u0001R!\u0010\u0086\u0001\u001a\u00030\u0087\u00018@X\u0080\u0084\u0002¢\u0006\u0010\n\u0006\b\u008a\u0001\u0010\u0085\u0001\u001a\u0006\b\u0088\u0001\u0010\u0089\u0001R!\u0010\u008b\u0001\u001a\u00030\u008c\u00018@X\u0080\u0084\u0002¢\u0006\u0010\n\u0006\b\u008f\u0001\u0010\u0085\u0001\u001a\u0006\b\u008d\u0001\u0010\u008e\u0001R!\u0010\u0090\u0001\u001a\u00030\u0091\u00018@X\u0080\u0084\u0002¢\u0006\u0010\n\u0006\b\u0094\u0001\u0010\u0085\u0001\u001a\u0006\b\u0092\u0001\u0010\u0093\u0001R\u0016\u0010\u0095\u0001\u001a\u00020@X\u0080D¢\u0006\t\n\u0000\u001a\u0005\b\u0096\u0001\u0010BR\u0018\u0010\u0097\u0001\u001a\u00030\u0098\u0001X\u0080\u0004¢\u0006\n\n\u0000\u001a\u0006\b\u0099\u0001\u0010\u009a\u0001R$\u0010\u009b\u0001\u001a\u000f\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020@0\u009c\u0001X\u0080\u0004¢\u0006\n\n\u0000\u001a\u0006\b\u009d\u0001\u0010\u009e\u0001R\u0013\u0010\u009f\u0001\u001a\u00030 \u0001X\u0082\u0004¢\u0006\u0005\n\u0003\u0010¡\u0001R\u001a\u0010©\u0001\u001a\u0005\u0018\u00010ª\u00018@X\u0080\u0004¢\u0006\b\u001a\u0006\b«\u0001\u0010¬\u0001¨\u0006ß\u0001"}, d2 = {"Lcom/gunes/tv/MainActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "<init>", "()V", "bottomNavigation", "Lcom/gunes/tv/CustomBottomNavBar;", "getBottomNavigation$app_release", "()Lcom/gunes/tv/CustomBottomNavBar;", "setBottomNavigation$app_release", "(Lcom/gunes/tv/CustomBottomNavBar;)V", "drawerLayout", "Landroidx/drawerlayout/widget/DrawerLayout;", "getDrawerLayout$app_release", "()Landroidx/drawerlayout/widget/DrawerLayout;", "setDrawerLayout$app_release", "(Landroidx/drawerlayout/widget/DrawerLayout;)V", "drawerFavoriteAdapter", "Lcom/gunes/tv/DrawerFavoriteAdapter;", "getDrawerFavoriteAdapter$app_release", "()Lcom/gunes/tv/DrawerFavoriteAdapter;", "setDrawerFavoriteAdapter$app_release", "(Lcom/gunes/tv/DrawerFavoriteAdapter;)V", "drawerWatchlistAdapter", "Lcom/gunes/tv/DrawerWatchlistAdapter;", "getDrawerWatchlistAdapter$app_release", "()Lcom/gunes/tv/DrawerWatchlistAdapter;", "setDrawerWatchlistAdapter$app_release", "(Lcom/gunes/tv/DrawerWatchlistAdapter;)V", "drawerDownloadAdapter", "Lcom/gunes/tv/DrawerDownloadAdapter;", "getDrawerDownloadAdapter$app_release", "()Lcom/gunes/tv/DrawerDownloadAdapter;", "setDrawerDownloadAdapter$app_release", "(Lcom/gunes/tv/DrawerDownloadAdapter;)V", "drawerCurrentTab", "Lcom/gunes/tv/MainActivity$DrawerTab;", "getDrawerCurrentTab$app_release", "()Lcom/gunes/tv/MainActivity$DrawerTab;", "setDrawerCurrentTab$app_release", "(Lcom/gunes/tv/MainActivity$DrawerTab;)V", "value", "", "isDrawerFavoriteTab", "isDrawerFavoriteTab$app_release", "()Z", "setDrawerFavoriteTab$app_release", "(Z)V", "btnDrawerEditDone", "Landroid/widget/Button;", "getBtnDrawerEditDone$app_release", "()Landroid/widget/Button;", "setBtnDrawerEditDone$app_release", "(Landroid/widget/Button;)V", "playerBackgroundMode", "Lcom/gunes/tv/PlayerBackgroundMode;", "getPlayerBackgroundMode$app_release", "()Lcom/gunes/tv/PlayerBackgroundMode;", "setPlayerBackgroundMode$app_release", "(Lcom/gunes/tv/PlayerBackgroundMode;)V", "NOTIFICATION_ID", "", "getNOTIFICATION_ID$app_release", "()I", "CHANNEL_ID", "", "getCHANNEL_ID$app_release", "()Ljava/lang/String;", "REQUEST_CODE_POST_NOTIFICATIONS", "getREQUEST_CODE_POST_NOTIFICATIONS$app_release", "isAdsDisabled", "isAdsDisabled$app_release", "setAdsDisabled$app_release", "adPrefs", "Landroid/content/SharedPreferences;", "getAdPrefs$app_release", "()Landroid/content/SharedPreferences;", "setAdPrefs$app_release", "(Landroid/content/SharedPreferences;)V", "interstitialAd", "Lcom/google/android/gms/ads/interstitial/InterstitialAd;", "getInterstitialAd$app_release", "()Lcom/google/android/gms/ads/interstitial/InterstitialAd;", "setInterstitialAd$app_release", "(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V", "clickCount", "getClickCount$app_release", "setClickCount$app_release", "(I)V", "isAdPending", "isAdPending$app_release", "setAdPending$app_release", "isAdLoading", "isAdLoading$app_release", "setAdLoading$app_release", "adLoadedAt", "", "getAdLoadedAt$app_release", "()J", "setAdLoadedAt$app_release", "(J)V", "rewardedAdForSupport", "Lcom/google/android/gms/ads/rewarded/RewardedAd;", "getRewardedAdForSupport$app_release", "()Lcom/google/android/gms/ads/rewarded/RewardedAd;", "setRewardedAdForSupport$app_release", "(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V", "providers", "", "Lcom/gunes/tv/Provider;", "getProviders", "()Ljava/util/List;", "setProviders", "(Ljava/util/List;)V", "allChannels", "", "Lcom/gunes/tv/Channel;", "getAllChannels", "setAllChannels", "lastHandledExternalOpenIntentSignature", "getLastHandledExternalOpenIntentSignature$app_release", "setLastHandledExternalOpenIntentSignature$app_release", "(Ljava/lang/String;)V", "doubleBackToExitPressedOnce", "doubleBackToast", "Landroid/widget/Toast;", "drawerOpenedByLongBack", "getDrawerOpenedByLongBack$app_release", "setDrawerOpenedByLongBack$app_release", "backLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getBackLongPressHandler", "()Lcom/gunes/tv/RemoteLongPressHandler;", "backLongPressHandler$delegate", "Lkotlin/Lazy;", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel$app_release", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "vodDatabase", "Lcom/gunes/tv/VodDatabase;", "getVodDatabase$app_release", "()Lcom/gunes/tv/VodDatabase;", "vodDatabase$delegate", "liveChannelCacheDatabase", "Lcom/gunes/tv/LiveChannelCacheDatabase;", "getLiveChannelCacheDatabase$app_release", "()Lcom/gunes/tv/LiveChannelCacheDatabase;", "liveChannelCacheDatabase$delegate", "TAG", "getTAG$app_release", "gson", "Lcom/google/gson/Gson;", "getGson$app_release", "()Lcom/google/gson/Gson;", "dizipalEpisodeUrlCache", "", "getDizipalEpisodeUrlCache$app_release", "()Ljava/util/Map;", "vpnStateReceiver", "com/gunes/tv/MainActivity$vpnStateReceiver$1", "Lcom/gunes/tv/MainActivity$vpnStateReceiver$1;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onNewIntent", "intent", "Landroid/content/Intent;", "activeMainFragment", "Landroidx/fragment/app/Fragment;", "getActiveMainFragment$app_release", "()Landroidx/fragment/app/Fragment;", "dispatchKeyEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "handleGlobalRemoteShortcut", "logRemoteKeyEvent", "keyActionToString", "action", "onKeyDown", "keyCode", "onKeyLongPress", "onKeyUp", "onResume", "onUserLeaveHint", "onPictureInPictureModeChanged", "isInPictureInPictureMode", "newConfig", "Landroid/content/res/Configuration;", "onWindowFocusChanged", "hasFocus", "onDestroy", "setupImmersiveMode", "initializeViews", "setupBottomNavigation", "handleBottomNavigationSelection", "itemId", "forceReload", "applyBottomNavigationColors", "replaceFragment", "fragment", "replaceFragment$app_release", "openSettings", "restoreBackupUri", "Landroid/net/Uri;", "ensureTvFocus", "requestBottomNavFocus", "reloadHomeSections", "openWebBrowser", ImagesContract.URL, "openYouTubeHub", "openYouTubeVideo", "videoId", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "queue", "Lcom/gunes/tv/YouTubeQueueItem;", "isTrailer", "fetchAndPlayYouTubeLiveStream", "channelId", "DrawerTab", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MainActivity extends AppCompatActivity {
    private long adLoadedAt;
    public SharedPreferences adPrefs;
    public CustomBottomNavBar bottomNavigation;
    private Button btnDrawerEditDone;
    private int clickCount;
    private boolean doubleBackToExitPressedOnce;
    private Toast doubleBackToast;
    private DrawerDownloadAdapter drawerDownloadAdapter;
    private DrawerFavoriteAdapter drawerFavoriteAdapter;
    public DrawerLayout drawerLayout;
    private boolean drawerOpenedByLongBack;
    private DrawerWatchlistAdapter drawerWatchlistAdapter;
    private InterstitialAd interstitialAd;
    private boolean isAdLoading;
    private boolean isAdPending;
    private boolean isAdsDisabled;
    private String lastHandledExternalOpenIntentSignature;

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel;
    private RewardedAd rewardedAdForSupport;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private DrawerTab drawerCurrentTab = DrawerTab.FAVORITES;
    private PlayerBackgroundMode playerBackgroundMode = PlayerBackgroundMode.AUTO_PIP;
    private final int NOTIFICATION_ID = 1;
    private final String CHANNEL_ID = "playback_channel";
    private final int REQUEST_CODE_POST_NOTIFICATIONS = 1001;
    private List<Provider> providers = new ArrayList();
    private List<Channel> allChannels = CollectionsKt.emptyList();

    /* JADX INFO: renamed from: backLongPressHandler$delegate, reason: from kotlin metadata */
    private final Lazy backLongPressHandler = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda7
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivity.backLongPressHandler_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDatabase$delegate, reason: from kotlin metadata */
    private final Lazy vodDatabase = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda8
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivity.vodDatabase_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: liveChannelCacheDatabase$delegate, reason: from kotlin metadata */
    private final Lazy liveChannelCacheDatabase = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda9
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivity.liveChannelCacheDatabase_delegate$lambda$0(this.f$0);
        }
    });
    private final String TAG = "MainActivity";
    private final Gson gson = new Gson();
    private final Map<String, String> dizipalEpisodeUrlCache = new LinkedHashMap();
    private final MainActivity$vpnStateReceiver$1 vpnStateReceiver = new BroadcastReceiver() { // from class: com.gunes.tv.MainActivity$vpnStateReceiver$1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, VpnConstants.ACTION_VPN_STATE_CHANGED)) {
                Log.d(this.this$0.getTAG(), "VPN Durum Değişikliği Broadcast'i alındı.");
                boolean booleanExtra = intent.getBooleanExtra(VpnConstants.IS_VPN_ACTIVATED_KEY, false);
                Fragment fragmentFindFragmentById = this.this$0.getSupportFragmentManager().findFragmentById(R.id.main_content);
                if (fragmentFindFragmentById instanceof SettingsFragment) {
                    ((SettingsFragment) fragmentFindFragmentById).updateVpnSwitchState$app_release(booleanExtra);
                }
            }
        }
    };

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/MainActivity$DrawerTab;", "", "<init>", "(Ljava/lang/String;I)V", "FAVORITES", "WATCHLIST", "DOWNLOADS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum DrawerTab {
        FAVORITES,
        WATCHLIST,
        DOWNLOADS;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<DrawerTab> getEntries() {
            return $ENTRIES;
        }
    }

    private final void logRemoteKeyEvent(KeyEvent event) {
    }

    /* JADX WARN: Type inference failed for: r0v20, types: [com.gunes.tv.MainActivity$vpnStateReceiver$1] */
    public MainActivity() {
        final MainActivity mainActivity = this;
        final Function0 function0 = null;
        this.playerViewModel = new ViewModelLazy(Reflection.getOrCreateKotlinClass(PlayerViewModel.class), new Function0<ViewModelStore>() { // from class: com.gunes.tv.MainActivity$special$$inlined$viewModels$default$2
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelStore invoke() {
                return mainActivity.getViewModelStore();
            }
        }, new Function0<ViewModelProvider.Factory>() { // from class: com.gunes.tv.MainActivity$special$$inlined$viewModels$default$1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelProvider.Factory invoke() {
                return mainActivity.getDefaultViewModelProviderFactory();
            }
        }, new Function0<CreationExtras>() { // from class: com.gunes.tv.MainActivity$special$$inlined$viewModels$default$3
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final CreationExtras invoke() {
                CreationExtras creationExtras;
                Function0 function1 = function0;
                return (function1 == null || (creationExtras = (CreationExtras) function1.invoke()) == null) ? mainActivity.getDefaultViewModelCreationExtras() : creationExtras;
            }
        });
    }

    public static final /* synthetic */ void access$setDoubleBackToExitPressedOnce$p(MainActivity mainActivity, boolean z) {
        mainActivity.doubleBackToExitPressedOnce = z;
    }

    public final CustomBottomNavBar getBottomNavigation$app_release() {
        CustomBottomNavBar customBottomNavBar = this.bottomNavigation;
        if (customBottomNavBar != null) {
            return customBottomNavBar;
        }
        Intrinsics.throwUninitializedPropertyAccessException("bottomNavigation");
        return null;
    }

    public final void setBottomNavigation$app_release(CustomBottomNavBar customBottomNavBar) {
        Intrinsics.checkNotNullParameter(customBottomNavBar, "<set-?>");
        this.bottomNavigation = customBottomNavBar;
    }

    public final DrawerLayout getDrawerLayout$app_release() {
        DrawerLayout drawerLayout = this.drawerLayout;
        if (drawerLayout != null) {
            return drawerLayout;
        }
        Intrinsics.throwUninitializedPropertyAccessException("drawerLayout");
        return null;
    }

    public final void setDrawerLayout$app_release(DrawerLayout drawerLayout) {
        Intrinsics.checkNotNullParameter(drawerLayout, "<set-?>");
        this.drawerLayout = drawerLayout;
    }

    /* JADX INFO: renamed from: getDrawerFavoriteAdapter$app_release, reason: from getter */
    public final DrawerFavoriteAdapter getDrawerFavoriteAdapter() {
        return this.drawerFavoriteAdapter;
    }

    public final void setDrawerFavoriteAdapter$app_release(DrawerFavoriteAdapter drawerFavoriteAdapter) {
        this.drawerFavoriteAdapter = drawerFavoriteAdapter;
    }

    /* JADX INFO: renamed from: getDrawerWatchlistAdapter$app_release, reason: from getter */
    public final DrawerWatchlistAdapter getDrawerWatchlistAdapter() {
        return this.drawerWatchlistAdapter;
    }

    public final void setDrawerWatchlistAdapter$app_release(DrawerWatchlistAdapter drawerWatchlistAdapter) {
        this.drawerWatchlistAdapter = drawerWatchlistAdapter;
    }

    /* JADX INFO: renamed from: getDrawerDownloadAdapter$app_release, reason: from getter */
    public final DrawerDownloadAdapter getDrawerDownloadAdapter() {
        return this.drawerDownloadAdapter;
    }

    public final void setDrawerDownloadAdapter$app_release(DrawerDownloadAdapter drawerDownloadAdapter) {
        this.drawerDownloadAdapter = drawerDownloadAdapter;
    }

    /* JADX INFO: renamed from: getDrawerCurrentTab$app_release, reason: from getter */
    public final DrawerTab getDrawerCurrentTab() {
        return this.drawerCurrentTab;
    }

    public final void setDrawerCurrentTab$app_release(DrawerTab drawerTab) {
        Intrinsics.checkNotNullParameter(drawerTab, "<set-?>");
        this.drawerCurrentTab = drawerTab;
    }

    public final boolean isDrawerFavoriteTab$app_release() {
        return this.drawerCurrentTab == DrawerTab.FAVORITES;
    }

    public final void setDrawerFavoriteTab$app_release(boolean z) {
        if (z) {
            this.drawerCurrentTab = DrawerTab.FAVORITES;
        }
    }

    /* JADX INFO: renamed from: getBtnDrawerEditDone$app_release, reason: from getter */
    public final Button getBtnDrawerEditDone() {
        return this.btnDrawerEditDone;
    }

    public final void setBtnDrawerEditDone$app_release(Button button) {
        this.btnDrawerEditDone = button;
    }

    /* JADX INFO: renamed from: getPlayerBackgroundMode$app_release, reason: from getter */
    public final PlayerBackgroundMode getPlayerBackgroundMode() {
        return this.playerBackgroundMode;
    }

    public final void setPlayerBackgroundMode$app_release(PlayerBackgroundMode playerBackgroundMode) {
        Intrinsics.checkNotNullParameter(playerBackgroundMode, "<set-?>");
        this.playerBackgroundMode = playerBackgroundMode;
    }

    /* JADX INFO: renamed from: getNOTIFICATION_ID$app_release, reason: from getter */
    public final int getNOTIFICATION_ID() {
        return this.NOTIFICATION_ID;
    }

    /* JADX INFO: renamed from: getCHANNEL_ID$app_release, reason: from getter */
    public final String getCHANNEL_ID() {
        return this.CHANNEL_ID;
    }

    /* JADX INFO: renamed from: getREQUEST_CODE_POST_NOTIFICATIONS$app_release, reason: from getter */
    public final int getREQUEST_CODE_POST_NOTIFICATIONS() {
        return this.REQUEST_CODE_POST_NOTIFICATIONS;
    }

    /* JADX INFO: renamed from: isAdsDisabled$app_release, reason: from getter */
    public final boolean getIsAdsDisabled() {
        return this.isAdsDisabled;
    }

    public final void setAdsDisabled$app_release(boolean z) {
        this.isAdsDisabled = z;
    }

    public final SharedPreferences getAdPrefs$app_release() {
        SharedPreferences sharedPreferences = this.adPrefs;
        if (sharedPreferences != null) {
            return sharedPreferences;
        }
        Intrinsics.throwUninitializedPropertyAccessException("adPrefs");
        return null;
    }

    public final void setAdPrefs$app_release(SharedPreferences sharedPreferences) {
        Intrinsics.checkNotNullParameter(sharedPreferences, "<set-?>");
        this.adPrefs = sharedPreferences;
    }

    /* JADX INFO: renamed from: getInterstitialAd$app_release, reason: from getter */
    public final InterstitialAd getInterstitialAd() {
        return this.interstitialAd;
    }

    public final void setInterstitialAd$app_release(InterstitialAd interstitialAd) {
        this.interstitialAd = interstitialAd;
    }

    /* JADX INFO: renamed from: getClickCount$app_release, reason: from getter */
    public final int getClickCount() {
        return this.clickCount;
    }

    public final void setClickCount$app_release(int i) {
        this.clickCount = i;
    }

    /* JADX INFO: renamed from: isAdPending$app_release, reason: from getter */
    public final boolean getIsAdPending() {
        return this.isAdPending;
    }

    public final void setAdPending$app_release(boolean z) {
        this.isAdPending = z;
    }

    /* JADX INFO: renamed from: isAdLoading$app_release, reason: from getter */
    public final boolean getIsAdLoading() {
        return this.isAdLoading;
    }

    public final void setAdLoading$app_release(boolean z) {
        this.isAdLoading = z;
    }

    /* JADX INFO: renamed from: getAdLoadedAt$app_release, reason: from getter */
    public final long getAdLoadedAt() {
        return this.adLoadedAt;
    }

    public final void setAdLoadedAt$app_release(long j) {
        this.adLoadedAt = j;
    }

    /* JADX INFO: renamed from: getRewardedAdForSupport$app_release, reason: from getter */
    public final RewardedAd getRewardedAdForSupport() {
        return this.rewardedAdForSupport;
    }

    public final void setRewardedAdForSupport$app_release(RewardedAd rewardedAd) {
        this.rewardedAdForSupport = rewardedAd;
    }

    public final List<Provider> getProviders() {
        return this.providers;
    }

    public final void setProviders(List<Provider> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.providers = list;
    }

    public final List<Channel> getAllChannels() {
        return this.allChannels;
    }

    public final void setAllChannels(List<Channel> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.allChannels = list;
    }

    /* JADX INFO: renamed from: getLastHandledExternalOpenIntentSignature$app_release, reason: from getter */
    public final String getLastHandledExternalOpenIntentSignature() {
        return this.lastHandledExternalOpenIntentSignature;
    }

    public final void setLastHandledExternalOpenIntentSignature$app_release(String str) {
        this.lastHandledExternalOpenIntentSignature = str;
    }

    /* JADX INFO: renamed from: getDrawerOpenedByLongBack$app_release, reason: from getter */
    public final boolean getDrawerOpenedByLongBack() {
        return this.drawerOpenedByLongBack;
    }

    public final void setDrawerOpenedByLongBack$app_release(boolean z) {
        this.drawerOpenedByLongBack = z;
    }

    private final RemoteLongPressHandler getBackLongPressHandler() {
        return (RemoteLongPressHandler) this.backLongPressHandler.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final RemoteLongPressHandler backLongPressHandler_delegate$lambda$0(final MainActivity mainActivity) {
        View decorView = mainActivity.getWindow().getDecorView();
        Intrinsics.checkNotNullExpressionValue(decorView, "getDecorView(...)");
        return new RemoteLongPressHandler(decorView, SetsKt.setOf(4), new Function1() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivity.backLongPressHandler_delegate$lambda$0$0(this.f$0, ((Integer) obj).intValue());
            }
        }, 0L, 8, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit backLongPressHandler_delegate$lambda$0$0(MainActivity mainActivity, int i) {
        mainActivity.drawerOpenedByLongBack = true;
        MainActivityDrawerKt.openDrawer(mainActivity);
        return Unit.INSTANCE;
    }

    public final PlayerViewModel getPlayerViewModel$app_release() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDatabase vodDatabase_delegate$lambda$0(MainActivity mainActivity) {
        return VodDatabase.INSTANCE.getDatabase(mainActivity);
    }

    public final VodDatabase getVodDatabase$app_release() {
        return (VodDatabase) this.vodDatabase.getValue();
    }

    public final LiveChannelCacheDatabase getLiveChannelCacheDatabase$app_release() {
        return (LiveChannelCacheDatabase) this.liveChannelCacheDatabase.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LiveChannelCacheDatabase liveChannelCacheDatabase_delegate$lambda$0(MainActivity mainActivity) {
        return LiveChannelCacheDatabase.INSTANCE.getDatabase(mainActivity);
    }

    /* JADX INFO: renamed from: getTAG$app_release, reason: from getter */
    public final String getTAG() {
        return this.TAG;
    }

    /* JADX INFO: renamed from: getGson$app_release, reason: from getter */
    public final Gson getGson() {
        return this.gson;
    }

    public final Map<String, String> getDizipalEpisodeUrlCache$app_release() {
        return this.dizipalEpisodeUrlCache;
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/MainActivity$Companion;", "", "<init>", "()V", "isTvDevice", "", "context", "Landroid/content/Context;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isTvDevice(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            Object systemService = context.getSystemService("uimode");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.UiModeManager");
            return ((UiModeManager) systemService).getCurrentModeType() == 4;
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        MainActivity mainActivity = this;
        AppLanguageManager.INSTANCE.applyFromPrefs(mainActivity);
        GunesTvApp.INSTANCE.applyThemeFromPrefs(mainActivity);
        AppColorPaletteManager.INSTANCE.applyPalette(this);
        MainActivityProviderRepoKt.loadProviders(this);
        super.onCreate(savedInstanceState);
        requestWindowFeature(1);
        EdgeToEdge.enable$default(this, null, null, 3, null);
        if (Build.VERSION.SDK_INT >= 28) {
            getWindow().getAttributes().layoutInDisplayCutoutMode = 1;
        }
        setupImmersiveMode();
        getWindow().addFlags(128);
        setContentView(R.layout.activity_main);
        MainActivityNotificationKt.initNotificationChannel(this);
        VideoDownloadManager.INSTANCE.initNotificationChannel(mainActivity);
        MainActivityNotificationKt.requestPostNotificationsPermissionIfNeeded(this);
        Toast toastMakeText = Toast.makeText(mainActivity, getString(R.string.toast_press_back_again_to_exit), 0);
        Intrinsics.checkNotNullExpressionValue(toastMakeText, "makeText(...)");
        this.doubleBackToast = toastMakeText;
        SharedPreferences sharedPreferences = getSharedPreferences("AdPrefs", 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        setAdPrefs$app_release(sharedPreferences);
        ConsentHelperKt.initConsent(this);
        BillingManager.startConnection$default(BillingManager.INSTANCE.getInstance(mainActivity), null, 1, null);
        initializeViews();
        setupBottomNavigation();
        MainActivityDrawerKt.setupDrawer(this);
        ContextCompat.registerReceiver(mainActivity, this.vpnStateReceiver, new IntentFilter(VpnConstants.ACTION_VPN_STATE_CHANGED), 2);
        if (VpnHelperKt.isVpnActivatedInPrefs(mainActivity) && VpnHelperKt.getVpnControlAvailability(mainActivity) == VpnControlAvailability.READY) {
            Log.d(this.TAG, "Otomatik Başlatma: VPN tercihi AÇIK bulundu, bağlanılıyor...");
            VpnConnectionManager.bindVpn$default(VpnConnectionManager.INSTANCE, mainActivity, false, 2, null);
        } else if (VpnHelperKt.isVpnActivatedInPrefs(mainActivity)) {
            Log.w(this.TAG, "VPN tercihi açık ama Güneş DNS kontrol arayüzü erişilebilir değil. Yerel durum sıfırlanıyor.");
            VpnHelperKt.setVpnActivatedInPrefs(mainActivity, false);
        }
        try {
            startService(new Intent(this, (Class<?>) VpnLifecycleService.class));
            Log.d(this.TAG, "VpnLifecycleService başlatıldı.");
        } catch (Exception e) {
            Log.e(this.TAG, "VpnLifecycleService başlatılamadı.", e);
        }
        MainActivity mainActivity2 = this;
        getOnBackPressedDispatcher().addCallback(mainActivity2, new C05991());
        getSupportFragmentManager().addOnBackStackChangedListener(new FragmentManager.OnBackStackChangedListener() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda3
            @Override // androidx.fragment.app.FragmentManager.OnBackStackChangedListener
            public final void onBackStackChanged() {
                MainActivity.onCreate$lambda$0(this.f$0);
            }
        });
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity2), Dispatchers.getIO(), null, new AnonymousClass3(savedInstanceState, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivity$onCreate$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016¨\u0006\u0004"}, d2 = {"com/gunes/tv/MainActivity$onCreate$1", "Landroidx/activity/OnBackPressedCallback;", "handleOnBackPressed", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class C05991 extends OnBackPressedCallback {
        C05991() {
            super(true);
        }

        @Override // androidx.activity.OnBackPressedCallback
        public void handleOnBackPressed() {
            if (MainActivity.this.getDrawerLayout$app_release().isDrawerOpen(8388611)) {
                MainActivity.this.getDrawerLayout$app_release().closeDrawer(8388611);
                return;
            }
            Fragment activeMainFragment$app_release = MainActivity.this.getActiveMainFragment$app_release();
            if ((activeMainFragment$app_release instanceof PlayerFragment) || (activeMainFragment$app_release instanceof YouTubePlayerFragment) || (activeMainFragment$app_release instanceof YouTubeHubFragment) || (activeMainFragment$app_release instanceof VodDetailFragment) || (activeMainFragment$app_release instanceof SettingsFragment)) {
                if (MainActivity.this.getSupportFragmentManager().getBackStackEntryCount() > 0) {
                    MainActivity.this.getSupportFragmentManager().popBackStack();
                } else {
                    MainActivity.this.replaceFragment$app_release(new HomeFragment());
                    MainActivity.this.getBottomNavigation$app_release().setSelectedItemId(R.id.nav_home);
                }
                MainActivity.this.ensureTvFocus();
                return;
            }
            if (MainActivity.this.getSupportFragmentManager().getBackStackEntryCount() <= 0) {
                Toast toast = null;
                if (MainActivity.this.doubleBackToExitPressedOnce) {
                    MainActivity.this.doubleBackToExitPressedOnce = false;
                    Toast toast2 = MainActivity.this.doubleBackToast;
                    if (toast2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("doubleBackToast");
                    } else {
                        toast = toast2;
                    }
                    toast.cancel();
                    if (MainActivity.INSTANCE.isTvDevice(MainActivity.this)) {
                        GhostGeckoRuntimeManager.INSTANCE.shutdown();
                    }
                    MainActivity.this.finishAffinity();
                    return;
                }
                MainActivity.this.doubleBackToExitPressedOnce = true;
                Toast toast3 = MainActivity.this.doubleBackToast;
                if (toast3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("doubleBackToast");
                } else {
                    toast = toast3;
                }
                toast.show();
                Handler handler = new Handler(Looper.getMainLooper());
                final MainActivity mainActivity = MainActivity.this;
                handler.postDelayed(new Runnable() { // from class: com.gunes.tv.MainActivity$onCreate$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.access$setDoubleBackToExitPressedOnce$p(mainActivity, false);
                    }
                }, 2000L);
                return;
            }
            MainActivity.this.getSupportFragmentManager().popBackStack();
            MainActivity.this.ensureTvFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(MainActivity mainActivity) {
        if (INSTANCE.isTvDevice(mainActivity)) {
            mainActivity.ensureTvFocus();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivity$onCreate$3, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivity$onCreate$3", f = "MainActivity.kt", i = {}, l = {235}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Bundle $savedInstanceState;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Bundle bundle, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$savedInstanceState = bundle;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MainActivity.this.new AnonymousClass3(this.$savedInstanceState, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivity$onCreate$3$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivity$onCreate$3$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Bundle $savedInstanceState;
            int label;
            final /* synthetic */ MainActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(MainActivity mainActivity, Bundle bundle, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = mainActivity;
                this.$savedInstanceState = bundle;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, this.$savedInstanceState, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Uri data;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                MainActivityAppUpdateKt.checkAppVersion(this.this$0);
                MainActivityDeviceCompatibilityKt.checkDeviceCompatibilityWarningIfNeeded(this.this$0);
                if (this.$savedInstanceState == null) {
                    this.this$0.replaceFragment$app_release(new HomeFragment());
                    this.this$0.getBottomNavigation$app_release().setSelectedItemId(R.id.nav_home);
                    Intent intent = this.this$0.getIntent();
                    if (!Intrinsics.areEqual((intent == null || (data = intent.getData()) == null) ? null : data.getScheme(), "gunestv")) {
                        View decorView = this.this$0.getWindow().getDecorView();
                        final MainActivity mainActivity = this.this$0;
                        decorView.postDelayed(new Runnable() { // from class: com.gunes.tv.MainActivity$onCreate$3$1$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                MainActivityAdsKt.maybeShowStartupInternalPromoAd(mainActivity);
                            }
                        }, 1500L);
                    }
                }
                if (MainActivity.INSTANCE.isTvDevice(this.this$0)) {
                    MainActivityTvHomeKt.requestPreviewChannelApprovalIfNeeded(this.this$0);
                    MainActivityTvHomeKt.refreshWatchNext(this.this$0);
                }
                MainActivity mainActivity2 = this.this$0;
                MainActivityDeepLinkKt.handleDeepLinkIntent(mainActivity2, mainActivity2.getIntent());
                MainActivity mainActivity3 = this.this$0;
                MainActivityAnnouncementKt.handleAnnouncementIntent(mainActivity3, mainActivity3.getIntent());
                return Unit.INSTANCE;
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new AnonymousClass1(MainActivity.this, this.$savedInstanceState, null), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        Intrinsics.checkNotNullParameter(intent, "intent");
        super.onNewIntent(intent);
        setIntent(intent);
        MainActivityDeepLinkKt.handleDeepLinkIntent(this, intent);
        MainActivityAnnouncementKt.handleAnnouncementIntent(this, intent);
    }

    public final Fragment getActiveMainFragment$app_release() {
        Fragment fragmentPrevious;
        View view;
        List<Fragment> fragments = getSupportFragmentManager().getFragments();
        Intrinsics.checkNotNullExpressionValue(fragments, "getFragments(...)");
        ListIterator<Fragment> listIterator = fragments.listIterator(fragments.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                fragmentPrevious = null;
                break;
            }
            fragmentPrevious = listIterator.previous();
            Fragment fragment = fragmentPrevious;
            if (fragment.isAdded() && !fragment.isHidden() && (view = fragment.getView()) != null && view.getVisibility() == 0 && (!(fragment instanceof YouTubePlayerFragment) || !((YouTubePlayerFragment) fragment).getIsMiniPlayerMode())) {
                break;
            }
        }
        Fragment fragment2 = fragmentPrevious;
        return fragment2 == null ? getSupportFragmentManager().findFragmentById(R.id.main_content) : fragment2;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.core.app.ComponentActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        logRemoteKeyEvent(event);
        if (handleGlobalRemoteShortcut(event)) {
            return true;
        }
        if (getDrawerLayout$app_release().isDrawerOpen(8388611) || getDrawerLayout$app_release().isDrawerVisible(8388611)) {
            if (event.getKeyCode() == 4) {
                if (event.getAction() == 1) {
                    if (this.drawerOpenedByLongBack) {
                        this.drawerOpenedByLongBack = false;
                        return true;
                    }
                    MainActivityDrawerKt.closeDrawer(this);
                }
                return true;
            }
            return super.dispatchKeyEvent(event);
        }
        Fragment activeMainFragment$app_release = getActiveMainFragment$app_release();
        if ((activeMainFragment$app_release instanceof YouTubePlayerFragment) && ((YouTubePlayerFragment) activeMainFragment$app_release).handleRemoteKeyEvent(event)) {
            return true;
        }
        if ((activeMainFragment$app_release instanceof WebBrowserFragment) && ((WebBrowserFragment) activeMainFragment$app_release).handleRemoteKeyEvent(event)) {
            return true;
        }
        if ((activeMainFragment$app_release instanceof PlayerFragment) && PlayerFragmentChannelsKt.handleRemoteKeyEvent((PlayerFragment) activeMainFragment$app_release, event)) {
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    private final boolean handleGlobalRemoteShortcut(KeyEvent event) {
        if (event.getKeyCode() != 82 && event.getKeyCode() != 256) {
            return false;
        }
        int action = event.getAction();
        if (action == 0) {
            if (event.getRepeatCount() == 0 && !getDrawerLayout$app_release().isDrawerOpen(8388611)) {
                MainActivityDrawerKt.openDrawer(this);
            }
            return true;
        }
        if (action != 1) {
            return false;
        }
        if (!getDrawerLayout$app_release().isDrawerOpen(8388611)) {
            MainActivityDrawerKt.openDrawer(this);
        }
        return true;
    }

    private final String keyActionToString(int action) {
        if (action == 0) {
            return "DOWN";
        }
        if (action == 1) {
            return "UP";
        }
        return String.valueOf(action);
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x0047, code lost:
    
        if (r7 != 273) goto L35;
     */
    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean onKeyDown(int r7, android.view.KeyEvent r8) {
        /*
            r6 = this;
            r0 = 4
            r1 = 1
            if (r7 != r0) goto L26
            androidx.drawerlayout.widget.DrawerLayout r0 = r6.getDrawerLayout$app_release()
            r2 = 8388611(0x800003, float:1.1754948E-38)
            boolean r0 = r0.isDrawerOpen(r2)
            if (r0 != 0) goto L25
            androidx.drawerlayout.widget.DrawerLayout r0 = r6.getDrawerLayout$app_release()
            boolean r0 = r0.isDrawerVisible(r2)
            if (r0 == 0) goto L1c
            goto L25
        L1c:
            if (r8 == 0) goto L25
            com.gunes.tv.RemoteLongPressHandler r0 = r6.getBackLongPressHandler()
            r0.handle(r7, r8)
        L25:
            return r1
        L26:
            androidx.fragment.app.Fragment r0 = r6.getActiveMainFragment$app_release()
            boolean r2 = r0 instanceof com.gunes.tv.PlayerFragment
            if (r2 == 0) goto L62
            r2 = 87
            r3 = 0
            r4 = 3
            r5 = 0
            if (r7 == r2) goto L5c
            r2 = 88
            if (r7 == r2) goto L56
            r2 = 166(0xa6, float:2.33E-43)
            if (r7 == r2) goto L50
            r2 = 167(0xa7, float:2.34E-43)
            if (r7 == r2) goto L4a
            r2 = 272(0x110, float:3.81E-43)
            if (r7 == r2) goto L5c
            r2 = 273(0x111, float:3.83E-43)
            if (r7 == r2) goto L56
            goto L62
        L4a:
            com.gunes.tv.PlayerFragment r0 = (com.gunes.tv.PlayerFragment) r0
            com.gunes.tv.PlayerFragmentChannelsKt.playPreviousChannel$default(r0, r5, r5, r4, r3)
            return r1
        L50:
            com.gunes.tv.PlayerFragment r0 = (com.gunes.tv.PlayerFragment) r0
            com.gunes.tv.PlayerFragmentChannelsKt.playNextChannel$default(r0, r5, r5, r4, r3)
            return r1
        L56:
            com.gunes.tv.PlayerFragment r0 = (com.gunes.tv.PlayerFragment) r0
            com.gunes.tv.PlayerFragmentChannelsKt.playPreviousChannel$default(r0, r5, r5, r4, r3)
            return r1
        L5c:
            com.gunes.tv.PlayerFragment r0 = (com.gunes.tv.PlayerFragment) r0
            com.gunes.tv.PlayerFragmentChannelsKt.playNextChannel$default(r0, r5, r5, r4, r3)
            return r1
        L62:
            boolean r7 = super.onKeyDown(r7, r8)
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivity.onKeyDown(int, android.view.KeyEvent):boolean");
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int keyCode, KeyEvent event) {
        if (getDrawerLayout$app_release().isDrawerOpen(8388611) || getDrawerLayout$app_release().isDrawerVisible(8388611) || getBackLongPressHandler().forceLongPress(keyCode)) {
            return true;
        }
        return super.onKeyLongPress(keyCode, event);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        if (keyCode == 4) {
            if (getDrawerLayout$app_release().isDrawerOpen(8388611) || getDrawerLayout$app_release().isDrawerVisible(8388611)) {
                if (this.drawerOpenedByLongBack) {
                    this.drawerOpenedByLongBack = false;
                    return true;
                }
                MainActivityDrawerKt.closeDrawer(this);
                return true;
            }
            if ((event == null || !getBackLongPressHandler().handle(keyCode, event)) && event != null && !event.isCanceled()) {
                getOnBackPressedDispatcher().onBackPressed();
            }
            return true;
        }
        return super.onKeyUp(keyCode, event);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        MainActivity mainActivity = this;
        if (INSTANCE.isTvDevice(mainActivity)) {
            MainActivityTvHomeKt.requestPreviewChannelApprovalIfNeeded(this);
            MainActivityTvHomeKt.refreshWatchNext(this);
        }
        BillingManager.INSTANCE.getInstance(mainActivity).checkSubscriptionStatus(new Function1() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivity.onResume$lambda$0(this.f$0, ((Boolean) obj).booleanValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onResume$lambda$0(MainActivity mainActivity, boolean z) {
        mainActivity.isAdsDisabled = z;
        return Unit.INSTANCE;
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onUserLeaveHint() {
        super.onUserLeaveHint();
        if (INSTANCE.isTvDevice(this)) {
            return;
        }
        MainActivityPictureInPictureKt.enterPlayerPictureInPictureIfNeeded$default(this, false, 1, null);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onPictureInPictureModeChanged(boolean isInPictureInPictureMode, Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig);
        MainActivityPictureInPictureKt.handlePlayerPictureInPictureModeChanged(this, isInPictureInPictureMode);
        if (isInPictureInPictureMode) {
            return;
        }
        setupImmersiveMode();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            setupImmersiveMode();
            if (INSTANCE.isTvDevice(this)) {
                ensureTvFocus();
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        getBackLongPressHandler().cancel();
        try {
            unregisterReceiver(this.vpnStateReceiver);
        } catch (Exception e) {
            Log.e(this.TAG, "VPN State Broadcast Receiver kaydı silinirken hata.", e);
        }
        MainActivity mainActivity = this;
        VpnConnectionManager.unbindVpn$default(VpnConnectionManager.INSTANCE, mainActivity, false, 2, null);
        try {
            stopService(new Intent(this, (Class<?>) VpnLifecycleService.class));
        } catch (Exception e2) {
            Log.e(this.TAG, "VpnLifecycleService durdurulurken hata.", e2);
        }
        stopService(new Intent(mainActivity, (Class<?>) PlayerService.class));
        super.onDestroy();
    }

    private final void setupImmersiveMode() {
        WindowInsetsControllerCompat insetsController = WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView());
        Intrinsics.checkNotNullExpressionValue(insetsController, "getInsetsController(...)");
        insetsController.hide(WindowInsetsCompat.Type.systemBars());
        insetsController.setSystemBarsBehavior(2);
    }

    private final void initializeViews() {
        View viewFindViewById = findViewById(R.id.bottom_navigation);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        setBottomNavigation$app_release((CustomBottomNavBar) viewFindViewById);
        View viewFindViewById2 = findViewById(R.id.drawer_layout);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        setDrawerLayout$app_release((DrawerLayout) viewFindViewById2);
        ViewCompat.setOnApplyWindowInsetsListener(getBottomNavigation$app_release(), new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda10
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return MainActivity.initializeViews$lambda$0(view, windowInsetsCompat);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat initializeViews$lambda$0(View view, WindowInsetsCompat insets) {
        Intrinsics.checkNotNullParameter(view, "view");
        Intrinsics.checkNotNullParameter(insets, "insets");
        Insets insets2 = insets.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.navigationBars());
        Intrinsics.checkNotNullExpressionValue(insets2, "getInsets(...)");
        view.setPadding(0, 0, 0, insets2.bottom);
        return insets;
    }

    private final void setupBottomNavigation() {
        applyBottomNavigationColors();
        getBottomNavigation$app_release().setOnItemSelectedListener(new Function1() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(MainActivity.setupBottomNavigation$lambda$0(this.f$0, ((Integer) obj).intValue()));
            }
        });
        getBottomNavigation$app_release().setOnItemReselectedListener(new Function1() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivity.setupBottomNavigation$lambda$1(this.f$0, ((Integer) obj).intValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupBottomNavigation$lambda$0(MainActivity mainActivity, int i) {
        return handleBottomNavigationSelection$default(mainActivity, i, false, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupBottomNavigation$lambda$1(MainActivity mainActivity, int i) {
        mainActivity.handleBottomNavigationSelection(i, true);
        return Unit.INSTANCE;
    }

    static /* synthetic */ boolean handleBottomNavigationSelection$default(MainActivity mainActivity, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return mainActivity.handleBottomNavigationSelection(i, z);
    }

    private final boolean handleBottomNavigationSelection(int itemId, boolean forceReload) {
        SettingsFragment settingsFragment;
        Fragment fragmentFindFragmentById = getSupportFragmentManager().findFragmentById(R.id.main_content);
        if (itemId == R.id.nav_home) {
            if (!forceReload && (fragmentFindFragmentById instanceof HomeFragment)) {
                return true;
            }
            settingsFragment = new HomeFragment();
        } else if (itemId == R.id.nav_live_tv) {
            if (!forceReload && (fragmentFindFragmentById instanceof LiveTvFragment)) {
                return true;
            }
            settingsFragment = new LiveTvFragment();
        } else if (itemId == R.id.nav_radio) {
            if (!forceReload && (fragmentFindFragmentById instanceof RadioFragment)) {
                return true;
            }
            settingsFragment = new RadioFragment();
        } else if (itemId == R.id.nav_movies_series) {
            if (!forceReload && (fragmentFindFragmentById instanceof MoviesSeriesFragment)) {
                return true;
            }
            settingsFragment = new MoviesSeriesFragment();
        } else if (itemId == R.id.nav_web) {
            if (!forceReload && (fragmentFindFragmentById instanceof WebBrowserFragment)) {
                return true;
            }
            settingsFragment = WebBrowserFragment.Companion.newInstance$default(WebBrowserFragment.INSTANCE, forceReload, null, null, 0, null, null, null, null, null, null, null, 2046, null);
        } else {
            if (itemId != R.id.nav_settings) {
                return false;
            }
            if (!forceReload && (fragmentFindFragmentById instanceof SettingsFragment)) {
                return true;
            }
            settingsFragment = new SettingsFragment();
        }
        replaceFragment$app_release(settingsFragment);
        return true;
    }

    private final void applyBottomNavigationColors() {
        MainActivity mainActivity = this;
        int iBottomNavActiveText = AppColors.INSTANCE.bottomNavActiveText(mainActivity);
        int iBottomNavFocus = AppColors.INSTANCE.bottomNavFocus(mainActivity);
        ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{android.R.attr.state_focused}, new int[0]}, new int[]{iBottomNavActiveText, iBottomNavFocus, AppColors.INSTANCE.bottomNavInactiveText(mainActivity)});
        getBottomNavigation$app_release().setItemTextColor(colorStateList);
        getBottomNavigation$app_release().setItemIconTintList(colorStateList);
        getBottomNavigation$app_release().setItemRippleColor(ColorStateList.valueOf(iBottomNavFocus));
        getBottomNavigation$app_release().setItemActiveIndicatorColor(AppColorCustomizationPrefs.INSTANCE.hasColor(mainActivity, AppColorCustomizationCatalog.BOTTOM_NAV_FOCUS) ? ColorStateList.valueOf(iBottomNavFocus) : null);
        getBottomNavigation$app_release().setBackgroundColor(AppColors.INSTANCE.surface(mainActivity));
    }

    public final void replaceFragment$app_release(Fragment fragment) {
        Intrinsics.checkNotNullParameter(fragment, "fragment");
        getSupportFragmentManager().beginTransaction().replace(R.id.main_content, fragment).commitAllowingStateLoss();
    }

    public static /* synthetic */ void openSettings$default(MainActivity mainActivity, Uri uri, int i, Object obj) {
        if ((i & 1) != 0) {
            uri = null;
        }
        mainActivity.openSettings(uri);
    }

    public final void openSettings(Uri restoreBackupUri) {
        SettingsFragment settingsFragment;
        Fragment fragmentFindFragmentById = getSupportFragmentManager().findFragmentById(R.id.main_content);
        if ((fragmentFindFragmentById instanceof SettingsFragment) && restoreBackupUri != null) {
            ((SettingsFragment) fragmentFindFragmentById).startImportFromUri(restoreBackupUri);
            return;
        }
        if (restoreBackupUri != null) {
            settingsFragment = SettingsFragment.INSTANCE.newInstance(restoreBackupUri);
        } else {
            settingsFragment = new SettingsFragment();
        }
        getSupportFragmentManager().beginTransaction().replace(R.id.main_content, settingsFragment).addToBackStack("settings").commitAllowingStateLoss();
    }

    public final void ensureTvFocus() {
        if (INSTANCE.isTvDevice(this)) {
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.ensureTvFocus$lambda$0(this.f$0);
                }
            }, 150L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ensureTvFocus$lambda$0(MainActivity mainActivity) {
        View viewFindViewById;
        CustomBottomNavBar customBottomNavBarFocusSearch;
        if (mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        View currentFocus = mainActivity.getCurrentFocus();
        if (currentFocus != null && currentFocus.isAttachedToWindow() && currentFocus.isShown()) {
            return;
        }
        Fragment activeMainFragment$app_release = mainActivity.getActiveMainFragment$app_release();
        if (activeMainFragment$app_release == null || (viewFindViewById = activeMainFragment$app_release.getView()) == null) {
            viewFindViewById = mainActivity.findViewById(R.id.main_content);
        }
        if (viewFindViewById == null || (customBottomNavBarFocusSearch = viewFindViewById.findFocus()) == null) {
            customBottomNavBarFocusSearch = viewFindViewById != null ? viewFindViewById.focusSearch(130) : null;
            if (customBottomNavBarFocusSearch == null && (customBottomNavBarFocusSearch = mainActivity.getBottomNavigation$app_release().findViewById(mainActivity.getBottomNavigation$app_release().getSelectedItemId())) == null) {
                customBottomNavBarFocusSearch = mainActivity.getBottomNavigation$app_release();
            }
        }
        if (customBottomNavBarFocusSearch != null) {
            customBottomNavBarFocusSearch.requestFocus();
        }
    }

    public final void requestBottomNavFocus() {
        final Function0 function0 = new Function0() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivity.requestBottomNavFocus$lambda$0(this.f$0);
            }
        };
        if (getBottomNavigation$app_release().isLaidOut() && getBottomNavigation$app_release().getVisibility() == 0) {
            function0.invoke();
        } else {
            getBottomNavigation$app_release().post(new Runnable() { // from class: com.gunes.tv.MainActivity$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    function0.invoke();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit requestBottomNavFocus$lambda$0(MainActivity mainActivity) {
        View viewFindViewById = mainActivity.getBottomNavigation$app_release().findViewById(mainActivity.getBottomNavigation$app_release().getSelectedItemId());
        if (viewFindViewById == null || !viewFindViewById.requestFocus()) {
            mainActivity.getBottomNavigation$app_release().requestFocus();
        }
        return Unit.INSTANCE;
    }

    public final void reloadHomeSections() {
        Fragment fragmentFindFragmentById = getSupportFragmentManager().findFragmentById(R.id.main_content);
        HomeFragment homeFragment = fragmentFindFragmentById instanceof HomeFragment ? (HomeFragment) fragmentFindFragmentById : null;
        if (homeFragment != null) {
            homeFragment.refreshSections();
        }
    }

    public static /* synthetic */ void openWebBrowser$default(MainActivity mainActivity, String str, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        mainActivity.openWebBrowser(str, z);
    }

    public final void openWebBrowser(String url, boolean forceReload) {
        WebBrowserFragment webBrowserFragmentNewInstance$default = WebBrowserFragment.Companion.newInstance$default(WebBrowserFragment.INSTANCE, forceReload, url, null, 0, null, null, null, null, null, null, null, 2044, null);
        getBottomNavigation$app_release().setSelectedItemId(R.id.nav_web);
        replaceFragment$app_release(webBrowserFragmentNewInstance$default);
    }

    public final void openYouTubeHub() {
        Fragment fragmentFindFragmentByTag = getSupportFragmentManager().findFragmentByTag(YouTubeHubFragment.FRAGMENT_TAG);
        if (fragmentFindFragmentByTag instanceof YouTubeHubFragment) {
            YouTubeHubFragment youTubeHubFragment = (YouTubeHubFragment) fragmentFindFragmentByTag;
            if (youTubeHubFragment.isAdded() && !youTubeHubFragment.isHidden()) {
                return;
            }
        }
        View currentFocus = getCurrentFocus();
        if (currentFocus != null) {
            currentFocus.clearFocus();
        }
        FragmentTransaction fragmentTransactionBeginTransaction = getSupportFragmentManager().beginTransaction();
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction, "beginTransaction(...)");
        Fragment activeMainFragment$app_release = getActiveMainFragment$app_release();
        if (activeMainFragment$app_release != null && !(activeMainFragment$app_release instanceof YouTubeHubFragment)) {
            fragmentTransactionBeginTransaction.hide(activeMainFragment$app_release);
        }
        fragmentTransactionBeginTransaction.add(R.id.main_content, YouTubeHubFragment.Companion.newInstance(), YouTubeHubFragment.FRAGMENT_TAG).addToBackStack(YouTubeHubFragment.FRAGMENT_TAG).commitAllowingStateLoss();
        ensureTvFocus();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void openYouTubeVideo$default(MainActivity mainActivity, String str, String str2, String str3, List list, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        if ((i & 8) != 0) {
            list = null;
        }
        if ((i & 16) != 0) {
            z = false;
        }
        mainActivity.openYouTubeVideo(str, str2, str3, list, z);
    }

    public final void openYouTubeVideo(String videoId, String title, String channelName, List<YouTubeQueueItem> queue, boolean isTrailer) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(videoId);
        if (strExtractVideoId == null) {
            strExtractVideoId = StringsKt.trim((CharSequence) videoId).toString();
        }
        String str = strExtractVideoId;
        if (StringsKt.isBlank(str)) {
            return;
        }
        View currentFocus = getCurrentFocus();
        if (currentFocus != null) {
            currentFocus.clearFocus();
        }
        Fragment fragmentFindFragmentByTag = getSupportFragmentManager().findFragmentByTag(YouTubePlayerFragment.FRAGMENT_TAG);
        YouTubePlayerFragment youTubePlayerFragment = fragmentFindFragmentByTag instanceof YouTubePlayerFragment ? (YouTubePlayerFragment) fragmentFindFragmentByTag : null;
        if (youTubePlayerFragment != null && youTubePlayerFragment.isAdded() && youTubePlayerFragment.getView() != null) {
            youTubePlayerFragment.playVideo(str, title, channelName, queue, isTrailer);
        } else {
            getSupportFragmentManager().beginTransaction().add(R.id.main_content, YouTubePlayerFragment.INSTANCE.newInstance(str, title, channelName, queue != null ? new ArrayList<>(queue) : null, isTrailer), YouTubePlayerFragment.FRAGMENT_TAG).addToBackStack("web_youtube_player").commitAllowingStateLoss();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1", f = "MainActivity.kt", i = {1, 1, 1, 1, 2, 2, 2, 3, 4}, l = {673, 679, 687, 696, TypedValues.TransitionType.TYPE_FROM}, m = "invokeSuspend", n = {"responseBody", "jsonResponse", FirebaseAnalytics.Param.ITEMS, "videoId", "responseBody", "jsonResponse", FirebaseAnalytics.Param.ITEMS, "responseBody", "e"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$0", "L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $apiUrl;
        final /* synthetic */ String $channelName;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, String str2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$apiUrl = str;
            this.$channelName = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MainActivity.this.new AnonymousClass1(this.$apiUrl, this.$channelName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:47:0x015a, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivity.AnonymousClass1.AnonymousClass4(r14.this$0, r0, null), r14) == r1) goto L48;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) {
            /*
                Method dump skipped, instruction units count: 352
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivity.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01431 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Integer>, Object> {
            final /* synthetic */ String $channelName;
            final /* synthetic */ String $videoId;
            int label;
            final /* synthetic */ MainActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01431(String str, String str2, MainActivity mainActivity, Continuation<? super C01431> continuation) {
                super(2, continuation);
                this.$videoId = str;
                this.$channelName = str2;
                this.this$0 = mainActivity;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01431(this.$videoId, this.$channelName, this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Integer> continuation) {
                return ((C01431) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                YouTubePlayerFragment.Companion companion = YouTubePlayerFragment.INSTANCE;
                String str = this.$videoId;
                Intrinsics.checkNotNull(str);
                return Boxing.boxInt(this.this$0.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, YouTubePlayerFragment.Companion.newInstance$default(companion, str, this.$channelName, null, null, false, 28, null)).addToBackStack(null).commit());
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$2", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $channelName;
            int label;
            final /* synthetic */ MainActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(MainActivity mainActivity, String str, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = mainActivity;
                this.$channelName = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$channelName, continuation);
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
                MainActivity mainActivity = this.this$0;
                Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_no_live_broadcast_for_channel, new Object[]{this.$channelName}), 1).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$3", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ MainActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(MainActivity mainActivity, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = mainActivity;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, continuation);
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
                MainActivity mainActivity = this.this$0;
                Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_youtube_api_request_failed), 1).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivity$fetchAndPlayYouTubeLiveStream$1$4", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ MainActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(MainActivity mainActivity, Exception exc, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = mainActivity;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$e, continuation);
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
                MainActivity mainActivity = this.this$0;
                MainActivity mainActivity2 = mainActivity;
                int i = R.string.toast_generic_error_with_message;
                String message = this.$e.getMessage();
                if (message == null) {
                    message = this.this$0.getString(R.string.common_unknown);
                    Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
                }
                Toast.makeText(mainActivity2, mainActivity.getString(i, new Object[]{message}), 0).show();
                return Unit.INSTANCE;
            }
        }
    }

    public final void fetchAndPlayYouTubeLiveStream(String channelId, String channelName) {
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new AnonymousClass1("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=" + channelId + "&eventType=live&type=video&key=AIzaSyB1HZoTuVOs_Yc5btb_IqAD8Owpz5UFCi0", channelName, null), 2, null);
    }
}
