package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: BrowserBookmarkManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\b\u0007\u0018\u0000 \u00162\u00020\u0001:\u0002\u0015\u0016B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tJ\u000e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u000f\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u000e\u0010\u0011\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u0012\u001a\u00020\f2\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\n0\tH\u0002J\u0010\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000eH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/BrowserBookmarkManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "getAllBookmarks", "", "Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;", "isBookmarked", "", ImagesContract.URL, "", "addBookmark", TvContractCompat.ProgramColumns.COLUMN_TITLE, "removeBookmark", "saveBookmarks", "bookmarks", "cleanUrlForComparison", "BookmarkItem", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BrowserBookmarkManager {
    private static final String KEY_BOOKMARKS = "saved_bookmarks_json";
    private static final String PREFS_NAME = "browser_bookmarks_prefs";
    private final SharedPreferences prefs;
    public static final int $stable = 8;

    public BrowserBookmarkManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
    }

    /* JADX INFO: compiled from: BrowserBookmarkManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;", "", ImagesContract.URL, "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "timestamp", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;J)V", "getUrl", "()Ljava/lang/String;", "getTitle", "getTimestamp", "()J", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class BookmarkItem {
        public static final int $stable = 0;
        private final long timestamp;
        private final String title;
        private final String url;

        public static /* synthetic */ BookmarkItem copy$default(BookmarkItem bookmarkItem, String str, String str2, long j, int i, Object obj) {
            if ((i & 1) != 0) {
                str = bookmarkItem.url;
            }
            if ((i & 2) != 0) {
                str2 = bookmarkItem.title;
            }
            if ((i & 4) != 0) {
                j = bookmarkItem.timestamp;
            }
            return bookmarkItem.copy(str, str2, j);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getTimestamp() {
            return this.timestamp;
        }

        public final BookmarkItem copy(String url, String title, long timestamp) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            return new BookmarkItem(url, title, timestamp);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof BookmarkItem)) {
                return false;
            }
            BookmarkItem bookmarkItem = (BookmarkItem) other;
            return Intrinsics.areEqual(this.url, bookmarkItem.url) && Intrinsics.areEqual(this.title, bookmarkItem.title) && this.timestamp == bookmarkItem.timestamp;
        }

        public int hashCode() {
            return (((this.url.hashCode() * 31) + this.title.hashCode()) * 31) + Long.hashCode(this.timestamp);
        }

        public String toString() {
            return "BookmarkItem(url=" + this.url + ", title=" + this.title + ", timestamp=" + this.timestamp + ")";
        }

        public BookmarkItem(String url, String title, long j) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            this.url = url;
            this.title = title;
            this.timestamp = j;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getTitle() {
            return this.title;
        }

        public /* synthetic */ BookmarkItem(String str, String str2, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? System.currentTimeMillis() : j);
        }

        public final long getTimestamp() {
            return this.timestamp;
        }
    }

    public final synchronized List<BookmarkItem> getAllBookmarks() {
        try {
            String string = this.prefs.getString(KEY_BOOKMARKS, null);
            if (string == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            try {
                JSONArray jSONArray = new JSONArray(string);
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    String strOptString = jSONObject.optString(ImagesContract.URL);
                    String strOptString2 = jSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE);
                    long jOptLong = jSONObject.optLong("timestamp", System.currentTimeMillis());
                    Intrinsics.checkNotNull(strOptString);
                    if (!StringsKt.isBlank(strOptString)) {
                        String str = strOptString2;
                        if (StringsKt.isBlank(str)) {
                            str = strOptString;
                        }
                        Intrinsics.checkNotNullExpressionValue(str, "ifBlank(...)");
                        arrayList.add(new BookmarkItem(strOptString, str, jOptLong));
                    }
                }
            } catch (Exception e) {
                Log.w("BookmarkManager", "Yer imleri okunurken hata: " + e.getMessage());
            }
            return arrayList;
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized boolean isBookmarked(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        boolean z = false;
        if (StringsKt.isBlank(url)) {
            return false;
        }
        String strCleanUrlForComparison = cleanUrlForComparison(url);
        List<BookmarkItem> allBookmarks = getAllBookmarks();
        if (!(allBookmarks instanceof Collection) || !allBookmarks.isEmpty()) {
            Iterator<T> it = allBookmarks.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(cleanUrlForComparison(((BookmarkItem) it.next()).getUrl()), strCleanUrlForComparison)) {
                    z = true;
                    break;
                }
            }
        }
        return z;
    }

    public final synchronized boolean addBookmark(String url, String title) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(title, "title");
        if (StringsKt.isBlank(url)) {
            return false;
        }
        List<BookmarkItem> mutableList = CollectionsKt.toMutableList((Collection) getAllBookmarks());
        final String strCleanUrlForComparison = cleanUrlForComparison(url);
        CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.BrowserBookmarkManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(BrowserBookmarkManager.addBookmark$lambda$0(this.f$0, strCleanUrlForComparison, (BrowserBookmarkManager.BookmarkItem) obj));
            }
        });
        String string = StringsKt.trim((CharSequence) url).toString();
        String string2 = StringsKt.trim((CharSequence) title).toString();
        if (!StringsKt.isBlank(string2)) {
            url = string2;
        }
        mutableList.add(0, new BookmarkItem(string, url, System.currentTimeMillis()));
        return saveBookmarks(mutableList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean addBookmark$lambda$0(BrowserBookmarkManager browserBookmarkManager, String str, BookmarkItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(browserBookmarkManager.cleanUrlForComparison(it.getUrl()), str);
    }

    public final synchronized boolean removeBookmark(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(url)) {
            return false;
        }
        List<BookmarkItem> mutableList = CollectionsKt.toMutableList((Collection) getAllBookmarks());
        final String strCleanUrlForComparison = cleanUrlForComparison(url);
        boolean zRemoveAll = CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.BrowserBookmarkManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(BrowserBookmarkManager.removeBookmark$lambda$0(this.f$0, strCleanUrlForComparison, (BrowserBookmarkManager.BookmarkItem) obj));
            }
        });
        if (zRemoveAll) {
            saveBookmarks(mutableList);
        }
        return zRemoveAll;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeBookmark$lambda$0(BrowserBookmarkManager browserBookmarkManager, String str, BookmarkItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(browserBookmarkManager.cleanUrlForComparison(it.getUrl()), str);
    }

    private final synchronized boolean saveBookmarks(List<BookmarkItem> bookmarks) {
        boolean z;
        try {
            JSONArray jSONArray = new JSONArray();
            for (BookmarkItem bookmarkItem : bookmarks) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put(ImagesContract.URL, bookmarkItem.getUrl());
                jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, bookmarkItem.getTitle());
                jSONObject.put("timestamp", bookmarkItem.getTimestamp());
                jSONArray.put(jSONObject);
            }
            this.prefs.edit().putString(KEY_BOOKMARKS, jSONArray.toString()).apply();
            z = true;
        } catch (Exception e) {
            Log.e("BookmarkManager", "Yer imleri kaydedilirken hata: " + e.getMessage());
            z = false;
        }
        return z;
    }

    private final String cleanUrlForComparison(String url) {
        return StringsKt.trimEnd(StringsKt.trim((CharSequence) url).toString(), '/');
    }
}
