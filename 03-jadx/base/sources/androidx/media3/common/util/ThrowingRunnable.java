package androidx.media3.common.util;

import java.lang.Exception;

/* JADX INFO: loaded from: classes6.dex */
@FunctionalInterface
public interface ThrowingRunnable<E extends Exception> {
    void run() throws Exception;
}
