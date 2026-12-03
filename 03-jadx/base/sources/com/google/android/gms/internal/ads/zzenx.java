package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.text.TextUtils;
import com.google.ads.mediation.AbstractAdViewAdapter;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzenx implements zzekx {
    private static Bundle zzd(Bundle bundle) {
        return bundle == null ? new Bundle() : new Bundle(bundle);
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        return !TextUtils.isEmpty(zzfjkVar.zzv.optString(AbstractAdViewAdapter.AD_UNIT_ID_PARAMETER, ""));
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        JSONObject jSONObject = zzfjkVar.zzv;
        String strOptString = jSONObject.optString(AbstractAdViewAdapter.AD_UNIT_ID_PARAMETER, "");
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        zzfkc zzfkcVar = new zzfkc();
        zzfkcVar.zzz(zzfkdVar);
        zzfkcVar.zzg(strOptString);
        zzfkcVar.zzy(true);
        com.google.android.gms.ads.internal.client.zzm zzmVar = zzfkdVar.zzd;
        Bundle bundleZzd = zzd(zzmVar.zzm);
        Bundle bundleZzd2 = zzd(bundleZzd.getBundle("com.google.ads.mediation.admob.AdMobAdapter"));
        bundleZzd2.putInt("gw", 1);
        String strOptString2 = jSONObject.optString("mad_hac", null);
        if (strOptString2 != null) {
            bundleZzd2.putString("mad_hac", strOptString2);
        }
        String strOptString3 = jSONObject.optString("adJson", null);
        if (strOptString3 != null) {
            bundleZzd2.putString("_ad", strOptString3);
        }
        bundleZzd2.putBoolean("_noRefresh", true);
        JSONObject jSONObject2 = zzfjkVar.zzD;
        Iterator<String> itKeys = jSONObject2.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            String strOptString4 = jSONObject2.optString(next, null);
            if (next != null) {
                bundleZzd2.putString(next, strOptString4);
            }
        }
        bundleZzd.putBundle("com.google.ads.mediation.admob.AdMobAdapter", bundleZzd2);
        zzfkcVar.zza(new com.google.android.gms.ads.internal.client.zzm(zzmVar.zza, zzmVar.zzb, bundleZzd2, zzmVar.zzd, zzmVar.zze, zzmVar.zzf, zzmVar.zzg, zzmVar.zzh, zzmVar.zzi, zzmVar.zzj, zzmVar.zzk, zzmVar.zzl, bundleZzd, zzmVar.zzn, zzmVar.zzo, zzmVar.zzp, zzmVar.zzq, zzmVar.zzr, zzmVar.zzs, zzmVar.zzt, zzmVar.zzu, zzmVar.zzv, zzmVar.zzw, zzmVar.zzx, zzmVar.zzy, zzmVar.zzz, zzmVar.zzA));
        zzfkd zzfkdVarZzA = zzfkcVar.zzA();
        Bundle bundle = new Bundle();
        zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
        Bundle bundle2 = new Bundle();
        bundle2.putStringArrayList("nofill_urls", new ArrayList<>(zzfjnVar.zza));
        bundle2.putInt("refresh_interval", zzfjnVar.zzc);
        bundle2.putString("gws_query_id", zzfjnVar.zzb);
        bundle.putBundle("parent_common_config", bundle2);
        String str = zzfkdVar.zzg;
        Bundle bundle3 = new Bundle();
        bundle3.putString("initial_ad_unit_id", str);
        bundle3.putString("allocation_id", zzfjkVar.zzw);
        bundle3.putString("ad_source_name", zzfjkVar.zzF);
        bundle3.putStringArrayList("click_urls", new ArrayList<>(zzfjkVar.zzc));
        bundle3.putStringArrayList("imp_urls", new ArrayList<>(zzfjkVar.zzd));
        bundle3.putStringArrayList("manual_tracking_urls", new ArrayList<>(zzfjkVar.zzp));
        bundle3.putStringArrayList("fill_urls", new ArrayList<>(zzfjkVar.zzm));
        bundle3.putStringArrayList("video_start_urls", new ArrayList<>(zzfjkVar.zzg));
        bundle3.putStringArrayList("video_reward_urls", new ArrayList<>(zzfjkVar.zzh));
        bundle3.putStringArrayList("video_complete_urls", new ArrayList<>(zzfjkVar.zzi));
        bundle3.putString(FirebaseAnalytics.Param.TRANSACTION_ID, zzfjkVar.zzj);
        bundle3.putString("valid_from_timestamp", zzfjkVar.zzk);
        bundle3.putBoolean("is_closable_area_disabled", zzfjkVar.zzP);
        bundle3.putString("recursive_server_response_data", zzfjkVar.zzao);
        bundle3.putBoolean("is_analytics_logging_enabled", zzfjkVar.zzW);
        zzcbg zzcbgVar = zzfjkVar.zzl;
        if (zzcbgVar != null) {
            Bundle bundle4 = new Bundle();
            bundle4.putInt("rb_amount", zzcbgVar.zzb);
            bundle4.putString("rb_type", zzcbgVar.zza);
            bundle3.putParcelableArray("rewards", new Bundle[]{bundle4});
        }
        bundle.putBundle("parent_ad_config", bundle3);
        return zzc(zzfkdVarZzA, bundle, zzfjkVar, zzfjvVar);
    }

    protected abstract ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar);
}
