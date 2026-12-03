package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.UUID;
import javax.annotation.ParametersAreNonnullByDefault;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbtr implements zzbtd {
    private final zzbtf zza;
    private final zzbtg zzb;
    private final zzbsz zzc;
    private final String zzd;

    zzbtr(zzbsz zzbszVar, String str, zzbtg zzbtgVar, zzbtf zzbtfVar) {
        this.zzc = zzbszVar;
        this.zzd = str;
        this.zzb = zzbtgVar;
        this.zza = zzbtfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final ListenableFuture zza(Object obj) throws Exception {
        return zzb(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzbtd
    public final ListenableFuture zzb(Object obj) {
        zzcfb zzcfbVar = new zzcfb();
        zzbst zzbstVarZzb = this.zzc.zzb(null);
        com.google.android.gms.ads.internal.util.zze.zza("callJs > getEngine: Promise created");
        zzbstVarZzb.zze(new zzbto(this, zzbstVarZzb, obj, zzcfbVar), new zzbtp(this, zzcfbVar, zzbstVarZzb));
        return zzcfbVar;
    }

    final /* synthetic */ void zzc(zzbst zzbstVar, zzbta zzbtaVar, Object obj, zzcfb zzcfbVar) {
        try {
            com.google.android.gms.ads.internal.zzt.zzc();
            String string = UUID.randomUUID().toString();
            zzbou.zzo.zzb(string, new zzbtq(this, zzbstVar, zzcfbVar));
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("id", string);
            jSONObject.put("args", this.zzb.zzb(obj));
            zzbtaVar.zzb(this.zzd, jSONObject);
        } catch (Exception e) {
            try {
                zzcfbVar.zzd(e);
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("Unable to invokeJavascript", e);
            } finally {
                zzbstVar.zza();
            }
        }
    }

    final /* synthetic */ zzbtf zzd() {
        return this.zza;
    }
}
