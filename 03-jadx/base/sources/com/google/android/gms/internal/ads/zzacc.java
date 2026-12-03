package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzacc {
    final /* synthetic */ zzacd zza;
    private zzv zzb;

    /* synthetic */ zzacc(zzacd zzacdVar, byte[] bArr) {
        Objects.requireNonNull(zzacdVar);
        this.zza = zzacdVar;
    }

    public final void zza(final zzbv zzbvVar) {
        zzt zztVar = new zzt();
        zztVar.zzu(zzbvVar.zzb);
        zztVar.zzv(zzbvVar.zzc);
        zztVar.zzn(MimeTypes.VIDEO_RAW);
        this.zzb = zztVar.zzN();
        this.zza.zzC().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzacb
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zza.zzB().zzd(zzbvVar);
            }
        });
    }

    public final void zzb(long j, long j2, boolean z) {
        if (z) {
            zzacd zzacdVar = this.zza;
            if (zzacdVar.zzA() != null) {
                zzacdVar.zzC().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzabz
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zza.zzB().zzb();
                    }
                });
            }
        }
        zzv zzvVarZzN = this.zzb;
        if (zzvVarZzN == null) {
            zzvVarZzN = new zzt().zzN();
        }
        zzv zzvVar = zzvVarZzN;
        zzacd zzacdVar2 = this.zza;
        zzacdVar2.zzD().zzcS(j2, j, zzvVar, null);
        ((zzaea) zzacdVar2.zzz().remove()).zza(j);
    }
}
