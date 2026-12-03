package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzcwy implements zzeoj {
    protected final zzfjv zza;
    protected final zzfjk zzb;
    private final zzdcv zzc;
    private final zzddi zzd;
    private final zzfgy zze;
    private final zzdbp zzf;
    private final zzdgn zzg;
    private final zzddm zzh;
    private final zzdjs zzi;
    private final zzdas zzj;
    private final zzdzt zzk;

    protected zzcwy(zzcwx zzcwxVar) {
        this.zza = zzcwxVar.zza();
        this.zzb = zzcwxVar.zzb();
        this.zzc = zzcwxVar.zzc();
        this.zzd = zzcwxVar.zzd();
        this.zze = zzcwxVar.zze();
        this.zzf = zzcwxVar.zzf();
        this.zzg = zzcwxVar.zzg();
        this.zzh = zzcwxVar.zzh();
        this.zzi = zzcwxVar.zzi();
        this.zzj = zzcwxVar.zzj();
        this.zzk = zzcwxVar.zzk();
    }

    public void zzd() {
        this.zzc.zzc(null);
    }

    public void zzj() {
        this.zzd.zzg();
        this.zzh.zza(this);
    }

    public final zzdcv zzl() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzeoj
    public final void zzm() {
        this.zzi.zzi();
    }

    public final zzdbp zzn() {
        return this.zzf;
    }

    public final zzdas zzo() {
        return this.zzj;
    }

    public final zzfgy zzp() {
        return this.zze;
    }

    public final zzdfm zzq() {
        return this.zzg.zzn();
    }

    public final zzfjv zzr() {
        return this.zza;
    }

    public final boolean zzs() {
        return this.zzb.zzaq;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void zzt() {
        zzdzt zzdztVar;
        List list = this.zzb.zzaC;
        if (list == null || list.isEmpty() || (zzdztVar = this.zzk) == null) {
            return;
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziL)).booleanValue() || list.isEmpty()) {
            return;
        }
        zzgyb zzgybVarListIterator = ((zzgvm) list).listIterator(0);
        while (zzgybVarListIterator.hasNext()) {
            zzdzu zzdzuVar = (zzdzu) zzgybVarListIterator.next();
            for (int i : zzdzuVar.zzb) {
                if (i == 1) {
                    zzdztVar.zza(zzdzuVar.zza, 1, com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
                    break;
                }
            }
        }
    }
}
