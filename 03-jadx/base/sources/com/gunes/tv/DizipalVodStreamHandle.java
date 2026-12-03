package com.gunes.tv;

import java.io.InputStream;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0010\b\u0002\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u0012\u0010\b\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u0011\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0003J\u0011\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0003J7\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0010\b\u0002\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\b\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\r¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/DizipalVodStreamHandle;", "", "stream", "Ljava/io/InputStream;", "onSuccess", "Lkotlin/Function0;", "", "onFailure", "<init>", "(Ljava/io/InputStream;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V", "getStream", "()Ljava/io/InputStream;", "getOnSuccess", "()Lkotlin/jvm/functions/Function0;", "getOnFailure", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class DizipalVodStreamHandle {
    private final Function0<Unit> onFailure;
    private final Function0<Unit> onSuccess;
    private final InputStream stream;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DizipalVodStreamHandle copy$default(DizipalVodStreamHandle dizipalVodStreamHandle, InputStream inputStream, Function0 function0, Function0 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            inputStream = dizipalVodStreamHandle.stream;
        }
        if ((i & 2) != 0) {
            function0 = dizipalVodStreamHandle.onSuccess;
        }
        if ((i & 4) != 0) {
            function1 = dizipalVodStreamHandle.onFailure;
        }
        return dizipalVodStreamHandle.copy(inputStream, function0, function1);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final InputStream getStream() {
        return this.stream;
    }

    public final Function0<Unit> component2() {
        return this.onSuccess;
    }

    public final Function0<Unit> component3() {
        return this.onFailure;
    }

    public final DizipalVodStreamHandle copy(InputStream stream, Function0<Unit> onSuccess, Function0<Unit> onFailure) {
        Intrinsics.checkNotNullParameter(stream, "stream");
        return new DizipalVodStreamHandle(stream, onSuccess, onFailure);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DizipalVodStreamHandle)) {
            return false;
        }
        DizipalVodStreamHandle dizipalVodStreamHandle = (DizipalVodStreamHandle) other;
        return Intrinsics.areEqual(this.stream, dizipalVodStreamHandle.stream) && Intrinsics.areEqual(this.onSuccess, dizipalVodStreamHandle.onSuccess) && Intrinsics.areEqual(this.onFailure, dizipalVodStreamHandle.onFailure);
    }

    public int hashCode() {
        int iHashCode = this.stream.hashCode() * 31;
        Function0<Unit> function0 = this.onSuccess;
        int iHashCode2 = (iHashCode + (function0 == null ? 0 : function0.hashCode())) * 31;
        Function0<Unit> function1 = this.onFailure;
        return iHashCode2 + (function1 != null ? function1.hashCode() : 0);
    }

    public String toString() {
        return "DizipalVodStreamHandle(stream=" + this.stream + ", onSuccess=" + this.onSuccess + ", onFailure=" + this.onFailure + ")";
    }

    public DizipalVodStreamHandle(InputStream stream, Function0<Unit> function0, Function0<Unit> function1) {
        Intrinsics.checkNotNullParameter(stream, "stream");
        this.stream = stream;
        this.onSuccess = function0;
        this.onFailure = function1;
    }

    public /* synthetic */ DizipalVodStreamHandle(InputStream inputStream, Function0 function0, Function0 function1, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(inputStream, (i & 2) != 0 ? null : function0, (i & 4) != 0 ? null : function1);
    }

    public final InputStream getStream() {
        return this.stream;
    }

    public final Function0<Unit> getOnSuccess() {
        return this.onSuccess;
    }

    public final Function0<Unit> getOnFailure() {
        return this.onFailure;
    }
}
