package com.github.luben.zstd;

/* JADX INFO: loaded from: classes6.dex */
abstract class SharedDictBase extends AutoCloseBase {
    SharedDictBase() {
    }

    protected void finalize() {
        close();
    }
}
