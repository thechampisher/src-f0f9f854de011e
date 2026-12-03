package com.gunes.tv;

import android.content.Context;
import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppColorPaletteManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u000e\u0010\f\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000eJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/AppColorSetting;", "", "key", "", "titleRes", "", "<init>", "(Ljava/lang/String;I)V", "getKey", "()Ljava/lang/String;", "getTitleRes", "()I", TvContractCompat.ProgramColumns.COLUMN_TITLE, "context", "Landroid/content/Context;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class AppColorSetting {
    public static final int $stable = 0;
    private final String key;
    private final int titleRes;

    public static /* synthetic */ AppColorSetting copy$default(AppColorSetting appColorSetting, String str, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = appColorSetting.key;
        }
        if ((i2 & 2) != 0) {
            i = appColorSetting.titleRes;
        }
        return appColorSetting.copy(str, i);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getKey() {
        return this.key;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getTitleRes() {
        return this.titleRes;
    }

    public final AppColorSetting copy(String key, int titleRes) {
        Intrinsics.checkNotNullParameter(key, "key");
        return new AppColorSetting(key, titleRes);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AppColorSetting)) {
            return false;
        }
        AppColorSetting appColorSetting = (AppColorSetting) other;
        return Intrinsics.areEqual(this.key, appColorSetting.key) && this.titleRes == appColorSetting.titleRes;
    }

    public int hashCode() {
        return (this.key.hashCode() * 31) + Integer.hashCode(this.titleRes);
    }

    public String toString() {
        return "AppColorSetting(key=" + this.key + ", titleRes=" + this.titleRes + ")";
    }

    public AppColorSetting(String key, int i) {
        Intrinsics.checkNotNullParameter(key, "key");
        this.key = key;
        this.titleRes = i;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getTitleRes() {
        return this.titleRes;
    }

    public final String title(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = context.getString(this.titleRes);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return string;
    }
}
