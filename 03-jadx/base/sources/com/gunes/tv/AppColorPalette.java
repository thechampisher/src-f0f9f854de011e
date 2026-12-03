package com.gunes.tv;

import androidx.core.text.util.LocalePreferences;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppColorPaletteManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u000f\b\u0086\u0081\u0002\u0018\u0000 \u00132\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0013B!\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/AppColorPalette;", "", "prefValue", "", "styleRes", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "<init>", "(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V", "getPrefValue", "()Ljava/lang/String;", "getStyleRes", "()I", "getTitle", "SUN", "OCEAN", "FOREST", "RUBY", "MATERIAL_YOU", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public enum AppColorPalette {
    SUN(LocalePreferences.FirstDayOfWeek.SUNDAY, R.style.ThemeOverlayGunesPaletteSun, "Gunes"),
    OCEAN("ocean", R.style.ThemeOverlayGunesPaletteOcean, "Okyanus"),
    FOREST("forest", R.style.ThemeOverlayGunesPaletteForest, "Orman"),
    RUBY(TtmlNode.ATTR_TTS_RUBY, R.style.ThemeOverlayGunesPaletteRuby, "Ruby"),
    MATERIAL_YOU("you", R.style.ThemeOverlayGunesPaletteMaterialYou, "Material You");

    private final String prefValue;
    private final int styleRes;
    private final String title;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    public static EnumEntries<AppColorPalette> getEntries() {
        return $ENTRIES;
    }

    AppColorPalette(String str, int i, String str2) {
        this.prefValue = str;
        this.styleRes = i;
        this.title = str2;
    }

    public final String getPrefValue() {
        return this.prefValue;
    }

    public final int getStyleRes() {
        return this.styleRes;
    }

    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: compiled from: AppColorPaletteManager.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/AppColorPalette$Companion;", "", "<init>", "()V", "fromPrefValue", "Lcom/gunes/tv/AppColorPalette;", "value", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final AppColorPalette fromPrefValue(String value) {
            AppColorPalette next;
            Iterator<AppColorPalette> it = AppColorPalette.getEntries().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(next.getPrefValue(), value));
            AppColorPalette appColorPalette = next;
            return appColorPalette == null ? AppColorPalette.SUN : appColorPalette;
        }
    }
}
