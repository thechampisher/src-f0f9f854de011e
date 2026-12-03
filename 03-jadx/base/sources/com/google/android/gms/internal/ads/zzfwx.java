package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.Tasks;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfwx {
    private final Context zza;
    private final Executor zzb;
    private final zzfwh zzc;
    private final zzfww zzd;
    private Task zze;

    zzfwx(Context context, Executor executor, zzfwh zzfwhVar, zzfwj zzfwjVar, zzfwt zzfwtVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzfwhVar;
        this.zzd = zzfwtVar;
    }

    public static zzfwx zza(Context context, Executor executor, zzfwh zzfwhVar, zzfwj zzfwjVar) {
        final zzfwx zzfwxVar = new zzfwx(context, executor, zzfwhVar, zzfwjVar, new zzfwt());
        Callable callable = new Callable() { // from class: com.google.android.gms.internal.ads.zzfwv
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        };
        Executor executor2 = zzfwxVar.zzb;
        zzfwxVar.zze = Tasks.call(executor2, callable).addOnFailureListener(executor2, new OnFailureListener() { // from class: com.google.android.gms.internal.ads.zzfwu
            @Override // com.google.android.gms.tasks.OnFailureListener
            public final /* synthetic */ void onFailure(Exception exc) {
                this.zza.zzd(exc);
            }
        });
        return zzfwxVar;
    }

    public final zzaxw zzb() {
        zzfww zzfwwVar = this.zzd;
        Task task = this.zze;
        return !task.isSuccessful() ? zzfwwVar.zza() : (zzaxw) task.getResult();
    }

    final /* synthetic */ zzaxw zzc() throws PackageManager.NameNotFoundException {
        Context context = this.zza;
        return zzfwo.zza(context, context.getPackageName(), Integer.toString(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode));
    }

    final /* synthetic */ void zzd(Exception exc) {
        if (exc instanceof InterruptedException) {
            Thread.currentThread().interrupt();
        }
        this.zzc.zzc(2025, -1L, exc);
    }
}
