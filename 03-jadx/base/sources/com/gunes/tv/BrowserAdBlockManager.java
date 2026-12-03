package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: BrowserAdBlockManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0007\u0018\u0000 \u00132\u00020\u0001:\u0002\u0012\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0010R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\n\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000e¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/BrowserAdBlockManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "value", "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;", "currentLevel", "getCurrentLevel", "()Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;", "setCurrentLevel", "(Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;)V", "isNetworkAdBlockingEnabled", "", "isPopUpShieldEnabled", "AdBlockLevel", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BrowserAdBlockManager {
    private static final String KEY_ADBLOCK_LEVEL = "saved_adblock_level";
    private static final String PREFS_NAME = "browser_adblock_prefs";
    private final SharedPreferences prefs;
    public static final int $stable = 8;

    public BrowserAdBlockManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        this.prefs = sharedPreferences;
    }

    /* JADX INFO: compiled from: BrowserAdBlockManager.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0011\b\u0086\u0081\u0002\u0018\u0000 \u00152\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0015B5\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0001\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003¢\u0006\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\fj\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;", "", "prefValue", "", "titleRes", "", "descRes", TvContractCompat.ProgramColumns.COLUMN_TITLE, "description", "<init>", "(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V", "getPrefValue", "()Ljava/lang/String;", "getTitleRes", "()I", "getDescRes", "getTitle", "getDescription", "STANDARD", "LIGHT", "OFF", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum AdBlockLevel {
        STANDARD("standard", R.string.ui_browser_adblock_standard, R.string.ui_browser_adblock_standard_desc, "🛡️ Standart Koruma (Önerilen)", "Zararlı reklam ağlarını, sahte butonları ve açılır pencereleri engeller."),
        LIGHT("light", R.string.ui_browser_adblock_light, R.string.ui_browser_adblock_light_desc, "🟡 Esnek Koruma (Video Dostu)", "Yalnızca yeni sekme ve açılır pencereleri engeller; video oynatıcı scriptlerine izin verir."),
        OFF("off", R.string.ui_browser_adblock_off, R.string.ui_browser_adblock_off_desc, "🚫 Korumayı Kapat", "Tüm reklam ve pop-up korumasını kapatır. Sayfa orijinal haliyle yüklenir.");

        private final int descRes;
        private final String description;
        private final String prefValue;
        private final String title;
        private final int titleRes;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<AdBlockLevel> getEntries() {
            return $ENTRIES;
        }

        AdBlockLevel(String str, int i, int i2, String str2, String str3) {
            this.prefValue = str;
            this.titleRes = i;
            this.descRes = i2;
            this.title = str2;
            this.description = str3;
        }

        public final String getPrefValue() {
            return this.prefValue;
        }

        public final int getTitleRes() {
            return this.titleRes;
        }

        public final int getDescRes() {
            return this.descRes;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: compiled from: BrowserAdBlockManager.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;", "", "<init>", "()V", "fromPrefValue", "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;", "value", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final AdBlockLevel fromPrefValue(String value) {
                AdBlockLevel next;
                Iterator<AdBlockLevel> it = AdBlockLevel.getEntries().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!StringsKt.equals(next.getPrefValue(), value, true));
                AdBlockLevel adBlockLevel = next;
                return adBlockLevel == null ? AdBlockLevel.STANDARD : adBlockLevel;
            }
        }
    }

    public final AdBlockLevel getCurrentLevel() {
        return AdBlockLevel.INSTANCE.fromPrefValue(this.prefs.getString(KEY_ADBLOCK_LEVEL, AdBlockLevel.STANDARD.getPrefValue()));
    }

    public final void setCurrentLevel(AdBlockLevel value) {
        Intrinsics.checkNotNullParameter(value, "value");
        this.prefs.edit().putString(KEY_ADBLOCK_LEVEL, value.getPrefValue()).apply();
    }

    public final boolean isNetworkAdBlockingEnabled() {
        return getCurrentLevel() == AdBlockLevel.STANDARD;
    }

    public final boolean isPopUpShieldEnabled() {
        return getCurrentLevel() != AdBlockLevel.OFF;
    }
}
