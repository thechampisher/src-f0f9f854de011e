package org.mozilla.thirdparty.com.google.android.exoplayer2.decoder;

/* JADX INFO: loaded from: classes8.dex */
public abstract class OutputBuffer extends Buffer {
    public int skippedOutputBufferCount;
    public long timeUs;

    public abstract void release();
}
