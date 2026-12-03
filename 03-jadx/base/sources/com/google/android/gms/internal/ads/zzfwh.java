package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.tasks.Continuation;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzfwh {
    public static final /* synthetic */ int zza = 0;
    private static volatile int zzf = 1;
    private final Context zzb;
    private final Executor zzc;
    private final Task zzd;
    private final boolean zze;

    public zzfwh(Context context, Executor executor, Task task, boolean z) {
        this.zzb = context;
        this.zzc = executor;
        this.zzd = task;
        this.zze = z;
    }

    public static zzfwh zza(final Context context, Executor executor, boolean z) {
        final TaskCompletionSource taskCompletionSource = new TaskCompletionSource();
        if (z) {
            executor.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfwd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    int i = zzfwh.zza;
                    taskCompletionSource.setResult(zzfyd.zzb(context, "GLAS", null));
                }
            });
        } else {
            executor.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfwf
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    int i = zzfwh.zza;
                    taskCompletionSource.setResult(zzfyd.zzc());
                }
            });
        }
        return new zzfwh(context, executor, taskCompletionSource.getTask(), z);
    }

    static void zzg(int i) {
        zzf = i;
    }

    private final Task zzh(final int i, long j, Exception exc, String str, Map map, String str2) {
        if (!this.zze) {
            return this.zzd.continueWith(this.zzc, zzfwg.zza);
        }
        Context context = this.zzb;
        final zzawc zzawcVarZza = zzawg.zza();
        zzawcVarZza.zza(context.getPackageName());
        zzawcVarZza.zzb(j);
        zzawcVarZza.zzg(zzf);
        if (exc != null) {
            int i2 = zzgtg.zza;
            StringWriter stringWriter = new StringWriter();
            exc.printStackTrace(new PrintWriter(stringWriter));
            zzawcVarZza.zzc(stringWriter.toString());
            zzawcVarZza.zzd(exc.getClass().getName());
        }
        if (str2 != null) {
            zzawcVarZza.zze(str2);
        }
        if (str != null) {
            zzawcVarZza.zzf(str);
        }
        return this.zzd.continueWith(this.zzc, new Continuation() { // from class: com.google.android.gms.internal.ads.zzfwe
            @Override // com.google.android.gms.tasks.Continuation
            public final /* synthetic */ Object then(Task task) {
                int i3 = zzfwh.zza;
                if (!task.isSuccessful()) {
                    return false;
                }
                int i4 = i;
                zzfyc zzfycVarZza = ((zzfyd) task.getResult()).zza(((zzawg) zzawcVarZza.zzbu()).zzaN());
                zzfycVarZza.zzc(i4);
                zzfycVarZza.zza();
                return true;
            }
        });
    }

    public Task zzb(int i, long j) {
        return zzh(i, j, null, null, null, null);
    }

    public Task zzc(int i, long j, Exception exc) {
        return zzh(i, j, exc, null, null, null);
    }

    public final Task zzd(int i, long j, String str, Map map) {
        return zzh(i, j, null, str, null, null);
    }

    public Task zze(int i, String str) {
        return zzh(i, 0L, null, null, null, str);
    }

    public final Task zzf(int i, long j, String str) {
        return zzh(i, j, null, null, null, str);
    }
}
