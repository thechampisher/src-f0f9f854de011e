package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import android.view.View;
import fi.iki.elonen.NanoHTTPD;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdql {
    private final zzdvn zza;
    private final zzduc zzb;
    private final zzctv zzc;
    private final zzdpg zzd;

    public zzdql(zzdvn zzdvnVar, zzduc zzducVar, zzctv zzctvVar, zzdpg zzdpgVar) {
        this.zza = zzdvnVar;
        this.zzb = zzducVar;
        this.zzc = zzctvVar;
        this.zzd = zzdpgVar;
    }

    public final View zza() throws zzcko {
        zzcjz zzcjzVarZza = this.zza.zza(com.google.android.gms.ads.internal.client.zzr.zzb(), null, null);
        zzcjzVarZza.zzE().setVisibility(8);
        zzcjzVarZza.zzab("/sendMessageToSdk", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdqk
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzb((zzcjz) obj, map);
            }
        });
        zzcjzVarZza.zzab("/adMuted", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdqf
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzc((zzcjz) obj, map);
            }
        });
        WeakReference weakReference = new WeakReference(zzcjzVarZza);
        zzbov zzbovVar = new zzbov() { // from class: com.google.android.gms.internal.ads.zzdqg
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, final Map map) {
                zzcjz zzcjzVar = (zzcjz) obj;
                zzclx zzclxVarZzP = zzcjzVar.zzP();
                final zzdql zzdqlVar = this.zza;
                zzclxVarZzP.zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdqj
                    @Override // com.google.android.gms.internal.ads.zzclv
                    public final /* synthetic */ void zza(boolean z, int i, String str, String str2) {
                        zzdqlVar.zzf(map, z, i, str, str2);
                    }
                });
                String str = (String) map.get("overlayHtml");
                String str2 = (String) map.get("baseUrl");
                if (TextUtils.isEmpty(str2)) {
                    zzcjzVar.loadData(str, NanoHTTPD.MIME_HTML, "UTF-8");
                } else {
                    zzcjzVar.loadDataWithBaseURL(str2, str, NanoHTTPD.MIME_HTML, "UTF-8", null);
                }
            }
        };
        zzduc zzducVar = this.zzb;
        zzducVar.zzh(weakReference, "/loadHtml", zzbovVar);
        zzducVar.zzh(new WeakReference(zzcjzVarZza), "/showOverlay", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdqh
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzd((zzcjz) obj, map);
            }
        });
        zzducVar.zzh(new WeakReference(zzcjzVarZza), "/hideOverlay", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdqi
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zze((zzcjz) obj, map);
            }
        });
        return zzcjzVarZza.zzE();
    }

    final /* synthetic */ void zzb(zzcjz zzcjzVar, Map map) {
        this.zzb.zzf("sendMessageToNativeJs", map);
    }

    final /* synthetic */ void zzc(zzcjz zzcjzVar, Map map) {
        this.zzd.zzt();
    }

    final /* synthetic */ void zzd(zzcjz zzcjzVar, Map map) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzh("Showing native ads overlay.");
        zzcjzVar.zzE().setVisibility(0);
        this.zzc.zze(true);
    }

    final /* synthetic */ void zze(zzcjz zzcjzVar, Map map) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzh("Hiding native ads overlay.");
        zzcjzVar.zzE().setVisibility(8);
        this.zzc.zze(false);
    }

    final /* synthetic */ void zzf(Map map, boolean z, int i, String str, String str2) {
        HashMap map2 = new HashMap();
        map2.put("messageType", "htmlLoaded");
        map2.put("id", (String) map.get("id"));
        this.zzb.zzf("sendMessageToNativeJs", map2);
    }
}
