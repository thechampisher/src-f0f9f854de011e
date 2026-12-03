package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzaas {
    private zzaar zza;
    private zzabb zzb;

    public void zzb() {
        this.zza = null;
        this.zzb = null;
    }

    public boolean zzd() {
        throw null;
    }

    public void zze(zzd zzdVar) {
        throw null;
    }

    public zzmu zzg() {
        throw null;
    }

    public abstract void zzp(Object obj);

    public abstract zzaat zzq(zzmv[] zzmvVarArr, zzyw zzywVar, zzwt zzwtVar, zzbf zzbfVar) throws zzjd;

    public final void zzr(zzaar zzaarVar, zzabb zzabbVar) {
        zzgsj.zzi(this.zza == null);
        this.zza = zzaarVar;
        this.zzb = zzabbVar;
    }

    protected final void zzs() {
        zzaar zzaarVar = this.zza;
        if (zzaarVar != null) {
            zzaarVar.zzq();
        }
    }

    protected final zzabb zzt() {
        zzabb zzabbVar = this.zzb;
        zzabbVar.getClass();
        return zzabbVar;
    }
}
