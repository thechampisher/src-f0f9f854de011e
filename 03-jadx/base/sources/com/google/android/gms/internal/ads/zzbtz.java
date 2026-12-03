package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbtz implements zzhad {
    private final String zza = "google.afma.activeView.handleUpdate";
    private final ListenableFuture zzb;

    zzbtz(ListenableFuture listenableFuture, String str, zzbtg zzbtgVar, zzbtf zzbtfVar) {
        this.zzb = listenableFuture;
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final ListenableFuture zza(Object obj) throws Exception {
        return zzb(obj);
    }

    public final ListenableFuture zzb(final Object obj) {
        return zzhav.zzj(this.zzb, new zzhad() { // from class: com.google.android.gms.internal.ads.zzbty
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj2) {
                return this.zza.zzc(obj, (zzbta) obj2);
            }
        }, zzcew.zzh);
    }

    final /* synthetic */ ListenableFuture zzc(Object obj, zzbta zzbtaVar) throws JSONException {
        zzcfb zzcfbVar = new zzcfb();
        com.google.android.gms.ads.internal.zzt.zzc();
        String string = UUID.randomUUID().toString();
        zzbou.zzo.zzb(string, new zzbtx(this, zzcfbVar));
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("id", string);
        jSONObject.put("args", (JSONObject) obj);
        zzbtaVar.zzb(this.zza, jSONObject);
        return zzcfbVar;
    }
}
