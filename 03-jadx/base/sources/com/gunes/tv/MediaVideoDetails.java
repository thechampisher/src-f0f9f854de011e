package com.gunes.tv;

import java.util.ArrayList;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: PlayerMediaInfoHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0010\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\u0006\u0010\u000f\u001a\u00020\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0007HÆ\u0003J5\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00072\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u000e¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/MediaVideoDetails;", "", "resolutionLabel", "", "frameRateLabel", "codecLabel", "isHdr", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V", "getResolutionLabel", "()Ljava/lang/String;", "getFrameRateLabel", "getCodecLabel", "()Z", "toDisplayText", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class MediaVideoDetails {
    public static final int $stable = 0;
    private final String codecLabel;
    private final String frameRateLabel;
    private final boolean isHdr;
    private final String resolutionLabel;

    public static /* synthetic */ MediaVideoDetails copy$default(MediaVideoDetails mediaVideoDetails, String str, String str2, String str3, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = mediaVideoDetails.resolutionLabel;
        }
        if ((i & 2) != 0) {
            str2 = mediaVideoDetails.frameRateLabel;
        }
        if ((i & 4) != 0) {
            str3 = mediaVideoDetails.codecLabel;
        }
        if ((i & 8) != 0) {
            z = mediaVideoDetails.isHdr;
        }
        return mediaVideoDetails.copy(str, str2, str3, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getResolutionLabel() {
        return this.resolutionLabel;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getFrameRateLabel() {
        return this.frameRateLabel;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getCodecLabel() {
        return this.codecLabel;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getIsHdr() {
        return this.isHdr;
    }

    public final MediaVideoDetails copy(String resolutionLabel, String frameRateLabel, String codecLabel, boolean isHdr) {
        Intrinsics.checkNotNullParameter(resolutionLabel, "resolutionLabel");
        return new MediaVideoDetails(resolutionLabel, frameRateLabel, codecLabel, isHdr);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MediaVideoDetails)) {
            return false;
        }
        MediaVideoDetails mediaVideoDetails = (MediaVideoDetails) other;
        return Intrinsics.areEqual(this.resolutionLabel, mediaVideoDetails.resolutionLabel) && Intrinsics.areEqual(this.frameRateLabel, mediaVideoDetails.frameRateLabel) && Intrinsics.areEqual(this.codecLabel, mediaVideoDetails.codecLabel) && this.isHdr == mediaVideoDetails.isHdr;
    }

    public int hashCode() {
        int iHashCode = this.resolutionLabel.hashCode() * 31;
        String str = this.frameRateLabel;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.codecLabel;
        return ((iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31) + Boolean.hashCode(this.isHdr);
    }

    public String toString() {
        return "MediaVideoDetails(resolutionLabel=" + this.resolutionLabel + ", frameRateLabel=" + this.frameRateLabel + ", codecLabel=" + this.codecLabel + ", isHdr=" + this.isHdr + ")";
    }

    public MediaVideoDetails(String resolutionLabel, String str, String str2, boolean z) {
        Intrinsics.checkNotNullParameter(resolutionLabel, "resolutionLabel");
        this.resolutionLabel = resolutionLabel;
        this.frameRateLabel = str;
        this.codecLabel = str2;
        this.isHdr = z;
    }

    public /* synthetic */ MediaVideoDetails(String str, String str2, String str3, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? false : z);
    }

    public final String getResolutionLabel() {
        return this.resolutionLabel;
    }

    public final String getFrameRateLabel() {
        return this.frameRateLabel;
    }

    public final String getCodecLabel() {
        return this.codecLabel;
    }

    public final boolean isHdr() {
        return this.isHdr;
    }

    public final String toDisplayText() {
        ArrayList arrayList = new ArrayList();
        if (this.resolutionLabel.length() > 0) {
            arrayList.add(this.resolutionLabel);
        }
        String str = this.frameRateLabel;
        if (str != null && str.length() != 0) {
            arrayList.add(this.frameRateLabel);
        }
        String str2 = this.codecLabel;
        if (str2 != null && str2.length() != 0) {
            arrayList.add(this.codecLabel);
        }
        if (this.isHdr) {
            arrayList.add("HDR");
        }
        return CollectionsKt.joinToString$default(arrayList, " • ", null, null, 0, null, null, 62, null);
    }
}
