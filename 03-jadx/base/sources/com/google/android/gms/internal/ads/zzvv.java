package com.google.android.gms.internal.ads;

import android.net.Uri;
import java.io.EOFException;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzvv implements zzxm {
    private final zzafl zza;
    private zzaff zzb;
    private zzafg zzc;

    public zzvv(zzafl zzaflVar) {
        this.zza = zzaflVar;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x007c  */
    @Override // com.google.android.gms.internal.ads.zzxm
    public final void zza(zzj zzjVar, Uri uri, Map map, long j, long j2, zzafi zzafiVar) throws IOException {
        zzaew zzaewVar = new zzaew(zzjVar, j, j2);
        this.zzc = zzaewVar;
        if (this.zzb != null) {
            return;
        }
        zzaff[] zzaffVarArrZzb = this.zza.zzb(uri, map);
        int length = zzaffVarArrZzb.length;
        zzgvj zzgvjVarZzv = zzgvm.zzv(length);
        if (length == 1) {
            this.zzb = zzaffVarArrZzb[0];
        } else {
            for (int i = 0; i < length; i++) {
                zzaff zzaffVar = zzaffVarArrZzb[i];
                try {
                    if (zzaffVar.zza(zzaewVar)) {
                        this.zzb = zzaffVar;
                        zzgsj.zzi(zzaffVar != null || zzaewVar.zzn() == j);
                        zzaewVar.zzl();
                        break;
                    } else {
                        zzgvjVarZzv.zzh(zzaffVar.zzb());
                        boolean z = this.zzb != null || zzaewVar.zzn() == j;
                        zzgsj.zzi(z);
                        zzaewVar.zzl();
                    }
                } catch (EOFException unused) {
                    if (this.zzb != null || zzaewVar.zzn() == j) {
                    }
                } catch (Throwable th) {
                    zzgsj.zzi(this.zzb != null || zzaewVar.zzn() == j);
                    zzaewVar.zzl();
                    throw th;
                }
                zzgsj.zzi(z);
                zzaewVar.zzl();
            }
            if (this.zzb == null) {
                String strZzd = zzgsd.zzd(zzgwm.zzc(zzgvm.zzr(zzaffVarArrZzb), zzvu.zza), ", ");
                StringBuilder sb = new StringBuilder(strZzd.length() + 58);
                sb.append("None of the available extractors (");
                sb.append(strZzd);
                sb.append(") could read the stream.");
                throw new zzyx(sb.toString(), uri, zzgvjVarZzv.zzi());
            }
        }
        this.zzb.zzc(zzafiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzxm
    public final void zzb() {
        zzaff zzaffVar = this.zzb;
        if (zzaffVar != null) {
            zzaffVar.zzf();
            this.zzb = null;
        }
        this.zzc = null;
    }

    @Override // com.google.android.gms.internal.ads.zzxm
    public final void zzc() {
        zzaff zzaffVar = this.zzb;
        if (zzaffVar != null && (zzaffVar instanceof zzaka)) {
            ((zzaka) zzaffVar).zzh();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxm
    public final long zzd() {
        zzafg zzafgVar = this.zzc;
        if (zzafgVar != null) {
            return zzafgVar.zzn();
        }
        return -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzxm
    public final void zze(long j, long j2) {
        zzaff zzaffVar = this.zzb;
        zzaffVar.getClass();
        zzaffVar.zze(j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzxm
    public final int zzf(zzagg zzaggVar) throws IOException {
        zzafg zzafgVar;
        zzaff zzaffVar = this.zzb;
        if (zzaffVar == null || (zzafgVar = this.zzc) == null) {
            throw null;
        }
        return zzaffVar.zzd(zzafgVar, zzaggVar);
    }
}
