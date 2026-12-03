package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.dash.DashMediaSource;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcir implements zzlr {
    private final zzabc zza = new zzabc(true, 65536);
    private long zzb = 15000000;
    private long zzc = 30000000;
    private long zzd = 2500000;
    private long zze = DashMediaSource.MIN_LIVE_DEFAULT_START_POSITION_US;
    private int zzf;
    private boolean zzg;

    zzcir() {
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zza(zzpy zzpyVar) {
        zzo(false);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzb(zzlq zzlqVar, zzyw zzywVar, zzaal[] zzaalVarArr) {
        int i;
        this.zzf = 0;
        for (zzaal zzaalVar : zzaalVarArr) {
            if (zzaalVar != null) {
                int i2 = this.zzf;
                int i3 = zzaalVar.zza().zzc;
                if (i3 == 0) {
                    i = DefaultLoadControl.DEFAULT_MUXED_BUFFER_SIZE;
                } else if (i3 == 1) {
                    i = 13107200;
                } else if (i3 != 2) {
                    i = 131072;
                    if (i3 != 3 && i3 != 5 && i3 != 6) {
                        throw new IllegalArgumentException();
                    }
                } else {
                    i = DefaultLoadControl.DEFAULT_VIDEO_BUFFER_SIZE;
                }
                this.zzf = i2 + i;
            }
        }
        this.zza.zzf(this.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzc(zzpy zzpyVar) {
        zzo(true);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzd(zzpy zzpyVar) {
        zzo(true);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final zzaaw zze(zzpy zzpyVar) {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final long zzf(zzpy zzpyVar) {
        return 0L;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzg(zzpy zzpyVar) {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzh(zzlq zzlqVar) {
        char c;
        long j = zzlqVar.zze;
        boolean z = true;
        if (j > this.zzc) {
            c = 0;
        } else {
            c = j < this.zzb ? (char) 2 : (char) 1;
        }
        int iZzg = this.zza.zzg();
        int i = this.zzf;
        if (c != 2 && (c != 1 || !this.zzg || iZzg >= i)) {
            z = false;
        }
        this.zzg = z;
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzi(zzlq zzlqVar) {
        long j = zzlqVar.zzg ? this.zze : this.zzd;
        return j <= 0 || zzlqVar.zze >= j;
    }

    public final synchronized void zzk(int i) {
        this.zzb = ((long) i) * 1000;
    }

    public final synchronized void zzl(int i) {
        this.zzc = ((long) i) * 1000;
    }

    public final synchronized void zzm(int i) {
        this.zzd = ((long) i) * 1000;
    }

    public final synchronized void zzn(int i) {
        this.zze = ((long) i) * 1000;
    }

    final void zzo(boolean z) {
        this.zzf = 0;
        this.zzg = false;
        if (z) {
            this.zza.zze();
        }
    }
}
