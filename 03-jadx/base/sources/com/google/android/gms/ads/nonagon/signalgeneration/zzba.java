package com.google.android.gms.ads.nonagon.signalgeneration;

import android.util.JsonReader;
import com.google.android.gms.internal.ads.zzcai;
import com.google.android.gms.internal.ads.zzeek;
import com.google.android.gms.internal.ads.zzefx;
import com.google.android.gms.internal.ads.zzhad;
import com.google.android.gms.internal.ads.zzhav;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.InputStreamReader;
import java.util.concurrent.Executor;
import org.json.JSONException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzba implements zzhad {
    private final Executor zza;
    private final zzeek zzb;

    public zzba(Executor executor, zzeek zzeekVar) {
        this.zza = executor;
        this.zzb = zzeekVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* bridge */ /* synthetic */ ListenableFuture zza(Object obj) throws Exception {
        final zzcai zzcaiVar = (zzcai) obj;
        return zzhav.zzj(this.zzb.zza(zzcaiVar), new zzhad() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzaz
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj2) {
                zzefx zzefxVar = (zzefx) obj2;
                zzbc zzbcVar = new zzbc(new JsonReader(new InputStreamReader(zzefxVar.zza())), zzefxVar.zzb());
                try {
                    zzbcVar.zzb = com.google.android.gms.ads.internal.client.zzay.zza().zzo(zzcaiVar.zza).toString();
                } catch (JSONException unused) {
                    zzbcVar.zzb = "{}";
                }
                return zzhav.zza(zzbcVar);
            }
        }, this.zza);
    }
}
