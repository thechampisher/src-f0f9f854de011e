package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VodSourceCardMetadata.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\bHÆ\u0003J3\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001b\u001a\u00020\bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/VodSourceCardUiModel;", "", "source", "Lcom/gunes/tv/VodSource;", "movieCount", "", "seriesCount", "badgeText", "", "<init>", "(Lcom/gunes/tv/VodSource;IILjava/lang/String;)V", "getSource", "()Lcom/gunes/tv/VodSource;", "getMovieCount", "()I", "getSeriesCount", "getBadgeText", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodSourceCardUiModel {
    public static final int $stable = 0;
    private final String badgeText;
    private final int movieCount;
    private final int seriesCount;
    private final VodSource source;

    public static /* synthetic */ VodSourceCardUiModel copy$default(VodSourceCardUiModel vodSourceCardUiModel, VodSource vodSource, int i, int i2, String str, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            vodSource = vodSourceCardUiModel.source;
        }
        if ((i3 & 2) != 0) {
            i = vodSourceCardUiModel.movieCount;
        }
        if ((i3 & 4) != 0) {
            i2 = vodSourceCardUiModel.seriesCount;
        }
        if ((i3 & 8) != 0) {
            str = vodSourceCardUiModel.badgeText;
        }
        return vodSourceCardUiModel.copy(vodSource, i, i2, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final VodSource getSource() {
        return this.source;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getMovieCount() {
        return this.movieCount;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getSeriesCount() {
        return this.seriesCount;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getBadgeText() {
        return this.badgeText;
    }

    public final VodSourceCardUiModel copy(VodSource source, int movieCount, int seriesCount, String badgeText) {
        Intrinsics.checkNotNullParameter(source, "source");
        return new VodSourceCardUiModel(source, movieCount, seriesCount, badgeText);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodSourceCardUiModel)) {
            return false;
        }
        VodSourceCardUiModel vodSourceCardUiModel = (VodSourceCardUiModel) other;
        return Intrinsics.areEqual(this.source, vodSourceCardUiModel.source) && this.movieCount == vodSourceCardUiModel.movieCount && this.seriesCount == vodSourceCardUiModel.seriesCount && Intrinsics.areEqual(this.badgeText, vodSourceCardUiModel.badgeText);
    }

    public int hashCode() {
        int iHashCode = ((((this.source.hashCode() * 31) + Integer.hashCode(this.movieCount)) * 31) + Integer.hashCode(this.seriesCount)) * 31;
        String str = this.badgeText;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "VodSourceCardUiModel(source=" + this.source + ", movieCount=" + this.movieCount + ", seriesCount=" + this.seriesCount + ", badgeText=" + this.badgeText + ")";
    }

    public VodSourceCardUiModel(VodSource source, int i, int i2, String str) {
        Intrinsics.checkNotNullParameter(source, "source");
        this.source = source;
        this.movieCount = i;
        this.seriesCount = i2;
        this.badgeText = str;
    }

    public /* synthetic */ VodSourceCardUiModel(VodSource vodSource, int i, int i2, String str, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this(vodSource, i, i2, (i3 & 8) != 0 ? null : str);
    }

    public final VodSource getSource() {
        return this.source;
    }

    public final int getMovieCount() {
        return this.movieCount;
    }

    public final int getSeriesCount() {
        return this.seriesCount;
    }

    public final String getBadgeText() {
        return this.badgeText;
    }
}
