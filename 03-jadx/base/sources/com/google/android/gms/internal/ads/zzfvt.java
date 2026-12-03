package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.os.Looper;
import android.view.View;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfvt implements zzfuu {
    private static final zzfvt zza = new zzfvt();
    private static final Handler zzb = new Handler(Looper.getMainLooper());
    private static Handler zzc = null;
    private static final Runnable zzk = new zzfvp();
    private static final Runnable zzl = new zzfvq();
    private int zze;
    private long zzj;
    private final List zzd = new ArrayList();
    private final List zzf = new ArrayList();
    private final zzfvm zzh = new zzfvm();
    private final zzfuw zzg = new zzfuw();
    private final zzfvn zzi = new zzfvn(new zzfvw());

    zzfvt() {
    }

    public static zzfvt zzb() {
        return zza;
    }

    private final void zzk(View view, zzfuv zzfuvVar, JSONObject jSONObject, int i, boolean z) {
        zzfuvVar.zzb(view, jSONObject, this, i == 1, z);
    }

    private static final void zzl() {
        Handler handler = zzc;
        if (handler != null) {
            handler.removeCallbacks(zzl);
            zzc = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfuu
    public final void zza(View view, zzfuv zzfuvVar, JSONObject jSONObject, boolean z) {
        zzfvm zzfvmVar;
        int iZzl;
        boolean z2;
        if (zzfvk.zza(view) != null || (iZzl = (zzfvmVar = this.zzh).zzl(view)) == 3) {
            return;
        }
        JSONObject jSONObjectZza = zzfuvVar.zza(view);
        zzfvf.zze(jSONObject, jSONObjectZza);
        String strZzg = zzfvmVar.zzg(view);
        if (strZzg != null) {
            zzfvf.zzd(jSONObjectZza, strZzg);
            try {
                jSONObjectZza.put("hasWindowFocus", Boolean.valueOf(this.zzh.zzj(view)));
            } catch (JSONException e) {
                zzfvg.zza("Error with setting has window focus", e);
            }
            boolean zZzk = this.zzh.zzk(strZzg);
            Boolean boolValueOf = Boolean.valueOf(zZzk);
            boolValueOf.getClass();
            if (zZzk) {
                try {
                    jSONObjectZza.put("isPipActive", boolValueOf);
                } catch (JSONException e2) {
                    zzfvg.zza("Error with setting is picture-in-picture active", e2);
                }
            }
            this.zzh.zzf();
            this = this;
        } else {
            zzfvl zzfvlVarZzi = zzfvmVar.zzi(view);
            if (zzfvlVarZzi != null) {
                zzfum zzfumVarZzb = zzfvlVarZzi.zzb();
                JSONArray jSONArray = new JSONArray();
                ArrayList arrayListZzc = zzfvlVarZzi.zzc();
                int size = arrayListZzc.size();
                for (int i = 0; i < size; i++) {
                    jSONArray.put((String) arrayListZzc.get(i));
                }
                try {
                    jSONObjectZza.put("isFriendlyObstructionFor", jSONArray);
                    jSONObjectZza.put("friendlyObstructionClass", zzfumVarZzb.zzb());
                    jSONObjectZza.put("friendlyObstructionPurpose", zzfumVarZzb.zzc());
                    jSONObjectZza.put("friendlyObstructionReason", zzfumVarZzb.zzd());
                } catch (JSONException e3) {
                    zzfvg.zza("Error with setting friendly obstruction", e3);
                }
                z2 = true;
            } else {
                z2 = false;
            }
            zzk(view, zzfuvVar, jSONObjectZza, iZzl, z || z2);
        }
        this.zze++;
    }

    public final void zzc() {
        if (zzc == null) {
            Handler handler = new Handler(Looper.getMainLooper());
            zzc = handler;
            handler.post(zzk);
            zzc.postDelayed(zzl, 200L);
        }
    }

    public final void zzd() {
        zzl();
        this.zzd.clear();
        zzb.post(new zzfvo(this));
    }

    public final void zze() {
        zzl();
    }

    final /* synthetic */ void zzf() {
        zzfvt zzfvtVar;
        this.zze = 0;
        this.zzf.clear();
        for (zzftp zzftpVar : zzfuj.zza().zzf()) {
        }
        this.zzj = System.nanoTime();
        zzfvm zzfvmVar = this.zzh;
        zzfvmVar.zzd();
        zzfuw zzfuwVar = this.zzg;
        long jNanoTime = System.nanoTime();
        zzfuv zzfuvVarZza = zzfuwVar.zza();
        if (zzfvmVar.zzb().size() > 0) {
            for (String str : zzfvmVar.zzb()) {
                JSONObject jSONObjectZza = zzfuvVarZza.zza(null);
                View viewZzh = zzfvmVar.zzh(str);
                zzfuv zzfuvVarZzb = zzfuwVar.zzb();
                String strZzc = zzfvmVar.zzc(str);
                if (strZzc != null) {
                    JSONObject jSONObjectZza2 = zzfuvVarZzb.zza(viewZzh);
                    zzfvf.zzd(jSONObjectZza2, str);
                    try {
                        jSONObjectZza2.put("notVisibleReason", strZzc);
                    } catch (JSONException e) {
                        zzfvg.zza("Error with setting not visible reason", e);
                    }
                    zzfvf.zze(jSONObjectZza, jSONObjectZza2);
                }
                zzfvf.zzf(jSONObjectZza);
                HashSet hashSet = new HashSet();
                hashSet.add(str);
                this.zzi.zzb(jSONObjectZza, hashSet, jNanoTime);
            }
        }
        zzfvm zzfvmVar2 = this.zzh;
        if (zzfvmVar2.zza().size() > 0) {
            JSONObject jSONObjectZza3 = zzfuvVarZza.zza(null);
            zzfvtVar = this;
            zzfvtVar.zzk(null, zzfuvVarZza, jSONObjectZza3, 1, false);
            zzfvf.zzf(jSONObjectZza3);
            zzfvtVar.zzi.zza(jSONObjectZza3, zzfvmVar2.zza(), jNanoTime);
        } else {
            zzfvtVar = this;
            zzfvtVar.zzi.zzc();
        }
        zzfvmVar2.zze();
        long jNanoTime2 = System.nanoTime() - zzfvtVar.zzj;
        List<zzfvs> list = zzfvtVar.zzd;
        if (list.size() > 0) {
            for (zzfvs zzfvsVar : list) {
                TimeUnit.NANOSECONDS.toMillis(jNanoTime2);
                zzfvsVar.zzb();
                if (zzfvsVar instanceof zzfvr) {
                    ((zzfvr) zzfvsVar).zza();
                }
            }
        }
        zzfut.zza().zzc();
    }

    final /* synthetic */ zzfvn zzh() {
        return this.zzi;
    }
}
