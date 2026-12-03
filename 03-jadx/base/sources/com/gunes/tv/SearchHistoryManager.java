package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import com.google.android.gms.actions.SearchIntents;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SearchHistoryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0004\b\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0005J\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00050\u0013J\u0006\u0010\u0014\u001a\u00020\u000fJ\u0016\u0010\u0015\u001a\u00020\u000f2\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00050\u0013H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082D¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/SearchHistoryManager;", "", "context", "Landroid/content/Context;", "historyKey", "", "<init>", "(Landroid/content/Context;Ljava/lang/String;)V", "prefs", "Landroid/content/SharedPreferences;", "gson", "Lcom/google/gson/Gson;", "MAX_HISTORY_SIZE", "", "saveSearch", "", SearchIntents.EXTRA_QUERY, "removeSearch", "getHistory", "", "clearHistory", "saveList", "list", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SearchHistoryManager {
    public static final int $stable = 8;
    private final int MAX_HISTORY_SIZE;
    private final Gson gson;
    private final String historyKey;
    private final SharedPreferences prefs;

    public SearchHistoryManager(Context context, String historyKey) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(historyKey, "historyKey");
        this.historyKey = historyKey;
        SharedPreferences sharedPreferences = context.getSharedPreferences("search_prefs", 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
        this.gson = new Gson();
        this.MAX_HISTORY_SIZE = 10;
    }

    public final void saveSearch(String query) {
        Intrinsics.checkNotNullParameter(query, "query");
        if (StringsKt.isBlank(query)) {
            return;
        }
        List<String> mutableList = CollectionsKt.toMutableList((Collection) getHistory());
        if (mutableList.contains(query)) {
            mutableList.remove(query);
        }
        mutableList.add(0, query);
        int size = mutableList.size();
        int i = this.MAX_HISTORY_SIZE;
        if (size > i) {
            mutableList.subList(i, mutableList.size()).clear();
        }
        saveList(mutableList);
    }

    public final void removeSearch(String query) {
        Intrinsics.checkNotNullParameter(query, "query");
        List<String> mutableList = CollectionsKt.toMutableList((Collection) getHistory());
        if (mutableList.remove(query)) {
            saveList(mutableList);
        }
    }

    public final List<String> getHistory() {
        String string = this.prefs.getString(this.historyKey, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        Object objFromJson = this.gson.fromJson(string, new TypeToken<List<? extends String>>() { // from class: com.gunes.tv.SearchHistoryManager$getHistory$type$1
        }.getType());
        Intrinsics.checkNotNullExpressionValue(objFromJson, "fromJson(...)");
        return (List) objFromJson;
    }

    public final void clearHistory() {
        this.prefs.edit().remove(this.historyKey).apply();
    }

    private final void saveList(List<String> list) {
        this.prefs.edit().putString(this.historyKey, this.gson.toJson(list)).apply();
    }
}
