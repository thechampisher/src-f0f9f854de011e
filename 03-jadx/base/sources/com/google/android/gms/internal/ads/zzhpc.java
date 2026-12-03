package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpc extends zzhpf {
    private final zzhpd zza;
    private final zziaa zzb;

    private zzhpc(zzhpd zzhpdVar, zziaa zziaaVar) {
        this.zza = zzhpdVar;
        this.zzb = zziaaVar;
    }

    public static zzhpc zzc(zzhpd zzhpdVar, zziaa zziaaVar) throws GeneralSecurityException {
        if (zzhpdVar.zzc() == zziaaVar.zzd()) {
            return new zzhpc(zzhpdVar, zziaaVar);
        }
        throw new GeneralSecurityException("Key size mismatch");
    }

    @Override // com.google.android.gms.internal.ads.zzhpf, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return null;
    }

    public final zziaa zzd() {
        return this.zzb;
    }
}
