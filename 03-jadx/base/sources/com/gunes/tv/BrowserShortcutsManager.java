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

/* JADX INFO: compiled from: BrowserShortcutsManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\b\u0007\u0018\u0000 \u00192\u00020\u0001:\u0002\u0018\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tJ\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eJ\u001e\u0010\u0010\u001a\u00020\f2\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e2\u0006\u0010\u0013\u001a\u00020\u000eJ\u000e\u0010\u0014\u001a\u00020\f2\u0006\u0010\u0011\u001a\u00020\u000eJ\u0006\u0010\u0015\u001a\u00020\fJ\u0016\u0010\u0016\u001a\u00020\f2\f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\n0\tH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/BrowserShortcutsManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "getAllShortcuts", "", "Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;", "addShortcut", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", ImagesContract.URL, "updateShortcut", "id", "newTitle", "newUrl", "removeShortcut", "resetToDefaults", "saveShortcuts", "shortcuts", "ShortcutItem", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BrowserShortcutsManager {
    private static final String DEFAULT_ARCHIVE_ID = "default_internet_archive_movies";
    private static final String DEFAULT_ARCHIVE_URL = "https://archive.org/details/feature_films";
    private static final String KEY_ARCHIVE_DEFAULT_SEEDED = "archive_movies_default_seeded_v1";
    private static final String KEY_SHORTCUTS = "saved_shortcuts_json";
    private static final String PREFS_NAME = "browser_shortcuts_prefs";
    private final SharedPreferences prefs;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public BrowserShortcutsManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
    }

    /* JADX INFO: compiled from: BrowserShortcutsManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B!\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, ImagesContract.URL, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getTitle", "getUrl", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ShortcutItem {
        public static final int $stable = 0;
        private final String id;
        private final String title;
        private final String url;

        public static /* synthetic */ ShortcutItem copy$default(ShortcutItem shortcutItem, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = shortcutItem.id;
            }
            if ((i & 2) != 0) {
                str2 = shortcutItem.title;
            }
            if ((i & 4) != 0) {
                str3 = shortcutItem.url;
            }
            return shortcutItem.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final ShortcutItem copy(String id, String title, String url) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(url, "url");
            return new ShortcutItem(id, title, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ShortcutItem)) {
                return false;
            }
            ShortcutItem shortcutItem = (ShortcutItem) other;
            return Intrinsics.areEqual(this.id, shortcutItem.id) && Intrinsics.areEqual(this.title, shortcutItem.title) && Intrinsics.areEqual(this.url, shortcutItem.url);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.title.hashCode()) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "ShortcutItem(id=" + this.id + ", title=" + this.title + ", url=" + this.url + ")";
        }

        public ShortcutItem(String id, String title, String url) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(url, "url");
            this.id = id;
            this.title = title;
            this.url = url;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        public /* synthetic */ ShortcutItem(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            if ((i & 1) != 0) {
                str = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
            }
            this(str, str2, str3);
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: compiled from: BrowserShortcutsManager.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\n\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/BrowserShortcutsManager$Companion;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_SHORTCUTS", "KEY_ARCHIVE_DEFAULT_SEEDED", "DEFAULT_ARCHIVE_ID", "DEFAULT_ARCHIVE_URL", "defaultArchiveTitle", "DEFAULT_SHORTCUTS", "", "Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;", "getDEFAULT_SHORTCUTS", "()Ljava/util/List;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        private final String defaultArchiveTitle() {
            String language = Locale.getDefault().getLanguage();
            Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = language.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            return Intrinsics.areEqual(lowerCase, "tr") ? "🎬 Internet Archive Filmler" : "🎬 Internet Archive Movies";
        }

        public final List<ShortcutItem> getDEFAULT_SHORTCUTS() {
            return CollectionsKt.listOf(new ShortcutItem(BrowserShortcutsManager.DEFAULT_ARCHIVE_ID, defaultArchiveTitle(), BrowserShortcutsManager.DEFAULT_ARCHIVE_URL));
        }
    }

    /* JADX WARN: Code duplicated, block: B:61:0x0191  */
    public final synchronized List<ShortcutItem> getAllShortcuts() {
        boolean z;
        String string = this.prefs.getString(KEY_SHORTCUTS, null);
        String str = string;
        boolean z2 = true;
        if (str != null && !StringsKt.isBlank(str)) {
            ArrayList arrayList = new ArrayList();
            try {
                JSONArray jSONArray = new JSONArray(string);
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    String strOptString = jSONObject.optString("id", UUID.randomUUID().toString());
                    String strOptString2 = jSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE);
                    String strOptString3 = jSONObject.optString(ImagesContract.URL);
                    Intrinsics.checkNotNull(strOptString3);
                    if (!StringsKt.isBlank(strOptString3)) {
                        Intrinsics.checkNotNull(strOptString);
                        String str2 = strOptString2;
                        if (StringsKt.isBlank(str2)) {
                            str2 = strOptString3;
                        }
                        Intrinsics.checkNotNullExpressionValue(str2, "ifBlank(...)");
                        arrayList.add(new ShortcutItem(strOptString, str2, StringsKt.trim((CharSequence) strOptString3).toString()));
                    }
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    ShortcutItem shortcutItem = (ShortcutItem) obj;
                    String lowerCase = (shortcutItem.getUrl() + " " + shortcutItem.getTitle()).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!(StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "youtube", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "google.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "dizipal", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "canli mac", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "canlı maç", false, 2, (Object) null))) {
                        arrayList2.add(obj);
                    }
                }
                List<ShortcutItem> mutableList = CollectionsKt.toMutableList((Collection) arrayList2);
                boolean z3 = mutableList.size() != arrayList.size();
                if (this.prefs.getBoolean(KEY_ARCHIVE_DEFAULT_SEEDED, false)) {
                    z2 = z3;
                } else {
                    this.prefs.edit().putBoolean(KEY_ARCHIVE_DEFAULT_SEEDED, true).apply();
                    List<ShortcutItem> list = mutableList;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it = list.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                z = false;
                                break;
                            }
                            ShortcutItem shortcutItem2 = (ShortcutItem) it.next();
                            if (Intrinsics.areEqual(shortcutItem2.getId(), DEFAULT_ARCHIVE_ID) || StringsKt.contains((CharSequence) shortcutItem2.getUrl(), (CharSequence) "archive.org", true)) {
                                z = true;
                                break;
                            }
                        }
                    } else {
                        z = false;
                        break;
                    }
                    if (z) {
                        z2 = z3;
                    } else {
                        mutableList.addAll(0, INSTANCE.getDEFAULT_SHORTCUTS());
                    }
                }
                if (z2) {
                    saveShortcuts(mutableList);
                }
                return mutableList;
            } catch (Exception e) {
                Log.w("BrowserShortcutsManager", "Kısayollar okunurken hata: " + e.getMessage());
                return INSTANCE.getDEFAULT_SHORTCUTS();
            }
        }
        List<ShortcutItem> default_shortcuts = INSTANCE.getDEFAULT_SHORTCUTS();
        this.prefs.edit().putBoolean(KEY_ARCHIVE_DEFAULT_SEEDED, true).apply();
        saveShortcuts(default_shortcuts);
        return default_shortcuts;
    }

    public final synchronized boolean addShortcut(String title, String url) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(url, "url");
        int i = 0;
        if (StringsKt.isBlank(url)) {
            return false;
        }
        String string = StringsKt.trim((CharSequence) url).toString();
        String string2 = StringsKt.trim((CharSequence) title).toString();
        if (StringsKt.isBlank(string2)) {
            string2 = string;
        }
        String str = string2;
        List<ShortcutItem> mutableList = CollectionsKt.toMutableList((Collection) getAllShortcuts());
        Iterator<ShortcutItem> it = mutableList.iterator();
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            }
            if (StringsKt.equals(it.next().getUrl(), string, true)) {
                break;
            }
            i++;
        }
        if (i != -1) {
            mutableList.set(i, ShortcutItem.copy$default(mutableList.get(i), null, str, string, 1, null));
        } else {
            mutableList.add(new ShortcutItem(null, str, string, 1, null));
        }
        return saveShortcuts(mutableList);
    }

    public final synchronized boolean updateShortcut(String id, String newTitle, String newUrl) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(newTitle, "newTitle");
        Intrinsics.checkNotNullParameter(newUrl, "newUrl");
        if (StringsKt.isBlank(newUrl)) {
            return false;
        }
        List<ShortcutItem> mutableList = CollectionsKt.toMutableList((Collection) getAllShortcuts());
        Iterator<ShortcutItem> it = mutableList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            }
            if (Intrinsics.areEqual(it.next().getId(), id)) {
                break;
            }
            i++;
        }
        if (i == -1) {
            return false;
        }
        String string = StringsKt.trim((CharSequence) newTitle).toString();
        if (StringsKt.isBlank(string)) {
            string = StringsKt.trim((CharSequence) newUrl).toString();
        }
        mutableList.set(i, new ShortcutItem(id, string, StringsKt.trim((CharSequence) newUrl).toString()));
        return saveShortcuts(mutableList);
    }

    public final synchronized boolean removeShortcut(final String id) {
        boolean zRemoveAll;
        Intrinsics.checkNotNullParameter(id, "id");
        List<ShortcutItem> mutableList = CollectionsKt.toMutableList((Collection) getAllShortcuts());
        zRemoveAll = CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.BrowserShortcutsManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(BrowserShortcutsManager.removeShortcut$lambda$0(id, (BrowserShortcutsManager.ShortcutItem) obj));
            }
        });
        if (zRemoveAll) {
            saveShortcuts(mutableList);
        }
        return zRemoveAll;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeShortcut$lambda$0(String str, ShortcutItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), str);
    }

    public final synchronized boolean resetToDefaults() {
        return saveShortcuts(INSTANCE.getDEFAULT_SHORTCUTS());
    }

    private final synchronized boolean saveShortcuts(List<ShortcutItem> shortcuts) {
        boolean z;
        try {
            JSONArray jSONArray = new JSONArray();
            for (ShortcutItem shortcutItem : shortcuts) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("id", shortcutItem.getId());
                jSONObject.put(TvContractCompat.ProgramColumns.COLUMN_TITLE, shortcutItem.getTitle());
                jSONObject.put(ImagesContract.URL, shortcutItem.getUrl());
                jSONArray.put(jSONObject);
            }
            this.prefs.edit().putString(KEY_SHORTCUTS, jSONArray.toString()).apply();
            z = true;
        } catch (Exception e) {
            Log.e("BrowserShortcutsManager", "Kısayollar kaydedilirken hata: " + e.getMessage());
            z = false;
        }
        return z;
    }
}
