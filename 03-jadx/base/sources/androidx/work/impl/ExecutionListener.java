package androidx.work.impl;

/* JADX INFO: loaded from: classes6.dex */
public interface ExecutionListener {
    void onExecuted(String workSpecId, boolean needsReschedule);
}
