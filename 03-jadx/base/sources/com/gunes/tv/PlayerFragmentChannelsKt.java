package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.widget.EditText;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.cast.CastPlayer;
import androidx.media3.common.MediaItem;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.cast.framework.CastContext;
import com.google.android.gms.cast.framework.SessionManager;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: PlayerFragmentChannels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000j\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\u001a\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004*\u0004\u0018\u00010\u0004H\u0002\u001a\u0014\u0010\u0005\u001a\u00020\u0001*\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0001H\u0002\u001a\f\u0010\b\u001a\u00020\t*\u00020\nH\u0002\u001a\u0016\u0010\u000b\u001a\u0004\u0018\u00010\n*\u00020\u00062\u0006\u0010\f\u001a\u00020\nH\u0002\u001a\u0018\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u000e*\u00020\u0006H\u0002\u001a\u0018\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u000e*\u00020\u0006H\u0000\u001a\f\u0010\u0010\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a\f\u0010\u0014\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a \u0010\u0015\u001a\u00020\u0011*\u00020\u00062\b\b\u0002\u0010\u0016\u001a\u00020\t2\b\b\u0002\u0010\u0017\u001a\u00020\tH\u0000\u001a \u0010\u0018\u001a\u00020\u0011*\u00020\u00062\b\b\u0002\u0010\u0016\u001a\u00020\t2\b\b\u0002\u0010\u0017\u001a\u00020\tH\u0000\u001a&\u0010\u0019\u001a\u00020\u0011*\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00012\u0006\u0010\u0016\u001a\u00020\t2\b\b\u0002\u0010\u0017\u001a\u00020\tH\u0002\u001a\u001e\u0010\u001b\u001a\u00020\u0011*\u00020\u00062\u0006\u0010\u001c\u001a\u00020\u00012\b\b\u0002\u0010\u0016\u001a\u00020\tH\u0000\u001a0\u0010\u001d\u001a\u00020\t*\u00020\u00062\u0006\u0010\u001e\u001a\u00020\u00042\b\u0010\u001f\u001a\u0004\u0018\u00010\u00042\u0006\u0010 \u001a\u00020\u00012\b\b\u0002\u0010\u0016\u001a\u00020\tH\u0000\u001a>\u0010!\u001a\u00020\t*\u00020\u00062\u0006\u0010\"\u001a\u00020\n2\u0006\u0010#\u001a\u00020$2\u0006\u0010 \u001a\u00020\u00012\u0006\u0010%\u001a\u00020\u00012\u0006\u0010\u0016\u001a\u00020\t2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0004H\u0002\u001a\f\u0010&\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a\f\u0010'\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a*\u0010(\u001a\u00020\u0011*\u00020\u00062\u0006\u0010\f\u001a\u00020\n2\u0006\u0010)\u001a\u00020\u00042\f\u0010*\u001a\b\u0012\u0004\u0012\u00020,0+H\u0002\u001a\u0014\u0010-\u001a\u00020\u0011*\u00020\u00062\u0006\u0010.\u001a\u00020\u0004H\u0000\u001a\u0014\u0010/\u001a\u00020\u0011*\u00020\u00062\u0006\u00100\u001a\u00020\u0004H\u0000\u001a\u0014\u00101\u001a\u00020\u0011*\u00020\u00062\u0006\u00100\u001a\u00020\u0004H\u0000\u001a\u0014\u00102\u001a\u00020\t*\u00020\u00062\u0006\u00100\u001a\u00020\u0004H\u0000\u001a\u0014\u00103\u001a\u00020\u0011*\u00020\u00062\u0006\u00104\u001a\u00020$H\u0000\u001a\u0014\u00105\u001a\u00020\t*\u00020\u00062\u0006\u00100\u001a\u00020\u0004H\u0000\u001a4\u00106\u001a\u00020\t*\u00020\u00062\u0006\u0010#\u001a\u00020$2\u0006\u00107\u001a\u00020\t2\n\b\u0002\u00100\u001a\u0004\u0018\u00010\u00042\n\b\u0002\u00108\u001a\u0004\u0018\u00010$H\u0000\u001a\u0014\u00109\u001a\u00020\u0011*\u00020\u00062\u0006\u0010:\u001a\u00020\u0001H\u0000\u001a&\u0010;\u001a\u00020\u0001*\u00020\u00062\u0006\u0010<\u001a\u00020=2\u0006\u0010>\u001a\u00020?2\b\u0010@\u001a\u0004\u0018\u00010AH\u0002\u001a\u0014\u0010B\u001a\u00020\u0011*\u00020\u00062\u0006\u0010\f\u001a\u00020\nH\u0000\u001a\u0014\u0010C\u001a\u00020\t*\u00020\u00062\u0006\u0010D\u001a\u00020EH\u0000\u001a\u0017\u0010F\u001a\u0004\u0018\u00010\u00012\u0006\u0010G\u001a\u00020\u0001H\u0002¢\u0006\u0002\u0010H\u001a\u0014\u0010I\u001a\u00020\u0011*\u00020\u00062\u0006\u0010J\u001a\u00020\u0001H\u0000\u001a\f\u0010K\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a\f\u0010L\u001a\u00020\u0011*\u00020\u0006H\u0000\u001a\f\u0010M\u001a\u00020\u0011*\u00020\u0006H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0012\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000¨\u0006N"}, d2 = {"CHANNEL_LIST_HORIZONTAL_ITEM_WIDTH_DP", "", "CHANNEL_LIST_VERTICAL_ITEM_HEIGHT_DP", "nonBlankOrNull", "", "playerChannelListDp", "Lcom/gunes/tv/PlayerFragment;", "value", "hasPlaybackHeaders", "", "Lcom/gunes/tv/Channel;", "findFreshHeaderChannel", TvContractCompat.PARAM_CHANNEL, "getProviderHeadersForCurrentChannel", "", "getHeadersForCurrentChannel", "tryLoadThumbnailTrack", "", "ZAP_DEBOUNCE_DELAY_MS", "", "cancelPendingZapDebounce", "playNextChannel", "keepControlsHidden", "immediate", "playPreviousChannel", "performDebouncedZap", "targetIndex", "switchChannel", FirebaseAnalytics.Param.INDEX, "updatePlayerUrl", "newUrl", "channelName", "newIndex", "startChannelPlaybackWithSource", "nextChannel", "source", "Lcom/gunes/tv/ChannelStreamSource;", "previousIndex", "cancelPostTuneBackupAudit", "schedulePostTuneBackupAudit", "maybeSuggestBetterBackupFromRecords", "activeUrl", "records", "", "Lcom/gunes/tv/StreamHealthRecord;", "handleInitialStallTimeout", "scheduledUrl", "handleMildLiveStreamDegradation", "reason", "handleSevereLiveStreamIssue", "tryAlternateTransportForCurrentSource", "switchToSuggestedSourceWithPreWarm", "targetSource", "tryNextBackupSource", "switchToChannelStreamSource", "isAutoFailover", "previousSourceForUndo", "centerCurrentChannelInList", "position", "channelListScrollOffset", "recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "layoutManager", "Landroidx/recyclerview/widget/LinearLayoutManager;", "targetView", "Landroid/view/View;", "saveToRecentlyWatched", "handleRemoteKeyEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "getDigitFromKeyCode", "keyCode", "(I)Ljava/lang/Integer;", "onChannelDigitPressed", "digit", "commitChannelNumberInput", "cancelChannelNumberInput", "hideChannelNumberOverlay", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentChannelsKt {
    private static final int CHANNEL_LIST_HORIZONTAL_ITEM_WIDTH_DP = 136;
    private static final int CHANNEL_LIST_VERTICAL_ITEM_HEIGHT_DP = 60;
    private static final long ZAP_DEBOUNCE_DELAY_MS = 200;

    private static final String nonBlankOrNull(String str) {
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        return str;
    }

    private static final int playerChannelListDp(PlayerFragment playerFragment, int i) {
        return (int) ((i * playerFragment.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private static final boolean hasPlaybackHeaders(Channel channel) {
        return (nonBlankOrNull(channel.getUserAgent()) == null && nonBlankOrNull(channel.getReferrer()) == null && nonBlankOrNull(channel.getOrigin()) == null && nonBlankOrNull(channel.getCookie()) == null) ? false : true;
    }

    private static final Channel findFreshHeaderChannel(PlayerFragment playerFragment, Channel channel) {
        List<Channel> allChannels;
        Object next;
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        if (mainActivity$app_release != null && (allChannels = mainActivity$app_release.getAllChannels()) != null) {
            Iterator<T> it = allChannels.iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                Channel channel2 = (Channel) next;
                if (Intrinsics.areEqual(channel2.getId(), channel.getId()) && Intrinsics.areEqual(channel2.getUrl(), channel.getUrl()) && hasPlaybackHeaders(channel2)) {
                    break;
                }
            }
            Channel channel3 = (Channel) next;
            if (channel3 != null) {
                if (Intrinsics.areEqual(channel3.getUserAgent(), channel.getUserAgent()) && Intrinsics.areEqual(channel3.getReferrer(), channel.getReferrer()) && Intrinsics.areEqual(channel3.getOrigin(), channel.getOrigin()) && Intrinsics.areEqual(channel3.getCookie(), channel.getCookie())) {
                    return null;
                }
                return channel3;
            }
        }
        return null;
    }

    private static final Map<String, String> getProviderHeadersForCurrentChannel(PlayerFragment playerFragment) {
        String providerId;
        List<Provider> providers;
        Object next;
        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
        if (playerViewModel == null || (providerId = playerViewModel.getProviderId()) == null) {
            return MapsKt.emptyMap();
        }
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        if (mainActivity$app_release != null && (providers = mainActivity$app_release.getProviders()) != null) {
            Iterator<T> it = providers.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((Provider) next).getId(), providerId));
            Provider provider = (Provider) next;
            if (provider != null) {
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                if (provider instanceof Provider.Service) {
                    Provider.Service service = (Provider.Service) provider;
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", service.getServiceProvider().getUserAgent());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, service.getServiceProvider().getReferer());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, service.getServiceProvider().getOrigin());
                    return linkedHashMap;
                }
                if (provider instanceof Provider.M3u8) {
                    Provider.M3u8 m3u8 = (Provider.M3u8) provider;
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", m3u8.getM3u8Provider().getUserAgent());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, m3u8.getM3u8Provider().getReferer());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, m3u8.getM3u8Provider().getOrigin());
                    return linkedHashMap;
                }
                if (provider instanceof Provider.Html) {
                    Provider.Html html = (Provider.Html) provider;
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", html.getHtmlProvider().getUserAgent());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, html.getHtmlProvider().getReferer());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, html.getHtmlProvider().getOrigin());
                    return linkedHashMap;
                }
                if (provider instanceof Provider.Xtream) {
                    Provider.Xtream xtream = (Provider.Xtream) provider;
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", xtream.getXtreamProvider().getUserAgent());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, xtream.getXtreamProvider().getReferer());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, xtream.getXtreamProvider().getOrigin());
                    return linkedHashMap;
                }
                if (provider instanceof Provider.Mac) {
                    Provider.Mac mac = (Provider.Mac) provider;
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", mac.getMacProvider().getUserAgent());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, mac.getMacProvider().getReferer());
                    getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, mac.getMacProvider().getOrigin());
                    return linkedHashMap;
                }
                if (!(provider instanceof Provider.MediaHub)) {
                    throw new NoWhenBranchMatchedException();
                }
                Provider.MediaHub mediaHub = (Provider.MediaHub) provider;
                getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, "User-Agent", mediaHub.getMediaHubProvider().getUserAgent());
                getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.REFERER, mediaHub.getMediaHubProvider().getReferer());
                getProviderHeadersForCurrentChannel$putHeader(linkedHashMap, HttpHeaders.ORIGIN, mediaHub.getMediaHubProvider().getOrigin());
                return linkedHashMap;
            }
        }
        return MapsKt.emptyMap();
    }

    private static final void getProviderHeadersForCurrentChannel$putHeader(Map<String, String> map, String str, String str2) {
        String strNonBlankOrNull = nonBlankOrNull(str2);
        if (strNonBlankOrNull != null) {
            map.put(str, strNonBlankOrNull);
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x007b  */
    public static final Map<String, String> getHeadersForCurrentChannel(PlayerFragment playerFragment) {
        String str;
        Channel currentChannel;
        Channel currentChannel2;
        String url;
        String url2;
        String str2;
        String str3;
        String str4;
        Map<String, String> providerLevelHeaders$app_release;
        String str5;
        Map<String, String> providerLevelHeaders$app_release2;
        String str6;
        Map<String, String> providerLevelHeaders$app_release3;
        String str7;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.getActivePlaybackHeaders$app_release().isEmpty()) {
            return playerFragment.getActivePlaybackHeaders$app_release();
        }
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe")) {
            Map<String, String> iframeHeaders$app_release = playerFragment.getIframeHeaders$app_release();
            return iframeHeaders$app_release == null ? MapsKt.emptyMap() : iframeHeaders$app_release;
        }
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            Map<String, String> vodHeaders$app_release = playerFragment.getVodHeaders$app_release();
            return vodHeaders$app_release == null ? MapsKt.emptyMap() : vodHeaders$app_release;
        }
        Channel currentChannel3 = playerFragment.getCurrentChannel();
        if (currentChannel3 == null) {
            return MapsKt.emptyMap();
        }
        ChannelStreamSource activeChannelStreamSource = playerFragment.getActiveChannelStreamSource();
        if (activeChannelStreamSource != null) {
            String string = StringsKt.trim((CharSequence) activeChannelStreamSource.getUrl()).toString();
            String playUrl = playerFragment.getPlayUrl();
            if (!Intrinsics.areEqual(string, playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null)) {
                activeChannelStreamSource = null;
            }
        } else {
            activeChannelStreamSource = null;
        }
        Channel channelFindFreshHeaderChannel = findFreshHeaderChannel(playerFragment, currentChannel3);
        Map<String, String> providerHeadersForCurrentChannel = getProviderHeadersForCurrentChannel(playerFragment);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String strNonBlankOrNull = nonBlankOrNull(activeChannelStreamSource != null ? activeChannelStreamSource.getUserAgent() : null);
        if (strNonBlankOrNull == null) {
            strNonBlankOrNull = nonBlankOrNull(channelFindFreshHeaderChannel != null ? channelFindFreshHeaderChannel.getUserAgent() : null);
            if (strNonBlankOrNull == null) {
                strNonBlankOrNull = nonBlankOrNull(currentChannel3.getUserAgent());
            }
        }
        if (strNonBlankOrNull != null) {
            linkedHashMap.put("User-Agent", strNonBlankOrNull);
        }
        String strNonBlankOrNull2 = nonBlankOrNull(activeChannelStreamSource != null ? activeChannelStreamSource.getReferrer() : null);
        if (strNonBlankOrNull2 == null) {
            strNonBlankOrNull2 = nonBlankOrNull(channelFindFreshHeaderChannel != null ? channelFindFreshHeaderChannel.getReferrer() : null);
            if (strNonBlankOrNull2 == null) {
                strNonBlankOrNull2 = nonBlankOrNull(currentChannel3.getReferrer());
            }
        }
        if (strNonBlankOrNull2 != null) {
            linkedHashMap.put(HttpHeaders.REFERER, strNonBlankOrNull2);
        }
        String strNonBlankOrNull3 = nonBlankOrNull(activeChannelStreamSource != null ? activeChannelStreamSource.getOrigin() : null);
        if (strNonBlankOrNull3 == null) {
            strNonBlankOrNull3 = nonBlankOrNull(channelFindFreshHeaderChannel != null ? channelFindFreshHeaderChannel.getOrigin() : null);
            if (strNonBlankOrNull3 == null) {
                strNonBlankOrNull3 = nonBlankOrNull(currentChannel3.getOrigin());
            }
        }
        if (strNonBlankOrNull3 != null) {
            linkedHashMap.put(HttpHeaders.ORIGIN, strNonBlankOrNull3);
        }
        String strNonBlankOrNull4 = nonBlankOrNull(activeChannelStreamSource != null ? activeChannelStreamSource.getCookie() : null);
        if (strNonBlankOrNull4 == null) {
            strNonBlankOrNull4 = nonBlankOrNull(channelFindFreshHeaderChannel != null ? channelFindFreshHeaderChannel.getCookie() : null);
            if (strNonBlankOrNull4 == null) {
                strNonBlankOrNull4 = nonBlankOrNull(currentChannel3.getCookie());
            }
        }
        if (strNonBlankOrNull4 != null) {
            linkedHashMap.put(HttpHeaders.COOKIE, strNonBlankOrNull4);
        }
        if (!linkedHashMap.containsKey("User-Agent") && (providerLevelHeaders$app_release3 = playerFragment.getProviderLevelHeaders$app_release()) != null && (str7 = providerLevelHeaders$app_release3.get("User-Agent")) != null) {
            if (StringsKt.isBlank(str7)) {
                str7 = null;
            }
            if (str7 != null) {
                linkedHashMap.put("User-Agent", str7);
            }
        }
        if (!linkedHashMap.containsKey(HttpHeaders.REFERER) && (providerLevelHeaders$app_release2 = playerFragment.getProviderLevelHeaders$app_release()) != null && (str6 = providerLevelHeaders$app_release2.get(HttpHeaders.REFERER)) != null) {
            if (StringsKt.isBlank(str6)) {
                str6 = null;
            }
            if (str6 != null) {
                linkedHashMap.put(HttpHeaders.REFERER, str6);
            }
        }
        if (!linkedHashMap.containsKey(HttpHeaders.ORIGIN) && (providerLevelHeaders$app_release = playerFragment.getProviderLevelHeaders$app_release()) != null && (str5 = providerLevelHeaders$app_release.get(HttpHeaders.ORIGIN)) != null) {
            if (StringsKt.isBlank(str5)) {
                str5 = null;
            }
            if (str5 != null) {
                linkedHashMap.put(HttpHeaders.ORIGIN, str5);
            }
        }
        if (!linkedHashMap.containsKey("User-Agent") && (str4 = providerHeadersForCurrentChannel.get("User-Agent")) != null) {
            if (StringsKt.isBlank(str4)) {
                str4 = null;
            }
            if (str4 != null) {
                linkedHashMap.put("User-Agent", str4);
            }
        }
        if (!linkedHashMap.containsKey(HttpHeaders.REFERER) && (str3 = providerHeadersForCurrentChannel.get(HttpHeaders.REFERER)) != null) {
            if (StringsKt.isBlank(str3)) {
                str3 = null;
            }
            if (str3 != null) {
                linkedHashMap.put(HttpHeaders.REFERER, str3);
            }
        }
        if (!linkedHashMap.containsKey(HttpHeaders.ORIGIN) && (str2 = providerHeadersForCurrentChannel.get(HttpHeaders.ORIGIN)) != null) {
            if (StringsKt.isBlank(str2)) {
                str2 = null;
            }
            if (str2 != null) {
                linkedHashMap.put(HttpHeaders.ORIGIN, str2);
            }
        }
        if (!linkedHashMap.containsKey("User-Agent")) {
            List listListOf = CollectionsKt.listOf((Object[]) new String[]{"Xtream Live", "Xtream VOD", "Xtream VOD/Series", "Xtream Series"});
            Channel currentChannel4 = playerFragment.getCurrentChannel();
            if (CollectionsKt.contains(listListOf, currentChannel4 != null ? currentChannel4.getCountry() : null) || ((currentChannel = playerFragment.getCurrentChannel()) != null && (url2 = currentChannel.getUrl()) != null && PlayerFragmentSetupKt.isXtreamLiveUrl(url2))) {
                str = "IPTVSmartersPlayer";
            } else {
                Channel currentChannel5 = playerFragment.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel5 != null ? currentChannel5.getCountry() : null, "STB") || ((currentChannel2 = playerFragment.getCurrentChannel()) != null && (url = currentChannel2.getUrl()) != null && PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(url))) {
                    str = "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
                } else {
                    str = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0";
                }
            }
            linkedHashMap.put("User-Agent", str);
        }
        return linkedHashMap;
    }

    public static final void tryLoadThumbnailTrack(PlayerFragment playerFragment) {
        SeekThumbnailProvider seekThumbnailProvider;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        SeekThumbnailProvider seekThumbnailProvider2 = playerFragment.getSeekThumbnailProvider();
        if (seekThumbnailProvider2 != null && seekThumbnailProvider2.isAvailable()) {
            Log.d(playerFragment.getTAG_PLAYER(), "✅ Thumbnail zaten mevcut (Cronet observer tarafından)");
            return;
        }
        String lastDetectedThumbnailBaseUrl = SmartCronetDataSource.INSTANCE.getLastDetectedThumbnailBaseUrl();
        if (lastDetectedThumbnailBaseUrl != null && ((seekThumbnailProvider = playerFragment.getSeekThumbnailProvider()) == null || !seekThumbnailProvider.isAvailable())) {
            Map<String, String> lastDetectedThumbnailHeaders = SmartCronetDataSource.INSTANCE.getLastDetectedThumbnailHeaders();
            SeekThumbnailProvider seekThumbnailProvider3 = playerFragment.getSeekThumbnailProvider();
            if (seekThumbnailProvider3 != null) {
                seekThumbnailProvider3.setThumbnailPattern(lastDetectedThumbnailBaseUrl, lastDetectedThumbnailHeaders);
            }
            Log.d(playerFragment.getTAG_PLAYER(), "🖼️ Thumbnail pattern geç tespit ile set edildi: " + lastDetectedThumbnailBaseUrl + ", headers=" + lastDetectedThumbnailHeaders);
            return;
        }
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (!(activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) && StringsKt.contains((CharSequence) activeResolvedPlaybackUrl, (CharSequence) ".m3u8", true)) {
            Log.d(playerFragment.getTAG_PLAYER(), "Thumbnail track'i master playlist'ten aranıyor...");
            SeekThumbnailProvider seekThumbnailProvider4 = playerFragment.getSeekThumbnailProvider();
            if (seekThumbnailProvider4 != null) {
                seekThumbnailProvider4.loadFromMasterPlaylist(activeResolvedPlaybackUrl);
            }
        }
    }

    public static final void cancelPendingZapDebounce(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable zapDebounceRunnable = playerFragment.getZapDebounceRunnable();
        if (zapDebounceRunnable != null) {
            View view = playerFragment.getView();
            if (view != null) {
                view.removeCallbacks(zapDebounceRunnable);
            }
            playerFragment.setZapDebounceRunnable$app_release(null);
        }
        playerFragment.setPendingZapIndex$app_release(null);
    }

    public static /* synthetic */ void playNextChannel$default(PlayerFragment playerFragment, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        if ((i & 2) != 0) {
            z2 = false;
        }
        playNextChannel(playerFragment, z, z2);
    }

    public static final void playNextChannel(PlayerFragment playerFragment, boolean z, boolean z2) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getChannelList$app_release().isEmpty() || !playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        Integer pendingZapIndex = playerFragment.getPendingZapIndex();
        performDebouncedZap(playerFragment, (RangesKt.coerceIn(pendingZapIndex != null ? pendingZapIndex.intValue() : playerFragment.getCurrentChannelIndex(), 0, CollectionsKt.getLastIndex(playerFragment.getChannelList$app_release())) + 1) % playerFragment.getChannelList$app_release().size(), z, z2);
    }

    public static /* synthetic */ void playPreviousChannel$default(PlayerFragment playerFragment, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        if ((i & 2) != 0) {
            z2 = false;
        }
        playPreviousChannel(playerFragment, z, z2);
    }

    public static final void playPreviousChannel(PlayerFragment playerFragment, boolean z, boolean z2) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getChannelList$app_release().isEmpty() || !playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        Integer pendingZapIndex = playerFragment.getPendingZapIndex();
        int iCoerceIn = RangesKt.coerceIn(pendingZapIndex != null ? pendingZapIndex.intValue() : playerFragment.getCurrentChannelIndex(), 0, CollectionsKt.getLastIndex(playerFragment.getChannelList$app_release())) - 1;
        if (iCoerceIn < 0) {
            iCoerceIn = playerFragment.getChannelList$app_release().size() - 1;
        }
        performDebouncedZap(playerFragment, iCoerceIn, z, z2);
    }

    static /* synthetic */ void performDebouncedZap$default(PlayerFragment playerFragment, int i, boolean z, boolean z2, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            z2 = false;
        }
        performDebouncedZap(playerFragment, i, z, z2);
    }

    private static final void performDebouncedZap(final PlayerFragment playerFragment, int i, final boolean z, boolean z2) {
        View view;
        Channel channel = (Channel) CollectionsKt.getOrNull(playerFragment.getChannelList$app_release(), i);
        if (channel == null) {
            return;
        }
        playerFragment.setPendingZapIndex$app_release(Integer.valueOf(i));
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerFragmentUIKt.showZapOverlay(playerFragment, channel, z);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, channel.getName());
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        try {
            Result.Companion companion5 = Result.INSTANCE;
            PlayerFragmentUIKt.updateOsdProgramInfoForChannel(playerFragment, channel);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th3) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        if (playerFragment.getIsEpgOverlayOpen()) {
            try {
                Result.Companion companion7 = Result.INSTANCE;
                PlayerFragmentUIKt.refreshEpgOverlayContent(playerFragment, channel, false);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th4) {
                Result.Companion companion8 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
        }
        if (playerFragment.getIsChannelListUserActive()) {
            playerFragment.setChannelListFocusedIndex$app_release(i);
            centerCurrentChannelInList(playerFragment, i);
        }
        Runnable zapDebounceRunnable = playerFragment.getZapDebounceRunnable();
        if (zapDebounceRunnable != null && (view = playerFragment.getView()) != null) {
            view.removeCallbacks(zapDebounceRunnable);
        }
        if (z2) {
            playerFragment.setPendingZapIndex$app_release(null);
            playerFragment.setZapDebounceRunnable$app_release(null);
            switchChannel(playerFragment, i, z);
        } else {
            playerFragment.setZapDebounceRunnable$app_release(new Runnable() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentChannelsKt.performDebouncedZap$lambda$5(playerFragment, z);
                }
            });
            View view2 = playerFragment.getView();
            if (view2 != null) {
                view2.postDelayed(playerFragment.getZapDebounceRunnable(), ZAP_DEBOUNCE_DELAY_MS);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performDebouncedZap$lambda$5(PlayerFragment playerFragment, boolean z) {
        Integer pendingZapIndex = playerFragment.getPendingZapIndex();
        if (pendingZapIndex != null) {
            int iIntValue = pendingZapIndex.intValue();
            playerFragment.setPendingZapIndex$app_release(null);
            playerFragment.setZapDebounceRunnable$app_release(null);
            if (!playerFragment.isAdded() || playerFragment.getView() == null) {
                return;
            }
            switchChannel(playerFragment, iIntValue, z);
        }
    }

    public static /* synthetic */ void switchChannel$default(PlayerFragment playerFragment, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        switchChannel(playerFragment, i, z);
    }

    public static final void switchChannel(PlayerFragment playerFragment, int i, boolean z) {
        Context context;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        cancelPendingZapDebounce(playerFragment);
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null) {
            PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
            playerFragment.setFirstTimeReady$app_release(true);
            playerFragment.setInitialMediaInfoPending$app_release(true);
            playerFragment.setHasShownInitialMediaInfo$app_release(false);
            Channel channel = (Channel) CollectionsKt.getOrNull(playerFragment.getChannelList$app_release(), i);
            if (channel == null) {
                return;
            }
            if (Intrinsics.areEqual(channel.getStream_type(), "series")) {
                Context context2 = playerFragment.getContext();
                if (context2 != null) {
                    Toast.makeText(context2, playerFragment.getString(R.string.toast_series_cannot_play_on_this_screen), 0).show();
                    return;
                }
                return;
            }
            boolean isChannelListUserActive = playerFragment.getIsChannelListUserActive();
            if (isChannelListUserActive) {
                playerFragment.setChannelListFocusedIndex$app_release(i);
                PlayerFragmentUIKt.holdChannelListUntilPlaybackReady(playerFragment);
            }
            if (!updatePlayerUrl(playerFragment, channel.getUrl(), channel.getName(), i, z)) {
                if (isChannelListUserActive) {
                    PlayerFragmentUIKt.scheduleChannelListAutoHide(playerFragment);
                }
                Log.w(playerFragment.getTAG_PLAYER(), "Kanal degistirme atlandi: fragment/player state hazir degil. index=" + i);
                return;
            }
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            if (playerViewModel != null) {
                playerViewModel.playChannelAtIndex(i);
            }
            if (isChannelListUserActive && (context = playerFragment.getContext()) != null && VpnHelperKt.isTvDevice(context)) {
                PlayerFragmentUIKt.restoreChannelListFocusIfNeeded(playerFragment);
            }
            saveToRecentlyWatched(playerFragment, channel);
            if (playerFragment.getIsEpgOverlayOpen()) {
                return;
            }
            if ((z || !playerFragment.getIsChannelListUserActive()) && playerFragment.getIsControllerVisible()) {
                PlayerFragmentUIKt.hideControls(playerFragment);
            }
        }
    }

    public static /* synthetic */ boolean updatePlayerUrl$default(PlayerFragment playerFragment, String str, String str2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 8) != 0) {
            z = false;
        }
        return updatePlayerUrl(playerFragment, str, str2, i, z);
    }

    public static final boolean updatePlayerUrl(PlayerFragment playerFragment, String newUrl, String str, int i, boolean z) {
        Channel channel;
        boolean z2;
        ChannelStreamSource channelStreamSource;
        String providerId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(newUrl, "newUrl");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || !playerFragment.isAdded() || playerFragment.getView() == null || (channel = (Channel) CollectionsKt.getOrNull(playerFragment.getChannelList$app_release(), i)) == null || !playerFragment.isPlayerInitialized$app_release()) {
            return false;
        }
        int currentChannelIndex = playerFragment.getCurrentChannelIndex();
        String name = channel.getName();
        if (StringsKt.isBlank(name)) {
            name = null;
        }
        if (name == null) {
            name = str;
        }
        playerFragment.setCurrentChannelName$app_release(name);
        playerFragment.setCurrentChannelIndex$app_release(i);
        playerFragment.setCurrentChannel$app_release(channel);
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerFragmentUIKt.refreshVisibleChannelSelection(playerFragment, currentChannelIndex, i);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        cancelPostTuneBackupAudit(playerFragment);
        PlayerFragmentSetupKt.stopLiveQualityMonitorTicker(playerFragment);
        PlayerFragmentUIKt.hideStreamSourceBanner(playerFragment, false);
        playerFragment.setActiveTransportOverride$app_release(LiveTransportOverride.AUTO);
        playerFragment.getTriedAlternateTransportUrls$app_release().clear();
        LiveStreamQualityMonitor.onChannelChanged$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
        PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
        PlayerFragmentSetupKt.cancelPendingLivePlaybackRestart(playerFragment, true, true);
        PlayerFragmentSetupKt.cancelFastInitialStallWatchdog(playerFragment);
        playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
        playerFragment.getTriedFormats$app_release().clear();
        SharedPlaybackSegmentCache.INSTANCE.clearSegmentsOnly();
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        playerFragment.setFirstTimeReady$app_release(true);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            z2 = z;
            try {
                PlayerFragmentUIKt.showZapOverlay(playerFragment, channel, z2);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                th = th2;
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th3) {
            th = th3;
            z2 = z;
        }
        try {
            Result.Companion companion5 = Result.INSTANCE;
            String currentChannelName = playerFragment.getCurrentChannelName();
            if (currentChannelName == null) {
                currentChannelName = "Bilinmeyen Kanal";
            }
            PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, currentChannelName);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th4) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th4));
        }
        try {
            Result.Companion companion7 = Result.INSTANCE;
            PlayerFragmentUIKt.updateOsdProgramInfoForChannel(playerFragment, channel);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th5) {
            Result.Companion companion8 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th5));
        }
        Context context = playerFragment.getContext();
        if (context != null) {
            if (!playerFragment.getIsRadioMode()) {
                GunesVisionProEngine.INSTANCE.onChannelSwitchedZeroOverhead(context, playerFragment.getPlayer$app_release(), channel);
                PlayerFragmentUIKt.updateVisionProButtonUI(playerFragment);
            }
            GunesAudioProEngine.INSTANCE.onChannelSwitchedZeroOverhead(context, channel, playerFragment.getIsRadioMode());
            PlayerFragmentUIKt.updateAudioProButtonUI(playerFragment);
        }
        if (playerFragment.getIsEpgOverlayOpen()) {
            try {
                Result.Companion companion9 = Result.INSTANCE;
                PlayerFragmentUIKt.refreshEpgOverlayContent(playerFragment, channel, true);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th6) {
                Result.Companion companion10 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th6));
            }
        }
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(channel);
        if (listAllStreamSources.size() > 1) {
            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
            Context context2 = playerFragment.getContext();
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            ChannelStreamSource knownPreferredSource = channelStreamHealthManager.getKnownPreferredSource(context2, playerViewModel != null ? playerViewModel.getProviderId() : null, channel);
            if (knownPreferredSource != null) {
                return startChannelPlaybackWithSource(playerFragment, channel, knownPreferredSource, i, currentChannelIndex, z2, str);
            }
            Channel channel2 = channel;
            ChannelStreamHealthManager channelStreamHealthManager2 = ChannelStreamHealthManager.INSTANCE;
            Context context3 = playerFragment.getContext();
            PlayerViewModel playerViewModel2 = playerFragment.getPlayerViewModel();
            ChannelStreamSource bestAlreadyHealthySource = channelStreamHealthManager2.getBestAlreadyHealthySource(context3, playerViewModel2 != null ? playerViewModel2.getProviderId() : null, channel2);
            if (bestAlreadyHealthySource != null) {
                return startChannelPlaybackWithSource(playerFragment, channel2, bestAlreadyHealthySource, i, currentChannelIndex, z, str);
            }
            List<ChannelStreamSource> list = listAllStreamSources;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    if (!ChannelStreamHealthManager.INSTANCE.needsDeepResolveBudget$app_release(((ChannelStreamSource) it.next()).getUrl())) {
                        PlayerViewModel playerViewModel3 = playerFragment.getPlayerViewModel();
                        providerId = playerViewModel3 != null ? playerViewModel3.getProviderId() : null;
                        LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
                        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                        playerFragment.setPlaybackSetupJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new AnonymousClass9(playerFragment, i, channel2, currentChannelIndex, z, str, providerId, null), 2, null));
                        return true;
                    }
                    channel2 = channel2;
                }
            }
            Channel channel3 = channel2;
            ChannelStreamHealthManager channelStreamHealthManager3 = ChannelStreamHealthManager.INSTANCE;
            Context context4 = playerFragment.getContext();
            PlayerViewModel playerViewModel4 = playerFragment.getPlayerViewModel();
            ChannelStreamSource channelStreamSource2 = (ChannelStreamSource) CollectionsKt.firstOrNull((List) channelStreamHealthManager3.getOrderedSourcesForChannel(context4, playerViewModel4 != null ? playerViewModel4.getProviderId() : null, channel3));
            if (channelStreamSource2 == null) {
                channelStreamSource2 = (ChannelStreamSource) CollectionsKt.first((List) listAllStreamSources);
            }
            return startChannelPlaybackWithSource(playerFragment, channel3, channelStreamSource2, i, currentChannelIndex, z, str);
        }
        ChannelStreamSource channelStreamSource3 = (ChannelStreamSource) CollectionsKt.firstOrNull((List) listAllStreamSources);
        if (channelStreamSource3 == null) {
            String url = channel.getUrl();
            providerId = StringsKt.isBlank(url) ? null : url;
            channelStreamSource = new ChannelStreamSource(providerId == null ? newUrl : providerId, null, null, null, null, null, 62, null);
        } else {
            channelStreamSource = channelStreamSource3;
        }
        return startChannelPlaybackWithSource(playerFragment, channel, channelStreamSource, i, currentChannelIndex, z, str);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$updatePlayerUrl$9, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$updatePlayerUrl$9", f = "PlayerFragmentChannels.kt", i = {}, l = {394}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass9 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $channelName;
        final /* synthetic */ boolean $keepControlsHidden;
        final /* synthetic */ Channel $nextChannel;
        final /* synthetic */ int $previousIndex;
        final /* synthetic */ String $providerId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_updatePlayerUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass9(PlayerFragment playerFragment, int i, Channel channel, int i2, boolean z, String str, String str2, Continuation<? super AnonymousClass9> continuation) {
            super(2, continuation);
            this.$this_updatePlayerUrl = playerFragment;
            this.$targetIndex = i;
            this.$nextChannel = channel;
            this.$previousIndex = i2;
            this.$keepControlsHidden = z;
            this.$channelName = str;
            this.$providerId = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass9(this.$this_updatePlayerUrl, this.$targetIndex, this.$nextChannel, this.$previousIndex, this.$keepControlsHidden, this.$channelName, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass9) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1(this.$nextChannel, this.$this_updatePlayerUrl, this.$providerId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_updatePlayerUrl.isAdded() || this.$this_updatePlayerUrl.getView() == null || !this.$this_updatePlayerUrl.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            int currentChannelIndex = this.$this_updatePlayerUrl.getCurrentChannelIndex();
            int i2 = this.$targetIndex;
            if (currentChannelIndex != i2) {
                return Unit.INSTANCE;
            }
            PlayerFragmentChannelsKt.startChannelPlaybackWithSource(this.$this_updatePlayerUrl, this.$nextChannel, channelStreamSource, i2, this.$previousIndex, this.$keepControlsHidden, this.$channelName);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean startChannelPlaybackWithSource(PlayerFragment playerFragment, Channel channel, ChannelStreamSource channelStreamSource, int i, int i2, boolean z, String str) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        SessionManager sessionManager;
        String string = StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString();
        if (StringsKt.isBlank(string)) {
            string = null;
        }
        if (string == null) {
            string = StringsKt.trim((CharSequence) channel.getUrl()).toString();
            if (StringsKt.isBlank(string)) {
                string = null;
            }
            if (string == null) {
                return false;
            }
        }
        String str2 = string;
        playerFragment.setActiveChannelStreamSource$app_release(channelStreamSource);
        playerFragment.setActivePlaybackHeaders$app_release(MapsKt.emptyMap());
        playerFragment.setPlayUrl$app_release(str2);
        playerFragment.getTriedBackupUrlsInCycle$app_release().clear();
        playerFragment.getTriedBackupUrlsInCycle$app_release().add(StringsKt.trim((CharSequence) str2).toString());
        LiveStreamQualityMonitor liveStreamQualityMonitor = playerFragment.getLiveStreamQualityMonitor();
        liveStreamQualityMonitor.onSourceChanged(str2, (32 & 2) != 0 ? null : null, (32 & 4) != 0 ? false : false, (32 & 8) == 0 ? false : false, (32 & 16) != 0 ? 1 : MainActivityKt.allStreamSources(channel).size(), (32 & 32) != 0 ? liveStreamQualityMonitor.clockMs.invoke().longValue() : 0L);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        playerFragment.setFirstTimeReady$app_release(true);
        try {
            Result.Companion companion = Result.INSTANCE;
            try {
                PlayerFragmentSetupKt.setupPlayer$default(playerFragment, str2, null, null, 6, null);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                th = th;
                str2 = str2;
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th2) {
            th = th2;
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(playerFragment.getTAG_PLAYER(), "setupPlayer cagrisi basarisiz. index=" + i, thM11379exceptionOrNullimpl);
            return false;
        }
        if (!playerFragment.getChannelList$app_release().isEmpty()) {
            ChannelManifestPrefetcher.INSTANCE.prefetchAdjacentChannels(playerFragment.getChannelList$app_release(), i, playerFragment.getProviderLevelHeaders$app_release());
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th3) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        if (playerFragment.getIsChannelListUserActive()) {
            try {
                Result.Companion companion5 = Result.INSTANCE;
                PlayerFragmentUIKt.refreshVisibleChannelSelection(playerFragment, i2, i);
                Context context = playerFragment.getContext();
                if (context != null && VpnHelperKt.isTvDevice(context)) {
                    PlayerFragmentUIKt.restoreChannelListFocusIfNeeded(playerFragment);
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th4) {
                Result.Companion companion6 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
            Throwable thM11379exceptionOrNullimpl2 = Result.m11379exceptionOrNullimpl(objM11376constructorimpl2);
            if (thM11379exceptionOrNullimpl2 != null) {
                Log.w(playerFragment.getTAG_PLAYER(), "Kanal listesi secimi guncellenemedi. index=" + i, thM11379exceptionOrNullimpl2);
            }
        }
        CastContext castContext = playerFragment.getCastContext();
        if (((castContext == null || (sessionManager = castContext.getSessionManager()) == null) ? null : sessionManager.getCurrentCastSession()) != null) {
            CastPlayer castPlayer = playerFragment.getCastPlayer();
            if (castPlayer != null) {
                castPlayer.setMediaItems(CollectionsKt.listOf(MediaItem.fromUri(str2).buildUpon().setMimeType(PlayerFragmentPlaybackStateKt.determineMimeType(playerFragment, str2)).build()), true);
            }
            CastPlayer castPlayer2 = playerFragment.getCastPlayer();
            if (castPlayer2 != null) {
                castPlayer2.prepare();
            }
            PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters$default(playerFragment, null, 1, null);
            CastPlayer castPlayer3 = playerFragment.getCastPlayer();
            if (castPlayer3 != null) {
                castPlayer3.setPlayWhenReady(true);
            }
        }
        return true;
    }

    public static final void cancelPostTuneBackupAudit(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Job postTuneBackupAuditJob = playerFragment.getPostTuneBackupAuditJob();
        if (postTuneBackupAuditJob != null) {
            Job.DefaultImpls.cancel$default(postTuneBackupAuditJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setPostTuneBackupAuditJob$app_release(null);
    }

    public static final void schedulePostTuneBackupAudit(PlayerFragment playerFragment) {
        Channel currentChannel;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode() || !playerFragment.isAdded() || playerFragment.getView() == null || (currentChannel = playerFragment.getCurrentChannel()) == null || MainActivityKt.allStreamSources(currentChannel).size() <= 1) {
            return;
        }
        String id = currentChannel.getId();
        int currentChannelIndex = playerFragment.getCurrentChannelIndex();
        String playUrl = playerFragment.getPlayUrl();
        String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
        if (string == null) {
            string = "";
        }
        String str = string;
        if (str.length() == 0) {
            return;
        }
        cancelPostTuneBackupAudit(playerFragment);
        LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        playerFragment.setPostTuneBackupAuditJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new C06421(playerFragment, currentChannelIndex, id, str, currentChannel, null), 2, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1", f = "PlayerFragmentChannels.kt", i = {}, l = {496}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06421 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_schedulePostTuneBackupAudit;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06421(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, Continuation<? super C06421> continuation) {
            super(2, continuation);
            this.$this_schedulePostTuneBackupAudit = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$activeUrl = str2;
            this.$channel = channel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06421(this.$this_schedulePostTuneBackupAudit, this.$targetIndex, this.$targetChannelId, this.$activeUrl, this.$channel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06421) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (DelayKt.delay(4000L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            if (!this.$this_schedulePostTuneBackupAudit.isAdded() || this.$this_schedulePostTuneBackupAudit.getView() == null || !this.$this_schedulePostTuneBackupAudit.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (!Intrinsics.areEqual(this.$this_schedulePostTuneBackupAudit.getPlaybackMode(), "live") || this.$this_schedulePostTuneBackupAudit.getIsRadioMode()) {
                return Unit.INSTANCE;
            }
            if (this.$this_schedulePostTuneBackupAudit.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_schedulePostTuneBackupAudit.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    String playUrl = this.$this_schedulePostTuneBackupAudit.getPlayUrl();
                    if (Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, this.$activeUrl) && PlayerFragmentSetupKt.isDeviceNetworkAvailable(this.$this_schedulePostTuneBackupAudit.getContext())) {
                        String providerId = null;
                        ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                        Context context = this.$this_schedulePostTuneBackupAudit.getContext();
                        PlayerViewModel playerViewModel = this.$this_schedulePostTuneBackupAudit.getPlayerViewModel();
                        if (playerViewModel != null) {
                            providerId = playerViewModel.getProviderId();
                        }
                        Channel channel = this.$channel;
                        String str = this.$activeUrl;
                        Map<String, String> providerLevelHeaders$app_release = this.$this_schedulePostTuneBackupAudit.getProviderLevelHeaders$app_release();
                        final PlayerFragment playerFragment = this.$this_schedulePostTuneBackupAudit;
                        final int i2 = this.$targetIndex;
                        final String str2 = this.$targetChannelId;
                        final String str3 = this.$activeUrl;
                        final Channel channel2 = this.$channel;
                        ChannelStreamHealthManager.probeBackupSourcesPostTune$default(channelStreamHealthManager, context, providerId, channel, str, providerLevelHeaders$app_release, true, false, new Function1() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$schedulePostTuneBackupAudit$1$$ExternalSyntheticLambda0
                            @Override // kotlin.jvm.functions.Function1
                            public final Object invoke(Object obj2) {
                                return PlayerFragmentChannelsKt.C06421.invokeSuspend$lambda$0(playerFragment, i2, str2, str3, channel2, (List) obj2);
                            }
                        }, 64, null);
                        return Unit.INSTANCE;
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$0(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, List list) {
            if (!playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode()) {
                return Unit.INSTANCE;
            }
            if (playerFragment.getCurrentChannelIndex() == i) {
                Channel currentChannel = playerFragment.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, str)) {
                    String playUrl = playerFragment.getPlayUrl();
                    if (!Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, str2)) {
                        return Unit.INSTANCE;
                    }
                    PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
                    PlayerFragmentChannelsKt.maybeSuggestBetterBackupFromRecords(playerFragment, channel, str2, list);
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void maybeSuggestBetterBackupFromRecords(PlayerFragment playerFragment, Channel channel, String str, List<StreamHealthRecord> list) {
        String sourceSwitchMode;
        Object next;
        Object next2;
        if (!playerFragment.isAdded() || playerFragment.getView() == null || !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode()) {
            return;
        }
        Context context = playerFragment.getContext();
        if (context == null || (sourceSwitchMode = PlayerSettingsManager.INSTANCE.getSourceSwitchMode(context)) == null) {
            sourceSwitchMode = "hybrid";
        }
        if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL) || playerFragment.getLiveStreamQualityMonitor().getManualLockedForChannel() || !LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str, 0L, 2, null) || PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment)) {
            return;
        }
        QualityVerdict verdict = LiveStreamQualityMonitor.evaluate$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null).getVerdict();
        PlaybackNetworkTracker.Snapshot snapshot = PlaybackNetworkTracker.INSTANCE.snapshot(playerFragment.getActivePlaybackRequestId());
        int estimatedSegmentKbps = snapshot != null ? snapshot.getEstimatedSegmentKbps() : -1;
        if (verdict != QualityVerdict.HEALTHY || (1 <= estimatedSegmentKbps && estimatedSegmentKbps < 3201)) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                StreamHealthRecord streamHealthRecord = (StreamHealthRecord) obj;
                if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) streamHealthRecord.getUrl()).toString(), StringsKt.trim((CharSequence) str).toString()) && streamHealthRecord.getStatus() == StreamHealthStatus.HEALTHY) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            if (it.hasNext()) {
                next = it.next();
                if (it.hasNext()) {
                    int iComputeHealthScore = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) next);
                    do {
                        Object next3 = it.next();
                        int iComputeHealthScore2 = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) next3);
                        if (iComputeHealthScore < iComputeHealthScore2) {
                            next = next3;
                            iComputeHealthScore = iComputeHealthScore2;
                        }
                    } while (it.hasNext());
                }
            } else {
                next = null;
            }
            StreamHealthRecord streamHealthRecord2 = (StreamHealthRecord) next;
            if (streamHealthRecord2 != null && ChannelStreamHealthManager.INSTANCE.computeHealthScore(streamHealthRecord2) >= 75) {
                if ((streamHealthRecord2.getEstimatedKbps() < 6000 || (estimatedSegmentKbps > 0 && streamHealthRecord2.getEstimatedKbps() < estimatedSegmentKbps * 2)) && verdict != QualityVerdict.MILD_DEGRADATION) {
                    return;
                }
                Iterator<T> it2 = MainActivityKt.allStreamSources(channel).iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) next2).getUrl()).toString(), StringsKt.trim((CharSequence) streamHealthRecord2.getUrl()).toString()));
                ChannelStreamSource channelStreamSource = (ChannelStreamSource) next2;
                if (channelStreamSource == null) {
                    return;
                }
                LiveStreamQualityMonitor.markSuggestionShown$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
                PlayerFragmentUIKt.showStreamSourceSuggestionBanner(playerFragment, channelStreamSource, streamHealthRecord2, "Daha akıcı kaynak bulundu");
            }
        }
    }

    public static final void handleInitialStallTimeout(PlayerFragment playerFragment, String scheduledUrl) {
        String sourceSwitchMode;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(scheduledUrl, "scheduledUrl");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode() && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release() && PlayerFragmentSetupKt.isDeviceNetworkAvailable(playerFragment.getContext())) {
            Context context = playerFragment.getContext();
            if (context == null || (sourceSwitchMode = PlayerSettingsManager.INSTANCE.getSourceSwitchMode(context)) == null) {
                sourceSwitchMode = "hybrid";
            }
            if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL)) {
                return;
            }
            if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_ASK)) {
                Channel currentChannel = playerFragment.getCurrentChannel();
                if (currentChannel == null) {
                    return;
                }
                String playUrl = playerFragment.getPlayUrl();
                String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
                if (string == null) {
                    string = "";
                }
                String str = string;
                if (MainActivityKt.allStreamSources(currentChannel).size() > 1 && !PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment) && LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str, 0L, 2, null)) {
                    Job backupFailoverJob = playerFragment.getBackupFailoverJob();
                    if (backupFailoverJob == null || !backupFailoverJob.isActive()) {
                        String providerId = null;
                        int currentChannelIndex = playerFragment.getCurrentChannelIndex();
                        String id = currentChannel.getId();
                        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                        if (playerViewModel != null) {
                            providerId = playerViewModel.getProviderId();
                        }
                        LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
                        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                        playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new AnonymousClass1(playerFragment, currentChannelIndex, id, scheduledUrl, currentChannel, str, providerId, null), 2, null));
                        return;
                    }
                    return;
                }
                return;
            }
            tryNextBackupSource(playerFragment, "initial_stall_timeout");
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$handleInitialStallTimeout$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleInitialStallTimeout$1", f = "PlayerFragmentChannels.kt", i = {}, l = {579}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $scheduledUrl;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_handleInitialStallTimeout;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, String str3, String str4, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_handleInitialStallTimeout = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$scheduledUrl = str2;
            this.$channel = channel;
            this.$activeUrl = str3;
            this.$providerId = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_handleInitialStallTimeout, this.$targetIndex, this.$targetChannelId, this.$scheduledUrl, this.$channel, this.$activeUrl, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$handleInitialStallTimeout$1$healthySource$1(this.$channel, this.$this_handleInitialStallTimeout, this.$activeUrl, this.$providerId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_handleInitialStallTimeout.isAdded() || this.$this_handleInitialStallTimeout.getView() == null || !this.$this_handleInitialStallTimeout.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_handleInitialStallTimeout.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_handleInitialStallTimeout.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    String playUrl = this.$this_handleInitialStallTimeout.getPlayUrl();
                    if (!Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, StringsKt.trim((CharSequence) this.$scheduledUrl).toString())) {
                        return Unit.INSTANCE;
                    }
                    if (channelStreamSource != null) {
                        LiveStreamQualityMonitor.markSuggestionShown$default(this.$this_handleInitialStallTimeout.getLiveStreamQualityMonitor(), 0L, 1, null);
                        PlayerFragmentUIKt.showStreamSourceSuggestionBanner(this.$this_handleInitialStallTimeout, channelStreamSource, ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl()), "Kanal yavaş açılıyor");
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }
    }

    public static final void handleMildLiveStreamDegradation(final PlayerFragment playerFragment, String reason) {
        String sourceSwitchMode;
        Channel currentChannel;
        Object next;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode() && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release() && PlayerFragmentSetupKt.isDeviceNetworkAvailable(playerFragment.getContext())) {
            Context context = playerFragment.getContext();
            if (context == null || (sourceSwitchMode = PlayerSettingsManager.INSTANCE.getSourceSwitchMode(context)) == null) {
                sourceSwitchMode = "hybrid";
            }
            if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL)) {
                return;
            }
            String playUrl = playerFragment.getPlayUrl();
            String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
            if (string == null) {
                string = "";
            }
            final String str = string;
            if (str.length() == 0 || !LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str, 0L, 2, null) || PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment) || (currentChannel = playerFragment.getCurrentChannel()) == null) {
                return;
            }
            final List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(currentChannel);
            if (listAllStreamSources.size() <= 1) {
                return;
            }
            Iterator it = SequencesKt.mapNotNull(SequencesKt.filter(CollectionsKt.asSequence(listAllStreamSources), new Function1() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(PlayerFragmentChannelsKt.handleMildLiveStreamDegradation$lambda$1(str, (ChannelStreamSource) obj));
                }
            }), new Function1() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return PlayerFragmentChannelsKt.handleMildLiveStreamDegradation$lambda$2((ChannelStreamSource) obj);
                }
            }).iterator();
            if (it.hasNext()) {
                next = it.next();
                if (it.hasNext()) {
                    int iComputeHealthScore = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) ((Pair) next).getSecond());
                    do {
                        Object next2 = it.next();
                        int iComputeHealthScore2 = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) ((Pair) next2).getSecond());
                        if (iComputeHealthScore < iComputeHealthScore2) {
                            next = next2;
                            iComputeHealthScore = iComputeHealthScore2;
                        }
                    } while (it.hasNext());
                }
            } else {
                next = null;
            }
            Pair pair = (Pair) next;
            if (pair != null) {
                LiveStreamQualityMonitor.markSuggestionShown$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
                PlayerFragmentUIKt.showStreamSourceSuggestionBanner(playerFragment, (ChannelStreamSource) pair.getFirst(), (StreamHealthRecord) pair.getSecond(), "Yayın takılıyor — daha akıcı kaynak hazır");
                return;
            }
            Job postTuneBackupAuditJob = playerFragment.getPostTuneBackupAuditJob();
            if (postTuneBackupAuditJob == null || !postTuneBackupAuditJob.isActive()) {
                final int currentChannelIndex = playerFragment.getCurrentChannelIndex();
                final String id = currentChannel.getId();
                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                Context context2 = playerFragment.getContext();
                PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                playerFragment.setPostTuneBackupAuditJob$app_release(ChannelStreamHealthManager.probeBackupSourcesPostTune$default(channelStreamHealthManager, context2, playerViewModel != null ? playerViewModel.getProviderId() : null, currentChannel, str, playerFragment.getProviderLevelHeaders$app_release(), true, false, new Function1() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda3
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PlayerFragmentChannelsKt.handleMildLiveStreamDegradation$lambda$4(playerFragment, currentChannelIndex, id, str, listAllStreamSources, (List) obj);
                    }
                }, 64, null));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean handleMildLiveStreamDegradation$lambda$1(String str, ChannelStreamSource it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return !Intrinsics.areEqual(StringsKt.trim((CharSequence) it.getUrl()).toString(), str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair handleMildLiveStreamDegradation$lambda$2(ChannelStreamSource src) {
        Intrinsics.checkNotNullParameter(src, "src");
        StreamHealthRecord healthRecord = ChannelStreamHealthManager.INSTANCE.getHealthRecord(src.getUrl());
        if (healthRecord == null || healthRecord.getStatus() != StreamHealthStatus.HEALTHY || ChannelStreamHealthManager.INSTANCE.computeHealthScore(healthRecord) < 60) {
            return null;
        }
        return TuplesKt.to(src, healthRecord);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit handleMildLiveStreamDegradation$lambda$4(PlayerFragment playerFragment, int i, String str, String str2, List list, List records) {
        Object next;
        Object next2;
        Intrinsics.checkNotNullParameter(records, "records");
        if (!playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release()) {
            return Unit.INSTANCE;
        }
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode()) {
            return Unit.INSTANCE;
        }
        if (playerFragment.getCurrentChannelIndex() == i) {
            Channel currentChannel = playerFragment.getCurrentChannel();
            if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, str)) {
                String playUrl = playerFragment.getPlayUrl();
                if (!Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, str2)) {
                    return Unit.INSTANCE;
                }
                PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
                if (!LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str2, 0L, 2, null) || PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment)) {
                    return Unit.INSTANCE;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj : records) {
                    StreamHealthRecord streamHealthRecord = (StreamHealthRecord) obj;
                    if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) streamHealthRecord.getUrl()).toString(), str2) && streamHealthRecord.getStatus() == StreamHealthStatus.HEALTHY && ChannelStreamHealthManager.INSTANCE.computeHealthScore(streamHealthRecord) >= 60) {
                        arrayList.add(obj);
                    }
                }
                Iterator it = arrayList.iterator();
                if (it.hasNext()) {
                    next = it.next();
                    if (it.hasNext()) {
                        int iComputeHealthScore = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) next);
                        do {
                            Object next3 = it.next();
                            int iComputeHealthScore2 = ChannelStreamHealthManager.INSTANCE.computeHealthScore((StreamHealthRecord) next3);
                            if (iComputeHealthScore < iComputeHealthScore2) {
                                next = next3;
                                iComputeHealthScore = iComputeHealthScore2;
                            }
                        } while (it.hasNext());
                    }
                } else {
                    next = null;
                }
                StreamHealthRecord streamHealthRecord2 = (StreamHealthRecord) next;
                if (streamHealthRecord2 == null) {
                    return Unit.INSTANCE;
                }
                Iterator it2 = list.iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) next2).getUrl()).toString(), StringsKt.trim((CharSequence) streamHealthRecord2.getUrl()).toString()));
                ChannelStreamSource channelStreamSource = (ChannelStreamSource) next2;
                if (channelStreamSource == null) {
                    return Unit.INSTANCE;
                }
                LiveStreamQualityMonitor.markSuggestionShown$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
                PlayerFragmentUIKt.showStreamSourceSuggestionBanner(playerFragment, channelStreamSource, streamHealthRecord2, "Yayın takılıyor — daha akıcı kaynak hazır");
                return Unit.INSTANCE;
            }
        }
        return Unit.INSTANCE;
    }

    public static final void handleSevereLiveStreamIssue(PlayerFragment playerFragment, String reason) {
        String sourceSwitchMode;
        Context context;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode() && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release()) {
            if (!PlayerFragmentSetupKt.isDeviceNetworkAvailable(playerFragment.getContext())) {
                Log.d(playerFragment.getTAG_PLAYER(), "Cihaz çevrimdışı, kaynak cezası/failover atlandı [" + reason + "]");
                return;
            }
            Channel currentChannel = playerFragment.getCurrentChannel();
            if (currentChannel == null) {
                return;
            }
            String playUrl = playerFragment.getPlayUrl();
            ChannelStreamSource channelStreamSource = null;
            String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
            if (string == null) {
                string = "";
            }
            String str = string;
            String str2 = str;
            if (str2.length() > 0) {
                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                Context context2 = playerFragment.getContext();
                PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                channelStreamHealthManager.markPlaybackDegraded(context2, playerViewModel != null ? playerViewModel.getProviderId() : null, currentChannel, str, reason);
                str = str;
                PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
            }
            List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(currentChannel);
            Context context3 = playerFragment.getContext();
            if (context3 == null || (sourceSwitchMode = PlayerSettingsManager.INSTANCE.getSourceSwitchMode(context3)) == null) {
                sourceSwitchMode = "hybrid";
            }
            if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL)) {
                return;
            }
            if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_ASK)) {
                if (listAllStreamSources.size() > 1 && LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str, 0L, 2, null) && !PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment)) {
                    Job backupFailoverJob = playerFragment.getBackupFailoverJob();
                    if (backupFailoverJob == null || !backupFailoverJob.isActive()) {
                        int currentChannelIndex = playerFragment.getCurrentChannelIndex();
                        String id = currentChannel.getId();
                        PlayerViewModel playerViewModel2 = playerFragment.getPlayerViewModel();
                        String providerId = playerViewModel2 != null ? playerViewModel2.getProviderId() : null;
                        LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
                        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                        playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new C06401(playerFragment, currentChannelIndex, id, str, currentChannel, providerId, null), 2, null));
                        return;
                    }
                    return;
                }
                return;
            }
            if (playerFragment.getLiveStreamQualityMonitor().getManualLockedForChannel()) {
                if (listAllStreamSources.size() <= 1 || !LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str, 0L, 2, null) || PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment)) {
                    return;
                }
                Job backupFailoverJob2 = playerFragment.getBackupFailoverJob();
                if (backupFailoverJob2 == null || !backupFailoverJob2.isActive()) {
                    int currentChannelIndex2 = playerFragment.getCurrentChannelIndex();
                    String id2 = currentChannel.getId();
                    PlayerViewModel playerViewModel3 = playerFragment.getPlayerViewModel();
                    String providerId2 = playerViewModel3 != null ? playerViewModel3.getProviderId() : null;
                    LifecycleOwner viewLifecycleOwner2 = playerFragment.getViewLifecycleOwner();
                    Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner2, "getViewLifecycleOwner(...)");
                    playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner2), Dispatchers.getMain(), null, new AnonymousClass2(playerFragment, currentChannelIndex2, id2, str, currentChannel, providerId2, null), 2, null));
                    return;
                }
                return;
            }
            if (LiveStreamQualityMonitor.isCircuitBreakerActive$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null)) {
                if (!LiveStreamQualityMonitor.consumeCircuitBreakerNotice$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null) || (context = playerFragment.getContext()) == null) {
                    return;
                }
                Toast.makeText(context, "Tüm kaynaklarda yoğunluk var", 0).show();
                return;
            }
            if (LiveStreamQualityMonitor.canAutoSwitchForStall$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null)) {
                Job backupFailoverJob3 = playerFragment.getBackupFailoverJob();
                if (backupFailoverJob3 == null || !backupFailoverJob3.isActive()) {
                    int currentChannelIndex3 = playerFragment.getCurrentChannelIndex();
                    String str3 = str;
                    String id3 = currentChannel.getId();
                    PlayerViewModel playerViewModel4 = playerFragment.getPlayerViewModel();
                    String providerId3 = playerViewModel4 != null ? playerViewModel4.getProviderId() : null;
                    ChannelStreamSource activeChannelStreamSource = playerFragment.getActiveChannelStreamSource();
                    if (activeChannelStreamSource == null) {
                        String str4 = str2.length() > 0 ? str3 : null;
                        if (str4 != null) {
                            channelStreamSource = new ChannelStreamSource(str4, null, null, null, null, null, 62, null);
                        }
                    } else {
                        channelStreamSource = activeChannelStreamSource;
                    }
                    LifecycleOwner viewLifecycleOwner3 = playerFragment.getViewLifecycleOwner();
                    Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner3, "getViewLifecycleOwner(...)");
                    playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner3), Dispatchers.getMain(), null, new AnonymousClass4(listAllStreamSources, playerFragment, currentChannelIndex3, id3, str3, currentChannel, reason, channelStreamSource, providerId3, null), 2, null));
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1", f = "PlayerFragmentChannels.kt", i = {}, l = {716}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06401 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_handleSevereLiveStreamIssue;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06401(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, String str3, Continuation<? super C06401> continuation) {
            super(2, continuation);
            this.$this_handleSevereLiveStreamIssue = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$activeUrl = str2;
            this.$channel = channel;
            this.$providerId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06401(this.$this_handleSevereLiveStreamIssue, this.$targetIndex, this.$targetChannelId, this.$activeUrl, this.$channel, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06401) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1(this.$channel, this.$this_handleSevereLiveStreamIssue, this.$activeUrl, this.$providerId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_handleSevereLiveStreamIssue.isAdded() || this.$this_handleSevereLiveStreamIssue.getView() == null || !this.$this_handleSevereLiveStreamIssue.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_handleSevereLiveStreamIssue.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_handleSevereLiveStreamIssue.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    String playUrl = this.$this_handleSevereLiveStreamIssue.getPlayUrl();
                    if (!Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, this.$activeUrl)) {
                        return Unit.INSTANCE;
                    }
                    PlayerFragmentUIKt.updateStreamSourceButtonUI(this.$this_handleSevereLiveStreamIssue);
                    if (channelStreamSource != null) {
                        LiveStreamQualityMonitor.markSuggestionShown$default(this.$this_handleSevereLiveStreamIssue.getLiveStreamQualityMonitor(), 0L, 1, null);
                        PlayerFragmentUIKt.showStreamSourceSuggestionBanner(this.$this_handleSevereLiveStreamIssue, channelStreamSource, ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl()), "Yayın donuyor");
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2", f = "PlayerFragmentChannels.kt", i = {}, l = {753}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_handleSevereLiveStreamIssue;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, String str3, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_handleSevereLiveStreamIssue = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$activeUrl = str2;
            this.$channel = channel;
            this.$providerId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$this_handleSevereLiveStreamIssue, this.$targetIndex, this.$targetChannelId, this.$activeUrl, this.$channel, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1(this.$channel, this.$this_handleSevereLiveStreamIssue, this.$activeUrl, this.$providerId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_handleSevereLiveStreamIssue.isAdded() || this.$this_handleSevereLiveStreamIssue.getView() == null || !this.$this_handleSevereLiveStreamIssue.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_handleSevereLiveStreamIssue.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_handleSevereLiveStreamIssue.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    String playUrl = this.$this_handleSevereLiveStreamIssue.getPlayUrl();
                    if (!Intrinsics.areEqual(playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null, this.$activeUrl)) {
                        return Unit.INSTANCE;
                    }
                    if (channelStreamSource != null) {
                        LiveStreamQualityMonitor.markSuggestionShown$default(this.$this_handleSevereLiveStreamIssue.getLiveStreamQualityMonitor(), 0L, 1, null);
                        PlayerFragmentUIKt.showStreamSourceSuggestionBanner(this.$this_handleSevereLiveStreamIssue, channelStreamSource, ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl()), "Seçtiğiniz kaynak donuyor — alternatif hazır");
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4", f = "PlayerFragmentChannels.kt", i = {1}, l = {799, 819}, m = "invokeSuspend", n = {"healthySource"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ List<ChannelStreamSource> $allSources;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ ChannelStreamSource $previousSource;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $reason;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_handleSevereLiveStreamIssue;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(List<ChannelStreamSource> list, PlayerFragment playerFragment, int i, String str, String str2, Channel channel, String str3, ChannelStreamSource channelStreamSource, String str4, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$allSources = list;
            this.$this_handleSevereLiveStreamIssue = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$activeUrl = str2;
            this.$channel = channel;
            this.$reason = str3;
            this.$previousSource = channelStreamSource;
            this.$providerId = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass4(this.$allSources, this.$this_handleSevereLiveStreamIssue, this.$targetIndex, this.$targetChannelId, this.$activeUrl, this.$channel, this.$reason, this.$previousSource, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:13:0x004e, code lost:
        
            if (r14 == r0) goto L38;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                Method dump skipped, instruction units count: 496
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentChannelsKt.AnonymousClass4.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$1, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$4$1", f = "PlayerFragmentChannels.kt", i = {}, l = {820}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
            final /* synthetic */ Channel $channel;
            final /* synthetic */ ChannelStreamSource $healthySource;
            final /* synthetic */ String $providerId;
            final /* synthetic */ PlayerFragment $this_handleSevereLiveStreamIssue;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(ChannelStreamSource channelStreamSource, Channel channel, PlayerFragment playerFragment, String str, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$healthySource = channelStreamSource;
                this.$channel = channel;
                this.$this_handleSevereLiveStreamIssue = playerFragment;
                this.$providerId = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$healthySource, this.$channel, this.$this_handleSevereLiveStreamIssue, this.$providerId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i != 0) {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    return obj;
                }
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                Object objPreWarmSourceForSeamlessSwitch = ChannelStreamHealthManager.INSTANCE.preWarmSourceForSeamlessSwitch(this.$healthySource, this.$channel, this.$this_handleSevereLiveStreamIssue.getProviderLevelHeaders$app_release(), 1800L, this.$providerId, this);
                return objPreWarmSourceForSeamlessSwitch == coroutine_suspended ? coroutine_suspended : objPreWarmSourceForSeamlessSwitch;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0094  */
    public static final boolean tryAlternateTransportForCurrentSource(PlayerFragment playerFragment, String reason) {
        LiveTransportOverride liveTransportOverride;
        String hlsLiveUrl;
        String name;
        List<ChannelStreamSource> listAllStreamSources;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode() || !playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release()) {
            return false;
        }
        String playUrl = playerFragment.getPlayUrl();
        String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
        if (string == null) {
            string = "";
        }
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (activeResolvedPlaybackUrl == null) {
            activeResolvedPlaybackUrl = string;
        }
        if (string.length() == 0 || playerFragment.getTriedAlternateTransportUrls$app_release().contains(string) || !PlayerFragmentSetupKt.canTryAlternateLiveTransport(string, activeResolvedPlaybackUrl)) {
            return false;
        }
        if (playerFragment.getLastAttemptedFormat() != MediaSourceType.HLS) {
            String str = activeResolvedPlaybackUrl;
            if (StringsKt.contains((CharSequence) str, (CharSequence) ".m3u8", true) || StringsKt.contains((CharSequence) str, (CharSequence) "extension=m3u8", true)) {
                liveTransportOverride = LiveTransportOverride.FORCE_RAW_TS;
            } else {
                liveTransportOverride = LiveTransportOverride.FORCE_HLS;
            }
        } else {
            liveTransportOverride = LiveTransportOverride.FORCE_RAW_TS;
        }
        if (liveTransportOverride == LiveTransportOverride.FORCE_RAW_TS) {
            hlsLiveUrl = PlayerFragmentSetupKt.toRawTsLiveUrl(activeResolvedPlaybackUrl);
            if (hlsLiveUrl == null) {
                hlsLiveUrl = PlayerFragmentSetupKt.toRawTsLiveUrl(string);
            }
        } else {
            hlsLiveUrl = PlayerFragmentSetupKt.toHlsLiveUrl(activeResolvedPlaybackUrl);
            if (hlsLiveUrl == null) {
                hlsLiveUrl = PlayerFragmentSetupKt.toHlsLiveUrl(string);
            }
        }
        if (hlsLiveUrl == null) {
            return false;
        }
        playerFragment.getTriedAlternateTransportUrls$app_release().add(string);
        playerFragment.setActiveTransportOverride$app_release(liveTransportOverride);
        String str2 = liveTransportOverride == LiveTransportOverride.FORCE_RAW_TS ? "TS" : "HLS";
        String tag_player = playerFragment.getTAG_PLAYER();
        Channel currentChannel = playerFragment.getCurrentChannel();
        if (currentChannel == null || (name = currentChannel.getName()) == null) {
            name = string;
        }
        Log.w(tag_player, "⚡ [" + name + "] Alternatif taşıma modu deneniyor (" + str2 + ", neden=" + reason + "): " + string);
        cancelPostTuneBackupAudit(playerFragment);
        PlayerFragmentSetupKt.stopLiveQualityMonitorTicker(playerFragment);
        PlayerFragmentSetupKt.cancelPendingLivePlaybackRestart(playerFragment, true, true);
        PlayerFragmentSetupKt.cancelFastInitialStallWatchdog(playerFragment);
        playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
        playerFragment.getTriedFormats$app_release().clear();
        PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
        LiveStreamQualityMonitor liveStreamQualityMonitor = playerFragment.getLiveStreamQualityMonitor();
        Channel currentChannel2 = playerFragment.getCurrentChannel();
        String str3 = string;
        liveStreamQualityMonitor.onSourceChanged(str3, (32 & 2) != 0 ? null : null, (32 & 4) != 0 ? false : true, (32 & 8) == 0 ? false : false, (32 & 16) != 0 ? 1 : (currentChannel2 == null || (listAllStreamSources = MainActivityKt.allStreamSources(currentChannel2)) == null) ? 1 : listAllStreamSources.size(), (32 & 32) != 0 ? liveStreamQualityMonitor.clockMs.invoke().longValue() : 0L);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getPlayer$app_release().stop();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        playerFragment.setFirstTimeReady$app_release(true);
        String str4 = str2;
        PlayerFragmentSetupKt.setupPlayer$default(playerFragment, str3, null, null, 6, null);
        Context context = playerFragment.getContext();
        if (context != null) {
            Toast.makeText(context, "⚡ Alternatif akış modu deneniyor (" + str4 + ")", 0).show();
        }
        return true;
    }

    public static final void switchToSuggestedSourceWithPreWarm(PlayerFragment playerFragment, ChannelStreamSource targetSource) {
        Channel currentChannel;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(targetSource, "targetSource");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release() && (currentChannel = playerFragment.getCurrentChannel()) != null) {
            String playUrl = playerFragment.getPlayUrl();
            String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
            if (string == null) {
                string = "";
            }
            int currentChannelIndex = playerFragment.getCurrentChannelIndex();
            String id = currentChannel.getId();
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            String providerId = playerViewModel != null ? playerViewModel.getProviderId() : null;
            Job backupFailoverJob = playerFragment.getBackupFailoverJob();
            if (backupFailoverJob != null) {
                Job.DefaultImpls.cancel$default(backupFailoverJob, (CancellationException) null, 1, (Object) null);
            }
            LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new C06431(string, targetSource, playerFragment, currentChannelIndex, id, currentChannel, providerId, null), 2, null));
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1", f = "PlayerFragmentChannels.kt", i = {}, l = {930}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06431 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $activeUrl;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ ChannelStreamSource $targetSource;
        final /* synthetic */ PlayerFragment $this_switchToSuggestedSourceWithPreWarm;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06431(String str, ChannelStreamSource channelStreamSource, PlayerFragment playerFragment, int i, String str2, Channel channel, String str3, Continuation<? super C06431> continuation) {
            super(2, continuation);
            this.$activeUrl = str;
            this.$targetSource = channelStreamSource;
            this.$this_switchToSuggestedSourceWithPreWarm = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str2;
            this.$channel = channel;
            this.$providerId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06431(this.$activeUrl, this.$targetSource, this.$this_switchToSuggestedSourceWithPreWarm, this.$targetIndex, this.$targetChannelId, this.$channel, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06431) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                if (!ChannelStreamHealthManager.INSTANCE.sharesSingleSessionIdentity(this.$activeUrl, this.$targetSource.getUrl())) {
                    this.label = 1;
                    if (BuildersKt.withContext(Dispatchers.getIO(), new C01511(this.$targetSource, this.$channel, this.$this_switchToSuggestedSourceWithPreWarm, this.$providerId, null), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            if (!this.$this_switchToSuggestedSourceWithPreWarm.isAdded() || this.$this_switchToSuggestedSourceWithPreWarm.getView() == null || !this.$this_switchToSuggestedSourceWithPreWarm.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_switchToSuggestedSourceWithPreWarm.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_switchToSuggestedSourceWithPreWarm.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    PlayerFragmentChannelsKt.switchToChannelStreamSource$default(this.$this_switchToSuggestedSourceWithPreWarm, this.$targetSource, false, "user_accepted_suggestion", null, 8, null);
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1", f = "PlayerFragmentChannels.kt", i = {}, l = {931}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01511 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
            final /* synthetic */ Channel $channel;
            final /* synthetic */ String $providerId;
            final /* synthetic */ ChannelStreamSource $targetSource;
            final /* synthetic */ PlayerFragment $this_switchToSuggestedSourceWithPreWarm;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01511(ChannelStreamSource channelStreamSource, Channel channel, PlayerFragment playerFragment, String str, Continuation<? super C01511> continuation) {
                super(2, continuation);
                this.$targetSource = channelStreamSource;
                this.$channel = channel;
                this.$this_switchToSuggestedSourceWithPreWarm = playerFragment;
                this.$providerId = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01511(this.$targetSource, this.$channel, this.$this_switchToSuggestedSourceWithPreWarm, this.$providerId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((C01511) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i != 0) {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    return obj;
                }
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                Object objPreWarmSourceForSeamlessSwitch = ChannelStreamHealthManager.INSTANCE.preWarmSourceForSeamlessSwitch(this.$targetSource, this.$channel, this.$this_switchToSuggestedSourceWithPreWarm.getProviderLevelHeaders$app_release(), 1500L, this.$providerId, this);
                return objPreWarmSourceForSeamlessSwitch == coroutine_suspended ? coroutine_suspended : objPreWarmSourceForSeamlessSwitch;
            }
        }
    }

    public static final boolean tryNextBackupSource(PlayerFragment playerFragment, String reason) {
        Channel currentChannel;
        String sourceSwitchMode;
        Job backupFailoverJob;
        ChannelStreamSource channelStreamSource;
        Context context;
        String str;
        String providerId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || !playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release() || !PlayerFragmentSetupKt.isDeviceNetworkAvailable(playerFragment.getContext()) || (currentChannel = playerFragment.getCurrentChannel()) == null) {
            return false;
        }
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(currentChannel);
        Context context2 = playerFragment.getContext();
        if (context2 == null || (sourceSwitchMode = PlayerSettingsManager.INSTANCE.getSourceSwitchMode(context2)) == null) {
            sourceSwitchMode = "hybrid";
        }
        if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL)) {
            return false;
        }
        String playUrl = playerFragment.getPlayUrl();
        String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
        if (string == null) {
            string = "";
        }
        String str2 = string;
        if (listAllStreamSources.size() <= 1) {
            if (playerFragment.getIsRadioMode() || !Intrinsics.areEqual(sourceSwitchMode, "hybrid") || playerFragment.getLiveStreamQualityMonitor().getManualLockedForChannel()) {
                return false;
            }
            return tryAlternateTransportForCurrentSource(playerFragment, reason);
        }
        String str3 = str2;
        if (str3.length() > 0) {
            playerFragment.getTriedBackupUrlsInCycle$app_release().add(str2);
            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
            Context context3 = playerFragment.getContext();
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            if (playerViewModel != null) {
                providerId = playerViewModel.getProviderId();
                str = reason;
            } else {
                str = reason;
                providerId = null;
            }
            channelStreamHealthManager.markPlaybackFailure(context3, providerId, currentChannel, str2, str);
            str2 = str2;
        }
        if (Intrinsics.areEqual(sourceSwitchMode, PlayerSettingsManager.SOURCE_SWITCH_MODE_ASK) || playerFragment.getLiveStreamQualityMonitor().getManualLockedForChannel()) {
            if (!PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment) && LiveStreamQualityMonitor.canShowSuggestionFor$default(playerFragment.getLiveStreamQualityMonitor(), str2, 0L, 2, null) && ((backupFailoverJob = playerFragment.getBackupFailoverJob()) == null || !backupFailoverJob.isActive())) {
                int currentChannelIndex = playerFragment.getCurrentChannelIndex();
                String id = currentChannel.getId();
                PlayerViewModel playerViewModel2 = playerFragment.getPlayerViewModel();
                String providerId2 = playerViewModel2 != null ? playerViewModel2.getProviderId() : null;
                LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new C06441(playerFragment, currentChannelIndex, id, currentChannel, str2, providerId2, null), 2, null));
            }
            return false;
        }
        if (LiveStreamQualityMonitor.isCircuitBreakerActive$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null)) {
            if (LiveStreamQualityMonitor.consumeCircuitBreakerNotice$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null) && (context = playerFragment.getContext()) != null) {
                Toast.makeText(context, "Tüm kaynaklarda yoğunluk var", 0).show();
            }
            return false;
        }
        Job backupFailoverJob2 = playerFragment.getBackupFailoverJob();
        if (backupFailoverJob2 != null && backupFailoverJob2.isActive()) {
            return true;
        }
        int currentChannelIndex2 = playerFragment.getCurrentChannelIndex();
        String id2 = currentChannel.getId();
        PlayerViewModel playerViewModel3 = playerFragment.getPlayerViewModel();
        String providerId3 = playerViewModel3 != null ? playerViewModel3.getProviderId() : null;
        ChannelStreamSource activeChannelStreamSource = playerFragment.getActiveChannelStreamSource();
        if (activeChannelStreamSource == null) {
            String str4 = str3.length() > 0 ? str2 : null;
            channelStreamSource = str4 != null ? new ChannelStreamSource(str4, null, null, null, null, null, 62, null) : null;
        } else {
            channelStreamSource = activeChannelStreamSource;
        }
        LifecycleOwner viewLifecycleOwner2 = playerFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner2, "getViewLifecycleOwner(...)");
        playerFragment.setBackupFailoverJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner2), Dispatchers.getMain(), null, new AnonymousClass3(playerFragment, currentChannelIndex2, id2, str2, currentChannel, reason, channelStreamSource, providerId3, listAllStreamSources, null), 2, null));
        return true;
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$1", f = "PlayerFragmentChannels.kt", i = {}, l = {ConscryptStatsLog.CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06441 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $failedUrl;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_tryNextBackupSource;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06441(PlayerFragment playerFragment, int i, String str, Channel channel, String str2, String str3, Continuation<? super C06441> continuation) {
            super(2, continuation);
            this.$this_tryNextBackupSource = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$channel = channel;
            this.$failedUrl = str2;
            this.$providerId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06441(this.$this_tryNextBackupSource, this.$targetIndex, this.$targetChannelId, this.$channel, this.$failedUrl, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06441) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$tryNextBackupSource$1$healthySource$1(this.$channel, this.$this_tryNextBackupSource, this.$failedUrl, this.$providerId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_tryNextBackupSource.isAdded() || this.$this_tryNextBackupSource.getView() == null || !this.$this_tryNextBackupSource.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_tryNextBackupSource.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_tryNextBackupSource.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    if (channelStreamSource != null) {
                        LiveStreamQualityMonitor.markSuggestionShown$default(this.$this_tryNextBackupSource.getLiveStreamQualityMonitor(), 0L, 1, null);
                        PlayerFragmentUIKt.showStreamSourceSuggestionBanner(this.$this_tryNextBackupSource, channelStreamSource, ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl()), "Mevcut kaynak yanıt vermiyor");
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$3, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$3", f = "PlayerFragmentChannels.kt", i = {1}, l = {1036, 1053}, m = "invokeSuspend", n = {"healthySource"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List<ChannelStreamSource> $allSources;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $failedUrl;
        final /* synthetic */ ChannelStreamSource $previousSource;
        final /* synthetic */ String $providerId;
        final /* synthetic */ String $reason;
        final /* synthetic */ String $targetChannelId;
        final /* synthetic */ int $targetIndex;
        final /* synthetic */ PlayerFragment $this_tryNextBackupSource;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(PlayerFragment playerFragment, int i, String str, String str2, Channel channel, String str3, ChannelStreamSource channelStreamSource, String str4, List<ChannelStreamSource> list, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$this_tryNextBackupSource = playerFragment;
            this.$targetIndex = i;
            this.$targetChannelId = str;
            this.$failedUrl = str2;
            this.$channel = channel;
            this.$reason = str3;
            this.$previousSource = channelStreamSource;
            this.$providerId = str4;
            this.$allSources = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$this_tryNextBackupSource, this.$targetIndex, this.$targetChannelId, this.$failedUrl, this.$channel, this.$reason, this.$previousSource, this.$providerId, this.$allSources, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            ChannelStreamSource channelStreamSource;
            Object next;
            ChannelStreamSource channelStreamSource2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            Object obj2 = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProgressBar loadingProgressBar = this.$this_tryNextBackupSource.getLoadingProgressBar();
                if (loadingProgressBar != null) {
                    loadingProgressBar.setVisibility(0);
                }
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentChannelsKt$tryNextBackupSource$3$healthySource$1(this.$channel, this.$this_tryNextBackupSource, this.$failedUrl, this.$providerId, null), this);
                if (obj != coroutine_suspended) {
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                ResultKt.throwOnFailure(obj);
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                channelStreamSource2 = (ChannelStreamSource) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            channelStreamSource = channelStreamSource2;
            if (this.$this_tryNextBackupSource.isAdded() || this.$this_tryNextBackupSource.getView() == null || !this.$this_tryNextBackupSource.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_tryNextBackupSource.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel = this.$this_tryNextBackupSource.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel != null ? currentChannel.getId() : null, this.$targetChannelId)) {
                    Log.i(this.$this_tryNextBackupSource.getTAG_PLAYER(), "🚀 [" + this.$channel.getName() + "] Çalıştığı doğrulanan yedek kaynağa geçiliyor: " + channelStreamSource.getUrl());
                    PlayerFragmentChannelsKt.switchToChannelStreamSource(this.$this_tryNextBackupSource, channelStreamSource, true, this.$reason, this.$previousSource);
                    PlayerFragmentUIKt.showStreamSourceAutoSwitchedBanner(this.$this_tryNextBackupSource, channelStreamSource, ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl()), this.$previousSource, this.$reason);
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
            channelStreamSource = (ChannelStreamSource) obj;
            if (!this.$this_tryNextBackupSource.isAdded() || this.$this_tryNextBackupSource.getView() == null || !this.$this_tryNextBackupSource.isPlayerInitialized$app_release()) {
                return Unit.INSTANCE;
            }
            if (this.$this_tryNextBackupSource.getCurrentChannelIndex() == this.$targetIndex) {
                Channel currentChannel2 = this.$this_tryNextBackupSource.getCurrentChannel();
                if (Intrinsics.areEqual(currentChannel2 != null ? currentChannel2.getId() : null, this.$targetChannelId)) {
                    if (channelStreamSource != null) {
                        if (!ChannelStreamHealthManager.INSTANCE.sharesSingleSessionIdentity(this.$failedUrl, channelStreamSource.getUrl())) {
                            this.L$0 = channelStreamSource;
                            this.label = 2;
                            if (BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(channelStreamSource, this.$channel, this.$this_tryNextBackupSource, this.$providerId, null), this) != coroutine_suspended) {
                                channelStreamSource2 = channelStreamSource;
                                channelStreamSource = channelStreamSource2;
                            }
                            return coroutine_suspended;
                        }
                        if (this.$this_tryNextBackupSource.isAdded()) {
                        }
                        return Unit.INSTANCE;
                    }
                    if (!PlayerFragmentChannelsKt.tryAlternateTransportForCurrentSource(this.$this_tryNextBackupSource, this.$reason)) {
                        Log.w(this.$this_tryNextBackupSource.getTAG_PLAYER(), "⚠️ [" + this.$channel.getName() + "] Hiçbir yedekten 200 OK yanıtı alınamadı. Döngü sıfırlanıp sonraki kaynak deneniyor.");
                        this.$this_tryNextBackupSource.getTriedBackupUrlsInCycle$app_release().clear();
                        List<ChannelStreamSource> orderedSourcesForChannel = ChannelStreamHealthManager.INSTANCE.getOrderedSourcesForChannel(this.$this_tryNextBackupSource.getContext(), this.$providerId, this.$channel);
                        String str = this.$failedUrl;
                        Iterator<T> it = orderedSourcesForChannel.iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) next).getUrl()).toString(), str));
                        ChannelStreamSource channelStreamSource3 = (ChannelStreamSource) next;
                        if (channelStreamSource3 == null) {
                            List<ChannelStreamSource> list = this.$allSources;
                            String str2 = this.$failedUrl;
                            for (Object obj3 : list) {
                                if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) ((ChannelStreamSource) obj3).getUrl()).toString(), str2)) {
                                    obj2 = obj3;
                                    break;
                                }
                            }
                            channelStreamSource3 = (ChannelStreamSource) obj2;
                            if (channelStreamSource3 == null && (channelStreamSource3 = (ChannelStreamSource) CollectionsKt.firstOrNull((List) this.$allSources)) == null) {
                                return Unit.INSTANCE;
                            }
                        }
                        PlayerFragmentChannelsKt.switchToChannelStreamSource(this.$this_tryNextBackupSource, channelStreamSource3, true, this.$reason, this.$previousSource);
                    }
                    return Unit.INSTANCE;
                }
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$3$1, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$tryNextBackupSource$3$1", f = "PlayerFragmentChannels.kt", i = {}, l = {1054}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
            final /* synthetic */ Channel $channel;
            final /* synthetic */ ChannelStreamSource $healthySource;
            final /* synthetic */ String $providerId;
            final /* synthetic */ PlayerFragment $this_tryNextBackupSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(ChannelStreamSource channelStreamSource, Channel channel, PlayerFragment playerFragment, String str, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$healthySource = channelStreamSource;
                this.$channel = channel;
                this.$this_tryNextBackupSource = playerFragment;
                this.$providerId = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$healthySource, this.$channel, this.$this_tryNextBackupSource, this.$providerId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i != 0) {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    return obj;
                }
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                Object objPreWarmSourceForSeamlessSwitch = ChannelStreamHealthManager.INSTANCE.preWarmSourceForSeamlessSwitch(this.$healthySource, this.$channel, this.$this_tryNextBackupSource.getProviderLevelHeaders$app_release(), 1800L, this.$providerId, this);
                return objPreWarmSourceForSeamlessSwitch == coroutine_suspended ? coroutine_suspended : objPreWarmSourceForSeamlessSwitch;
            }
        }
    }

    public static /* synthetic */ boolean switchToChannelStreamSource$default(PlayerFragment playerFragment, ChannelStreamSource channelStreamSource, boolean z, String str, ChannelStreamSource channelStreamSource2, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        if ((i & 8) != 0) {
            channelStreamSource2 = null;
        }
        return switchToChannelStreamSource(playerFragment, channelStreamSource, z, str, channelStreamSource2);
    }

    public static final boolean switchToChannelStreamSource(PlayerFragment playerFragment, ChannelStreamSource source, boolean z, String str, ChannelStreamSource channelStreamSource) {
        Channel currentChannel;
        String str2;
        int i;
        String str3;
        SessionManager sessionManager;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(source, "source");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || !playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release() || (currentChannel = playerFragment.getCurrentChannel()) == null) {
            return false;
        }
        String string = StringsKt.trim((CharSequence) source.getUrl()).toString();
        if (string.length() == 0) {
            return false;
        }
        List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(currentChannel);
        int originalSourceIndex = ChannelStreamHealthManager.INSTANCE.getOriginalSourceIndex(currentChannel, string);
        String tag_player = playerFragment.getTAG_PLAYER();
        String name = currentChannel.getName();
        if (z) {
            str2 = "Otomatik Failover: " + str;
        } else {
            str2 = "Manuel";
        }
        Log.w(tag_player, "⚡ [" + name + "] Kaynak değiştiriliyor (" + str2 + "): Kaynak " + (originalSourceIndex + 1) + "/" + listAllStreamSources.size() + " -> " + string);
        cancelPostTuneBackupAudit(playerFragment);
        PlayerFragmentSetupKt.stopLiveQualityMonitorTicker(playerFragment);
        PlayerFragmentUIKt.hideStreamSourceBanner(playerFragment, false);
        playerFragment.setActiveTransportOverride$app_release(LiveTransportOverride.AUTO);
        playerFragment.getTriedAlternateTransportUrls$app_release().clear();
        playerFragment.setActiveChannelStreamSource$app_release(source);
        playerFragment.setActivePlaybackHeaders$app_release(MapsKt.emptyMap());
        playerFragment.setPlayUrl$app_release(string);
        playerFragment.getTriedBackupUrlsInCycle$app_release().add(string);
        if (playerFragment.getTriedBackupUrlsInCycle$app_release().size() >= listAllStreamSources.size()) {
            playerFragment.getTriedBackupUrlsInCycle$app_release().clear();
            playerFragment.getTriedBackupUrlsInCycle$app_release().add(string);
        }
        LiveStreamQualityMonitor liveStreamQualityMonitor = playerFragment.getLiveStreamQualityMonitor();
        liveStreamQualityMonitor.onSourceChanged(string, (32 & 2) != 0 ? null : channelStreamSource, (32 & 4) != 0 ? false : z, (32 & 8) == 0 ? !z : false, (32 & 16) != 0 ? 1 : listAllStreamSources.size(), (32 & 32) != 0 ? liveStreamQualityMonitor.clockMs.invoke().longValue() : 0L);
        PlayerFragmentSetupKt.cancelPendingLivePlaybackRestart(playerFragment, true, true);
        PlayerFragmentSetupKt.cancelFastInitialStallWatchdog(playerFragment);
        playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
        playerFragment.getTriedFormats$app_release().clear();
        PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getPlayer$app_release().stop();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        playerFragment.setFirstTimeReady$app_release(true);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            i = originalSourceIndex;
            str3 = string;
            try {
                PlayerFragmentSetupKt.setupPlayer$default(playerFragment, str3, null, null, 6, null);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                th = th2;
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th3) {
            th = th3;
            i = originalSourceIndex;
            str3 = string;
        }
        try {
            Result.Companion companion5 = Result.INSTANCE;
            PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th4) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th4));
        }
        CastContext castContext = playerFragment.getCastContext();
        if (((castContext == null || (sessionManager = castContext.getSessionManager()) == null) ? null : sessionManager.getCurrentCastSession()) != null) {
            CastPlayer castPlayer = playerFragment.getCastPlayer();
            if (castPlayer != null) {
                castPlayer.setMediaItems(CollectionsKt.listOf(MediaItem.fromUri(str3).buildUpon().setMimeType(PlayerFragmentPlaybackStateKt.determineMimeType(playerFragment, str3)).build()), true);
            }
            CastPlayer castPlayer2 = playerFragment.getCastPlayer();
            if (castPlayer2 != null) {
                castPlayer2.prepare();
            }
            PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters$default(playerFragment, null, 1, null);
            CastPlayer castPlayer3 = playerFragment.getCastPlayer();
            if (castPlayer3 != null) {
                castPlayer3.setPlayWhenReady(true);
            }
        }
        if (!z) {
            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
            Context context = playerFragment.getContext();
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            channelStreamHealthManager.markPlaybackSuccess(context, playerViewModel != null ? playerViewModel.getProviderId() : null, currentChannel, str3);
            Context context2 = playerFragment.getContext();
            if (context2 != null) {
                Toast.makeText(context2, ChannelStreamHealthManager.INSTANCE.getSourceDisplayLabel(currentChannel, source, i) + " seçildi", 0).show();
            }
        }
        return true;
    }

    public static final void centerCurrentChannelInList(final PlayerFragment playerFragment, final int i) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        final RecyclerView recyclerView = (RecyclerView) objM11376constructorimpl;
        if (recyclerView != null && playerFragment.isAdded() && playerFragment.getView() != null && i >= 0 && i < playerFragment.getChannelList$app_release().size()) {
            recyclerView.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentChannelsKt.centerCurrentChannelInList$lambda$1(playerFragment, recyclerView, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void centerCurrentChannelInList$lambda$1(PlayerFragment playerFragment, RecyclerView recyclerView, int i) {
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null) {
            return;
        }
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        int itemCount = adapter != null ? adapter.getItemCount() : playerFragment.getChannelList$app_release().size();
        if (i < 0 || i >= itemCount) {
            return;
        }
        int iChannelListScrollOffset = channelListScrollOffset(playerFragment, recyclerView, linearLayoutManager, linearLayoutManager.findViewByPosition(i));
        recyclerView.stopScroll();
        linearLayoutManager.scrollToPositionWithOffset(i, iChannelListScrollOffset);
    }

    private static final int channelListScrollOffset(PlayerFragment playerFragment, RecyclerView recyclerView, LinearLayoutManager linearLayoutManager, View view) {
        int iPlayerChannelListDp;
        int iPlayerChannelListDp2;
        if (linearLayoutManager.getOrientation() == 1) {
            if (playerFragment.getResources().getConfiguration().orientation == 2) {
                return playerChannelListDp(playerFragment, 8);
            }
            if (view != null) {
                iPlayerChannelListDp2 = linearLayoutManager.getDecoratedMeasuredHeight(view);
            } else {
                iPlayerChannelListDp2 = playerChannelListDp(playerFragment, 60);
            }
            return RangesKt.coerceAtLeast((recyclerView.getHeight() - iPlayerChannelListDp2) / 2, 0);
        }
        if (view != null) {
            iPlayerChannelListDp = linearLayoutManager.getDecoratedMeasuredWidth(view);
        } else {
            iPlayerChannelListDp = playerChannelListDp(playerFragment, 136);
        }
        return RangesKt.coerceAtLeast((recyclerView.getWidth() - iPlayerChannelListDp) / 2, 0);
    }

    public static final void saveToRecentlyWatched(PlayerFragment playerFragment, Channel channel) {
        Context applicationContext;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            Context context = playerFragment.getContext();
            if (context == null || (applicationContext = context.getApplicationContext()) == null) {
                FragmentActivity activity = playerFragment.getActivity();
                applicationContext = activity != null ? activity.getApplicationContext() : null;
                if (applicationContext == null) {
                    return;
                }
            }
            Context context2 = applicationContext;
            String category = channel.getCategory();
            if (category == null && (category = channel.getCountry()) == null) {
                category = "Diğer";
            }
            String str = category;
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            BuildersKt__Builders_commonKt.launch$default(GunesTvApp.INSTANCE.getProcessScope(), Dispatchers.getIO(), null, new C06411(playerViewModel != null ? playerViewModel.getProviderId() : null, context2, str, playerFragment.getIsRadioMode(), channel, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentChannelsKt$saveToRecentlyWatched$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$saveToRecentlyWatched$1", f = "PlayerFragmentChannels.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06411 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        final /* synthetic */ String $categoryName;
        final /* synthetic */ Channel $channel;
        final /* synthetic */ String $pid;
        final /* synthetic */ boolean $radio;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06411(String str, Context context, String str2, boolean z, Channel channel, Continuation<? super C06411> continuation) {
            super(2, continuation);
            this.$pid = str;
            this.$appContext = context;
            this.$categoryName = str2;
            this.$radio = z;
            this.$channel = channel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06411(this.$pid, this.$appContext, this.$categoryName, this.$radio, this.$channel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06411) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Pair pair;
            ArrayList arrayList;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String str = this.$pid;
            if (str != null && !StringsKt.isBlank(str) && new CategoryPreferenceManager(this.$appContext).isHidden(this.$categoryName, this.$pid, "live_channel")) {
                return Unit.INSTANCE;
            }
            if (this.$radio) {
                pair = new Pair("recently_watched_radios", "recently_watched_radios");
            } else {
                pair = new Pair("recently_watched", "recently_watched_channels");
            }
            String str2 = (String) pair.component1();
            String str3 = (String) pair.component2();
            SharedPreferences sharedPreferences = this.$appContext.getSharedPreferences(str2, 0);
            try {
                arrayList = (List) new Gson().fromJson(sharedPreferences.getString(str3, null), new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$saveToRecentlyWatched$1$currentChannels$1
                }.getType());
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
            final Channel channel = this.$channel;
            CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$saveToRecentlyWatched$1$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return Boolean.valueOf(PlayerFragmentChannelsKt.C06411.invokeSuspend$lambda$0(channel, (Channel) obj2));
                }
            });
            arrayList.add(0, this.$channel);
            sharedPreferences.edit().putString(str3, new Gson().toJson(CollectionsKt.take(arrayList, 20))).apply();
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean invokeSuspend$lambda$0(Channel channel, Channel channel2) {
            return Intrinsics.areEqual(channel2.getId(), channel.getId());
        }
    }

    public static final boolean handleRemoteKeyEvent(PlayerFragment playerFragment, KeyEvent event) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(event, "event");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null) {
            FragmentActivity activity = playerFragment.getActivity();
            if ((activity != null ? activity.getCurrentFocus() : null) instanceof EditText) {
                return false;
            }
            int keyCode = event.getKeyCode();
            boolean z = event.getAction() == 0;
            Integer digitFromKeyCode = getDigitFromKeyCode(keyCode);
            if (digitFromKeyCode != null) {
                if (z) {
                    onChannelDigitPressed(playerFragment, digitFromKeyCode.intValue());
                }
                return true;
            }
            if (z) {
                if (keyCode == 166) {
                    playNextChannel$default(playerFragment, false, false, 3, null);
                    return true;
                }
                if (keyCode == 167) {
                    playPreviousChannel$default(playerFragment, false, false, 3, null);
                    return true;
                }
            }
            if (playerFragment.getChannelNumberInputBuffer().length() > 0) {
                if (keyCode != 4) {
                    if (keyCode != 66) {
                        if (keyCode != 111) {
                            if (keyCode != 160) {
                                switch (keyCode) {
                                    case 19:
                                    case 20:
                                    case 21:
                                    case 22:
                                        if (z) {
                                            commitChannelNumberInput(playerFragment);
                                        }
                                        return true;
                                }
                            }
                        }
                    }
                    if (z) {
                        commitChannelNumberInput(playerFragment);
                    }
                    return true;
                }
                if (z) {
                    cancelChannelNumberInput(playerFragment);
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0016  */
    /* JADX WARN: Code duplicated, block: B:12:0x001c  */
    /* JADX WARN: Code duplicated, block: B:14:0x0022  */
    /* JADX WARN: Code duplicated, block: B:16:0x0028  */
    /* JADX WARN: Code duplicated, block: B:18:0x002e  */
    /* JADX WARN: Code duplicated, block: B:20:0x0034  */
    /* JADX WARN: Code duplicated, block: B:22:0x003a  */
    /* JADX WARN: Code duplicated, block: B:24:0x0040  */
    /* JADX WARN: Code duplicated, block: B:6:0x0008  */
    /* JADX WARN: Code duplicated, block: B:8:0x000f  */
    private static final Integer getDigitFromKeyCode(int i) {
        switch (i) {
            case 7:
                return 0;
            case 8:
                return 1;
            case 9:
                return 2;
            case 10:
                return 3;
            case 11:
                return 4;
            case 12:
                return 5;
            case 13:
                return 6;
            case 14:
                return 7;
            case 15:
                return 8;
            case 16:
                return 9;
            default:
                switch (i) {
                    case 144:
                        return 0;
                    case 145:
                        return 1;
                    case 146:
                        return 2;
                    case WebRequestError.ERROR_NET_RESET /* 147 */:
                        return 3;
                    case 148:
                        return 4;
                    case 149:
                        return 5;
                    case 150:
                        return 6;
                    case 151:
                        return 7;
                    case 152:
                        return 8;
                    case 153:
                        return 9;
                    default:
                        return null;
                }
        }
    }

    public static final void onChannelDigitPressed(final PlayerFragment playerFragment, int i) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        if (playerFragment.getChannelNumberInputBuffer().length() >= 4) {
            StringsKt.clear(playerFragment.getChannelNumberInputBuffer());
        }
        if (playerFragment.getChannelNumberInputBuffer().length() == 0 && i == 0) {
            return;
        }
        playerFragment.getChannelNumberInputBuffer().append(i);
        String string = playerFragment.getChannelNumberInputBuffer().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        Integer intOrNull = StringsKt.toIntOrNull(string);
        if (intOrNull != null) {
            Channel channel = (Channel) CollectionsKt.getOrNull(playerFragment.getChannelList$app_release(), intOrNull.intValue() - 1);
            TextView tvChannelNumberDigits = playerFragment.getTvChannelNumberDigits();
            if (tvChannelNumberDigits != null) {
                tvChannelNumberDigits.setText(string);
            }
            if (channel != null) {
                TextView tvChannelNumberPreview = playerFragment.getTvChannelNumberPreview();
                if (tvChannelNumberPreview != null) {
                    tvChannelNumberPreview.setText(channel.getName());
                }
                Context context = playerFragment.getContext();
                int iAccent = context != null ? AppColors.INSTANCE.accent(context) : Color.parseColor("#FF9800");
                TextView tvChannelNumberPreview2 = playerFragment.getTvChannelNumberPreview();
                if (tvChannelNumberPreview2 != null) {
                    tvChannelNumberPreview2.setTextColor(iAccent);
                }
            } else {
                TextView tvChannelNumberPreview3 = playerFragment.getTvChannelNumberPreview();
                if (tvChannelNumberPreview3 != null) {
                    tvChannelNumberPreview3.setText(playerFragment.getString(R.string.channel_not_found));
                }
                TextView tvChannelNumberPreview4 = playerFragment.getTvChannelNumberPreview();
                if (tvChannelNumberPreview4 != null) {
                    tvChannelNumberPreview4.setTextColor(Color.parseColor("#FF6B6B"));
                }
            }
            View channelNumberOverlay = playerFragment.getChannelNumberOverlay();
            if (channelNumberOverlay != null) {
                ViewPropertyAnimator viewPropertyAnimatorAnimate = channelNumberOverlay.animate();
                if (viewPropertyAnimatorAnimate != null) {
                    viewPropertyAnimatorAnimate.cancel();
                }
                channelNumberOverlay.setAlpha(1.0f);
                channelNumberOverlay.setVisibility(0);
            }
            Runnable channelNumberCommitRunnable = playerFragment.getChannelNumberCommitRunnable();
            if (channelNumberCommitRunnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelNumberCommitRunnable);
            }
            Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentChannelsKt.commitChannelNumberInput(playerFragment);
                }
            };
            playerFragment.setChannelNumberCommitRunnable$app_release(runnable);
            playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 2000L);
        }
    }

    public static final void commitChannelNumberInput(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable channelNumberCommitRunnable = playerFragment.getChannelNumberCommitRunnable();
        if (channelNumberCommitRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelNumberCommitRunnable);
        }
        playerFragment.setChannelNumberCommitRunnable$app_release(null);
        String string = playerFragment.getChannelNumberInputBuffer().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        StringsKt.clear(playerFragment.getChannelNumberInputBuffer());
        String str = string;
        if (StringsKt.isBlank(str)) {
            hideChannelNumberOverlay(playerFragment);
            return;
        }
        Integer intOrNull = StringsKt.toIntOrNull(string);
        if (intOrNull == null) {
            hideChannelNumberOverlay(playerFragment);
            return;
        }
        int iIntValue = intOrNull.intValue() - 1;
        if (iIntValue >= 0 && iIntValue < playerFragment.getChannelList$app_release().size()) {
            switchChannel$default(playerFragment, iIntValue, false, 2, null);
            hideChannelNumberOverlay(playerFragment);
            return;
        }
        TextView tvChannelNumberDigits = playerFragment.getTvChannelNumberDigits();
        if (tvChannelNumberDigits != null) {
            tvChannelNumberDigits.setText(str);
        }
        TextView tvChannelNumberPreview = playerFragment.getTvChannelNumberPreview();
        if (tvChannelNumberPreview != null) {
            tvChannelNumberPreview.setText(playerFragment.getString(R.string.channel_not_found));
        }
        TextView tvChannelNumberPreview2 = playerFragment.getTvChannelNumberPreview();
        if (tvChannelNumberPreview2 != null) {
            tvChannelNumberPreview2.setTextColor(Color.parseColor("#FF6B6B"));
        }
        View channelNumberOverlay = playerFragment.getChannelNumberOverlay();
        if (channelNumberOverlay != null) {
            channelNumberOverlay.postDelayed(new Runnable() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentChannelsKt.hideChannelNumberOverlay(playerFragment);
                }
            }, 1200L);
        }
    }

    public static final void cancelChannelNumberInput(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable channelNumberCommitRunnable = playerFragment.getChannelNumberCommitRunnable();
        if (channelNumberCommitRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelNumberCommitRunnable);
        }
        playerFragment.setChannelNumberCommitRunnable$app_release(null);
        StringsKt.clear(playerFragment.getChannelNumberInputBuffer());
        hideChannelNumberOverlay(playerFragment);
    }

    public static final void hideChannelNumberOverlay(final PlayerFragment playerFragment) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorWithEndAction;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View channelNumberOverlay = playerFragment.getChannelNumberOverlay();
        if (channelNumberOverlay == null || (viewPropertyAnimatorAnimate = channelNumberOverlay.animate()) == null || (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(0.0f)) == null || (duration = viewPropertyAnimatorAlpha.setDuration(220L)) == null || (viewPropertyAnimatorWithEndAction = duration.withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentChannelsKt$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentChannelsKt.hideChannelNumberOverlay$lambda$0(playerFragment);
            }
        })) == null) {
            return;
        }
        viewPropertyAnimatorWithEndAction.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideChannelNumberOverlay$lambda$0(PlayerFragment playerFragment) {
        View channelNumberOverlay = playerFragment.getChannelNumberOverlay();
        if (channelNumberOverlay != null) {
            channelNumberOverlay.setVisibility(8);
        }
    }
}
