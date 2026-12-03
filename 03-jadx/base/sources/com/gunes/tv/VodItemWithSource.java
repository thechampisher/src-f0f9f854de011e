package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/VodItemWithSource;", "", "item", "Lcom/gunes/tv/VodItem;", "source", "Lcom/gunes/tv/VodSource;", "<init>", "(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)V", "getItem", "()Lcom/gunes/tv/VodItem;", "getSource", "()Lcom/gunes/tv/VodSource;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodItemWithSource {
    public static final int $stable = 0;
    private final VodItem item;
    private final VodSource source;

    public static /* synthetic */ VodItemWithSource copy$default(VodItemWithSource vodItemWithSource, VodItem vodItem, VodSource vodSource, int i, Object obj) {
        if ((i & 1) != 0) {
            vodItem = vodItemWithSource.item;
        }
        if ((i & 2) != 0) {
            vodSource = vodItemWithSource.source;
        }
        return vodItemWithSource.copy(vodItem, vodSource);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final VodItem getItem() {
        return this.item;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final VodSource getSource() {
        return this.source;
    }

    public final VodItemWithSource copy(VodItem item, VodSource source) {
        Intrinsics.checkNotNullParameter(item, "item");
        Intrinsics.checkNotNullParameter(source, "source");
        return new VodItemWithSource(item, source);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodItemWithSource)) {
            return false;
        }
        VodItemWithSource vodItemWithSource = (VodItemWithSource) other;
        return Intrinsics.areEqual(this.item, vodItemWithSource.item) && Intrinsics.areEqual(this.source, vodItemWithSource.source);
    }

    public int hashCode() {
        return (this.item.hashCode() * 31) + this.source.hashCode();
    }

    public String toString() {
        return "VodItemWithSource(item=" + this.item + ", source=" + this.source + ")";
    }

    public VodItemWithSource(VodItem item, VodSource source) {
        Intrinsics.checkNotNullParameter(item, "item");
        Intrinsics.checkNotNullParameter(source, "source");
        this.item = item;
        this.source = source;
    }

    public final VodItem getItem() {
        return this.item;
    }

    public final VodSource getSource() {
        return this.source;
    }
}
