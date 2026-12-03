package org.conscrypt;

import java.io.ByteArrayOutputStream;

/* JADX INFO: loaded from: classes9.dex */
public final class ExposedByteArrayOutputStream extends ByteArrayOutputStream {
    public ExposedByteArrayOutputStream() {
    }

    public ExposedByteArrayOutputStream(int i) {
        super(i);
    }

    public byte[] array() {
        return this.buf;
    }

    public void setCountManually(int i) {
        this.count = i;
    }
}
