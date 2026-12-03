package com.google.android.gms.internal.ads;

import android.os.Handler;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzwb extends zzvs {
    private final HashMap zza = new HashMap();
    private Handler zzb;
    private zzig zzc;

    protected zzwb() {
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected final void zzM() {
        for (zzwa zzwaVar : this.zza.values()) {
            zzwaVar.zza.zzq(zzwaVar.zzb);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected void zza(zzig zzigVar) {
        this.zzc = zzigVar;
        this.zzb = zzfk.zzc(null);
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected final void zzc() {
        for (zzwa zzwaVar : this.zza.values()) {
            zzwaVar.zza.zzr(zzwaVar.zzb);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected void zzd() {
        HashMap map = this.zza;
        for (zzwa zzwaVar : map.values()) {
            zzwv zzwvVar = zzwaVar.zza;
            zzwvVar.zzs(zzwaVar.zzb);
            zzvz zzvzVar = zzwaVar.zzc;
            zzwvVar.zzm(zzvzVar);
            zzwvVar.zzo(zzvzVar);
        }
        map.clear();
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public void zzt() throws IOException {
        Iterator it = this.zza.values().iterator();
        while (it.hasNext()) {
            ((zzwa) it.next()).zza.zzt();
        }
    }

    protected abstract void zzu(Object obj, zzwv zzwvVar, zzbf zzbfVar);

    protected final void zzv(final Object obj, zzwv zzwvVar) {
        HashMap map = this.zza;
        zzgsj.zza(!map.containsKey(obj));
        zzwu zzwuVar = new zzwu() { // from class: com.google.android.gms.internal.ads.zzvy
            @Override // com.google.android.gms.internal.ads.zzwu
            public final /* synthetic */ void zza(zzwv zzwvVar2, zzbf zzbfVar) {
                this.zza.zzu(obj, zzwvVar2, zzbfVar);
            }
        };
        zzvz zzvzVar = new zzvz(this, obj);
        map.put(obj, new zzwa(zzwvVar, zzwuVar, zzvzVar));
        Handler handler = this.zzb;
        handler.getClass();
        zzwvVar.zzl(handler, zzvzVar);
        Handler handler2 = this.zzb;
        handler2.getClass();
        zzwvVar.zzn(handler2, zzvzVar);
        zzwvVar.zzp(zzwuVar, this.zzc, zzk());
        if (zzj()) {
            return;
        }
        zzwvVar.zzr(zzwuVar);
    }

    protected int zzw(Object obj, int i) {
        return 0;
    }

    protected zzwt zzx(Object obj, zzwt zzwtVar) {
        throw null;
    }

    protected long zzy(Object obj, long j, zzwt zzwtVar) {
        return j;
    }
}
