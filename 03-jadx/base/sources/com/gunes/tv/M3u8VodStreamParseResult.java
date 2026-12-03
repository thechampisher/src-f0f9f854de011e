package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: MainActivityM3u8Vod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J'\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0011\u001a\u00020\u00052\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\f¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/M3u8VodStreamParseResult;", "", "insertedCount", "", "completed", "", "isJsonFormat", "<init>", "(IZZ)V", "getInsertedCount", "()I", "getCompleted", "()Z", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class M3u8VodStreamParseResult {
    private final boolean completed;
    private final int insertedCount;
    private final boolean isJsonFormat;

    public static /* synthetic */ M3u8VodStreamParseResult copy$default(M3u8VodStreamParseResult m3u8VodStreamParseResult, int i, boolean z, boolean z2, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = m3u8VodStreamParseResult.insertedCount;
        }
        if ((i2 & 2) != 0) {
            z = m3u8VodStreamParseResult.completed;
        }
        if ((i2 & 4) != 0) {
            z2 = m3u8VodStreamParseResult.isJsonFormat;
        }
        return m3u8VodStreamParseResult.copy(i, z, z2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getInsertedCount() {
        return this.insertedCount;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getCompleted() {
        return this.completed;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getIsJsonFormat() {
        return this.isJsonFormat;
    }

    public final M3u8VodStreamParseResult copy(int insertedCount, boolean completed, boolean isJsonFormat) {
        return new M3u8VodStreamParseResult(insertedCount, completed, isJsonFormat);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof M3u8VodStreamParseResult)) {
            return false;
        }
        M3u8VodStreamParseResult m3u8VodStreamParseResult = (M3u8VodStreamParseResult) other;
        return this.insertedCount == m3u8VodStreamParseResult.insertedCount && this.completed == m3u8VodStreamParseResult.completed && this.isJsonFormat == m3u8VodStreamParseResult.isJsonFormat;
    }

    public int hashCode() {
        return (((Integer.hashCode(this.insertedCount) * 31) + Boolean.hashCode(this.completed)) * 31) + Boolean.hashCode(this.isJsonFormat);
    }

    public String toString() {
        return "M3u8VodStreamParseResult(insertedCount=" + this.insertedCount + ", completed=" + this.completed + ", isJsonFormat=" + this.isJsonFormat + ")";
    }

    public M3u8VodStreamParseResult(int i, boolean z, boolean z2) {
        this.insertedCount = i;
        this.completed = z;
        this.isJsonFormat = z2;
    }

    public /* synthetic */ M3u8VodStreamParseResult(int i, boolean z, boolean z2, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, z, (i2 & 4) != 0 ? false : z2);
    }

    public final int getInsertedCount() {
        return this.insertedCount;
    }

    public final boolean getCompleted() {
        return this.completed;
    }

    public final boolean isJsonFormat() {
        return this.isJsonFormat;
    }
}
