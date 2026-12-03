package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveTvFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u001d\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0006HÆ\u0003J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0015J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jh\u0010#\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010$J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020)HÖ\u0001J\t\u0010*\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0016\u001a\u0004\b\u0014\u0010\u0015R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0010¨\u0006+"}, d2 = {"Lcom/gunes/tv/Service;", "", "id", "", "name", "kind", "Lcom/gunes/tv/ServiceKind;", "userListId", "", "managedFilePath", "posterUrl", "metaText", "badgeText", "<init>", "(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/ServiceKind;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getName", "getKind", "()Lcom/gunes/tv/ServiceKind;", "getUserListId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getManagedFilePath", "getPosterUrl", "getMetaText", "getBadgeText", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/ServiceKind;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/Service;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class Service {
    public static final int $stable = 0;
    private final String badgeText;
    private final String id;
    private final ServiceKind kind;
    private final String managedFilePath;
    private final String metaText;
    private final String name;
    private final String posterUrl;
    private final Long userListId;

    public static /* synthetic */ Service copy$default(Service service, String str, String str2, ServiceKind serviceKind, Long l, String str3, String str4, String str5, String str6, int i, Object obj) {
        if ((i & 1) != 0) {
            str = service.id;
        }
        if ((i & 2) != 0) {
            str2 = service.name;
        }
        if ((i & 4) != 0) {
            serviceKind = service.kind;
        }
        if ((i & 8) != 0) {
            l = service.userListId;
        }
        if ((i & 16) != 0) {
            str3 = service.managedFilePath;
        }
        if ((i & 32) != 0) {
            str4 = service.posterUrl;
        }
        if ((i & 64) != 0) {
            str5 = service.metaText;
        }
        if ((i & 128) != 0) {
            str6 = service.badgeText;
        }
        String str7 = str5;
        String str8 = str6;
        String str9 = str3;
        String str10 = str4;
        return service.copy(str, str2, serviceKind, l, str9, str10, str7, str8);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final ServiceKind getKind() {
        return this.kind;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Long getUserListId() {
        return this.userListId;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getManagedFilePath() {
        return this.managedFilePath;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getMetaText() {
        return this.metaText;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getBadgeText() {
        return this.badgeText;
    }

    public final Service copy(String id, String name, ServiceKind kind, Long userListId, String managedFilePath, String posterUrl, String metaText, String badgeText) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(kind, "kind");
        return new Service(id, name, kind, userListId, managedFilePath, posterUrl, metaText, badgeText);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Service)) {
            return false;
        }
        Service service = (Service) other;
        return Intrinsics.areEqual(this.id, service.id) && Intrinsics.areEqual(this.name, service.name) && this.kind == service.kind && Intrinsics.areEqual(this.userListId, service.userListId) && Intrinsics.areEqual(this.managedFilePath, service.managedFilePath) && Intrinsics.areEqual(this.posterUrl, service.posterUrl) && Intrinsics.areEqual(this.metaText, service.metaText) && Intrinsics.areEqual(this.badgeText, service.badgeText);
    }

    public int hashCode() {
        int iHashCode = ((((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.kind.hashCode()) * 31;
        Long l = this.userListId;
        int iHashCode2 = (iHashCode + (l == null ? 0 : l.hashCode())) * 31;
        String str = this.managedFilePath;
        int iHashCode3 = (iHashCode2 + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.posterUrl;
        int iHashCode4 = (iHashCode3 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.metaText;
        int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.badgeText;
        return iHashCode5 + (str4 != null ? str4.hashCode() : 0);
    }

    public String toString() {
        return "Service(id=" + this.id + ", name=" + this.name + ", kind=" + this.kind + ", userListId=" + this.userListId + ", managedFilePath=" + this.managedFilePath + ", posterUrl=" + this.posterUrl + ", metaText=" + this.metaText + ", badgeText=" + this.badgeText + ")";
    }

    public Service(String id, String name, ServiceKind kind, Long l, String str, String str2, String str3, String str4) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(kind, "kind");
        this.id = id;
        this.name = name;
        this.kind = kind;
        this.userListId = l;
        this.managedFilePath = str;
        this.posterUrl = str2;
        this.metaText = str3;
        this.badgeText = str4;
    }

    public final String getId() {
        return this.id;
    }

    public final String getName() {
        return this.name;
    }

    public /* synthetic */ Service(String str, String str2, ServiceKind serviceKind, Long l, String str3, String str4, String str5, String str6, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? ServiceKind.PROVIDER : serviceKind, (i & 8) != 0 ? null : l, (i & 16) != 0 ? null : str3, (i & 32) != 0 ? null : str4, (i & 64) != 0 ? null : str5, (i & 128) != 0 ? null : str6);
    }

    public final ServiceKind getKind() {
        return this.kind;
    }

    public final Long getUserListId() {
        return this.userListId;
    }

    public final String getManagedFilePath() {
        return this.managedFilePath;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final String getMetaText() {
        return this.metaText;
    }

    public final String getBadgeText() {
        return this.badgeText;
    }
}
