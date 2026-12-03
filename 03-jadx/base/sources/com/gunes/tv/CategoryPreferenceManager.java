package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: CategoryPreferenceManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\"\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J$\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eJ*\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eJ$\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eJ*\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eJ&\u0010\u0015\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eH\u0002J,\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eH\u0002J\u001e\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eJ\u001e\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eJ\u001c\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u000e0\u001d2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eJ\u001e\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eJ\u001e\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eJ\u001c\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u000e0\u001d2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eJ \u0010\u001e\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eH\u0002J\u001e\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u000e0\u001d2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000eH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006 "}, d2 = {"Lcom/gunes/tv/CategoryPreferenceManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "gson", "Lcom/google/gson/Gson;", "saveCategoryOrder", "", "categories", "", "", "sourceId", "", "filterType", "sortCategories", "originalList", "providerId", "saveCategoryOrderInternal", "idKey", "sortCategoriesInternal", "toggleHidden", "", "categoryName", "isHidden", "getHiddenCategories", "", "toggleHiddenInternal", "getHiddenSet", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CategoryPreferenceManager {
    public static final int $stable = 8;
    private final Gson gson;
    private final SharedPreferences prefs;

    public CategoryPreferenceManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences("vod_prefs", 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
        this.gson = new Gson();
    }

    public final void saveCategoryOrder(List<String> categories, int sourceId, String filterType) {
        Intrinsics.checkNotNullParameter(categories, "categories");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        saveCategoryOrderInternal(categories, String.valueOf(sourceId), filterType);
    }

    public final List<String> sortCategories(List<String> originalList, int sourceId, String filterType) {
        Intrinsics.checkNotNullParameter(originalList, "originalList");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return sortCategoriesInternal(originalList, String.valueOf(sourceId), filterType);
    }

    public final void saveCategoryOrder(List<String> categories, String providerId, String filterType) {
        Intrinsics.checkNotNullParameter(categories, "categories");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        saveCategoryOrderInternal(categories, String.valueOf(providerId.hashCode()), filterType);
    }

    public final List<String> sortCategories(List<String> originalList, String providerId, String filterType) {
        Intrinsics.checkNotNullParameter(originalList, "originalList");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return sortCategoriesInternal(originalList, String.valueOf(providerId.hashCode()), filterType);
    }

    private final void saveCategoryOrderInternal(List<String> categories, String idKey, String filterType) {
        String json = this.gson.toJson(categories);
        this.prefs.edit().putString("category_order_" + idKey + "_" + filterType, json).apply();
    }

    private final List<String> sortCategoriesInternal(List<String> originalList, String idKey, String filterType) {
        String string = this.prefs.getString("category_order_" + idKey + "_" + filterType, null);
        if (string != null) {
            List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends String>>() { // from class: com.gunes.tv.CategoryPreferenceManager$sortCategoriesInternal$type$1
            }.getType());
            if (list != null) {
                ArrayList arrayList = new ArrayList();
                for (Object obj : list) {
                    if (originalList.contains((String) obj)) {
                        arrayList.add(obj);
                    }
                }
                List mutableList = CollectionsKt.toMutableList((Collection) arrayList);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : originalList) {
                    if (!list.contains((String) obj2)) {
                        arrayList2.add(obj2);
                    }
                }
                final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"Yeni Bölümler", "Yeni Eklenen", "Yeni Eklenenler"});
                ArrayList arrayList3 = arrayList2;
                ArrayList arrayList4 = new ArrayList();
                for (Object obj3 : arrayList3) {
                    String str = (String) obj3;
                    List list2 = listListOf;
                    if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                        Iterator it = list2.iterator();
                        while (it.hasNext()) {
                            if (StringsKt.equals((String) it.next(), str, true)) {
                                arrayList4.add(obj3);
                                break;
                            }
                        }
                    }
                }
                List listSortedWith = CollectionsKt.sortedWith(arrayList4, new Comparator() { // from class: com.gunes.tv.CategoryPreferenceManager$sortCategoriesInternal$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        int i;
                        String str2 = (String) t;
                        Iterator it2 = listListOf.iterator();
                        int i2 = 0;
                        int i3 = 0;
                        while (true) {
                            i = -1;
                            if (!it2.hasNext()) {
                                i3 = -1;
                                break;
                            }
                            if (StringsKt.equals((String) it2.next(), str2, true)) {
                                break;
                            }
                            i3++;
                        }
                        Integer numValueOf = Integer.valueOf(i3);
                        String str3 = (String) t2;
                        Iterator it3 = listListOf.iterator();
                        while (it3.hasNext()) {
                            if (StringsKt.equals((String) it3.next(), str3, true)) {
                                i = i2;
                                break;
                            }
                            i2++;
                        }
                        return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(i));
                    }
                });
                ArrayList arrayList5 = new ArrayList();
                for (Object obj4 : arrayList3) {
                    String str2 = (String) obj4;
                    List list3 = listListOf;
                    boolean z = false;
                    if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                        Iterator it2 = list3.iterator();
                        while (it2.hasNext()) {
                            if (StringsKt.equals((String) it2.next(), str2, true)) {
                                z = true;
                                break;
                            }
                        }
                    }
                    if (!z) {
                        arrayList5.add(obj4);
                    }
                }
                return CollectionsKt.plus((Collection) CollectionsKt.plus((Collection) listSortedWith, (Iterable) mutableList), (Iterable) arrayList5);
            }
        }
        return originalList;
    }

    public final boolean toggleHidden(String categoryName, int sourceId, String filterType) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return toggleHiddenInternal(categoryName, String.valueOf(sourceId), filterType);
    }

    public final boolean isHidden(String categoryName, int sourceId, String filterType) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return getHiddenSet(String.valueOf(sourceId), filterType).contains(categoryName);
    }

    public final Set<String> getHiddenCategories(int sourceId, String filterType) {
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return getHiddenSet(String.valueOf(sourceId), filterType);
    }

    public final boolean toggleHidden(String categoryName, String providerId, String filterType) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return toggleHiddenInternal(categoryName, String.valueOf(providerId.hashCode()), filterType);
    }

    public final boolean isHidden(String categoryName, String providerId, String filterType) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return getHiddenSet(String.valueOf(providerId.hashCode()), filterType).contains(categoryName);
    }

    public final Set<String> getHiddenCategories(String providerId, String filterType) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(filterType, "filterType");
        return getHiddenSet(String.valueOf(providerId.hashCode()), filterType);
    }

    private final boolean toggleHiddenInternal(String categoryName, String idKey, String filterType) {
        boolean z;
        Set mutableSet = CollectionsKt.toMutableSet(getHiddenSet(idKey, filterType));
        if (mutableSet.contains(categoryName)) {
            mutableSet.remove(categoryName);
            z = false;
        } else {
            mutableSet.add(categoryName);
            z = true;
        }
        this.prefs.edit().putString("hidden_categories_" + idKey + "_" + filterType, this.gson.toJson(CollectionsKt.toList(mutableSet))).apply();
        return z;
    }

    private final Set<String> getHiddenSet(String idKey, String filterType) {
        String string = this.prefs.getString("hidden_categories_" + idKey + "_" + filterType, null);
        if (string == null) {
            return SetsKt.emptySet();
        }
        List listEmptyList = (List) this.gson.fromJson(string, new TypeToken<List<? extends String>>() { // from class: com.gunes.tv.CategoryPreferenceManager$getHiddenSet$type$1
        }.getType());
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        return CollectionsKt.toSet(listEmptyList);
    }
}
