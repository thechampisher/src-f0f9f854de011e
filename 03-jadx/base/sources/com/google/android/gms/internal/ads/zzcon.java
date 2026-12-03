package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcon {
    private zzcmq zza;
    private zzcpk zzb;
    private zzfot zzc;
    private zzcpy zzd;
    private zzflg zze;

    private zzcon() {
        throw null;
    }

    /* synthetic */ zzcon(byte[] bArr) {
    }

    public final zzcon zza(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
        return this;
    }

    public final zzcon zzb(zzcpk zzcpkVar) {
        this.zzb = zzcpkVar;
        return this;
    }

    public final zzcmo zzc() {
        zzimc.zzc(this.zza, zzcmq.class);
        zzimc.zzc(this.zzb, zzcpk.class);
        if (this.zzc == null) {
            this.zzc = new zzfot();
        }
        if (this.zzd == null) {
            this.zzd = new zzcpy();
        }
        if (this.zze == null) {
            this.zze = new zzflg();
        }
        return new zzcoc(this.zza, this.zzb, this.zzc, this.zzd, this.zze);
    }
}
