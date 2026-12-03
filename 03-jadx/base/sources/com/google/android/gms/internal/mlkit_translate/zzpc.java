package com.google.android.gms.internal.mlkit_translate;

import com.google.android.gms.common.internal.Objects;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzpc {
    private final String zza;
    private final zzpa zzc;
    private final String zze;
    private final zzoz zzf;
    private final String zzb = null;
    private final String zzd = null;
    private final Long zzg = null;
    private final Boolean zzh = null;
    private final Boolean zzi = null;

    /* synthetic */ zzpc(zzoy zzoyVar, zzpb zzpbVar) {
        this.zza = zzoyVar.zza;
        this.zzc = zzoyVar.zzb;
        this.zze = zzoyVar.zzc;
        this.zzf = zzoyVar.zzd;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzpc)) {
            return false;
        }
        zzpc zzpcVar = (zzpc) obj;
        if (Objects.equal(this.zza, zzpcVar.zza)) {
            String str = zzpcVar.zzb;
            if (Objects.equal(null, null) && Objects.equal(this.zzc, zzpcVar.zzc)) {
                String str2 = zzpcVar.zzd;
                if (Objects.equal(null, null) && Objects.equal(this.zze, zzpcVar.zze) && Objects.equal(this.zzf, zzpcVar.zzf)) {
                    Long l = zzpcVar.zzg;
                    if (Objects.equal(null, null)) {
                        Boolean bool = zzpcVar.zzh;
                        if (Objects.equal(null, null)) {
                            Boolean bool2 = zzpcVar.zzi;
                            if (Objects.equal(null, null)) {
                                return true;
                            }
                        }
                    }
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hashCode(this.zza, null, this.zzc, null, this.zze, this.zzf, null, null, null);
    }

    public final zzoz zza() {
        return this.zzf;
    }

    public final zzpa zzb() {
        return this.zzc;
    }

    public final String zzc() {
        return this.zze;
    }

    public final String zzd() {
        return this.zza;
    }
}
