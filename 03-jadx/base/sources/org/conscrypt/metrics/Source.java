package org.conscrypt.metrics;

/* JADX INFO: loaded from: classes9.dex */
public enum Source {
    SOURCE_UNKNOWN(0),
    SOURCE_MAINLINE(1),
    SOURCE_GMS(2),
    SOURCE_UNBUNDLED(3);

    final int id;

    public int getId() {
        return this.id;
    }

    Source(int i) {
        this.id = i;
    }
}
