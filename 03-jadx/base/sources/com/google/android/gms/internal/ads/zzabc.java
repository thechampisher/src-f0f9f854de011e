package com.google.android.gms.internal.ads;

import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzabc implements zzaaw {
    private int zza;
    private int zzb;
    private int zzc = 0;
    private zzaau[] zzd = new zzaau[100];

    public zzabc(boolean z, int i) {
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized zzaau zza() {
        zzaau zzaauVar;
        this.zzb++;
        int i = this.zzc;
        if (i > 0) {
            zzaau[] zzaauVarArr = this.zzd;
            int i2 = i - 1;
            this.zzc = i2;
            zzaauVar = zzaauVarArr[i2];
            if (zzaauVar == null) {
                throw null;
            }
            zzaauVarArr[i2] = null;
        } else {
            zzaauVar = new zzaau(new byte[65536], 0);
            int i3 = this.zzb;
            zzaau[] zzaauVarArr2 = this.zzd;
            int length = zzaauVarArr2.length;
            if (i3 > length) {
                this.zzd = (zzaau[]) Arrays.copyOf(zzaauVarArr2, length + length);
                return zzaauVar;
            }
        }
        return zzaauVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzb(zzaau zzaauVar) {
        zzaau[] zzaauVarArr = this.zzd;
        int i = this.zzc;
        this.zzc = i + 1;
        zzaauVarArr[i] = zzaauVar;
        this.zzb--;
        notifyAll();
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzc(zzaav zzaavVar) {
        while (zzaavVar != null) {
            zzaau[] zzaauVarArr = this.zzd;
            int i = this.zzc;
            this.zzc = i + 1;
            zzaauVarArr[i] = zzaavVar.zzd();
            this.zzb--;
            zzaavVar = zzaavVar.zze();
        }
        notifyAll();
    }

    @Override // com.google.android.gms.internal.ads.zzaaw
    public final synchronized void zzd() {
        int i = this.zza;
        String str = zzfk.zza;
        int iMax = Math.max(0, ((i + 65535) / 65536) - this.zzb);
        int i2 = this.zzc;
        if (iMax >= i2) {
            return;
        }
        Arrays.fill(this.zzd, iMax, i2, (Object) null);
        this.zzc = iMax;
    }

    public final synchronized void zze() {
        zzf(0);
    }

    public final synchronized void zzf(int i) {
        int i2 = this.zza;
        this.zza = i;
        if (i < i2) {
            zzd();
        }
    }

    public final synchronized int zzg() {
        return this.zzb * 65536;
    }
}
