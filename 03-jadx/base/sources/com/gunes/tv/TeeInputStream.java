package com.gunes.tv;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0004\b\u0002\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0010\b\u0002\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006¢\u0006\u0004\b\b\u0010\tJ\b\u0010\n\u001a\u00020\u000bH\u0016J \u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u000bH\u0016J\b\u0010\u0010\u001a\u00020\u0007H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/TeeInputStream;", "Ljava/io/InputStream;", "upstream", "branch", "Ljava/io/FileOutputStream;", "onClose", "Lkotlin/Function0;", "", "<init>", "(Ljava/io/InputStream;Ljava/io/FileOutputStream;Lkotlin/jvm/functions/Function0;)V", "read", "", "buffer", "", TypedValues.CycleType.S_WAVE_OFFSET, SessionDescription.ATTR_LENGTH, "close", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final class TeeInputStream extends InputStream {
    private final FileOutputStream branch;
    private final Function0<Unit> onClose;
    private final InputStream upstream;

    public TeeInputStream(InputStream upstream, FileOutputStream branch, Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(upstream, "upstream");
        Intrinsics.checkNotNullParameter(branch, "branch");
        this.upstream = upstream;
        this.branch = branch;
        this.onClose = function0;
    }

    public /* synthetic */ TeeInputStream(InputStream inputStream, FileOutputStream fileOutputStream, Function0 function0, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(inputStream, fileOutputStream, (i & 4) != 0 ? null : function0);
    }

    @Override // java.io.InputStream
    public int read() throws IOException {
        int i = this.upstream.read();
        if (i >= 0) {
            this.branch.write(i);
        }
        return i;
    }

    @Override // java.io.InputStream
    public int read(byte[] buffer, int offset, int length) throws IOException {
        Intrinsics.checkNotNullParameter(buffer, "buffer");
        int i = this.upstream.read(buffer, offset, length);
        if (i > 0) {
            this.branch.write(buffer, offset, i);
        }
        return i;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        try {
            Result.Companion companion = Result.INSTANCE;
            TeeInputStream teeInputStream = this;
            this.upstream.close();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            TeeInputStream teeInputStream2 = this;
            this.branch.close();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        Function0<Unit> function0 = this.onClose;
        if (function0 != null) {
            function0.invoke();
        }
    }
}
