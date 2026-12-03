package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0013\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\tHÆ\u0003JE\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\t2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0012¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/YouTubeCatalogChannel;", "", "channelId", "", "name", "handle", "categoryId", "categoryTitle", "isTrendingHighlight", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V", "getChannelId", "()Ljava/lang/String;", "getName", "getHandle", "getCategoryId", "getCategoryTitle", "()Z", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeCatalogChannel {
    public static final int $stable = 0;
    private final String categoryId;
    private final String categoryTitle;
    private final String channelId;
    private final String handle;
    private final boolean isTrendingHighlight;
    private final String name;

    public static /* synthetic */ YouTubeCatalogChannel copy$default(YouTubeCatalogChannel youTubeCatalogChannel, String str, String str2, String str3, String str4, String str5, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeCatalogChannel.channelId;
        }
        if ((i & 2) != 0) {
            str2 = youTubeCatalogChannel.name;
        }
        if ((i & 4) != 0) {
            str3 = youTubeCatalogChannel.handle;
        }
        if ((i & 8) != 0) {
            str4 = youTubeCatalogChannel.categoryId;
        }
        if ((i & 16) != 0) {
            str5 = youTubeCatalogChannel.categoryTitle;
        }
        if ((i & 32) != 0) {
            z = youTubeCatalogChannel.isTrendingHighlight;
        }
        String str6 = str5;
        boolean z2 = z;
        return youTubeCatalogChannel.copy(str, str2, str3, str4, str6, z2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getHandle() {
        return this.handle;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getCategoryId() {
        return this.categoryId;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getCategoryTitle() {
        return this.categoryTitle;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final boolean getIsTrendingHighlight() {
        return this.isTrendingHighlight;
    }

    public final YouTubeCatalogChannel copy(String channelId, String name, String handle, String categoryId, String categoryTitle, boolean isTrendingHighlight) {
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(handle, "handle");
        Intrinsics.checkNotNullParameter(categoryId, "categoryId");
        Intrinsics.checkNotNullParameter(categoryTitle, "categoryTitle");
        return new YouTubeCatalogChannel(channelId, name, handle, categoryId, categoryTitle, isTrendingHighlight);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeCatalogChannel)) {
            return false;
        }
        YouTubeCatalogChannel youTubeCatalogChannel = (YouTubeCatalogChannel) other;
        return Intrinsics.areEqual(this.channelId, youTubeCatalogChannel.channelId) && Intrinsics.areEqual(this.name, youTubeCatalogChannel.name) && Intrinsics.areEqual(this.handle, youTubeCatalogChannel.handle) && Intrinsics.areEqual(this.categoryId, youTubeCatalogChannel.categoryId) && Intrinsics.areEqual(this.categoryTitle, youTubeCatalogChannel.categoryTitle) && this.isTrendingHighlight == youTubeCatalogChannel.isTrendingHighlight;
    }

    public int hashCode() {
        return (((((((((this.channelId.hashCode() * 31) + this.name.hashCode()) * 31) + this.handle.hashCode()) * 31) + this.categoryId.hashCode()) * 31) + this.categoryTitle.hashCode()) * 31) + Boolean.hashCode(this.isTrendingHighlight);
    }

    public String toString() {
        return "YouTubeCatalogChannel(channelId=" + this.channelId + ", name=" + this.name + ", handle=" + this.handle + ", categoryId=" + this.categoryId + ", categoryTitle=" + this.categoryTitle + ", isTrendingHighlight=" + this.isTrendingHighlight + ")";
    }

    public YouTubeCatalogChannel(String channelId, String name, String handle, String categoryId, String categoryTitle, boolean z) {
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(handle, "handle");
        Intrinsics.checkNotNullParameter(categoryId, "categoryId");
        Intrinsics.checkNotNullParameter(categoryTitle, "categoryTitle");
        this.channelId = channelId;
        this.name = name;
        this.handle = handle;
        this.categoryId = categoryId;
        this.categoryTitle = categoryTitle;
        this.isTrendingHighlight = z;
    }

    public /* synthetic */ YouTubeCatalogChannel(String str, String str2, String str3, String str4, String str5, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, (i & 32) != 0 ? false : z);
    }

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getName() {
        return this.name;
    }

    public final String getHandle() {
        return this.handle;
    }

    public final String getCategoryId() {
        return this.categoryId;
    }

    public final String getCategoryTitle() {
        return this.categoryTitle;
    }

    public final boolean isTrendingHighlight() {
        return this.isTrendingHighlight;
    }
}
