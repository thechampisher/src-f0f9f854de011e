package com.google.android.gms.internal.ads;

import android.os.Parcelable;
import android.text.TextUtils;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfrd implements zzhas {
    final /* synthetic */ zzfoz zza;
    final /* synthetic */ zzfpj zzb;
    final /* synthetic */ zzdel zzc;
    final /* synthetic */ zzfrf zzd;

    zzfrd(zzfrf zzfrfVar, zzfoz zzfozVar, zzfpj zzfpjVar, zzdel zzdelVar) {
        this.zza = zzfozVar;
        this.zzb = zzfpjVar;
        this.zzc = zzdelVar;
        Objects.requireNonNull(zzfrfVar);
        this.zzd = zzfrfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfoz zzfozVar = this.zza;
        if (zzfozVar == null) {
            return;
        }
        zzfozVar.zzd(false);
        zzfpj zzfpjVar = this.zzb;
        if (zzfpjVar != null) {
            zzfpjVar.zza(zzfozVar);
            zzfpjVar.zzh();
        } else {
            zzfrf zzfrfVar = this.zzd;
            zzfrfVar.zze().zzb(zzfozVar.zzm());
        }
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0098  */
    /* JADX WARN: Code duplicated, block: B:55:0x00cb  */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        int i;
        zzfoz zzfozVar = this.zza;
        com.google.android.gms.ads.internal.util.client.zzt zztVar = (com.google.android.gms.ads.internal.util.client.zzt) obj;
        if (zzfozVar != null) {
            zzfozVar.zzd(zztVar == com.google.android.gms.ads.internal.util.client.zzt.SUCCESS);
            zzfpj zzfpjVar = this.zzb;
            if (zzfpjVar == null) {
                this.zzd.zze().zzb(zzfozVar.zzm());
            } else {
                zzfpjVar.zza(zzfozVar);
                zzfpjVar.zzh();
            }
        }
        zzdel zzdelVar = this.zzc;
        if (zzdelVar != null) {
            String strZzb = this.zzd.zzd().zzb();
            if (TextUtils.isEmpty(strZzb)) {
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(strZzb);
                Parcelable.Creator<com.google.android.gms.ads.internal.client.zzt> creator = com.google.android.gms.ads.internal.client.zzt.CREATOR;
                String strOptString = jSONObject.optString("type");
                String strOptString2 = jSONObject.optString("precision");
                String strOptString3 = jSONObject.optString(FirebaseAnalytics.Param.CURRENCY);
                long jOptLong = jSONObject.optLong("value", 0L);
                int iHashCode = strOptString.hashCode();
                int i2 = 3;
                if (iHashCode != 66934) {
                    if (iHashCode != 66944) {
                        if (iHashCode == 1349395245 && strOptString.equals("ONE_PIXEL")) {
                            jOptLong /= 1000;
                            i = 3;
                        } else {
                            i = 0;
                        }
                    } else if (strOptString.equals("CPM")) {
                        i = 1;
                    } else {
                        i = 0;
                    }
                } else if (strOptString.equals("CPC")) {
                    i = 2;
                } else {
                    i = 0;
                }
                int iHashCode2 = strOptString2.hashCode();
                if (iHashCode2 != -2131980260) {
                    if (iHashCode2 != 399232571) {
                        if (iHashCode2 == 1271254246 && strOptString2.equals("PUBLISHER_PROVIDED")) {
                            i2 = 2;
                        } else {
                            i2 = 0;
                        }
                    } else if (!strOptString2.equals("PRECISE")) {
                        i2 = 0;
                    }
                } else if (strOptString2.equals("ESTIMATED")) {
                    i2 = 1;
                } else {
                    i2 = 0;
                }
                zzdelVar.zza(new com.google.android.gms.ads.internal.client.zzt(i, i2, strOptString3, jOptLong));
            } catch (JSONException e) {
                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "UrlPinger.pingUrl");
            }
        }
    }
}
