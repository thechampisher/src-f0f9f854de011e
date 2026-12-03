package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbem {
    int zza;
    private final Object zzb = new Object();
    private final List zzc = new LinkedList();

    public final boolean zza(zzbel zzbelVar) {
        synchronized (this.zzb) {
            return this.zzc.contains(zzbelVar);
        }
    }

    public final boolean zzb(zzbel zzbelVar) {
        synchronized (this.zzb) {
            Iterator it = this.zzc.iterator();
            while (it.hasNext()) {
                zzbel zzbelVar2 = (zzbel) it.next();
                if (com.google.android.gms.ads.internal.zzt.zzh().zzo().zzc()) {
                    if (!com.google.android.gms.ads.internal.zzt.zzh().zzo().zze() && !zzbelVar.equals(zzbelVar2) && zzbelVar2.zzc().equals(zzbelVar.zzc())) {
                        it.remove();
                        return true;
                    }
                } else if (!zzbelVar.equals(zzbelVar2) && zzbelVar2.zzb().equals(zzbelVar.zzb())) {
                    it.remove();
                    return true;
                }
            }
            return false;
        }
    }

    public final void zzc(zzbel zzbelVar) {
        synchronized (this.zzb) {
            List list = this.zzc;
            if (list.size() >= 10) {
                int size = list.size();
                StringBuilder sb = new StringBuilder(String.valueOf(size).length() + 30);
                sb.append("Queue is full, current size = ");
                sb.append(size);
                String string = sb.toString();
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd(string);
                list.remove(0);
            }
            int i2 = this.zza;
            this.zza = i2 + 1;
            zzbelVar.zzk(i2);
            zzbelVar.zzh();
            list.add(zzbelVar);
        }
    }
}
