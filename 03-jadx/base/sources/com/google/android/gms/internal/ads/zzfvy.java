package com.google.android.gms.internal.ads;

import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfvy extends zzfvu {
    public zzfvy(zzfvn zzfvnVar, HashSet hashSet, JSONObject jSONObject, long j) {
        super(zzfvnVar, hashSet, jSONObject, j);
    }

    private final void zzc(String str) {
        zzfuj zzfujVarZza = zzfuj.zza();
        if (zzfujVarZza != null) {
            for (zzftp zzftpVar : zzfujVarZza.zze()) {
                if (this.zza.contains(zzftpVar.zzh())) {
                    zzftpVar.zzg().zzi(str, this.zzc);
                }
            }
        }
    }

    @Override // android.os.AsyncTask
    protected final /* synthetic */ Object doInBackground(Object[] objArr) {
        return this.zzb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzfvv, android.os.AsyncTask
    protected final /* synthetic */ void onPostExecute(Object obj) {
        String str = (String) obj;
        zzc(str);
        super.onPostExecute(str);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.ads.zzfvv
    /* JADX INFO: renamed from: zza */
    public final void onPostExecute(String str) {
        zzc(str);
        super.onPostExecute(str);
    }
}
