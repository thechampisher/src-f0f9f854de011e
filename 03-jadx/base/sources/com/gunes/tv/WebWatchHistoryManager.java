package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: WebWatchHistoryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\b\u0007\u0018\u0000 %2\u00020\u0001:\u0001%B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bJ\u0010\u0010\r\u001a\u0004\u0018\u00010\f2\u0006\u0010\u000e\u001a\u00020\u000fJV\u0010\u0010\u001a\u00020\f2\u0006\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u000f2\b\u0010\u0014\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0015\u001a\u00020\u000f2\u0014\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f\u0018\u00010\u00172\u000e\b\u0002\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00190\u000bJ\u001e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001dJ\u0016\u0010\u001f\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0014\u001a\u00020\u000fJ\u000e\u0010 \u001a\u00020!2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0006\u0010\"\u001a\u00020\u001bJ\u0016\u0010#\u001a\u00020!2\f\u0010$\u001a\b\u0012\u0004\u0012\u00020\f0\u000bH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006&"}, d2 = {"Lcom/gunes/tv/WebWatchHistoryManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "gson", "Lcom/google/gson/Gson;", "getRecentItems", "", "Lcom/gunes/tv/WebWatchItem;", "getItem", "id", "", "recordPlayback", "pageUrl", "mediaUrl", TvContractCompat.ProgramColumns.COLUMN_TITLE, "posterUrl", "playbackMode", "headers", "", "subtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "updateProgress", "", "lastPositionMs", "", "durationMs", "updatePoster", "removeItem", "", "clearAll", "saveItems", FirebaseAnalytics.Param.ITEMS, "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WebWatchHistoryManager {
    private static final String KEY_HISTORY = "web_watched_items_json";
    private static final int MAX_ITEMS = 30;
    private static final String PREFS_NAME = "web_watch_history_prefs";
    private static final String TAG = "WebWatchHistory";
    private static volatile WebWatchHistoryManager instance;
    private final Gson gson;
    private final SharedPreferences prefs;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public /* synthetic */ WebWatchHistoryManager(Context context, DefaultConstructorMarker defaultConstructorMarker) {
        this(context);
    }

    private WebWatchHistoryManager(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
        this.gson = new Gson();
    }

    /* JADX INFO: compiled from: WebWatchHistoryManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005J\u0010\u0010\u0012\u001a\u00020\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/WebWatchHistoryManager$Companion;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "KEY_HISTORY", "MAX_ITEMS", "", "instance", "Lcom/gunes/tv/WebWatchHistoryManager;", "getInstance", "context", "Landroid/content/Context;", "generateId", "pageUrl", "mediaUrl", "cleanWebTitle", "rawTitle", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final WebWatchHistoryManager getInstance(Context context) {
            WebWatchHistoryManager webWatchHistoryManager;
            Intrinsics.checkNotNullParameter(context, "context");
            WebWatchHistoryManager webWatchHistoryManager2 = WebWatchHistoryManager.instance;
            if (webWatchHistoryManager2 != null) {
                return webWatchHistoryManager2;
            }
            synchronized (this) {
                webWatchHistoryManager = WebWatchHistoryManager.instance;
                if (webWatchHistoryManager == null) {
                    Context applicationContext = context.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                    webWatchHistoryManager = new WebWatchHistoryManager(applicationContext, null);
                    Companion companion = WebWatchHistoryManager.INSTANCE;
                    WebWatchHistoryManager.instance = webWatchHistoryManager;
                }
            }
            return webWatchHistoryManager;
        }

        public final String generateId(String pageUrl, String mediaUrl) {
            Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
            Intrinsics.checkNotNullParameter(mediaUrl, "mediaUrl");
            String string = StringsKt.trim((CharSequence) pageUrl).toString();
            if (StringsKt.isBlank(string) || Intrinsics.areEqual(string, "about:blank")) {
                string = null;
            }
            if (string == null) {
                string = StringsKt.trim((CharSequence) mediaUrl).toString();
            }
            try {
                MessageDigest messageDigest = MessageDigest.getInstance("MD5");
                byte[] bytes = string.getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                byte[] bArrDigest = messageDigest.digest(bytes);
                Intrinsics.checkNotNull(bArrDigest);
                return ArraysKt.joinToString$default(bArrDigest, (CharSequence) "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.gunes.tv.WebWatchHistoryManager$Companion$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return WebWatchHistoryManager.Companion.generateId$lambda$1(((Byte) obj).byteValue());
                    }
                }, 30, (Object) null);
            } catch (Exception unused) {
                return String.valueOf(string.hashCode());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final CharSequence generateId$lambda$1(byte b) {
            String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }

        public final String cleanWebTitle(String rawTitle) {
            String str = rawTitle;
            if (str == null || StringsKt.isBlank(str)) {
                return "Web Video";
            }
            String string = StringsKt.trim((CharSequence) str).toString();
            Iterator it = CollectionsKt.listOf((Object[]) new String[]{" | ", " - ", " • ", " – ", " — "}).iterator();
            while (it.hasNext()) {
                int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, (String) it.next(), 0, false, 6, (Object) null);
                if (iLastIndexOf$default > 0 && iLastIndexOf$default >= string.length() / 3) {
                    String strSubstring = string.substring(0, iLastIndexOf$default);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    string = StringsKt.trim((CharSequence) strSubstring).toString();
                }
            }
            String string2 = string;
            if (StringsKt.isBlank(string2)) {
                string2 = StringsKt.trim((CharSequence) str).toString();
            }
            return string2;
        }
    }

    public final synchronized List<WebWatchItem> getRecentItems() {
        List<WebWatchItem> listEmptyList;
        String string = this.prefs.getString(KEY_HISTORY, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            listEmptyList = (List) this.gson.fromJson(string, new TypeToken<List<? extends WebWatchItem>>() { // from class: com.gunes.tv.WebWatchHistoryManager$getRecentItems$type$1
            }.getType());
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
        } catch (Exception e) {
            Log.e(TAG, "Web izleme geçmişi okunamadı", e);
            listEmptyList = CollectionsKt.emptyList();
        }
        return listEmptyList;
    }

    public final synchronized WebWatchItem getItem(String id) {
        Object next;
        Intrinsics.checkNotNullParameter(id, "id");
        Iterator<T> it = getRecentItems().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((WebWatchItem) next).getId(), id));
        return (WebWatchItem) next;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x007b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:23:0x007d A[Catch: all -> 0x0100, TryCatch #0 {, blocks: (B:4:0x000b, B:5:0x0042, B:7:0x0049, B:14:0x0061, B:17:0x006b, B:27:0x0087, B:30:0x008f, B:33:0x0097, B:35:0x009e, B:42:0x00b7, B:39:0x00ac, B:41:0x00b2, B:23:0x007d, B:10:0x005a), top: B:48:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0082  */
    public final synchronized WebWatchItem recordPlayback(String pageUrl, String mediaUrl, String title, String posterUrl, String playbackMode, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
        String posterUrl2;
        WebWatchItem webWatchItem;
        List<IframeVideoExtractor.ExtractedSubtitle> subtitles2 = subtitles;
        synchronized (this) {
            Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
            Intrinsics.checkNotNullParameter(mediaUrl, "mediaUrl");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(playbackMode, "playbackMode");
            Intrinsics.checkNotNullParameter(subtitles2, "subtitles");
            Companion companion = INSTANCE;
            String strCleanWebTitle = companion.cleanWebTitle(title);
            String strGenerateId = companion.generateId(pageUrl, mediaUrl);
            List mutableList = CollectionsKt.toMutableList((Collection) getRecentItems());
            Iterator it = mutableList.iterator();
            int i = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                }
                if (Intrinsics.areEqual(((WebWatchItem) it.next()).getId(), strGenerateId)) {
                    break;
                }
                i++;
            }
            Map<String, String> extraHeaders = null;
            WebWatchItem webWatchItem2 = i != -1 ? (WebWatchItem) mutableList.remove(i) : null;
            if (posterUrl != null) {
                posterUrl2 = !StringsKt.isBlank(posterUrl) ? posterUrl : null;
                if (posterUrl2 == null) {
                    if (webWatchItem2 != null) {
                        posterUrl2 = webWatchItem2.getPosterUrl();
                    } else {
                        posterUrl2 = null;
                    }
                }
            } else if (webWatchItem2 != null) {
                posterUrl2 = webWatchItem2.getPosterUrl();
            } else {
                posterUrl2 = null;
            }
            long lastPositionMs = webWatchItem2 != null ? webWatchItem2.getLastPositionMs() : 0L;
            long durationMs = webWatchItem2 != null ? webWatchItem2.getDurationMs() : 0L;
            if (headers != null) {
                extraHeaders = headers;
            } else if (webWatchItem2 != null) {
                extraHeaders = webWatchItem2.getExtraHeaders();
            }
            if (subtitles2.isEmpty() && (webWatchItem2 == null || (subtitles2 = webWatchItem2.getSubtitles()) == null)) {
                subtitles2 = CollectionsKt.emptyList();
            }
            webWatchItem = new WebWatchItem(strGenerateId, strCleanWebTitle, pageUrl, mediaUrl, playbackMode, posterUrl2, extraHeaders, subtitles2, lastPositionMs, durationMs, System.currentTimeMillis());
            mutableList.add(0, webWatchItem);
            saveItems(CollectionsKt.take(mutableList, 30));
            Log.d(TAG, "Web video kaydedildi: " + webWatchItem.getTitle() + " id=" + webWatchItem.getId());
        }
        return webWatchItem;
    }

    public final synchronized void updateProgress(String id, long lastPositionMs, long durationMs) {
        Intrinsics.checkNotNullParameter(id, "id");
        List<WebWatchItem> mutableList = CollectionsKt.toMutableList((Collection) getRecentItems());
        Iterator<WebWatchItem> it = mutableList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), id)) {
                break;
            } else {
                i++;
            }
        }
        if (i == -1) {
            return;
        }
        WebWatchItem webWatchItem = mutableList.get(i);
        WebWatchItem webWatchItemCopy = webWatchItem.copy((2015 & 1) != 0 ? webWatchItem.id : null, (2015 & 2) != 0 ? webWatchItem.title : null, (2015 & 4) != 0 ? webWatchItem.pageUrl : null, (2015 & 8) != 0 ? webWatchItem.mediaUrl : null, (2015 & 16) != 0 ? webWatchItem.playbackMode : null, (2015 & 32) != 0 ? webWatchItem.posterUrl : null, (2015 & 64) != 0 ? webWatchItem.extraHeaders : null, (2015 & 128) != 0 ? webWatchItem.subtitles : null, (2015 & 256) != 0 ? webWatchItem.lastPositionMs : lastPositionMs, (2015 & 512) != 0 ? webWatchItem.durationMs : durationMs > 0 ? durationMs : webWatchItem.getDurationMs(), (2015 & 1024) != 0 ? webWatchItem.lastWatchedTimestamp : System.currentTimeMillis());
        mutableList.set(i, webWatchItemCopy);
        saveItems(mutableList);
        Log.d(TAG, "Web video ilerlemesi güncellendi: " + webWatchItemCopy.getTitle() + " pos=" + lastPositionMs + " dur=" + durationMs);
    }

    public final synchronized void updatePoster(String id, String posterUrl) {
        int i;
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(posterUrl, "posterUrl");
        if (StringsKt.isBlank(posterUrl)) {
            return;
        }
        List<WebWatchItem> mutableList = CollectionsKt.toMutableList((Collection) getRecentItems());
        Iterator<WebWatchItem> it = mutableList.iterator();
        int i2 = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else {
                if (Intrinsics.areEqual(it.next().getId(), id)) {
                    i = i2;
                    break;
                }
                i2++;
            }
        }
        if (i == -1) {
            return;
        }
        WebWatchItem webWatchItem = mutableList.get(i);
        String posterUrl2 = webWatchItem.getPosterUrl();
        if (posterUrl2 == null || StringsKt.isBlank(posterUrl2)) {
            mutableList.set(i, webWatchItem.copy((2015 & 1) != 0 ? webWatchItem.id : null, (2015 & 2) != 0 ? webWatchItem.title : null, (2015 & 4) != 0 ? webWatchItem.pageUrl : null, (2015 & 8) != 0 ? webWatchItem.mediaUrl : null, (2015 & 16) != 0 ? webWatchItem.playbackMode : null, (2015 & 32) != 0 ? webWatchItem.posterUrl : posterUrl, (2015 & 64) != 0 ? webWatchItem.extraHeaders : null, (2015 & 128) != 0 ? webWatchItem.subtitles : null, (2015 & 256) != 0 ? webWatchItem.lastPositionMs : 0L, (2015 & 512) != 0 ? webWatchItem.durationMs : 0L, (2015 & 1024) != 0 ? webWatchItem.lastWatchedTimestamp : 0L));
            saveItems(mutableList);
        }
    }

    public final synchronized boolean removeItem(final String id) {
        boolean zRemoveAll;
        Intrinsics.checkNotNullParameter(id, "id");
        List<WebWatchItem> mutableList = CollectionsKt.toMutableList((Collection) getRecentItems());
        zRemoveAll = CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.WebWatchHistoryManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(WebWatchHistoryManager.removeItem$lambda$0(id, (WebWatchItem) obj));
            }
        });
        if (zRemoveAll) {
            saveItems(mutableList);
            Log.d(TAG, "Web video silindi: id=" + id);
        }
        return zRemoveAll;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeItem$lambda$0(String str, WebWatchItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), str);
    }

    public final synchronized void clearAll() {
        this.prefs.edit().remove(KEY_HISTORY).apply();
        Log.d(TAG, "Tüm web izleme geçmişi temizlendi");
    }

    private final synchronized boolean saveItems(List<WebWatchItem> items) {
        boolean z;
        try {
            this.prefs.edit().putString(KEY_HISTORY, this.gson.toJson(items)).apply();
            z = true;
        } catch (Exception e) {
            Log.e(TAG, "Web izleme geçmişi kaydedilemedi", e);
            z = false;
        }
        return z;
    }
}
