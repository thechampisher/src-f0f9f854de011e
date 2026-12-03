package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Collection;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzftp extends zzftl {
    private final zzftn zza;
    private zzfwa zzc;
    private zzfuz zzd;
    private final String zzg;
    private final zzfun zzb = new zzfun();
    private boolean zze = false;
    private boolean zzf = false;

    zzftp(zzftm zzftmVar, zzftn zzftnVar, String str) {
        this.zza = zzftnVar;
        this.zzg = str;
        zzk(null);
        if (zzftnVar.zzi() == zzfto.HTML || zzftnVar.zzi() == zzfto.JAVASCRIPT) {
            this.zzd = new zzfva(str, zzftnVar.zzf());
        } else {
            this.zzd = new zzfvd(str, zzftnVar.zze(), null);
        }
        this.zzd.zza();
        zzfuj.zza().zzb(this);
        this.zzd.zzj(zzftmVar);
    }

    private final void zzk(View view) {
        this.zzc = new zzfwa(view);
    }

    @Override // com.google.android.gms.internal.ads.zzftl
    public final void zza() {
        if (this.zze || this.zzd == null) {
            return;
        }
        this.zze = true;
        zzfuj.zza().zzc(this);
        this.zzd.zzo(zzfur.zza().zzg());
        this.zzd.zzn(zzfuh.zza().zzb());
        this.zzd.zzk(this, this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzftl
    public final void zzb(View view) {
        if (this.zzf || zzi() == view) {
            return;
        }
        zzk(view);
        this.zzd.zzp();
        Collection<zzftp> collectionZze = zzfuj.zza().zze();
        if (collectionZze == null || collectionZze.isEmpty()) {
            return;
        }
        for (zzftp zzftpVar : collectionZze) {
            if (zzftpVar != this && zzftpVar.zzi() == view) {
                zzftpVar.zzc.clear();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzftl
    public final void zzc() {
        if (this.zzf) {
            return;
        }
        this.zzc.clear();
        if (!this.zzf) {
            this.zzb.zzc();
        }
        this.zzf = true;
        this.zzd.zzm();
        zzfuj.zza().zzd(this);
        this.zzd.zzb();
        this.zzd = null;
    }

    @Override // com.google.android.gms.internal.ads.zzftl
    public final void zzd(View view, zzfts zzftsVar, String str) {
        if (this.zzf) {
            return;
        }
        this.zzb.zzb(view, zzftsVar, "Ad overlay");
    }

    public final List zzf() {
        return this.zzb.zza();
    }

    public final zzfuz zzg() {
        return this.zzd;
    }

    public final String zzh() {
        return this.zzg;
    }

    public final View zzi() {
        return (View) this.zzc.get();
    }

    public final boolean zzj() {
        return this.zze && !this.zzf;
    }
}
