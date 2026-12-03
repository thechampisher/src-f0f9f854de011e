package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: MainActivityDeepLink.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\f\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B#\b\u0002\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/ExternalSourceDestination;", "", "providerSource", "", "navItemId", "", "labelRes", "<init>", "(Ljava/lang/String;ILjava/lang/String;II)V", "getProviderSource", "()Ljava/lang/String;", "getNavItemId", "()I", "getLabelRes", "LIVE_TV", "RADIO", TvContractCompat.Programs.Genres.MOVIES, "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
enum ExternalSourceDestination {
    LIVE_TV("TV", R.id.nav_live_tv, R.string.ui_canl_tv),
    RADIO("Radio", R.id.nav_radio, R.string.ui_radyo),
    MOVIES(null, R.id.nav_movies_series, R.string.ui_dizi_film);

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final int labelRes;
    private final int navItemId;
    private final String providerSource;

    public static EnumEntries<ExternalSourceDestination> getEntries() {
        return $ENTRIES;
    }

    ExternalSourceDestination(String str, int i, int i2) {
        this.providerSource = str;
        this.navItemId = i;
        this.labelRes = i2;
    }

    public final String getProviderSource() {
        return this.providerSource;
    }

    public final int getNavItemId() {
        return this.navItemId;
    }

    public final int getLabelRes() {
        return this.labelRes;
    }
}
