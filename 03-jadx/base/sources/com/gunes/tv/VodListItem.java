package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VodAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0002\u0004\u0005B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0002\u0006\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/VodListItem;", "", "<init>", "()V", "Content", "SeeAll", "Lcom/gunes/tv/VodListItem$Content;", "Lcom/gunes/tv/VodListItem$SeeAll;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class VodListItem {
    public static final int $stable = 0;

    public /* synthetic */ VodListItem(DefaultConstructorMarker defaultConstructorMarker) {
        this();
    }

    /* JADX INFO: compiled from: VodAdapter.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/VodListItem$Content;", "Lcom/gunes/tv/VodListItem;", "summary", "Lcom/gunes/tv/VodListSummary;", "<init>", "(Lcom/gunes/tv/VodListSummary;)V", "getSummary", "()Lcom/gunes/tv/VodListSummary;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Content extends VodListItem {
        public static final int $stable = 0;
        private final VodListSummary summary;

        public static /* synthetic */ Content copy$default(Content content, VodListSummary vodListSummary, int i, Object obj) {
            if ((i & 1) != 0) {
                vodListSummary = content.summary;
            }
            return content.copy(vodListSummary);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final VodListSummary getSummary() {
            return this.summary;
        }

        public final Content copy(VodListSummary summary) {
            Intrinsics.checkNotNullParameter(summary, "summary");
            return new Content(summary);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof Content) && Intrinsics.areEqual(this.summary, ((Content) other).summary);
        }

        public int hashCode() {
            return this.summary.hashCode();
        }

        public String toString() {
            return "Content(summary=" + this.summary + ")";
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Content(VodListSummary summary) {
            super(null);
            Intrinsics.checkNotNullParameter(summary, "summary");
            this.summary = summary;
        }

        public final VodListSummary getSummary() {
            return this.summary;
        }
    }

    private VodListItem() {
    }

    /* JADX INFO: compiled from: VodAdapter.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\bÇ\n\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0013\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÖ\u0003J\t\u0010\b\u001a\u00020\tHÖ\u0001J\t\u0010\n\u001a\u00020\u000bHÖ\u0001¨\u0006\f"}, d2 = {"Lcom/gunes/tv/VodListItem$SeeAll;", "Lcom/gunes/tv/VodListItem;", "<init>", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SeeAll extends VodListItem {
        public static final int $stable = 0;
        public static final SeeAll INSTANCE = new SeeAll();

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SeeAll)) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return 1423103999;
        }

        public String toString() {
            return "SeeAll";
        }

        private SeeAll() {
            super(null);
        }
    }
}
