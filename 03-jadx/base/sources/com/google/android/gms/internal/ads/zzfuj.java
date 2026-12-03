package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfuj {
    private static final zzfuj zza = new zzfuj();
    private final ArrayList zzb = new ArrayList();
    private final ArrayList zzc = new ArrayList();

    private zzfuj() {
    }

    public static zzfuj zza() {
        return zza;
    }

    public final void zzb(zzftp zzftpVar) {
        this.zzb.add(zzftpVar);
    }

    public final void zzc(zzftp zzftpVar) {
        ArrayList arrayList = this.zzc;
        boolean zZzg = zzg();
        arrayList.add(zzftpVar);
        if (zZzg) {
            return;
        }
        zzfur.zza().zzc();
    }

    public final void zzd(zzftp zzftpVar) {
        ArrayList arrayList = this.zzb;
        boolean zZzg = zzg();
        arrayList.remove(zzftpVar);
        this.zzc.remove(zzftpVar);
        if (!zZzg || zzg()) {
            return;
        }
        zzfur.zza().zze();
    }

    public final Collection zze() {
        return Collections.unmodifiableCollection(this.zzb);
    }

    public final Collection zzf() {
        return Collections.unmodifiableCollection(this.zzc);
    }

    public final boolean zzg() {
        return this.zzc.size() > 0;
    }
}
