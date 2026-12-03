package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfog {
    final /* synthetic */ zzfoh zza;
    private final Object zzb;
    private final String zzc;
    private final ListenableFuture zzd;
    private final List zze;
    private final ListenableFuture zzf;

    private zzfog(zzfoh zzfohVar, Object obj, String str, ListenableFuture listenableFuture, List list, ListenableFuture listenableFuture2) {
        Objects.requireNonNull(zzfohVar);
        this.zza = zzfohVar;
        this.zzb = obj;
        this.zzc = str;
        this.zzd = listenableFuture;
        this.zze = list;
        this.zzf = listenableFuture2;
    }

    /* synthetic */ zzfog(zzfoh zzfohVar, Object obj, String str, ListenableFuture listenableFuture, List list, ListenableFuture listenableFuture2, byte[] bArr) {
        this(zzfohVar, obj, null, listenableFuture, list, listenableFuture2);
    }

    public final zzfog zza(String str) {
        return new zzfog(this.zza, this.zzb, str, this.zzd, this.zze, this.zzf);
    }

    public final zzfog zzb(final zzfnp zzfnpVar) {
        return zzc(new zzhad() { // from class: com.google.android.gms.internal.ads.zzfof
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzhav.zza(zzfnpVar.zza(obj));
            }
        });
    }

    public final zzfog zzc(zzhad zzhadVar) {
        return zzd(zzhadVar, this.zza.zze());
    }

    public final zzfog zzd(zzhad zzhadVar, Executor executor) {
        return new zzfog(this.zza, this.zzb, this.zzc, this.zzd, this.zze, zzhav.zzj(this.zzf, zzhadVar, executor));
    }

    public final zzfog zze(final ListenableFuture listenableFuture) {
        return zzd(new zzhad() { // from class: com.google.android.gms.internal.ads.zzfoc
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return listenableFuture;
            }
        }, zzcew.zzh);
    }

    public final zzfog zzf(Class cls, final zzfnp zzfnpVar) {
        return zzg(cls, new zzhad(zzfnpVar) { // from class: com.google.android.gms.internal.ads.zzfod
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzhav.zza("");
            }
        });
    }

    public final zzfog zzg(Class cls, zzhad zzhadVar) {
        zzfoh zzfohVar = this.zza;
        zzhbf zzhbfVarZze = zzfohVar.zze();
        return new zzfog(zzfohVar, this.zzb, this.zzc, this.zzd, this.zze, zzhav.zzh(this.zzf, cls, zzhadVar, zzhbfVarZze));
    }

    public final zzfog zzh(long j, TimeUnit timeUnit) {
        zzfoh zzfohVar = this.zza;
        ScheduledExecutorService scheduledExecutorServiceZzf = zzfohVar.zzf();
        return new zzfog(zzfohVar, this.zzb, this.zzc, this.zzd, this.zze, zzhav.zzi(this.zzf, j, timeUnit, scheduledExecutorServiceZzf));
    }

    public final zzfnw zzi() {
        Object obj = this.zzb;
        String strZzc = this.zzc;
        if (strZzc == null) {
            strZzc = this.zza.zzc(obj);
        }
        final zzfnw zzfnwVar = new zzfnw(obj, strZzc, this.zzf);
        this.zza.zzg().zza(zzfnwVar);
        ListenableFuture listenableFuture = this.zzd;
        Runnable runnable = new Runnable() { // from class: com.google.android.gms.internal.ads.zzfoe
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zza.zzg().zzb(zzfnwVar);
            }
        };
        zzhbf zzhbfVar = zzcew.zzh;
        listenableFuture.addListener(runnable, zzhbfVar);
        zzhav.zzr(zzfnwVar, new zzfob(this, zzfnwVar), zzhbfVar);
        return zzfnwVar;
    }

    public final zzfog zzj(Object obj) {
        return this.zza.zza(obj, zzi());
    }
}
