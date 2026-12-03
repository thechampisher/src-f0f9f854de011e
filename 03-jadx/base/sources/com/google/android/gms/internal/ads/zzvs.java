package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.os.Looper;
import java.util.ArrayList;
import java.util.HashSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzvs implements zzwv {
    private final ArrayList zza = new ArrayList(1);
    private final HashSet zzb = new HashSet(1);
    private final zzxd zzc = new zzxd();
    private final zztr zzd = new zztr();
    private Looper zze;
    private zzbf zzf;
    private zzpy zzg;

    protected void zzM() {
    }

    protected abstract void zza(zzig zzigVar);

    protected void zzc() {
    }

    protected abstract void zzd();

    protected final void zze(zzbf zzbfVar) {
        this.zzf = zzbfVar;
        ArrayList arrayList = this.zza;
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            ((zzwu) arrayList.get(i)).zza(this, zzbfVar);
        }
    }

    protected final zzxd zzf(zzwt zzwtVar) {
        return this.zzc.zza(0, zzwtVar);
    }

    protected final zzxd zzg(int i, zzwt zzwtVar) {
        return this.zzc.zza(0, zzwtVar);
    }

    protected final zztr zzh(zzwt zzwtVar) {
        return this.zzd.zza(0, zzwtVar);
    }

    protected final zztr zzi(int i, zzwt zzwtVar) {
        return this.zzd.zza(0, zzwtVar);
    }

    protected final boolean zzj() {
        return !this.zzb.isEmpty();
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzl(Handler handler, zzxe zzxeVar) {
        this.zzc.zzb(handler, zzxeVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzm(zzxe zzxeVar) {
        this.zzc.zzc(zzxeVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzn(Handler handler, zzts zztsVar) {
        this.zzd.zzb(handler, zztsVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzo(zzts zztsVar) {
        this.zzd.zzc(zztsVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzp(zzwu zzwuVar, zzig zzigVar, zzpy zzpyVar) {
        Looper looperMyLooper = Looper.myLooper();
        Looper looper = this.zze;
        boolean z = true;
        if (looper != null && looper != looperMyLooper) {
            z = false;
        }
        zzgsj.zza(z);
        this.zzg = zzpyVar;
        zzbf zzbfVar = this.zzf;
        this.zza.add(zzwuVar);
        if (this.zze == null) {
            this.zze = looperMyLooper;
            this.zzb.add(zzwuVar);
            zza(zzigVar);
        } else if (zzbfVar != null) {
            zzq(zzwuVar);
            zzwuVar.zza(this, zzbfVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzq(zzwu zzwuVar) {
        this.zze.getClass();
        HashSet hashSet = this.zzb;
        boolean zIsEmpty = hashSet.isEmpty();
        hashSet.add(zzwuVar);
        if (zIsEmpty) {
            zzM();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzr(zzwu zzwuVar) {
        HashSet hashSet = this.zzb;
        boolean zIsEmpty = hashSet.isEmpty();
        hashSet.remove(zzwuVar);
        if (zIsEmpty || !hashSet.isEmpty()) {
            return;
        }
        zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzs(zzwu zzwuVar) {
        ArrayList arrayList = this.zza;
        arrayList.remove(zzwuVar);
        if (!arrayList.isEmpty()) {
            zzr(zzwuVar);
            return;
        }
        this.zze = null;
        this.zzf = null;
        this.zzg = null;
        this.zzb.clear();
        zzd();
    }

    protected final zzpy zzk() {
        zzpy zzpyVar = this.zzg;
        zzpyVar.getClass();
        return zzpyVar;
    }
}
