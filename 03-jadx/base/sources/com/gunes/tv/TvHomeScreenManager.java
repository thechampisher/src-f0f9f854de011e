package com.gunes.tv;

import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import androidx.collection.SieveCacheKt;
import androidx.exifinterface.media.ExifInterface;
import androidx.tvprovider.media.tv.PreviewChannel;
import androidx.tvprovider.media.tv.PreviewChannelHelper;
import androidx.tvprovider.media.tv.PreviewProgram;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.tvprovider.media.tv.WatchNextProgram;
import androidx.window.core.layout.WindowSizeClass;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: TvHomeScreenManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¤\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u0000 k2\u00020\u0001:\u0001kB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J&\u0010\u0012\u001a\u00020\u00132\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152\u000e\b\u0002\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001bH\u0007J\u0016\u0010\u001c\u001a\u00020\u001d2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J\u0016\u0010 \u001a\u00020\u001d2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J\u0016\u0010!\u001a\u00020\u001d2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J&\u0010\"\u001a\u00020\u001d2\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152\u000e\b\u0002\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0016\u0010#\u001a\u00020\u001d2\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0018\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010'\u001a\u00020\u0016H\u0002J\u0018\u0010(\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010'\u001a\u00020\u0018H\u0002J\u000e\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u001bJ\b\u0010,\u001a\u00020\u0013H\u0007J\u0010\u0010-\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u001bH\u0007J\u0010\u0010.\u001a\u00020\u00132\u0006\u0010/\u001a\u00020\u001bH\u0007J\b\u00100\u001a\u00020\u0013H\u0007J \u00101\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u001b2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001bH\u0007J\b\u00104\u001a\u00020\u0013H\u0007J'\u00105\u001a\u0004\u0018\u00010\u001d2\u0006\u0010+\u001a\u00020\u001b2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001bH\u0002¢\u0006\u0002\u00106J\u0010\u00107\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001dH\u0002J\u0017\u00108\u001a\u0004\u0018\u00010\u001d2\u0006\u00109\u001a\u00020\u001bH\u0002¢\u0006\u0002\u0010:J/\u0010;\u001a\u0004\u0018\u00010\u001d2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001b2\u0006\u0010<\u001a\u00020=2\u0006\u0010>\u001a\u00020\u001bH\u0002¢\u0006\u0002\u0010?J\u0010\u0010@\u001a\u00020=2\u0006\u0010+\u001a\u00020\u001bH\u0002J\u0010\u0010A\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001dH\u0002J\u001e\u0010B\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001d2\f\u0010C\u001a\b\u0012\u0004\u0012\u00020%0\u0015H\u0002J\u0014\u0010D\u001a\u000e\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u001d0EH\u0002J\u0010\u0010F\u001a\u00020G2\u0006\u0010'\u001a\u00020\u0016H\u0002J\u0010\u0010H\u001a\u00020G2\u0006\u0010'\u001a\u00020\u0018H\u0002J\u0010\u0010I\u001a\u00020=2\u0006\u0010'\u001a\u00020\u0016H\u0002J\u0010\u0010J\u001a\u00020=2\u0006\u0010K\u001a\u00020\u001fH\u0002J\u0010\u0010L\u001a\u00020=2\u0006\u0010'\u001a\u00020MH\u0002J2\u0010N\u001a\u00020=2\u0006\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020Q2\u0006\u0010R\u001a\u00020Q2\u0006\u0010S\u001a\u00020T2\b\b\u0002\u0010U\u001a\u00020QH\u0002J(\u0010V\u001a\u00020\u0013*\u00020W2\b\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\b\b\u0002\u0010U\u001a\u00020QH\u0002J(\u0010Y\u001a\u00020\u0013*\u00020Z2\b\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\b\b\u0002\u0010U\u001a\u00020QH\u0002J$\u0010[\u001a\u00020=2\b\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\b\b\u0002\u0010U\u001a\u00020QH\u0002J\u0010\u0010\\\u001a\u00020\u001b2\u0006\u0010'\u001a\u00020MH\u0002J\f\u0010]\u001a\u00020Q*\u00020\u001dH\u0002J\u0018\u0010^\u001a\u00020Q2\u0006\u0010_\u001a\u00020\u001d2\u0006\u0010`\u001a\u00020\u001dH\u0002J \u0010a\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010K\u001a\u00020\u001f2\u0006\u0010b\u001a\u00020*H\u0002J\u0010\u0010c\u001a\u00020=2\u0006\u0010d\u001a\u00020=H\u0002J\u0010\u0010e\u001a\u00020\u001b2\u0006\u0010'\u001a\u00020\u0016H\u0002J\u0010\u0010f\u001a\u00020\u001b2\u0006\u0010'\u001a\u00020MH\u0002J\u0012\u0010g\u001a\u0004\u0018\u00010\u001b2\u0006\u0010'\u001a\u00020\u0016H\u0002J\u001e\u0010h\u001a\u0010\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u00020Q\u0018\u00010i2\u0006\u0010j\u001a\u00020\u001bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R#\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000b\u0010\f\u001a\u0004\b\t\u0010\nR\u001b\u0010\r\u001a\u00020\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\f\u001a\u0004\b\u000f\u0010\u0010¨\u0006l"}, d2 = {"Lcom/gunes/tv/TvHomeScreenManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "getPrefs", "()Landroid/content/SharedPreferences;", "prefs$delegate", "Lkotlin/Lazy;", "helper", "Landroidx/tvprovider/media/tv/PreviewChannelHelper;", "getHelper", "()Landroidx/tvprovider/media/tv/PreviewChannelHelper;", "helper$delegate", "updateWatchNextRow", "", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/VodItemWithProgress;", "watchlistItems", "Lcom/gunes/tv/WatchlistPreviewItem;", "removeFromWatchNext", "streamId", "", "updateFavoritesChannel", "", "channels", "Lcom/gunes/tv/Channel;", "updateRecentTvChannel", "updateRecentRadioChannel", "updateContinueWatchingChannel", "updateWatchlistChannel", "buildContinuePreviewProgram", "Landroidx/tvprovider/media/tv/PreviewProgram;", "channelId", "item", "buildWatchlistPreviewProgram", "isChannelApproved", "", "keyPrefs", "resetAllChannels", "deleteChannel", "dumpOwnChannelsState", "reason", "setupPreviewChannels", "setupSingleChannel", "displayName", "description", "ensureOwnChannelsBrowsable", "getOrCreateChannel", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;", "ensureChannelBrowsableByProvider", "findExistingChannelId", "expectedInternalProviderId", "(Ljava/lang/String;)Ljava/lang/Long;", "insertChannelFallback", "appLinkIntentUri", "Landroid/net/Uri;", "internalProviderId", "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Long;", "buildChannelLaunchIntentUri", "storeChannelLogo", "replaceChannelPrograms", "programs", "readExistingWatchNextMap", "", "buildContinueWatchNextProgram", "Landroidx/tvprovider/media/tv/WatchNextProgram;", "buildWatchlistWatchNextProgram", "buildVodUri", "buildChannelUri", TvContractCompat.PARAM_CHANNEL, "buildWatchlistUri", "Lcom/gunes/tv/WatchlistItem;", "buildLauncherArtUri", "sourceUrl", "width", "", "height", "scale", "", "progressPercent", "setWatchNextArtwork", "Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;", "fallbackLabel", "setPreviewArtwork", "Landroidx/tvprovider/media/tv/PreviewProgram$Builder;", "buildPreparedVodArtUri", "buildWatchlistInternalProviderId", "toTvProviderMillis", "buildProgressPercent", "positionMs", "durationMs", "buildChannelCardProgram", "isRadio", "toIntentUri", "dataUri", "buildTitle", "buildWatchlistTitle", "buildEpisodeTag", "parseSeasonEpisodeTag", "Lkotlin/Pair;", "value", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class TvHomeScreenManager {
    private static final float CHANNEL_LOGO_SCALE = 0.56f;
    private static final String KEY_CONTINUE_CHANNEL_ID = "preview_channel_id_continue";
    private static final String KEY_FAV_CHANNEL_ID = "preview_channel_id_favorites";
    private static final String KEY_RECENT_RADIO_CHANNEL_ID = "preview_channel_id_recent_radio";
    private static final String KEY_RECENT_TV_CHANNEL_ID = "preview_channel_id_recent_tv";
    private static final String KEY_WATCH_CHANNEL_ID = "preview_channel_id_watchlist";
    private static final int LARGE_CARD_HEIGHT = 1000;
    private static final int LARGE_CARD_WIDTH = 1500;
    private static final int MAX_CHANNEL_PROGRAMS = 30;
    private static final int MAX_WATCH_NEXT = 20;
    private static final String PREFS = "tv_home_screen";
    private static final int SMALL_CARD_HEIGHT = 900;
    private static final int SMALL_CARD_WIDTH = 1600;
    private static final String TAG = "TvHomeScreen";
    private static final float VOD_ART_SCALE = 1.08f;
    private static final int VOD_CARD_HEIGHT = 900;
    private static final int VOD_CARD_WIDTH = 1600;
    private final Context context;

    /* JADX INFO: renamed from: helper$delegate, reason: from kotlin metadata */
    private final Lazy helper;

    /* JADX INFO: renamed from: prefs$delegate, reason: from kotlin metadata */
    private final Lazy prefs;
    public static final int $stable = 8;
    private static final int LARGE_CARD_ASPECT_RATIO = 1;
    private static final int SMALL_CARD_ASPECT_RATIO = 0;
    private static final int VOD_CARD_ASPECT_RATIO = SMALL_CARD_ASPECT_RATIO;
    private static final Object LOCK = new Object();

    public TvHomeScreenManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.prefs = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.TvHomeScreenManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return TvHomeScreenManager.prefs_delegate$lambda$0(this.f$0);
            }
        });
        this.helper = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.TvHomeScreenManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return TvHomeScreenManager.helper_delegate$lambda$0(this.f$0);
            }
        });
    }

    private final SharedPreferences getPrefs() {
        return (SharedPreferences) this.prefs.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SharedPreferences prefs_delegate$lambda$0(TvHomeScreenManager tvHomeScreenManager) {
        return tvHomeScreenManager.context.getSharedPreferences(PREFS, 0);
    }

    private final PreviewChannelHelper getHelper() {
        return (PreviewChannelHelper) this.helper.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PreviewChannelHelper helper_delegate$lambda$0(TvHomeScreenManager tvHomeScreenManager) {
        return new PreviewChannelHelper(tvHomeScreenManager.context);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void updateWatchNextRow$default(TvHomeScreenManager tvHomeScreenManager, List list, List list2, int i, Object obj) {
        if ((i & 2) != 0) {
            list2 = CollectionsKt.emptyList();
        }
        tvHomeScreenManager.updateWatchNextRow(list, list2);
    }

    public final void updateWatchNextRow(List<VodItemWithProgress> items, List<WatchlistPreviewItem> watchlistItems) {
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(watchlistItems, "watchlistItems");
        synchronized (LOCK) {
            try {
                Iterator<T> it = readExistingWatchNextMap().values().iterator();
                while (it.hasNext()) {
                    this.context.getContentResolver().delete(TvContractCompat.buildWatchNextProgramUri(((Number) it.next()).longValue()), null, null);
                }
                List<VodItemWithProgress> list = items;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator<T> it2 = list.iterator();
                while (it2.hasNext()) {
                    arrayList.add(((VodItemWithProgress) it2.next()).getPlaybackStreamId());
                }
                Set set = CollectionsKt.toSet(arrayList);
                List listCreateListBuilder = CollectionsKt.createListBuilder();
                Iterator it3 = CollectionsKt.take(items, 20).iterator();
                while (it3.hasNext()) {
                    listCreateListBuilder.add(buildContinueWatchNextProgram((VodItemWithProgress) it3.next()));
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : watchlistItems) {
                    WatchlistPreviewItem watchlistPreviewItem = (WatchlistPreviewItem) obj;
                    Set set2 = set;
                    if (!(set2 instanceof Collection) || !set2.isEmpty()) {
                        Iterator it4 = set2.iterator();
                        do {
                            if (it4.hasNext()) {
                            }
                        } while (!VodStreamIdsKt.isSameVodStreamFamily((String) it4.next(), watchlistPreviewItem.getItem().getStreamId()));
                    }
                    arrayList2.add(obj);
                }
                Iterator it5 = CollectionsKt.take(arrayList2, 20 - listCreateListBuilder.size()).iterator();
                while (it5.hasNext()) {
                    listCreateListBuilder.add(buildWatchlistWatchNextProgram((WatchlistPreviewItem) it5.next()));
                }
                Iterator it6 = CollectionsKt.build(listCreateListBuilder).iterator();
                while (it6.hasNext()) {
                    getHelper().publishWatchNextProgram((WatchNextProgram) it6.next());
                }
                Unit unit = Unit.INSTANCE;
            } catch (Exception e) {
                Integer.valueOf(Log.e(TAG, "Watch Next güncellenemedi", e));
            }
        }
    }

    public final void removeFromWatchNext(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        synchronized (LOCK) {
            try {
                Long l = readExistingWatchNextMap().get(streamId);
                if (l == null) {
                    return;
                }
                this.context.getContentResolver().delete(TvContractCompat.buildWatchNextProgramUri(l.longValue()), null, null);
            } catch (Exception e) {
                Log.e(TAG, "Watch Next öğesi silinemedi: " + streamId, e);
            }
        }
    }

    public final long updateFavoritesChannel(List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        synchronized (LOCK) {
            String string = this.context.getString(R.string.tv_preview_channel_favorites_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            String string2 = this.context.getString(R.string.tv_preview_channel_favorites_desc);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            Long orCreateChannel = getOrCreateChannel(KEY_FAV_CHANNEL_ID, string, string2);
            if (orCreateChannel == null) {
                return -1L;
            }
            long jLongValue = orCreateChannel.longValue();
            List listTake = CollectionsKt.take(channels, 30);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
            Iterator it = listTake.iterator();
            while (it.hasNext()) {
                arrayList.add(buildChannelCardProgram(jLongValue, (Channel) it.next(), false));
            }
            replaceChannelPrograms(jLongValue, arrayList);
            return jLongValue;
        }
    }

    public final long updateRecentTvChannel(List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        synchronized (LOCK) {
            String string = this.context.getString(R.string.tv_preview_channel_recent_tv_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            String string2 = this.context.getString(R.string.tv_preview_channel_recent_tv_desc);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            Long orCreateChannel = getOrCreateChannel(KEY_RECENT_TV_CHANNEL_ID, string, string2);
            if (orCreateChannel == null) {
                return -1L;
            }
            long jLongValue = orCreateChannel.longValue();
            List listTake = CollectionsKt.take(channels, 30);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
            Iterator it = listTake.iterator();
            while (it.hasNext()) {
                arrayList.add(buildChannelCardProgram(jLongValue, (Channel) it.next(), false));
            }
            replaceChannelPrograms(jLongValue, arrayList);
            return jLongValue;
        }
    }

    public final long updateRecentRadioChannel(List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        synchronized (LOCK) {
            String string = this.context.getString(R.string.tv_preview_channel_recent_radio_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            String string2 = this.context.getString(R.string.tv_preview_channel_recent_radio_desc);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            Long orCreateChannel = getOrCreateChannel(KEY_RECENT_RADIO_CHANNEL_ID, string, string2);
            if (orCreateChannel == null) {
                return -1L;
            }
            long jLongValue = orCreateChannel.longValue();
            List listTake = CollectionsKt.take(channels, 30);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
            Iterator it = listTake.iterator();
            while (it.hasNext()) {
                arrayList.add(buildChannelCardProgram(jLongValue, (Channel) it.next(), true));
            }
            replaceChannelPrograms(jLongValue, arrayList);
            return jLongValue;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ long updateContinueWatchingChannel$default(TvHomeScreenManager tvHomeScreenManager, List list, List list2, int i, Object obj) {
        if ((i & 2) != 0) {
            list2 = CollectionsKt.emptyList();
        }
        return tvHomeScreenManager.updateContinueWatchingChannel(list, list2);
    }

    public final long updateContinueWatchingChannel(List<VodItemWithProgress> items, List<WatchlistPreviewItem> watchlistItems) {
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(watchlistItems, "watchlistItems");
        synchronized (LOCK) {
            String string = this.context.getString(R.string.tv_preview_channel_continue_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            String string2 = this.context.getString(R.string.tv_preview_channel_continue_desc);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            Long orCreateChannel = getOrCreateChannel(KEY_CONTINUE_CHANNEL_ID, string, string2);
            if (orCreateChannel == null) {
                return -1L;
            }
            long jLongValue = orCreateChannel.longValue();
            List<VodItemWithProgress> list = items;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(((VodItemWithProgress) it.next()).getPlaybackStreamId());
            }
            Set set = CollectionsKt.toSet(arrayList);
            List listCreateListBuilder = CollectionsKt.createListBuilder();
            Iterator it2 = CollectionsKt.take(items, 30).iterator();
            while (it2.hasNext()) {
                listCreateListBuilder.add(buildContinuePreviewProgram(jLongValue, (VodItemWithProgress) it2.next()));
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : watchlistItems) {
                WatchlistPreviewItem watchlistPreviewItem = (WatchlistPreviewItem) obj;
                Set set2 = set;
                if (!(set2 instanceof Collection) || !set2.isEmpty()) {
                    Iterator it3 = set2.iterator();
                    do {
                        if (it3.hasNext()) {
                        }
                    } while (!VodStreamIdsKt.isSameVodStreamFamily((String) it3.next(), watchlistPreviewItem.getItem().getStreamId()));
                }
                arrayList2.add(obj);
            }
            Iterator it4 = CollectionsKt.take(arrayList2, 30 - listCreateListBuilder.size()).iterator();
            while (it4.hasNext()) {
                listCreateListBuilder.add(buildWatchlistPreviewProgram(jLongValue, (WatchlistPreviewItem) it4.next()));
            }
            replaceChannelPrograms(jLongValue, CollectionsKt.build(listCreateListBuilder));
            return jLongValue;
        }
    }

    public final long updateWatchlistChannel(List<WatchlistPreviewItem> items) {
        Intrinsics.checkNotNullParameter(items, "items");
        synchronized (LOCK) {
            String string = this.context.getString(R.string.tv_preview_channel_watchlist_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            String string2 = this.context.getString(R.string.tv_preview_channel_watchlist_desc);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            Long orCreateChannel = getOrCreateChannel(KEY_WATCH_CHANNEL_ID, string, string2);
            if (orCreateChannel == null) {
                return -1L;
            }
            long jLongValue = orCreateChannel.longValue();
            List listTake = CollectionsKt.take(items, 30);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
            Iterator it = listTake.iterator();
            while (it.hasNext()) {
                arrayList.add(buildWatchlistPreviewProgram(jLongValue, (WatchlistPreviewItem) it.next()));
            }
            replaceChannelPrograms(jLongValue, arrayList);
            return jLongValue;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final PreviewProgram buildContinuePreviewProgram(long channelId, VodItemWithProgress item) {
        String coverImageUrl = item.getVodItem().getCoverImageUrl();
        if (coverImageUrl == null) {
            coverImageUrl = item.getVodItem().getPosterUrl();
        }
        int tvProviderMillis = toTvProviderMillis(item.getDurationMs());
        int iCoerceIn = (int) RangesKt.coerceIn(item.getLastPositionMs(), 1L, RangesKt.coerceAtLeast(tvProviderMillis - 1, 1));
        int iBuildProgressPercent = buildProgressPercent(item.getLastPositionMs(), item.getDurationMs());
        PreviewProgram.Builder builder = (PreviewProgram.Builder) new PreviewProgram.Builder().setChannelId(channelId).setTitle(buildTitle(item));
        String plot = item.getVodItem().getPlot();
        if (plot == null) {
            plot = item.getVodItem().getName();
        }
        PreviewProgram.Builder builder2 = (PreviewProgram.Builder) builder.setDescription(plot);
        Intrinsics.checkNotNull(builder2);
        setPreviewArtwork(builder2, coverImageUrl, item.getVodItem().getName(), iBuildProgressPercent);
        int i = VOD_CARD_ASPECT_RATIO;
        PreviewProgram previewProgramBuild = builder2.setPosterArtAspectRatio(i).setThumbnailAspectRatio(i).setType(StringsKt.equals(item.getVodItem().getType(), "movie", true) ? 0 : 3).setLastPlaybackPositionMillis(iCoerceIn).setDurationMillis(tvProviderMillis).setIntentUri(buildVodUri(item)).build();
        Intrinsics.checkNotNullExpressionValue(previewProgramBuild, "build(...)");
        return previewProgramBuild;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final PreviewProgram buildWatchlistPreviewProgram(long channelId, WatchlistPreviewItem item) {
        PreviewProgram.Builder builder = (PreviewProgram.Builder) ((PreviewProgram.Builder) new PreviewProgram.Builder().setChannelId(channelId).setTitle(buildWatchlistTitle(item.getItem()))).setDescription(item.getItem().getName());
        Intrinsics.checkNotNull(builder);
        String artUrl = item.getArtUrl();
        if (artUrl == null) {
            artUrl = item.getItem().getPosterUrl();
        }
        setPreviewArtwork$default(this, builder, artUrl, item.getItem().getName(), 0, 4, null);
        int i = VOD_CARD_ASPECT_RATIO;
        PreviewProgram previewProgramBuild = builder.setPosterArtAspectRatio(i).setThumbnailAspectRatio(i).setType(!StringsKt.equals(item.getItem().getType(), "movie", true) ? 1 : 0).setIntentUri(buildWatchlistUri(item.getItem())).build();
        Intrinsics.checkNotNullExpressionValue(previewProgramBuild, "build(...)");
        return previewProgramBuild;
    }

    public final boolean isChannelApproved(String keyPrefs) {
        Intrinsics.checkNotNullParameter(keyPrefs, "keyPrefs");
        return getPrefs().getLong(keyPrefs, -1L) != -1;
    }

    public final void resetAllChannels() {
        try {
            List<PreviewChannel> allChannels = getHelper().getAllChannels();
            Intrinsics.checkNotNullExpressionValue(allChannels, "getAllChannels(...)");
            Iterator<T> it = allChannels.iterator();
            while (it.hasNext()) {
                try {
                    getHelper().deletePreviewChannel(((PreviewChannel) it.next()).getId());
                } catch (Exception unused) {
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "Kanallar helper ile temizlenemedi", e);
        }
        getPrefs().edit().remove(KEY_FAV_CHANNEL_ID).remove(KEY_WATCH_CHANNEL_ID).remove(KEY_CONTINUE_CHANNEL_ID).remove(KEY_RECENT_TV_CHANNEL_ID).remove(KEY_RECENT_RADIO_CHANNEL_ID).apply();
        Log.d(TAG, "Tüm preview kanalları sıfırlandı");
    }

    public final void deleteChannel(String keyPrefs) {
        Intrinsics.checkNotNullParameter(keyPrefs, "keyPrefs");
        long j = getPrefs().getLong(keyPrefs, -1L);
        if (j != -1) {
            try {
                getHelper().deletePreviewChannel(j);
            } catch (Exception e) {
                Log.e(TAG, "Channel silinemedi", e);
            }
            getPrefs().edit().remove(keyPrefs).apply();
        }
    }

    public final void dumpOwnChannelsState(String reason) {
        int i;
        Intrinsics.checkNotNullParameter(reason, "reason");
        try {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            Cursor cursorQuery = this.context.getContentResolver().query(TvContractCompat.PreviewPrograms.CONTENT_URI, new String[]{"channel_id"}, null, null, null);
            int i2 = 1;
            int i3 = 0;
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    while (cursor2.moveToNext()) {
                        long j = cursor2.getLong(0);
                        Long lValueOf = Long.valueOf(j);
                        Integer num = (Integer) linkedHashMap.get(Long.valueOf(j));
                        linkedHashMap.put(lValueOf, Integer.valueOf((num != null ? num.intValue() : 0) + 1));
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(cursor, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            }
            Cursor cursorQuery2 = this.context.getContentResolver().query(TvContractCompat.Channels.CONTENT_URI, new String[]{"_id", TvContractCompat.Channels.COLUMN_DISPLAY_NAME, "browsable", "internal_provider_id", TvContractCompat.BaseTvColumns.COLUMN_PACKAGE_NAME}, null, null, null);
            if (cursorQuery2 != null) {
                Cursor cursor3 = cursorQuery2;
                try {
                    Cursor cursor4 = cursor3;
                    int i4 = 0;
                    while (cursor4.moveToNext()) {
                        long j2 = cursor4.getLong(i3);
                        String string = cursor4.getString(i2);
                        int i5 = cursor4.getInt(2);
                        String string2 = cursor4.getString(3);
                        if (Intrinsics.areEqual(cursor4.getString(4), this.context.getPackageName())) {
                            i4++;
                            Integer num2 = (Integer) linkedHashMap.get(Long.valueOf(j2));
                            Log.d(TAG, "TV_DEBUG[" + reason + "] channelId=" + j2 + " name=" + string + " browsable=" + i5 + " internalId=" + string2 + " programCount=" + (num2 != null ? num2.intValue() : 0));
                        }
                        i2 = 1;
                        i3 = 0;
                    }
                    Unit unit2 = Unit.INSTANCE;
                    CloseableKt.closeFinally(cursor3, null);
                    i = i4;
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(cursor3, th3);
                        throw th4;
                    }
                }
            } else {
                i = 0;
            }
            Log.d(TAG, "TV_DEBUG[" + reason + "] ownChannelCount=" + i);
        } catch (Exception e) {
            Log.w(TAG, "TV_DEBUG[" + reason + "] channel dump failed", e);
        }
    }

    public final void setupPreviewChannels() {
        String string = this.context.getString(R.string.tv_preview_channel_continue_title);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        String string2 = this.context.getString(R.string.tv_preview_channel_continue_desc);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        Long orCreateChannel = getOrCreateChannel(KEY_CONTINUE_CHANNEL_ID, string, string2);
        String string3 = this.context.getString(R.string.tv_preview_channel_favorites_title);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        String string4 = this.context.getString(R.string.tv_preview_channel_favorites_desc);
        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
        Long orCreateChannel2 = getOrCreateChannel(KEY_FAV_CHANNEL_ID, string3, string4);
        String string5 = this.context.getString(R.string.tv_preview_channel_watchlist_title);
        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
        String string6 = this.context.getString(R.string.tv_preview_channel_watchlist_desc);
        Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
        Long orCreateChannel3 = getOrCreateChannel(KEY_WATCH_CHANNEL_ID, string5, string6);
        String string7 = this.context.getString(R.string.tv_preview_channel_recent_tv_title);
        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
        String string8 = this.context.getString(R.string.tv_preview_channel_recent_tv_desc);
        Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
        Long orCreateChannel4 = getOrCreateChannel(KEY_RECENT_TV_CHANNEL_ID, string7, string8);
        String string9 = this.context.getString(R.string.tv_preview_channel_recent_radio_title);
        Intrinsics.checkNotNullExpressionValue(string9, "getString(...)");
        String string10 = this.context.getString(R.string.tv_preview_channel_recent_radio_desc);
        Intrinsics.checkNotNullExpressionValue(string10, "getString(...)");
        Log.d(TAG, "setupPreviewChannels tamamlandı: continue=" + orCreateChannel + ", fav=" + orCreateChannel2 + ", watch=" + orCreateChannel3 + ", recentTv=" + orCreateChannel4 + ", recentRadio=" + getOrCreateChannel(KEY_RECENT_RADIO_CHANNEL_ID, string9, string10));
    }

    public final void setupSingleChannel(String keyPrefs, String displayName, String description) {
        Intrinsics.checkNotNullParameter(keyPrefs, "keyPrefs");
        Intrinsics.checkNotNullParameter(displayName, "displayName");
        Intrinsics.checkNotNullParameter(description, "description");
        getOrCreateChannel(keyPrefs, displayName, description);
    }

    public final void ensureOwnChannelsBrowsable() {
        try {
            Cursor cursorQuery = this.context.getContentResolver().query(TvContractCompat.Channels.CONTENT_URI, new String[]{"_id", TvContractCompat.BaseTvColumns.COLUMN_PACKAGE_NAME, "browsable"}, null, null, null);
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    while (cursor2.moveToNext()) {
                        long j = cursor2.getLong(0);
                        if (Intrinsics.areEqual(cursor2.getString(1), this.context.getPackageName())) {
                            ensureChannelBrowsableByProvider(j);
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(cursor, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "ensureOwnChannelsBrowsable başarısız", e);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v23, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v26, types: [android.content.SharedPreferences$Editor] */
    /* JADX WARN: Type inference failed for: r15v0 */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v10 */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v12 */
    /* JADX WARN: Type inference failed for: r15v13 */
    /* JADX WARN: Type inference failed for: r15v14 */
    /* JADX WARN: Type inference failed for: r15v2, types: [android.content.ContentResolver] */
    /* JADX WARN: Type inference failed for: r15v3 */
    /* JADX WARN: Type inference failed for: r15v6 */
    /* JADX WARN: Type inference failed for: r15v8 */
    /* JADX WARN: Type inference failed for: r21v0, types: [com.gunes.tv.TvHomeScreenManager] */
    /* JADX WARN: Type inference failed for: r6v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v1, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v3, types: [long] */
    /* JADX WARN: Type inference failed for: r6v4, types: [long] */
    /* JADX WARN: Type inference failed for: r6v6 */
    /* JADX WARN: Type inference failed for: r6v8 */
    /* JADX WARN: Type inference failed for: r6v9 */
    /* JADX WARN: Type inference failed for: r9v10, types: [java.lang.Long] */
    private final Long getOrCreateChannel(String keyPrefs, String displayName, String description) {
        ?? contentResolver;
        boolean z;
        ?? r15;
        ?? LongValue = "PreviewChannelHelper publish hatasi, raw insert denenecek: ";
        String str = "gunestv_" + keyPrefs;
        long j = getPrefs().getLong(keyPrefs, -1L);
        if (j != -1) {
            try {
                contentResolver = this.context.getContentResolver();
                Cursor cursorQuery = contentResolver.query(TvContractCompat.buildChannelUri(j), new String[]{"_id", "internal_provider_id"}, null, null, null);
                try {
                    if (cursorQuery != null) {
                        Cursor cursor = cursorQuery;
                        try {
                            Cursor cursor2 = cursor;
                            contentResolver = 1;
                            boolean zAreEqual = !cursor2.moveToFirst() ? false : Intrinsics.areEqual(cursor2.getString(1), str);
                            z = false;
                            CloseableKt.closeFinally(cursor, null);
                            if (zAreEqual) {
                                ensureChannelBrowsableByProvider(j);
                                return Long.valueOf(j);
                            }
                        } catch (Throwable th) {
                            contentResolver = 0;
                            contentResolver = 0;
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(cursor, th);
                                throw th2;
                            }
                        }
                    } else {
                        z = false;
                    }
                    getPrefs().edit().remove(keyPrefs).apply();
                    Log.w(TAG, "Kanal kaydi gecersiz/silinmis, yeniden olusturulacak: " + displayName + " (eski id=" + j + ")");
                    r15 = z;
                } catch (Exception e) {
                    e = e;
                    Log.w(TAG, "Kanal sorgulama hatasi, stale id temizleniyor: " + displayName + " (id=" + j + ")", e);
                    getPrefs().edit().remove(keyPrefs).apply();
                    r15 = contentResolver;
                }
            } catch (Exception e2) {
                e = e2;
                contentResolver = 0;
            }
        } else {
            r15 = 0;
        }
        Long lFindExistingChannelId = findExistingChannelId(str);
        if (lFindExistingChannelId != null) {
            long jLongValue = lFindExistingChannelId.longValue();
            getPrefs().edit().putLong(keyPrefs, jLongValue).apply();
            ensureChannelBrowsableByProvider(jLongValue);
            return Long.valueOf(jLongValue);
        }
        try {
            Uri uriBuildChannelLaunchIntentUri = buildChannelLaunchIntentUri(keyPrefs);
            PreviewChannel previewChannelBuild = new PreviewChannel.Builder().setDisplayName(displayName).setDescription(description).setAppLinkIntentUri(uriBuildChannelLaunchIntentUri).setInternalProviderId(str).build();
            try {
                if (Intrinsics.areEqual(keyPrefs, KEY_CONTINUE_CHANNEL_ID)) {
                    LongValue = getHelper().publishDefaultChannel(previewChannelBuild);
                } else {
                    LongValue = getHelper().publishChannel(previewChannelBuild);
                }
            } catch (Exception e3) {
                Log.w(TAG, ((String) LongValue) + displayName, e3);
                Long lInsertChannelFallback = insertChannelFallback(displayName, description, uriBuildChannelLaunchIntentUri, str);
                if (lInsertChannelFallback == null) {
                    throw e3;
                }
                LongValue = lInsertChannelFallback.longValue();
            }
            Log.d(TAG, "Preview channel oluşturuldu: " + displayName + " (id=" + LongValue + ")");
            storeChannelLogo(LongValue);
            ensureChannelBrowsableByProvider(LongValue);
            getPrefs().edit().putLong(keyPrefs, LongValue).apply();
            return Long.valueOf((long) LongValue);
        } catch (Exception e4) {
            Log.e(TAG, "Channel oluşturulamadı: " + displayName, e4);
            return r15;
        }
    }

    private final void ensureChannelBrowsableByProvider(long channelId) {
        if (Build.VERSION.SDK_INT >= 33) {
            return;
        }
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put("browsable", (Integer) 1);
            this.context.getContentResolver().update(TvContractCompat.buildChannelUri(channelId), contentValues, null, null);
        } catch (SecurityException unused) {
        } catch (Exception e) {
            Log.w(TAG, "Kanal browsable güncellenemedi: id=" + channelId + ": " + e.getMessage());
        }
    }

    private final Long findExistingChannelId(String expectedInternalProviderId) {
        Object next;
        try {
            List<PreviewChannel> allChannels = getHelper().getAllChannels();
            Intrinsics.checkNotNullExpressionValue(allChannels, "getAllChannels(...)");
            Iterator<T> it = allChannels.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((PreviewChannel) next).getInternalProviderId(), expectedInternalProviderId));
            PreviewChannel previewChannel = (PreviewChannel) next;
            if (previewChannel != null) {
                return Long.valueOf(previewChannel.getId());
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private final Long insertChannelFallback(String displayName, String description, Uri appLinkIntentUri, String internalProviderId) {
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put("type", TvContractCompat.Channels.TYPE_PREVIEW);
            contentValues.put(TvContractCompat.Channels.COLUMN_DISPLAY_NAME, displayName);
            contentValues.put("description", description);
            contentValues.put(TvContractCompat.Channels.COLUMN_APP_LINK_INTENT_URI, appLinkIntentUri.toString());
            contentValues.put("internal_provider_id", internalProviderId);
            Uri uriInsert = this.context.getContentResolver().insert(TvContractCompat.Channels.CONTENT_URI, contentValues);
            if (uriInsert == null) {
                return null;
            }
            return Long.valueOf(ContentUris.parseId(uriInsert));
        } catch (Exception e) {
            Log.e(TAG, "Raw channel insert fallback başarısız: " + displayName, e);
            return null;
        }
    }

    private final Uri buildChannelLaunchIntentUri(String keyPrefs) {
        Uri uriBuild = new Uri.Builder().scheme("gunestv").authority("launch").appendQueryParameter(TvContractCompat.PARAM_CHANNEL, keyPrefs).build();
        Intrinsics.checkNotNull(uriBuild);
        return toIntentUri(uriBuild);
    }

    private final void storeChannelLogo(long channelId) {
        try {
            Drawable applicationIcon = this.context.getPackageManager().getApplicationIcon(this.context.getPackageName());
            Intrinsics.checkNotNullExpressionValue(applicationIcon, "getApplicationIcon(...)");
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(80, 80, Bitmap.Config.ARGB_8888);
            Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            applicationIcon.setBounds(0, 0, 80, 80);
            applicationIcon.draw(canvas);
            OutputStream outputStreamOpenOutputStream = this.context.getContentResolver().openOutputStream(TvContractCompat.buildChannelLogoUri(channelId));
            if (outputStreamOpenOutputStream != null) {
                OutputStream outputStream = outputStreamOpenOutputStream;
                try {
                    Boolean.valueOf(bitmapCreateBitmap.compress(Bitmap.CompressFormat.PNG, 100, outputStream));
                    CloseableKt.closeFinally(outputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(outputStream, th);
                        throw th2;
                    }
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "Kanal logosu kaydedilemedi: channelId=" + channelId, e);
        }
    }

    private final void replaceChannelPrograms(long channelId, List<PreviewProgram> programs) {
        try {
            ArrayList arrayList = new ArrayList();
            Cursor cursorQuery = this.context.getContentResolver().query(TvContractCompat.PreviewPrograms.CONTENT_URI, new String[]{"_id", "channel_id"}, null, null, null);
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    while (cursor2.moveToNext()) {
                        long j = cursor2.getLong(0);
                        if (cursor2.getLong(1) == channelId) {
                            arrayList.add(Long.valueOf(j));
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(cursor, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.context.getContentResolver().delete(TvContractCompat.buildPreviewProgramUri(((Number) it.next()).longValue()), null, null);
            }
            Iterator<T> it2 = programs.iterator();
            while (it2.hasNext()) {
                this.context.getContentResolver().insert(TvContractCompat.PreviewPrograms.CONTENT_URI, ((PreviewProgram) it2.next()).toContentValues());
            }
        } catch (Exception e) {
            Log.e(TAG, "Channel programları güncellenemedi: channelId=" + channelId, e);
        }
    }

    private final Map<String, Long> readExistingWatchNextMap() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        try {
            Cursor cursorQuery = this.context.getContentResolver().query(TvContractCompat.WatchNextPrograms.CONTENT_URI, new String[]{"_id", "internal_provider_id", TvContractCompat.BaseTvColumns.COLUMN_PACKAGE_NAME}, null, null, null);
            if (cursorQuery == null) {
                return linkedHashMap;
            }
            Cursor cursor = cursorQuery;
            try {
                Cursor cursor2 = cursor;
                while (cursor2.moveToNext()) {
                    long j = cursor2.getLong(0);
                    String string = cursor2.getString(1);
                    if (string != null && Intrinsics.areEqual(cursor2.getString(2), this.context.getPackageName())) {
                        linkedHashMap.put(string, Long.valueOf(j));
                    }
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(cursor, null);
                return linkedHashMap;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(cursor, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
            Log.e(TAG, "Watch Next listesi okunamadı", e);
            return linkedHashMap;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final WatchNextProgram buildContinueWatchNextProgram(VodItemWithProgress item) {
        String coverImageUrl = item.getVodItem().getCoverImageUrl();
        if (coverImageUrl == null) {
            coverImageUrl = item.getVodItem().getPosterUrl();
        }
        int tvProviderMillis = toTvProviderMillis(item.getDurationMs());
        int iCoerceIn = (int) RangesKt.coerceIn(item.getLastPositionMs(), 1L, RangesKt.coerceAtLeast(tvProviderMillis - 1, 1));
        int iBuildProgressPercent = buildProgressPercent(item.getLastPositionMs(), item.getDurationMs());
        WatchNextProgram.Builder builder = (WatchNextProgram.Builder) ((WatchNextProgram.Builder) new WatchNextProgram.Builder().setPackageName(this.context.getPackageName())).setInternalProviderId(item.getPlaybackStreamId()).setContentId(item.getPlaybackStreamId()).setWatchNextType(0).setTitle(buildTitle(item));
        String plot = item.getVodItem().getPlot();
        if (plot == null) {
            plot = item.getVodItem().getName();
        }
        WatchNextProgram.Builder builder2 = (WatchNextProgram.Builder) builder.setDescription(plot);
        Intrinsics.checkNotNull(builder2);
        setWatchNextArtwork(builder2, coverImageUrl, item.getVodItem().getName(), iBuildProgressPercent);
        int i = VOD_CARD_ASPECT_RATIO;
        WatchNextProgram watchNextProgramBuild = builder2.setPosterArtAspectRatio(i).setThumbnailAspectRatio(i).setType(Intrinsics.areEqual(item.getVodItem().getType(), "movie") ? 0 : 3).setLastPlaybackPositionMillis(iCoerceIn).setDurationMillis(tvProviderMillis).setLastEngagementTimeUtcMillis(System.currentTimeMillis()).setIntentUri(buildVodUri(item)).build();
        Intrinsics.checkNotNull(watchNextProgramBuild);
        return watchNextProgramBuild;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final WatchNextProgram buildWatchlistWatchNextProgram(WatchlistPreviewItem item) {
        WatchNextProgram.Builder builder = (WatchNextProgram.Builder) ((WatchNextProgram.Builder) ((WatchNextProgram.Builder) new WatchNextProgram.Builder().setPackageName(this.context.getPackageName())).setInternalProviderId(buildWatchlistInternalProviderId(item.getItem())).setContentId(item.getItem().getSourceId() + ":" + item.getItem().getStreamId()).setWatchNextType(1).setTitle(buildWatchlistTitle(item.getItem()))).setDescription(item.getItem().getName());
        Intrinsics.checkNotNull(builder);
        String artUrl = item.getArtUrl();
        if (artUrl == null) {
            artUrl = item.getItem().getPosterUrl();
        }
        setWatchNextArtwork$default(this, builder, artUrl, item.getItem().getName(), 0, 4, null);
        int i = VOD_CARD_ASPECT_RATIO;
        WatchNextProgram watchNextProgramBuild = builder.setPosterArtAspectRatio(i).setThumbnailAspectRatio(i).setType(1 ^ (StringsKt.equals(item.getItem().getType(), "movie", true) ? 1 : 0)).setLastEngagementTimeUtcMillis(item.getItem().getAddedTimestamp()).setIntentUri(buildWatchlistUri(item.getItem())).build();
        Intrinsics.checkNotNull(watchNextProgramBuild);
        return watchNextProgramBuild;
    }

    private final Uri buildVodUri(VodItemWithProgress item) {
        Uri uriBuild = new Uri.Builder().scheme("gunestv").authority("play").path("vod").appendQueryParameter("sourceId", String.valueOf(item.getVodItem().getSourceId())).appendQueryParameter("streamId", item.getPlaybackStreamId()).appendQueryParameter("startMs", String.valueOf(item.getLastPositionMs())).appendQueryParameter("type", item.getVodItem().getType()).build();
        Intrinsics.checkNotNull(uriBuild);
        return toIntentUri(uriBuild);
    }

    private final Uri buildChannelUri(Channel channel) {
        Uri.Builder builderAppendQueryParameter = new Uri.Builder().scheme("gunestv").authority("play").path(TvContractCompat.PARAM_CHANNEL).appendQueryParameter("channelId", channel.getId()).appendQueryParameter("name", channel.getName()).appendQueryParameter(ImagesContract.URL, channel.getUrl());
        String logo = channel.getLogo();
        if (logo == null) {
            logo = "";
        }
        Uri uriBuild = builderAppendQueryParameter.appendQueryParameter(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, logo).build();
        Intrinsics.checkNotNull(uriBuild);
        return toIntentUri(uriBuild);
    }

    private final Uri buildWatchlistUri(WatchlistItem item) {
        Uri uriBuild = new Uri.Builder().scheme("gunestv").authority("play").path(HomeSectionsPreferenceManager.ID_WATCHLIST).appendQueryParameter("sourceId", String.valueOf(item.getSourceId())).appendQueryParameter("streamId", item.getStreamId()).appendQueryParameter("type", item.getType()).build();
        Intrinsics.checkNotNull(uriBuild);
        return toIntentUri(uriBuild);
    }

    static /* synthetic */ Uri buildLauncherArtUri$default(TvHomeScreenManager tvHomeScreenManager, String str, int i, int i2, float f, int i3, int i4, Object obj) {
        if ((i4 & 16) != 0) {
            i3 = 0;
        }
        return tvHomeScreenManager.buildLauncherArtUri(str, i, i2, f, i3);
    }

    private final Uri buildLauncherArtUri(String sourceUrl, int width, int height, float scale, int progressPercent) {
        Object objM11376constructorimpl;
        Uri uriBuildUri = LauncherArtworkProvider.INSTANCE.buildUri(this.context, sourceUrl, width, height, scale, progressPercent);
        try {
            Result.Companion companion = Result.INSTANCE;
            TvHomeScreenManager tvHomeScreenManager = this;
            ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = this.context.getContentResolver().openFileDescriptor(uriBuildUri, "r");
            Unit unit = null;
            if (parcelFileDescriptorOpenFileDescriptor != null) {
                ParcelFileDescriptor parcelFileDescriptor = parcelFileDescriptorOpenFileDescriptor;
                try {
                    Unit unit2 = Unit.INSTANCE;
                    CloseableKt.closeFinally(parcelFileDescriptor, null);
                    unit = Unit.INSTANCE;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(parcelFileDescriptor, th);
                        throw th2;
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(unit);
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "Launcher afisi cache'lenemedi: " + sourceUrl, thM11379exceptionOrNullimpl);
        }
        return uriBuildUri;
    }

    static /* synthetic */ void setWatchNextArtwork$default(TvHomeScreenManager tvHomeScreenManager, WatchNextProgram.Builder builder, String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 0;
        }
        tvHomeScreenManager.setWatchNextArtwork(builder, str, str2, i);
    }

    private final void setWatchNextArtwork(WatchNextProgram.Builder builder, String str, String str2, int i) {
        Uri uriBuildPreparedVodArtUri = buildPreparedVodArtUri(str, str2, i);
        builder.setPosterArtUri(uriBuildPreparedVodArtUri);
        builder.setThumbnailUri(uriBuildPreparedVodArtUri);
    }

    static /* synthetic */ void setPreviewArtwork$default(TvHomeScreenManager tvHomeScreenManager, PreviewProgram.Builder builder, String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 0;
        }
        tvHomeScreenManager.setPreviewArtwork(builder, str, str2, i);
    }

    private final void setPreviewArtwork(PreviewProgram.Builder builder, String str, String str2, int i) {
        Uri uriBuildPreparedVodArtUri = buildPreparedVodArtUri(str, str2, i);
        builder.setPosterArtUri(uriBuildPreparedVodArtUri);
        builder.setThumbnailUri(uriBuildPreparedVodArtUri);
    }

    static /* synthetic */ Uri buildPreparedVodArtUri$default(TvHomeScreenManager tvHomeScreenManager, String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 0;
        }
        return tvHomeScreenManager.buildPreparedVodArtUri(str, str2, i);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001b  */
    /* JADX WARN: Instruction removed from duplicated block: B:10:0x001b, please report this as an issue */
    private final Uri buildPreparedVodArtUri(String sourceUrl, String fallbackLabel, int progressPercent) {
        String string;
        if (sourceUrl == null || (string = StringsKt.trim((CharSequence) sourceUrl).toString()) == null) {
            string = "placeholder:" + fallbackLabel;
        } else {
            if (string.length() <= 0) {
                string = null;
            }
            if (string == null) {
                string = "placeholder:" + fallbackLabel;
            }
        }
        return buildLauncherArtUri(string, WindowSizeClass.WIDTH_DP_EXTRA_LARGE_LOWER_BOUND, 900, VOD_ART_SCALE, progressPercent);
    }

    private final String buildWatchlistInternalProviderId(WatchlistItem item) {
        return "watchlist:" + item.getSourceId() + ":" + item.getStreamId();
    }

    private final int toTvProviderMillis(long j) {
        return (int) RangesKt.coerceIn(j, 1L, SieveCacheKt.NodeLinkMask);
    }

    private final int buildProgressPercent(long positionMs, long durationMs) {
        if (positionMs <= 0 || durationMs <= 0) {
            return 0;
        }
        return RangesKt.coerceIn((int) ((positionMs * ((long) 100)) / durationMs), 1, 99);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final PreviewProgram buildChannelCardProgram(long channelId, Channel channel, boolean isRadio) {
        int i = isRadio ? SMALL_CARD_ASPECT_RATIO : LARGE_CARD_ASPECT_RATIO;
        int i2 = isRadio ? WindowSizeClass.WIDTH_DP_EXTRA_LARGE_LOWER_BOUND : 1500;
        int i3 = isRadio ? 900 : 1000;
        PreviewProgram.Builder intentUri = ((PreviewProgram.Builder) new PreviewProgram.Builder().setChannelId(channelId).setTitle(channel.getName())).setType(isRadio ? 11 : 4).setPosterArtAspectRatio(i).setThumbnailAspectRatio(i).setIntentUri(buildChannelUri(channel));
        String logo = channel.getLogo();
        String str = null;
        String string = logo != null ? StringsKt.trim((CharSequence) logo).toString() : null;
        String str2 = string;
        if (str2 != null && str2.length() != 0) {
            str = string;
        }
        if (str == null) {
            str = "placeholder:" + channel.getName();
        }
        Uri uriBuildLauncherArtUri$default = buildLauncherArtUri$default(this, str, i2, i3, CHANNEL_LOGO_SCALE, 0, 16, null);
        intentUri.setPosterArtUri(uriBuildLauncherArtUri$default);
        intentUri.setThumbnailUri(uriBuildLauncherArtUri$default);
        PreviewProgram previewProgramBuild = intentUri.build();
        Intrinsics.checkNotNullExpressionValue(previewProgramBuild, "build(...)");
        return previewProgramBuild;
    }

    private final Uri toIntentUri(Uri dataUri) {
        Intent intent = new Intent("android.intent.action.VIEW", dataUri);
        intent.setPackage(this.context.getPackageName());
        intent.addCategory("android.intent.category.BROWSABLE");
        Uri uri = Uri.parse(intent.toUri(1));
        Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
        return uri;
    }

    private final String buildTitle(VodItemWithProgress item) {
        String string;
        if (StringsKt.equals(item.getVodItem().getType(), "series", true)) {
            string = this.context.getString(R.string.tv_preview_content_type_series);
        } else {
            string = this.context.getString(R.string.tv_preview_content_type_movie);
        }
        Intrinsics.checkNotNull(string);
        String strBuildEpisodeTag = buildEpisodeTag(item);
        String name = item.getVodItem().getName();
        String episodeTitle = item.getEpisodeTitle();
        String str = null;
        String string2 = episodeTitle != null ? StringsKt.trim((CharSequence) episodeTitle).toString() : null;
        String str2 = string2;
        if (str2 != null && str2.length() != 0) {
            str = string2;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(string);
        String str3 = strBuildEpisodeTag;
        if (str3 != null && str3.length() != 0) {
            sb.append(" ");
            sb.append(strBuildEpisodeTag);
        }
        sb.append(" | ");
        sb.append(name);
        String str4 = str;
        if (str4 != null && str4.length() != 0) {
            sb.append(" - ");
            sb.append(str);
        }
        return sb.toString();
    }

    private final String buildWatchlistTitle(WatchlistItem item) {
        String string;
        if (StringsKt.equals(item.getType(), "series", true)) {
            string = this.context.getString(R.string.tv_preview_content_type_series);
        } else {
            string = this.context.getString(R.string.tv_preview_content_type_movie);
        }
        Intrinsics.checkNotNull(string);
        return string + " | " + item.getName();
    }

    private final String buildEpisodeTag(VodItemWithProgress item) {
        if (!StringsKt.equals(item.getVodItem().getType(), "series", true)) {
            return null;
        }
        String episodeTitle = item.getEpisodeTitle();
        Pair<Integer, Integer> seasonEpisodeTag = episodeTitle != null ? parseSeasonEpisodeTag(episodeTitle) : null;
        if (seasonEpisodeTag == null) {
            Integer episodeNumber = item.getEpisodeNumber();
            seasonEpisodeTag = episodeNumber != null ? TuplesKt.to(1, Integer.valueOf(episodeNumber.intValue())) : null;
        }
        if (seasonEpisodeTag == null) {
            return null;
        }
        int iIntValue = seasonEpisodeTag.component1().intValue();
        int iIntValue2 = seasonEpisodeTag.component2().intValue();
        return ExifInterface.LATITUDE_SOUTH + StringsKt.padStart(String.valueOf(iIntValue), 2, '0') + ExifInterface.LONGITUDE_EAST + StringsKt.padStart(String.valueOf(iIntValue2), 2, '0');
    }

    private final Pair<Integer, Integer> parseSeasonEpisodeTag(String value) {
        Integer intOrNull;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("(?i)s\\s*(\\d{1,2})\\s*e\\s*(\\d{1,3})"), value, 0, 2, null);
        if (matchResultFind$default != null && (intOrNull = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(1))) != null) {
            intOrNull.intValue();
            Integer intOrNull2 = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(2));
            if (intOrNull2 != null) {
                intOrNull2.intValue();
                return TuplesKt.to(intOrNull, intOrNull2);
            }
        }
        return null;
    }
}
