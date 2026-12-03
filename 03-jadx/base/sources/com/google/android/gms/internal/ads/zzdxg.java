package com.google.android.gms.internal.ads;

import com.google.android.gms.location.LocationRequest;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxg implements zzdfc, zzddk, zzdbz, zzdcq, com.google.android.gms.ads.internal.client.zza, zzdhn {
    private final zzbgu zza;
    private boolean zzb = false;

    public zzdxg(zzbgu zzbguVar, @Nullable zzfhf zzfhfVar) {
        this.zza = zzbguVar;
        zzbguVar.zzc(2);
        if (zzfhfVar != null) {
            zzbguVar.zzc(1101);
        }
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final synchronized void onAdClicked() {
        if (this.zzb) {
            this.zza.zzc(8);
        } else {
            this.zza.zzc(7);
            this.zzb = true;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(com.google.android.gms.ads.internal.client.zze zzeVar) {
        switch (zzeVar.zza) {
            case 1:
                this.zza.zzc(101);
                break;
            case 2:
                this.zza.zzc(102);
                break;
            case 3:
                this.zza.zzc(5);
                break;
            case 4:
                this.zza.zzc(103);
                break;
            case 5:
                this.zza.zzc(104);
                break;
            case 6:
                this.zza.zzc(LocationRequest.PRIORITY_NO_POWER);
                break;
            case 7:
                this.zza.zzc(106);
                break;
            default:
                this.zza.zzc(4);
                break;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(final zzfjv zzfjvVar) {
        this.zza.zzb(new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdxf
            @Override // com.google.android.gms.internal.ads.zzbgt
            public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                zzbha.zza.zzb zzbVarZzcc = zzaVar.zzY().zzcc();
                zzbha.zzi.zza zzaVarZzcc = zzaVar.zzY().zzp().zzcc();
                zzaVarZzcc.zzd(zzfjvVar.zzb.zzb.zzb);
                zzbVarZzcc.zzr(zzaVarZzcc);
                zzaVar.zzaa(zzbVarZzcc);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final synchronized void zzdr() {
        this.zza.zzc(6);
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        this.zza.zzc(3);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzj(final zzbha.zzb zzbVar) {
        zzbgt zzbgtVar = new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdxc
            @Override // com.google.android.gms.internal.ads.zzbgt
            public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                zzaVar.zzar(zzbVar);
            }
        };
        zzbgu zzbguVar = this.zza;
        zzbguVar.zzb(zzbgtVar);
        zzbguVar.zzc(1103);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzk(final zzbha.zzb zzbVar) {
        zzbgt zzbgtVar = new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdxd
            @Override // com.google.android.gms.internal.ads.zzbgt
            public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                zzaVar.zzar(zzbVar);
            }
        };
        zzbgu zzbguVar = this.zza;
        zzbguVar.zzb(zzbgtVar);
        zzbguVar.zzc(1102);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzl(final zzbha.zzb zzbVar) {
        zzbgt zzbgtVar = new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdxe
            @Override // com.google.android.gms.internal.ads.zzbgt
            public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                zzaVar.zzar(zzbVar);
            }
        };
        zzbgu zzbguVar = this.zza;
        zzbguVar.zzb(zzbgtVar);
        zzbguVar.zzc(1104);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzm(boolean z) {
        this.zza.zzc(true != z ? 1106 : 1105);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzn(boolean z) {
        this.zza.zzc(true != z ? 1108 : 1107);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzo() {
        this.zza.zzc(1109);
    }
}
