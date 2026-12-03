package com.google.android.gms.internal.ads;

import com.google.android.gms.tasks.CancellationTokenSource;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbt {
    public static ListenableFuture zza(Task task, CancellationTokenSource cancellationTokenSource) {
        final zzgbr zzgbrVar = new zzgbr(task, null);
        task.addOnCompleteListener(zzhbm.zza(), new OnCompleteListener() { // from class: com.google.android.gms.internal.ads.zzgbs
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public final /* synthetic */ void onComplete(Task task2) {
                zzgbr zzgbrVar2 = zzgbrVar;
                if (task2.isCanceled()) {
                    zzgbrVar2.cancel(false);
                    return;
                }
                if (task2.isSuccessful()) {
                    zzgbrVar2.zza(task2.getResult());
                    return;
                }
                Exception exception = task2.getException();
                if (exception == null) {
                    throw new IllegalStateException();
                }
                zzgbrVar2.zzb(exception);
            }
        });
        return zzgbrVar;
    }
}
