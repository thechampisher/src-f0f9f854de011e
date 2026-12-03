package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: HomeSectionsPreferenceManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\b\u0007\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bJ\u0014\u0010\r\u001a\u00020\u000e2\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\f0\u000bJ\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\f0\u000bJ\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0007J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0007R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/HomeSectionsPreferenceManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "gson", "Lcom/google/gson/Gson;", "getSections", "", "Lcom/gunes/tv/HomeSectionConfig;", "saveSections", "", "sections", "resetToDefault", "getTitleResId", "", "id", "", "getIconResId", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HomeSectionsPreferenceManager {
    private static final String KEY_SECTIONS_ORDER = "sections_order_and_visibility";
    public static final String PREFS_NAME = "home_sections_prefs";
    private static volatile HomeSectionsPreferenceManager instance;
    private final Gson gson;
    private final SharedPreferences prefs;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    public static final String ID_RECENT_CHANNELS = "recent_channels";
    public static final String ID_FAVORITE_CHANNELS = "favorite_channels";
    public static final String ID_RECENT_MOVIES = "recent_movies";
    public static final String ID_RECENT_SERIES = "recent_series";
    public static final String ID_WATCHLIST = "watchlist";
    public static final String ID_RECENT_RADIOS = "recent_radios";
    public static final String ID_RECENT_WEB = "recent_web";
    private static final List<String> ALL_SECTION_IDS = CollectionsKt.listOf((Object[]) new String[]{ID_RECENT_CHANNELS, ID_FAVORITE_CHANNELS, ID_RECENT_MOVIES, ID_RECENT_SERIES, ID_WATCHLIST, ID_RECENT_RADIOS, ID_RECENT_WEB});

    public HomeSectionsPreferenceManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
        this.gson = new Gson();
    }

    /* JADX INFO: compiled from: HomeSectionsPreferenceManager.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u000fJ\u000e\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0017\u001a\u00020\u0018R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00050\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_SECTIONS_ORDER", "ID_RECENT_CHANNELS", "ID_FAVORITE_CHANNELS", "ID_RECENT_MOVIES", "ID_RECENT_SERIES", "ID_WATCHLIST", "ID_RECENT_RADIOS", "ID_RECENT_WEB", "ALL_SECTION_IDS", "", "getALL_SECTION_IDS", "()Ljava/util/List;", "getDefaultSections", "Lcom/gunes/tv/HomeSectionConfig;", "instance", "Lcom/gunes/tv/HomeSectionsPreferenceManager;", "getInstance", "context", "Landroid/content/Context;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final List<String> getALL_SECTION_IDS() {
            return HomeSectionsPreferenceManager.ALL_SECTION_IDS;
        }

        public final List<HomeSectionConfig> getDefaultSections() {
            List<String> all_section_ids = getALL_SECTION_IDS();
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(all_section_ids, 10));
            Iterator<T> it = all_section_ids.iterator();
            while (it.hasNext()) {
                arrayList.add(new HomeSectionConfig((String) it.next(), true));
            }
            return arrayList;
        }

        public final HomeSectionsPreferenceManager getInstance(Context context) {
            HomeSectionsPreferenceManager homeSectionsPreferenceManager;
            Intrinsics.checkNotNullParameter(context, "context");
            HomeSectionsPreferenceManager homeSectionsPreferenceManager2 = HomeSectionsPreferenceManager.instance;
            if (homeSectionsPreferenceManager2 != null) {
                return homeSectionsPreferenceManager2;
            }
            synchronized (this) {
                homeSectionsPreferenceManager = HomeSectionsPreferenceManager.instance;
                if (homeSectionsPreferenceManager == null) {
                    Context applicationContext = context.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                    homeSectionsPreferenceManager = new HomeSectionsPreferenceManager(applicationContext);
                    Companion companion = HomeSectionsPreferenceManager.INSTANCE;
                    HomeSectionsPreferenceManager.instance = homeSectionsPreferenceManager;
                }
            }
            return homeSectionsPreferenceManager;
        }
    }

    public final List<HomeSectionConfig> getSections() {
        String string = this.prefs.getString(KEY_SECTIONS_ORDER, null);
        List<HomeSectionConfig> defaultSections = INSTANCE.getDefaultSections();
        String str = string;
        if (str != null && !StringsKt.isBlank(str)) {
            try {
                List<HomeSectionConfig> list = (List) this.gson.fromJson(string, new TypeToken<List<? extends HomeSectionConfig>>() { // from class: com.gunes.tv.HomeSectionsPreferenceManager$getSections$type$1
                }.getType());
                if (list == null) {
                    list = defaultSections;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj : list) {
                    if (ALL_SECTION_IDS.contains(((HomeSectionConfig) obj).getId())) {
                        arrayList.add(obj);
                    }
                }
                List<HomeSectionConfig> mutableList = CollectionsKt.toMutableList((Collection) arrayList);
                List<HomeSectionConfig> list2 = mutableList;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                Iterator<T> it = list2.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((HomeSectionConfig) it.next()).getId());
                }
                Set set = CollectionsKt.toSet(arrayList2);
                for (HomeSectionConfig homeSectionConfig : defaultSections) {
                    if (!set.contains(homeSectionConfig.getId())) {
                        mutableList.add(homeSectionConfig);
                    }
                }
                return mutableList;
            } catch (Exception unused) {
            }
        }
        return defaultSections;
    }

    public final void saveSections(List<HomeSectionConfig> sections) {
        Intrinsics.checkNotNullParameter(sections, "sections");
        this.prefs.edit().putString(KEY_SECTIONS_ORDER, this.gson.toJson(sections)).apply();
    }

    public final List<HomeSectionConfig> resetToDefault() {
        this.prefs.edit().remove(KEY_SECTIONS_ORDER).apply();
        return INSTANCE.getDefaultSections();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final int getTitleResId(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        switch (id.hashCode()) {
            case -2015716589:
                if (id.equals(ID_FAVORITE_CHANNELS)) {
                    return R.string.home_section_favorite_channels;
                }
                break;
            case -279939603:
                if (id.equals(ID_WATCHLIST)) {
                    return R.string.home_section_watchlist;
                }
                break;
            case 350395248:
                if (id.equals(ID_RECENT_WEB)) {
                    return R.string.home_section_recent_web;
                }
                break;
            case 1577947559:
                if (id.equals(ID_RECENT_MOVIES)) {
                    return R.string.home_section_recent_movies;
                }
                break;
            case 1707628092:
                if (id.equals(ID_RECENT_RADIOS)) {
                    return R.string.home_section_recent_radios;
                }
                break;
            case 1740368091:
                if (id.equals(ID_RECENT_SERIES)) {
                    return R.string.home_section_recent_series;
                }
                break;
            case 1816986932:
                if (id.equals(ID_RECENT_CHANNELS)) {
                    return R.string.home_section_recent_channels;
                }
                break;
        }
        return R.string.home_section_recent_channels;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final int getIconResId(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        switch (id.hashCode()) {
            case -2015716589:
                if (id.equals(ID_FAVORITE_CHANNELS)) {
                    return R.drawable.ic_heart_filled;
                }
                break;
            case -279939603:
                if (id.equals(ID_WATCHLIST)) {
                    return R.drawable.ic_bookmark_list;
                }
                break;
            case 350395248:
                if (id.equals(ID_RECENT_WEB)) {
                    return R.drawable.ic_nav_web;
                }
                break;
            case 1577947559:
                if (id.equals(ID_RECENT_MOVIES)) {
                    return R.drawable.ic_trailer_24;
                }
                break;
            case 1707628092:
                if (id.equals(ID_RECENT_RADIOS)) {
                    return R.drawable.ic_audio_info;
                }
                break;
            case 1740368091:
                if (id.equals(ID_RECENT_SERIES)) {
                    return R.drawable.ic_epg;
                }
                break;
            case 1816986932:
                if (id.equals(ID_RECENT_CHANNELS)) {
                    return R.drawable.ic_tv_custom;
                }
                break;
        }
        return R.drawable.ic_sort;
    }
}
