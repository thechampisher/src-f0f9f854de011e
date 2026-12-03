package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Date;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfuh implements zzfuk {
    private static final zzfuh zza = new zzfuh(new zzful());
    private Date zzb;
    private boolean zzc;
    private final zzful zzd;
    private boolean zze;

    private zzfuh(zzful zzfulVar) {
        this.zzd = zzfulVar;
    }

    public static zzfuh zza() {
        return zza;
    }

    public final Date zzb() {
        Date date = this.zzb;
        if (date != null) {
            return (Date) date.clone();
        }
        return null;
    }

    public final void zzc(Context context) {
        if (this.zzc) {
            return;
        }
        zzful zzfulVar = this.zzd;
        zzfulVar.zzd(context);
        zzfulVar.zzg(this);
        zzfulVar.zze();
        this.zze = zzfulVar.zza;
        this.zzc = true;
    }

    @Override // com.google.android.gms.internal.ads.zzfuk
    public final void zzd(boolean z) {
        if (!this.zze && z) {
            Date date = new Date();
            Date date2 = this.zzb;
            if (date2 == null || date.after(date2)) {
                this.zzb = date;
                if (this.zzc) {
                    Iterator it = zzfuj.zza().zzf().iterator();
                    while (it.hasNext()) {
                        ((zzftp) it.next()).zzg().zzn(zzb());
                    }
                }
            }
        }
        this.zze = z;
    }
}
