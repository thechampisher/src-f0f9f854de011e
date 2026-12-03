package com.google.android.gms.internal.ads;

import java.util.Iterator;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeok {
    private final zzfkw zza;
    private final zzdwe zzb;
    private final zzdyq zzc;

    public zzeok(zzfkw zzfkwVar, zzdwe zzdweVar, zzdyq zzdyqVar) {
        this.zza = zzfkwVar;
        this.zzb = zzdweVar;
        this.zzc = zzdyqVar;
    }

    public final void zza(zzfjn zzfjnVar, zzfjk zzfjkVar, int i, @Nullable zzelb zzelbVar, long j) {
        zzdwd zzdwdVarZzc;
        zzdyp zzdypVarZza = this.zzc.zza();
        zzdypVarZza.zza(zzfjnVar);
        zzdypVarZza.zzb(zzfjkVar);
        zzdypVarZza.zzc("action", "adapter_status");
        zzdypVarZza.zzc("adapter_l", String.valueOf(j));
        zzdypVarZza.zzc("sc", Integer.toString(i));
        if (zzelbVar != null) {
            zzdypVarZza.zzc("arec", Integer.toString(zzelbVar.zzb().zza));
            String strZza = this.zza.zza(zzelbVar.getMessage());
            if (strZza != null) {
                zzdypVarZza.zzc("areec", strZza);
            }
        }
        zzdwe zzdweVar = this.zzb;
        Iterator it = zzfjkVar.zzt.iterator();
        do {
            if (!it.hasNext()) {
                zzdwdVarZzc = null;
                break;
            }
            zzdwdVarZzc = zzdweVar.zzc((String) it.next());
        } while (zzdwdVarZzc == null);
        if (zzdwdVarZzc != null) {
            zzdypVarZza.zzc("ancn", zzdwdVarZzc.zza);
            zzbwv zzbwvVar = zzdwdVarZzc.zzb;
            if (zzbwvVar != null) {
                zzdypVarZza.zzc("adapter_v", zzbwvVar.toString());
            }
            zzbwv zzbwvVar2 = zzdwdVarZzc.zzc;
            if (zzbwvVar2 != null) {
                zzdypVarZza.zzc("adapter_sv", zzbwvVar2.toString());
            }
        }
        zzdypVarZza.zzd();
    }
}
