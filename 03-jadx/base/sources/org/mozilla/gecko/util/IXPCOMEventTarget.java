package org.mozilla.gecko.util;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes8.dex */
public interface IXPCOMEventTarget extends Executor {
    boolean isOnCurrentThread();
}
