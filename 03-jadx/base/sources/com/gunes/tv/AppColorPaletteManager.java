package com.gunes.tv;

import android.app.Activity;
import android.content.Context;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AppColorPaletteManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\bJ\u000e\u0010\u000e\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u0010J\u0011\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00050\u0012¢\u0006\u0002\u0010\u0013J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u0016\u001a\u00020\b2\u0006\u0010\u0017\u001a\u00020\u0015R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/AppColorPaletteManager;", "", "<init>", "()V", "PREFS_NAME", "", "PALETTE_KEY", "getSelectedPalette", "Lcom/gunes/tv/AppColorPalette;", "context", "Landroid/content/Context;", "savePalette", "", "palette", "applyPalette", "activity", "Landroid/app/Activity;", "paletteTitles", "", "()[Ljava/lang/String;", "selectedIndex", "", "paletteAt", FirebaseAnalytics.Param.INDEX, "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppColorPaletteManager {
    public static final int $stable = 0;
    public static final AppColorPaletteManager INSTANCE = new AppColorPaletteManager();
    private static final String PALETTE_KEY = "color_palette";
    private static final String PREFS_NAME = "AppSettings";

    private AppColorPaletteManager() {
    }

    public final AppColorPalette getSelectedPalette(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return AppColorPalette.INSTANCE.fromPrefValue(context.getSharedPreferences(PREFS_NAME, 0).getString(PALETTE_KEY, AppColorPalette.SUN.getPrefValue()));
    }

    public final void savePalette(Context context, AppColorPalette palette) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(palette, "palette");
        context.getSharedPreferences(PREFS_NAME, 0).edit().putString(PALETTE_KEY, palette.getPrefValue()).apply();
    }

    public final void applyPalette(Activity activity) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        activity.getTheme().applyStyle(getSelectedPalette(activity).getStyleRes(), true);
    }

    public final String[] paletteTitles() {
        EnumEntries<AppColorPalette> entries = AppColorPalette.getEntries();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(entries, 10));
        Iterator<AppColorPalette> it = entries.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getTitle());
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    public final int selectedIndex(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return RangesKt.coerceAtLeast(AppColorPalette.getEntries().indexOf(getSelectedPalette(context)), 0);
    }

    public final AppColorPalette paletteAt(int index) {
        EnumEntries<AppColorPalette> entries = AppColorPalette.getEntries();
        return (index < 0 || index >= entries.size()) ? AppColorPalette.SUN : entries.get(index);
    }
}
