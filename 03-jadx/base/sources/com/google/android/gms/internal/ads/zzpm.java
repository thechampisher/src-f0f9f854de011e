package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzpm {
    final /* synthetic */ zzpn zza;
    private final String zzb;
    private int zzc;
    private long zzd;
    private zzwt zze;
    private boolean zzf;
    private boolean zzg;

    public zzpm(zzpn zzpnVar, String str, int i, zzwt zzwtVar) {
        Objects.requireNonNull(zzpnVar);
        this.zza = zzpnVar;
        this.zzb = str;
        this.zzc = i;
        this.zzd = zzwtVar == null ? -1L : zzwtVar.zzd;
        if (zzwtVar == null || !zzwtVar.zzb()) {
            return;
        }
        this.zze = zzwtVar;
    }

    public final boolean zza(zzbf zzbfVar, zzbf zzbfVar2) {
        int i = this.zzc;
        if (i < zzbfVar.zza()) {
            zzpn zzpnVar = this.zza;
            zzbfVar.zzb(i, zzpnVar.zzj(), 0L);
            int i2 = zzpnVar.zzj().zzn;
            while (true) {
                if (i2 > zzpnVar.zzj().zzo) {
                    i = -1;
                    break;
                }
                int iZze = zzbfVar2.zze(zzbfVar.zzf(i2));
                if (iZze != -1) {
                    i = zzbfVar2.zzd(iZze, zzpnVar.zzk(), false).zzc;
                    break;
                }
                i2++;
            }
        } else if (i >= zzbfVar2.zza()) {
            i = -1;
            break;
        }
        this.zzc = i;
        if (i == -1) {
            return false;
        }
        zzwt zzwtVar = this.zze;
        return zzwtVar == null || zzbfVar2.zze(zzwtVar.zza) != -1;
    }

    public final boolean zzb(int i, zzwt zzwtVar) {
        if (zzwtVar != null) {
            long j = zzwtVar.zzd;
            if (j != -1) {
                zzwt zzwtVar2 = this.zze;
                if (zzwtVar2 == null) {
                    return !zzwtVar.zzb() && j == this.zzd;
                }
                return j == zzwtVar2.zzd && zzwtVar.zzb == zzwtVar2.zzb && zzwtVar.zzc == zzwtVar2.zzc;
            }
        }
        return i == this.zzc;
    }

    public final void zzc(int i, zzwt zzwtVar) {
        if (this.zzd == -1 && i == this.zzc && zzwtVar != null) {
            zzpn zzpnVar = this.zza;
            long j = zzwtVar.zzd;
            if (j >= zzpnVar.zzi()) {
                this.zzd = j;
            }
        }
    }

    public final boolean zzd(zzng zzngVar) {
        zzwt zzwtVar = zzngVar.zzd;
        if (zzwtVar == null) {
            return this.zzc != zzngVar.zzc;
        }
        long j = this.zzd;
        if (j == -1) {
            return false;
        }
        long j2 = zzwtVar.zzd;
        if (j2 > j) {
            return true;
        }
        if (this.zze == null) {
            return false;
        }
        zzbf zzbfVar = zzngVar.zzb;
        int iZze = zzbfVar.zze(zzwtVar.zza);
        int iZze2 = zzbfVar.zze(this.zze.zza);
        zzwt zzwtVar2 = this.zze;
        if (j2 < zzwtVar2.zzd || iZze < iZze2) {
            return false;
        }
        if (iZze > iZze2) {
            return true;
        }
        if (!zzwtVar.zzb()) {
            int i = zzwtVar.zze;
            return i == -1 || i > zzwtVar2.zzb;
        }
        int i2 = zzwtVar.zzb;
        int i3 = zzwtVar.zzc;
        int i4 = zzwtVar2.zzb;
        if (i2 <= i4) {
            return i2 == i4 && i3 > zzwtVar2.zzc;
        }
        return true;
    }

    final /* synthetic */ String zze() {
        return this.zzb;
    }

    final /* synthetic */ int zzf() {
        return this.zzc;
    }

    final /* synthetic */ long zzg() {
        return this.zzd;
    }

    final /* synthetic */ zzwt zzh() {
        return this.zze;
    }

    final /* synthetic */ boolean zzi() {
        return this.zzf;
    }

    final /* synthetic */ void zzj(boolean z) {
        this.zzf = true;
    }

    final /* synthetic */ boolean zzk() {
        return this.zzg;
    }

    final /* synthetic */ void zzl(boolean z) {
        this.zzg = true;
    }
}
