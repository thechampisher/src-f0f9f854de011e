package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfui extends zzful {
    private static final zzfui zzb = new zzfui();

    private zzfui() {
    }

    public static zzfui zza() {
        return zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzful
    public final boolean zzb() {
        Iterator it = zzfuj.zza().zzf().iterator();
        while (it.hasNext()) {
            View viewZzi = ((zzftp) it.next()).zzi();
            if (viewZzi != null && viewZzi.hasWindowFocus()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzful
    public final void zzc(boolean z) {
        Iterator it = zzfuj.zza().zze().iterator();
        while (it.hasNext()) {
            ((zzftp) it.next()).zzg().zzf(z);
        }
    }
}
