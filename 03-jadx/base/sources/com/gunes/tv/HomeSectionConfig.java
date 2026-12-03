package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HomeSectionsPreferenceManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\r\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00052\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0004\u0010\n\"\u0004\b\u000b\u0010\f¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/HomeSectionConfig;", "", "id", "", "isEnabled", "", "<init>", "(Ljava/lang/String;Z)V", "getId", "()Ljava/lang/String;", "()Z", "setEnabled", "(Z)V", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class HomeSectionConfig {
    public static final int $stable = 8;
    private final String id;
    private boolean isEnabled;

    public static /* synthetic */ HomeSectionConfig copy$default(HomeSectionConfig homeSectionConfig, String str, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = homeSectionConfig.id;
        }
        if ((i & 2) != 0) {
            z = homeSectionConfig.isEnabled;
        }
        return homeSectionConfig.copy(str, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getIsEnabled() {
        return this.isEnabled;
    }

    public final HomeSectionConfig copy(String id, boolean isEnabled) {
        Intrinsics.checkNotNullParameter(id, "id");
        return new HomeSectionConfig(id, isEnabled);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HomeSectionConfig)) {
            return false;
        }
        HomeSectionConfig homeSectionConfig = (HomeSectionConfig) other;
        return Intrinsics.areEqual(this.id, homeSectionConfig.id) && this.isEnabled == homeSectionConfig.isEnabled;
    }

    public int hashCode() {
        return (this.id.hashCode() * 31) + Boolean.hashCode(this.isEnabled);
    }

    public String toString() {
        return "HomeSectionConfig(id=" + this.id + ", isEnabled=" + this.isEnabled + ")";
    }

    public HomeSectionConfig(String id, boolean z) {
        Intrinsics.checkNotNullParameter(id, "id");
        this.id = id;
        this.isEnabled = z;
    }

    public /* synthetic */ HomeSectionConfig(String str, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? true : z);
    }

    public final String getId() {
        return this.id;
    }

    public final boolean isEnabled() {
        return this.isEnabled;
    }

    public final void setEnabled(boolean z) {
        this.isEnabled = z;
    }
}
