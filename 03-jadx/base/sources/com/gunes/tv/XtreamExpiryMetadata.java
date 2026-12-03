package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u000bJ$\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00032\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/XtreamExpiryMetadata;", "", "requestSucceeded", "", "expirySeconds", "", "<init>", "(ZLjava/lang/Long;)V", "getRequestSucceeded", "()Z", "getExpirySeconds", "()Ljava/lang/Long;", "Ljava/lang/Long;", "component1", "component2", "copy", "(ZLjava/lang/Long;)Lcom/gunes/tv/XtreamExpiryMetadata;", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class XtreamExpiryMetadata {
    private final Long expirySeconds;
    private final boolean requestSucceeded;

    public static /* synthetic */ XtreamExpiryMetadata copy$default(XtreamExpiryMetadata xtreamExpiryMetadata, boolean z, Long l, int i, Object obj) {
        if ((i & 1) != 0) {
            z = xtreamExpiryMetadata.requestSucceeded;
        }
        if ((i & 2) != 0) {
            l = xtreamExpiryMetadata.expirySeconds;
        }
        return xtreamExpiryMetadata.copy(z, l);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getRequestSucceeded() {
        return this.requestSucceeded;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final Long getExpirySeconds() {
        return this.expirySeconds;
    }

    public final XtreamExpiryMetadata copy(boolean requestSucceeded, Long expirySeconds) {
        return new XtreamExpiryMetadata(requestSucceeded, expirySeconds);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof XtreamExpiryMetadata)) {
            return false;
        }
        XtreamExpiryMetadata xtreamExpiryMetadata = (XtreamExpiryMetadata) other;
        return this.requestSucceeded == xtreamExpiryMetadata.requestSucceeded && Intrinsics.areEqual(this.expirySeconds, xtreamExpiryMetadata.expirySeconds);
    }

    public int hashCode() {
        int iHashCode = Boolean.hashCode(this.requestSucceeded) * 31;
        Long l = this.expirySeconds;
        return iHashCode + (l == null ? 0 : l.hashCode());
    }

    public String toString() {
        return "XtreamExpiryMetadata(requestSucceeded=" + this.requestSucceeded + ", expirySeconds=" + this.expirySeconds + ")";
    }

    public XtreamExpiryMetadata(boolean z, Long l) {
        this.requestSucceeded = z;
        this.expirySeconds = l;
    }

    public final boolean getRequestSucceeded() {
        return this.requestSucceeded;
    }

    public final Long getExpirySeconds() {
        return this.expirySeconds;
    }
}
