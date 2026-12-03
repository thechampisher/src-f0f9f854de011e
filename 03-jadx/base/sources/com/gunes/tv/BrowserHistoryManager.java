package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: BrowserHistoryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\b\u0007\u0018\u0000 \u00192\u00020\u0001:\u0002\u0018\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tJ\u001a\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u000eJ\u0018\u0010\u0010\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u000eJ\u000e\u0010\u0011\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u000eJ\u0006\u0010\u0013\u001a\u00020\fJ\u0016\u0010\u0014\u001a\u00020\f2\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\n0\tH\u0002J\u0012\u0010\u0016\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0002J\u0010\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000eH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/BrowserHistoryManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "getAllHistory", "", "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;", "recordVisit", "", ImagesContract.URL, "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "updateTitle", "deleteItem", "id", "clearAll", "saveHistory", FirebaseAnalytics.Param.ITEMS, "isValidUrl", "cleanUrlForComparison", "BrowserHistoryItem", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BrowserHistoryManager {
    private static final String KEY_HISTORY = "saved_history_json";
    private static final int MAX_HISTORY_ITEMS = 200;
    private static final String PREFS_NAME = "browser_history_prefs";
    private static final String TAG = "BrowserHistoryManager";
    private final SharedPreferences prefs;
    public static final int $stable = 8;

    public BrowserHistoryManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
    }

    /* JADX INFO: compiled from: BrowserHistoryManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B+\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0007HÆ\u0003J1\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000b\"\u0004\b\u000e\u0010\u000fR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0011\"\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;", "", "id", "", ImagesContract.URL, TvContractCompat.ProgramColumns.COLUMN_TITLE, "timestamp", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V", "getId", "()Ljava/lang/String;", "getUrl", "getTitle", "setTitle", "(Ljava/lang/String;)V", "getTimestamp", "()J", "setTimestamp", "(J)V", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class BrowserHistoryItem {
        public static final int $stable = 8;
        private final String id;
        private long timestamp;
        private String title;
        private final String url;

        public static /* synthetic */ BrowserHistoryItem copy$default(BrowserHistoryItem browserHistoryItem, String str, String str2, String str3, long j, int i, Object obj) {
            if ((i & 1) != 0) {
                str = browserHistoryItem.id;
            }
            if ((i & 2) != 0) {
                str2 = browserHistoryItem.url;
            }
            if ((i & 4) != 0) {
                str3 = browserHistoryItem.title;
            }
            if ((i & 8) != 0) {
                j = browserHistoryItem.timestamp;
            }
            String str4 = str3;
            return browserHistoryItem.copy(str, str2, str4, j);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getTimestamp() {
            return this.timestamp;
        }

        public final BrowserHistoryItem copy(String id, String url, String title, long timestamp) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            return new BrowserHistoryItem(id, url, title, timestamp);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof BrowserHistoryItem)) {
                return false;
            }
            BrowserHistoryItem browserHistoryItem = (BrowserHistoryItem) other;
            return Intrinsics.areEqual(this.id, browserHistoryItem.id) && Intrinsics.areEqual(this.url, browserHistoryItem.url) && Intrinsics.areEqual(this.title, browserHistoryItem.title) && this.timestamp == browserHistoryItem.timestamp;
        }

        public int hashCode() {
            return (((((this.id.hashCode() * 31) + this.url.hashCode()) * 31) + this.title.hashCode()) * 31) + Long.hashCode(this.timestamp);
        }

        public String toString() {
            return "BrowserHistoryItem(id=" + this.id + ", url=" + this.url + ", title=" + this.title + ", timestamp=" + this.timestamp + ")";
        }

        public BrowserHistoryItem(String id, String url, String title, long j) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            this.id = id;
            this.url = url;
            this.title = title;
            this.timestamp = j;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        public /* synthetic */ BrowserHistoryItem(String str, String str2, String str3, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
            if ((i & 1) != 0) {
                str = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
            }
            this(str, str2, str3, (i & 8) != 0 ? System.currentTimeMillis() : j);
        }

        public final String getId() {
            return this.id;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getTitle() {
            return this.title;
        }

        public final void setTitle(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.title = str;
        }

        public final long getTimestamp() {
            return this.timestamp;
        }

        public final void setTimestamp(long j) {
            this.timestamp = j;
        }
    }

    public final synchronized List<BrowserHistoryItem> getAllHistory() {
        try {
            String string = this.prefs.getString(KEY_HISTORY, null);
            if (string == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            try {
                JSONArray jSONArray = new JSONArray(string);
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    String strOptString = jSONObject.optString("id");
                    if (StringsKt.isBlank(strOptString)) {
                        strOptString = UUID.randomUUID().toString();
                    }
                    String str = strOptString;
                    String strOptString2 = jSONObject.optString(ImagesContract.URL);
                    String strOptString3 = jSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE);
                    long jOptLong = jSONObject.optLong("timestamp", System.currentTimeMillis());
                    if (isValidUrl(strOptString2)) {
                        Intrinsics.checkNotNull(str);
                        Intrinsics.checkNotNull(strOptString2);
                        String str2 = strOptString3;
                        if (StringsKt.isBlank(str2)) {
                            str2 = strOptString2;
                        }
                        Intrinsics.checkNotNullExpressionValue(str2, "ifBlank(...)");
                        arrayList.add(new BrowserHistoryItem(str, strOptString2, str2, jOptLong));
                    }
                }
            } catch (Exception e) {
                Log.w(TAG, "Tarayıcı geçmişi okunurken hata: " + e.getMessage());
            }
            return arrayList;
        } catch (Throwable th) {
            throw th;
        }
    }

    public static /* synthetic */ boolean recordVisit$default(BrowserHistoryManager browserHistoryManager, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return browserHistoryManager.recordVisit(str, str2);
    }

    public final synchronized boolean recordVisit(String url, String title) {
        String string;
        Intrinsics.checkNotNullParameter(url, "url");
        if (!isValidUrl(url)) {
            return false;
        }
        List<BrowserHistoryItem> mutableList = CollectionsKt.toMutableList((Collection) getAllHistory());
        String strCleanUrlForComparison = cleanUrlForComparison(url);
        Iterator<BrowserHistoryItem> it = mutableList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            }
            if (Intrinsics.areEqual(cleanUrlForComparison(it.next().getUrl()), strCleanUrlForComparison)) {
                break;
            }
            i++;
        }
        String title2 = null;
        if (title != null && (string = StringsKt.trim((CharSequence) title).toString()) != null && !StringsKt.isBlank(string) && !Intrinsics.areEqual(string, "about:blank")) {
            title2 = string;
        }
        if (i >= 0) {
            BrowserHistoryItem browserHistoryItemRemove = mutableList.remove(i);
            String str = title2;
            if (str == null || StringsKt.isBlank(str) || Intrinsics.areEqual(title2, url)) {
                title2 = browserHistoryItemRemove.getTitle();
            }
            mutableList.add(0, BrowserHistoryItem.copy$default(browserHistoryItemRemove, null, null, title2, System.currentTimeMillis(), 3, null));
        } else {
            String str2 = title2;
            String string2 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            mutableList.add(0, new BrowserHistoryItem(string2, StringsKt.trim((CharSequence) url).toString(), str2 == null ? StringsKt.trim((CharSequence) url).toString() : str2, System.currentTimeMillis()));
        }
        if (mutableList.size() > 200) {
            return saveHistory(CollectionsKt.take(mutableList, 200));
        }
        return saveHistory(mutableList);
    }

    public final synchronized boolean updateTitle(String url, String title) {
        String string;
        Intrinsics.checkNotNullParameter(url, "url");
        if (!isValidUrl(url)) {
            return false;
        }
        if (title != null && (string = StringsKt.trim((CharSequence) title).toString()) != null) {
            if (StringsKt.isBlank(string) || Intrinsics.areEqual(string, "about:blank")) {
                string = null;
            }
            if (string != null) {
                List<BrowserHistoryItem> mutableList = CollectionsKt.toMutableList((Collection) getAllHistory());
                String strCleanUrlForComparison = cleanUrlForComparison(url);
                Iterator<BrowserHistoryItem> it = mutableList.iterator();
                int i = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i = -1;
                        break;
                    }
                    if (Intrinsics.areEqual(cleanUrlForComparison(it.next().getUrl()), strCleanUrlForComparison)) {
                        break;
                    }
                    i++;
                }
                if (i >= 0) {
                    BrowserHistoryItem browserHistoryItem = mutableList.get(i);
                    if (!Intrinsics.areEqual(browserHistoryItem.getTitle(), string)) {
                        browserHistoryItem.setTitle(string);
                        return saveHistory(mutableList);
                    }
                }
                return false;
            }
        }
        return false;
    }

    public final synchronized boolean deleteItem(final String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        if (StringsKt.isBlank(id)) {
            return false;
        }
        List<BrowserHistoryItem> mutableList = CollectionsKt.toMutableList((Collection) getAllHistory());
        boolean zRemoveAll = CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.BrowserHistoryManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(BrowserHistoryManager.deleteItem$lambda$0(id, (BrowserHistoryManager.BrowserHistoryItem) obj));
            }
        });
        if (zRemoveAll) {
            saveHistory(mutableList);
        }
        return zRemoveAll;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean deleteItem$lambda$0(String str, BrowserHistoryItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), str);
    }

    public final synchronized boolean clearAll() {
        boolean z;
        try {
            this.prefs.edit().remove(KEY_HISTORY).apply();
            z = true;
        } catch (Exception e) {
            Log.e(TAG, "Tarayıcı geçmişi temizlenirken hata: " + e.getMessage());
            z = false;
        }
        return z;
    }

    private final synchronized boolean saveHistory(List<BrowserHistoryItem> items) {
        boolean z;
        try {
            JSONArray jSONArray = new JSONArray();
            for (BrowserHistoryItem browserHistoryItem : items) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("id", browserHistoryItem.getId());
                jSONObject.put(ImagesContract.URL, browserHistoryItem.getUrl());
                jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, browserHistoryItem.getTitle());
                jSONObject.put("timestamp", browserHistoryItem.getTimestamp());
                jSONArray.put(jSONObject);
            }
            this.prefs.edit().putString(KEY_HISTORY, jSONArray.toString()).apply();
            z = true;
        } catch (Exception e) {
            Log.e(TAG, "Tarayıcı geçmişi kaydedilirken hata: " + e.getMessage());
            z = false;
        }
        return z;
    }

    private final boolean isValidUrl(String url) {
        String str = url;
        if (str != null && !StringsKt.isBlank(str)) {
            String lowerCase = StringsKt.trim((CharSequence) str).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (!Intrinsics.areEqual(lowerCase, "about:blank") && !StringsKt.startsWith$default(lowerCase, "gunestv://", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase, "javascript:", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase, "blob:", false, 2, (Object) null)) {
                return StringsKt.startsWith$default(lowerCase, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "https://", false, 2, (Object) null);
            }
        }
        return false;
    }

    private final String cleanUrlForComparison(String url) {
        return StringsKt.trimEnd(StringsKt.trim((CharSequence) url).toString(), '/');
    }
}
