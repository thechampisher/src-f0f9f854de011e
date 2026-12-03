package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Handler;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfur implements zzfuk {
    private static zzfur zza;
    private float zzb = 0.0f;
    private zzfuf zzc;
    private zzfuj zzd;

    public zzfur(zzfug zzfugVar, zzfuc zzfucVar) {
    }

    public static zzfur zza() {
        if (zza == null) {
            zza = new zzfur(new zzfug(), new zzfuc());
        }
        return zza;
    }

    public final void zzb(Context context) {
        this.zzc = new zzfuf(new Handler(), context, new zzfub(), this);
    }

    public final void zzc() {
        zzfui.zza().zzg(this);
        zzfui.zza().zze();
        zzfvt.zzb().zzc();
        this.zzc.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzfuk
    public final void zzd(boolean z) {
        if (z) {
            zzfvt.zzb().zzc();
        } else {
            zzfvt.zzb().zze();
        }
    }

    public final void zze() {
        zzfvt.zzb().zzd();
        zzfui.zza().zzf();
        this.zzc.zzb();
    }

    public final void zzf(float f) {
        this.zzb = f;
        if (this.zzd == null) {
            this.zzd = zzfuj.zza();
        }
        Iterator it = this.zzd.zzf().iterator();
        while (it.hasNext()) {
            ((zzftp) it.next()).zzg().zzo(f);
        }
    }

    public final float zzg() {
        return this.zzb;
    }
}
