package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.ads.mediation.admob.AdMobAdapter;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzepz implements zzekx {
    private final zzekz zza;
    private final zzeld zzb;
    private final zzfop zzc;
    private final zzhbf zzd;

    public zzepz(zzfop zzfopVar, zzhbf zzhbfVar, zzekz zzekzVar, zzeld zzeldVar) {
        this.zzc = zzfopVar;
        this.zzd = zzhbfVar;
        this.zzb = zzeldVar;
        this.zza = zzekzVar;
    }

    static final String zze(String str, int i) {
        StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 20 + String.valueOf(i).length());
        sb.append("Error from: ");
        sb.append(str);
        sb.append(", code: ");
        sb.append(i);
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        return !zzfjkVar.zzt.isEmpty();
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(final zzfjv zzfjvVar, final zzfjk zzfjkVar) {
        final zzela zzelaVarZza;
        Iterator it = zzfjkVar.zzt.iterator();
        while (true) {
            if (!it.hasNext()) {
                zzelaVarZza = null;
                break;
            }
            try {
                zzelaVarZza = this.zza.zza((String) it.next(), zzfjkVar.zzv);
                break;
            } catch (zzfkk unused) {
            }
        }
        if (zzelaVarZza == null) {
            return zzhav.zzc(new zzenq("Unable to instantiate mediation adapter class."));
        }
        zzcfb zzcfbVar = new zzcfb();
        zzelaVarZza.zzc.zza(new zzepw(this, zzelaVarZza, zzcfbVar));
        if (zzfjkVar.zzM) {
            Bundle bundle = zzfjvVar.zza.zza.zzd.zzm;
            Bundle bundle2 = bundle.getBundle(AdMobAdapter.class.getName());
            if (bundle2 == null) {
                bundle2 = new Bundle();
                bundle.putBundle(AdMobAdapter.class.getName(), bundle2);
            }
            bundle2.putBoolean("render_test_ad_label", true);
        }
        zzfop zzfopVar = this.zzc;
        zzfoj zzfojVar = zzfoj.ADAPTER_LOAD_AD_SYN;
        Objects.requireNonNull(zzfopVar);
        return zzfoa.zzd(new zzfnv() { // from class: com.google.android.gms.internal.ads.zzepy
            @Override // com.google.android.gms.internal.ads.zzfnv
            public final /* synthetic */ void zza() throws zzfkk {
                this.zza.zzc(zzfjvVar, zzfjkVar, zzelaVarZza);
            }
        }, this.zzd, zzfojVar, zzfopVar).zzj(zzfoj.ADAPTER_LOAD_AD_ACK).zze(zzcfbVar).zzj(zzfoj.ADAPTER_WRAP_ADAPTER).zzb(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzepx
            @Override // com.google.android.gms.internal.ads.zzfnp
            public final /* synthetic */ Object zza(Object obj) {
                return this.zza.zzd(zzfjvVar, zzfjkVar, zzelaVarZza, (Void) obj);
            }
        }).zzi();
    }

    final /* synthetic */ void zzc(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        this.zzb.zza(zzfjvVar, zzfjkVar, zzelaVar);
    }

    final /* synthetic */ Object zzd(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar, Void r4) {
        return this.zzb.zzb(zzfjvVar, zzfjkVar, zzelaVar);
    }
}
