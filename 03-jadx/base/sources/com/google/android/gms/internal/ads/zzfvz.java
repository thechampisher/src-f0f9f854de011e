package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfvz extends zzfvu {
    public zzfvz(zzfvn zzfvnVar, HashSet hashSet, JSONObject jSONObject, long j) {
        super(zzfvnVar, hashSet, jSONObject, j);
    }

    @Override // android.os.AsyncTask
    protected final /* bridge */ /* synthetic */ Object doInBackground(Object[] objArr) {
        zzfvn zzfvnVar = this.zzd;
        JSONObject jSONObject = this.zzb;
        if (zzfvf.zzg(jSONObject, zzfvnVar.zzd())) {
            return null;
        }
        zzfvnVar.zze(jSONObject);
        return jSONObject.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzfvv, android.os.AsyncTask
    protected final /* bridge */ /* synthetic */ void onPostExecute(Object obj) {
        onPostExecute((String) obj);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.ads.zzfvv
    /* JADX INFO: renamed from: zza */
    public final void onPostExecute(String str) {
        zzfuj zzfujVarZza;
        if (!TextUtils.isEmpty(str) && (zzfujVarZza = zzfuj.zza()) != null) {
            for (zzftp zzftpVar : zzfujVarZza.zze()) {
                if (this.zza.contains(zzftpVar.zzh())) {
                    zzftpVar.zzg().zzh(str, this.zzc);
                }
            }
        }
        super.onPostExecute(str);
    }
}
