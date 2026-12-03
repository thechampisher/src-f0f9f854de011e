package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.MobileAds;
import java.util.LinkedHashMap;
import java.util.Objects;
import java.util.concurrent.CancellationException;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeog implements zzhas {
    final /* synthetic */ long zza;
    final /* synthetic */ zzfjn zzb;
    final /* synthetic */ zzfjk zzc;
    final /* synthetic */ String zzd;
    final /* synthetic */ zzfrb zze;
    final /* synthetic */ zzfjv zzf;
    final /* synthetic */ zzeoi zzg;

    zzeog(zzeoi zzeoiVar, long j, zzfjn zzfjnVar, zzfjk zzfjkVar, String str, zzfrb zzfrbVar, zzfjv zzfjvVar) {
        this.zza = j;
        this.zzb = zzfjnVar;
        this.zzc = zzfjkVar;
        this.zzd = str;
        this.zze = zzfrbVar;
        this.zzf = zzfjvVar;
        Objects.requireNonNull(zzeoiVar);
        this.zzg = zzeoiVar;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x006a A[Catch: all -> 0x00ef, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x0076 A[Catch: all -> 0x00ef, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x0091 A[Catch: all -> 0x00ef, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:42:0x00ac A[Catch: all -> 0x00ef, DONT_GENERATE, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00ae A[Catch: all -> 0x00ef, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00c9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:47:0x00cb A[Catch: all -> 0x00ef, TryCatch #0 {, blocks: (B:31:0x0064, B:33:0x006a, B:35:0x0076, B:36:0x0079, B:37:0x007f, B:39:0x0091, B:40:0x00a6, B:42:0x00ac, B:44:0x00ae, B:52:0x00e6, B:53:0x00ed, B:47:0x00cb, B:49:0x00cf, B:51:0x00d9), top: B:59:0x0064 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x0064 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        int i;
        int i2;
        com.google.android.gms.ads.internal.client.zze zzeVarZzb;
        Integer numValueOf;
        com.google.android.gms.ads.internal.client.zze zzeVarZza;
        int i3;
        com.google.android.gms.ads.internal.client.zze zzeVar;
        zzeoi zzeoiVar = this.zzg;
        long jElapsedRealtime = zzeoiVar.zzj().elapsedRealtime() - this.zza;
        if (!(th instanceof TimeoutException)) {
            if (th instanceof zzenq) {
                i = 3;
            } else if (th instanceof CancellationException) {
                i2 = 4;
            } else {
                if (!(th instanceof zzfkk)) {
                    if (th instanceof zzedi) {
                        i2 = zzflf.zza(th).zza == 3 ? 1 : 6;
                        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcn)).booleanValue() && (th instanceof zzelb) && (zzeVarZzb = ((zzelb) th).zzb()) != null) {
                            numValueOf = Integer.valueOf(zzeVarZzb.zza);
                            i = i2;
                        }
                    } else {
                        i = 6;
                    }
                    synchronized (zzeoiVar) {
                        if (zzeoiVar.zzn()) {
                            zzeoiVar.zzk().zza(this.zzb, this.zzc, i, th instanceof zzelb ? (zzelb) th : null, jElapsedRealtime);
                            jElapsedRealtime = jElapsedRealtime;
                        }
                        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjC)).booleanValue()) {
                            zzfrf zzfrfVarZzl = zzeoiVar.zzl();
                            zzfrb zzfrbVar = this.zze;
                            zzfjv zzfjvVar = this.zzf;
                            zzfjk zzfjkVar = this.zzc;
                            zzfrfVarZzl.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar, zzfjkVar.zzn), zzfjkVar.zzax);
                        }
                        if (zzeoiVar.zzp()) {
                            return;
                        }
                        LinkedHashMap linkedHashMapZzm = zzeoiVar.zzm();
                        zzfjk zzfjkVar2 = this.zzc;
                        linkedHashMapZzm.put(zzfjkVar2, new zzeoh(this.zzd, zzfjkVar2.zzaf, i, jElapsedRealtime, numValueOf));
                        zzeVarZza = zzflf.zza(th);
                        i3 = zzeVarZza.zza;
                        if ((i3 != 3 || i3 == 0) && (zzeVar = zzeVarZza.zzd) != null && !zzeVar.zzc.equals(MobileAds.ERROR_DOMAIN)) {
                        }
                        zzeoiVar.zzo().zze(zzfjkVar2, jElapsedRealtime, zzeVarZza);
                    }
                }
                i2 = 5;
            }
            numValueOf = null;
            synchronized (zzeoiVar) {
                if (zzeoiVar.zzn()) {
                    zzeoiVar.zzk().zza(this.zzb, this.zzc, i, th instanceof zzelb ? (zzelb) th : null, jElapsedRealtime);
                    jElapsedRealtime = jElapsedRealtime;
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjC)).booleanValue()) {
                    zzfrf zzfrfVarZzl2 = zzeoiVar.zzl();
                    zzfrb zzfrbVar2 = this.zze;
                    zzfjv zzfjvVar2 = this.zzf;
                    zzfjk zzfjkVar3 = this.zzc;
                    zzfrfVarZzl2.zza(zzfrbVar2.zza(zzfjvVar2, zzfjkVar3, zzfjkVar3.zzn), zzfjkVar3.zzax);
                }
                if (zzeoiVar.zzp()) {
                    return;
                }
                LinkedHashMap linkedHashMapZzm2 = zzeoiVar.zzm();
                zzfjk zzfjkVar4 = this.zzc;
                linkedHashMapZzm2.put(zzfjkVar4, new zzeoh(this.zzd, zzfjkVar4.zzaf, i, jElapsedRealtime, numValueOf));
                zzeVarZza = zzflf.zza(th);
                i3 = zzeVarZza.zza;
                zzeVarZza = i3 != 3 ? zzflf.zza(new zzelb(13, zzeVarZza.zzd)) : zzflf.zza(new zzelb(13, zzeVarZza.zzd));
                zzeoiVar.zzo().zze(zzfjkVar4, jElapsedRealtime, zzeVarZza);
            }
        }
        i2 = 2;
        i = i2;
        numValueOf = null;
        synchronized (zzeoiVar) {
            if (zzeoiVar.zzn()) {
                zzeoiVar.zzk().zza(this.zzb, this.zzc, i, th instanceof zzelb ? (zzelb) th : null, jElapsedRealtime);
                jElapsedRealtime = jElapsedRealtime;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjC)).booleanValue()) {
                zzfrf zzfrfVarZzl3 = zzeoiVar.zzl();
                zzfrb zzfrbVar3 = this.zze;
                zzfjv zzfjvVar3 = this.zzf;
                zzfjk zzfjkVar5 = this.zzc;
                zzfrfVarZzl3.zza(zzfrbVar3.zza(zzfjvVar3, zzfjkVar5, zzfjkVar5.zzn), zzfjkVar5.zzax);
            }
            if (zzeoiVar.zzp()) {
                return;
            }
            LinkedHashMap linkedHashMapZzm3 = zzeoiVar.zzm();
            zzfjk zzfjkVar6 = this.zzc;
            linkedHashMapZzm3.put(zzfjkVar6, new zzeoh(this.zzd, zzfjkVar6.zzaf, i, jElapsedRealtime, numValueOf));
            zzeVarZza = zzflf.zza(th);
            i3 = zzeVarZza.zza;
            if (i3 != 3) {
            }
            zzeoiVar.zzo().zze(zzfjkVar6, jElapsedRealtime, zzeVarZza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        long j;
        zzeoi zzeoiVar = this.zzg;
        long jElapsedRealtime = zzeoiVar.zzj().elapsedRealtime() - this.zza;
        synchronized (zzeoiVar) {
            if (zzeoiVar.zzn()) {
                j = jElapsedRealtime;
                zzeoiVar.zzk().zza(this.zzb, this.zzc, 0, null, j);
            } else {
                j = jElapsedRealtime;
            }
            if (zzeoiVar.zzp()) {
                return;
            }
            zzfjk zzfjkVar = this.zzc;
            if (zzeoiVar.zzi(zzfjkVar)) {
                ((zzeoh) zzeoiVar.zzm().get(zzfjkVar)).zzd = j;
            } else {
                long j2 = j;
                j = j2;
                zzeoiVar.zzm().put(zzfjkVar, new zzeoh(this.zzd, zzfjkVar.zzaf, 0, j2, null));
            }
            zzeoiVar.zzo().zzd(zzfjkVar, j, null);
        }
    }
}
