package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeuh implements zzfbp {
    private final zzhbf zza;
    private final zzdwh zzb;
    private final zzebb zzc;
    private final zzeuj zzd;

    public zzeuh(zzhbf zzhbfVar, zzdwh zzdwhVar, zzebb zzebbVar, zzeuj zzeujVar) {
        this.zza = zzhbfVar;
        this.zzb = zzdwhVar;
        this.zzc = zzebbVar;
        this.zzd = zzeujVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        zzbhm zzbhmVar = zzbhv.zznb;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            zzeuj zzeujVar = this.zzd;
            if (zzeujVar.zzd() != null) {
                zzeui zzeuiVarZzd = zzeujVar.zzd();
                zzeuiVarZzd.getClass();
                return zzhav.zza(zzeuiVarZzd);
            }
        }
        if (zzgta.zzc((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcc)) || (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue() && (this.zzd.zzb() || !this.zzc.zze()))) {
            return zzhav.zza(new zzeui(new Bundle()));
        }
        this.zzd.zza(true);
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzeug
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 1;
    }

    final /* synthetic */ zzeui zzc() {
        List<String> listAsList = Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcc)).split(";"));
        Bundle bundle = new Bundle();
        for (String str : listAsList) {
            try {
                zzflb zzflbVarZza = this.zzb.zza(str, new JSONObject());
                zzflbVarZza.zzn();
                boolean zZze = this.zzc.zze();
                Bundle bundle2 = new Bundle();
                if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznb)).booleanValue() || zZze) {
                    try {
                        zzbwv zzbwvVarZzC = zzflbVarZza.zzC();
                        if (zzbwvVarZzC != null) {
                            bundle2.putString("sdk_version", zzbwvVarZzC.toString());
                        }
                    } catch (zzfkk unused) {
                    }
                }
                try {
                    zzbwv zzbwvVarZzB = zzflbVarZza.zzB();
                    if (zzbwvVarZzB != null) {
                        bundle2.putString("adapter_version", zzbwvVarZzB.toString());
                    }
                } catch (zzfkk unused2) {
                }
                bundle.putBundle(str, bundle2);
            } catch (zzfkk unused3) {
            }
        }
        zzeui zzeuiVar = new zzeui(bundle);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznb)).booleanValue()) {
            this.zzd.zzc(zzeuiVar);
        }
        return zzeuiVar;
    }
}
