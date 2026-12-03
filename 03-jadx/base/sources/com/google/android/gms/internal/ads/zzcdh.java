package com.google.android.gms.internal.ads;

import android.content.SharedPreferences;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcdh implements SharedPreferences.OnSharedPreferenceChangeListener {
    final /* synthetic */ zzcdk zza;
    private final String zzb;

    public zzcdh(zzcdk zzcdkVar, String str) {
        Objects.requireNonNull(zzcdkVar);
        this.zza = zzcdkVar;
        this.zzb = str;
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public final void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        zzcdk zzcdkVar = this.zza;
        synchronized (zzcdkVar) {
            Iterator it = zzcdkVar.zzd().iterator();
            while (it.hasNext()) {
                ((zzcdi) it.next()).zza(sharedPreferences, this.zzb, str);
            }
        }
    }
}
