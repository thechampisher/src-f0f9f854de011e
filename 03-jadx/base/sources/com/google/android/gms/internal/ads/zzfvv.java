package com.google.android.gms.internal.ads;

import android.os.AsyncTask;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzfvv extends AsyncTask {
    private zzfvw zza;
    protected final zzfvn zzd;

    public zzfvv(zzfvn zzfvnVar) {
        this.zzd = zzfvnVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        zzfvw zzfvwVar = this.zza;
        if (zzfvwVar != null) {
            zzfvwVar.zzb(this);
        }
    }

    public final void zzb(zzfvw zzfvwVar) {
        this.zza = zzfvwVar;
    }
}
