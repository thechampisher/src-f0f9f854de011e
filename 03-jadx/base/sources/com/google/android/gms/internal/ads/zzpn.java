package com.google.android.gms.internal.ads;

import android.util.Base64;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Random;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzpn implements zzpw {
    public static final zzgtb zza = zzpl.zza;
    private static final Random zzb = new Random();
    private final zzbe zzc;
    private final zzbd zzd;
    private final HashMap zze;
    private zzpv zzf;
    private zzbf zzg;
    private String zzh;
    private long zzi;

    public zzpn() {
        throw null;
    }

    public zzpn(zzgtb zzgtbVar) {
        this.zzc = new zzbe();
        this.zzd = new zzbd();
        this.zze = new HashMap();
        this.zzg = zzbf.zza;
        this.zzi = -1L;
    }

    @RequiresNonNull({ServiceSpecificExtraArgs.CastExtraArgs.LISTENER})
    private final void zzl(zzng zzngVar) {
        if (zzngVar.zzb.zzg()) {
            String str = this.zzh;
            if (str != null) {
                zzpm zzpmVar = (zzpm) this.zze.get(str);
                zzpmVar.getClass();
                zzm(zzpmVar);
                return;
            }
            return;
        }
        zzpm zzpmVar2 = (zzpm) this.zze.get(this.zzh);
        int i = zzngVar.zzc;
        zzwt zzwtVar = zzngVar.zzd;
        this.zzh = zzo(i, zzwtVar).zze();
        zzc(zzngVar);
        if (zzwtVar == null || !zzwtVar.zzb()) {
            return;
        }
        if (zzpmVar2 != null) {
            if (zzpmVar2.zzg() == zzwtVar.zzd && zzpmVar2.zzh() != null) {
                zzwt zzwtVarZzh = zzpmVar2.zzh();
                if (zzwtVarZzh.zzb == zzwtVar.zzb) {
                    zzwt zzwtVarZzh2 = zzpmVar2.zzh();
                    if (zzwtVarZzh2.zzc == zzwtVar.zzc) {
                        return;
                    }
                }
            }
        }
        zzo(i, new zzwt(zzwtVar.zza, zzwtVar.zzd));
    }

    private final void zzm(zzpm zzpmVar) {
        if (zzpmVar.zzg() != -1 && zzpmVar.zzi()) {
            this.zzi = zzpmVar.zzg();
        }
        this.zzh = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzn, reason: merged with bridge method [inline-methods] */
    public final long zzi() {
        zzpm zzpmVar = (zzpm) this.zze.get(this.zzh);
        return (zzpmVar == null || zzpmVar.zzg() == -1) ? this.zzi + 1 : zzpmVar.zzg();
    }

    private final zzpm zzo(int i, zzwt zzwtVar) {
        HashMap map = this.zze;
        long j = Long.MAX_VALUE;
        zzpm zzpmVar = null;
        for (zzpm zzpmVar2 : map.values()) {
            zzpmVar2.zzc(i, zzwtVar);
            if (zzpmVar2.zzb(i, zzwtVar)) {
                long jZzg = zzpmVar2.zzg();
                if (jZzg == -1 || jZzg < j) {
                    zzpmVar = zzpmVar2;
                    j = jZzg;
                } else if (jZzg == j) {
                    String str = zzfk.zza;
                    if (zzpmVar.zzh() != null && zzpmVar2.zzh() != null) {
                        zzpmVar = zzpmVar2;
                    }
                }
            }
        }
        if (zzpmVar != null) {
            return zzpmVar;
        }
        String strZzp = zzp();
        zzpm zzpmVar3 = new zzpm(this, strZzp, i, zzwtVar);
        map.put(strZzp, zzpmVar3);
        return zzpmVar3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String zzp() {
        byte[] bArr = new byte[12];
        zzb.nextBytes(bArr);
        return Base64.encodeToString(bArr, 10);
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final void zza(zzpv zzpvVar) {
        this.zzf = zzpvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized String zzb(zzbf zzbfVar, zzwt zzwtVar) {
        return zzo(zzbfVar.zzo(zzwtVar.zza, this.zzd).zzc, zzwtVar).zze();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003f A[Catch: all -> 0x00b3, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000f, B:10:0x0013, B:12:0x001b, B:14:0x0023, B:16:0x002f, B:18:0x0037, B:20:0x003f, B:22:0x0049, B:25:0x0052, B:27:0x0058, B:29:0x006d, B:30:0x0086, B:32:0x008c, B:33:0x008f, B:35:0x009b, B:37:0x00a1, B:43:0x00b2), top: B:47:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:22:0x0049 A[Catch: all -> 0x00b3, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000f, B:10:0x0013, B:12:0x001b, B:14:0x0023, B:16:0x002f, B:18:0x0037, B:20:0x003f, B:22:0x0049, B:25:0x0052, B:27:0x0058, B:29:0x006d, B:30:0x0086, B:32:0x008c, B:33:0x008f, B:35:0x009b, B:37:0x00a1, B:43:0x00b2), top: B:47:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x006d A[Catch: all -> 0x00b3, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000f, B:10:0x0013, B:12:0x001b, B:14:0x0023, B:16:0x002f, B:18:0x0037, B:20:0x003f, B:22:0x0049, B:25:0x0052, B:27:0x0058, B:29:0x006d, B:30:0x0086, B:32:0x008c, B:33:0x008f, B:35:0x009b, B:37:0x00a1, B:43:0x00b2), top: B:47:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x008c A[Catch: all -> 0x00b3, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000f, B:10:0x0013, B:12:0x001b, B:14:0x0023, B:16:0x002f, B:18:0x0037, B:20:0x003f, B:22:0x0049, B:25:0x0052, B:27:0x0058, B:29:0x006d, B:30:0x0086, B:32:0x008c, B:33:0x008f, B:35:0x009b, B:37:0x00a1, B:43:0x00b2), top: B:47:0x0001 }] */
    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized void zzc(zzng zzngVar) {
        int i;
        zzpm zzpmVarZzo;
        Object obj;
        int i2;
        zzpm zzpmVarZzo2;
        zzpm zzpmVar;
        if (this.zzf == null) {
            throw null;
        }
        zzbf zzbfVar = zzngVar.zzb;
        if (!zzbfVar.zzg()) {
            zzwt zzwtVar = zzngVar.zzd;
            if (zzwtVar != null) {
                long j = zzwtVar.zzd;
                if ((j == -1 || j >= zzi()) && ((zzpmVar = (zzpm) this.zze.get(this.zzh)) == null || zzpmVar.zzg() != -1 || zzpmVar.zzf() == zzngVar.zzc)) {
                    i = zzngVar.zzc;
                    zzpmVarZzo = zzo(i, zzwtVar);
                    if (this.zzh == null) {
                        this.zzh = zzpmVarZzo.zze();
                    }
                    if (zzwtVar != null && zzwtVar.zzb()) {
                        obj = zzwtVar.zza;
                        long j2 = zzwtVar.zzd;
                        i2 = zzwtVar.zzb;
                        zzpmVarZzo2 = zzo(i, new zzwt(obj, j2, i2));
                        if (!zzpmVarZzo2.zzi()) {
                            zzpmVarZzo2.zzj(true);
                            zzbd zzbdVar = this.zzd;
                            zzbfVar.zzo(obj, zzbdVar);
                            zzbdVar.zzc(i2);
                            Math.max(0L, zzfk.zzp(0L) + zzfk.zzp(0L));
                        }
                    }
                    if (!zzpmVarZzo.zzi()) {
                        zzpmVarZzo.zzj(true);
                    }
                    if (zzpmVarZzo.zze().equals(this.zzh) && !zzpmVarZzo.zzk()) {
                        zzpmVarZzo.zzl(true);
                        this.zzf.zzc(zzngVar, zzpmVarZzo.zze());
                    }
                }
            } else {
                i = zzngVar.zzc;
                zzpmVarZzo = zzo(i, zzwtVar);
                if (this.zzh == null) {
                    this.zzh = zzpmVarZzo.zze();
                }
                if (zzwtVar != null) {
                    obj = zzwtVar.zza;
                    long j3 = zzwtVar.zzd;
                    i2 = zzwtVar.zzb;
                    zzpmVarZzo2 = zzo(i, new zzwt(obj, j3, i2));
                    if (!zzpmVarZzo2.zzi()) {
                        zzpmVarZzo2.zzj(true);
                        zzbd zzbdVar2 = this.zzd;
                        zzbfVar.zzo(obj, zzbdVar2);
                        zzbdVar2.zzc(i2);
                        Math.max(0L, zzfk.zzp(0L) + zzfk.zzp(0L));
                    }
                }
                if (!zzpmVarZzo.zzi()) {
                    zzpmVarZzo.zzj(true);
                }
                if (zzpmVarZzo.zze().equals(this.zzh)) {
                    zzpmVarZzo.zzl(true);
                    this.zzf.zzc(zzngVar, zzpmVarZzo.zze());
                }
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized void zzd(zzng zzngVar) {
        if (this.zzf == null) {
            throw null;
        }
        zzbf zzbfVar = this.zzg;
        this.zzg = zzngVar.zzb;
        Iterator it = this.zze.values().iterator();
        while (it.hasNext()) {
            zzpm zzpmVar = (zzpm) it.next();
            if (!zzpmVar.zza(zzbfVar, this.zzg) || zzpmVar.zzd(zzngVar)) {
                it.remove();
                if (zzpmVar.zze().equals(this.zzh)) {
                    zzm(zzpmVar);
                }
                if (zzpmVar.zzi()) {
                    this.zzf.zzd(zzngVar, zzpmVar.zze(), false);
                }
            }
        }
        zzl(zzngVar);
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized void zze(zzng zzngVar, int i) {
        if (this.zzf == null) {
            throw null;
        }
        Iterator it = this.zze.values().iterator();
        while (it.hasNext()) {
            zzpm zzpmVar = (zzpm) it.next();
            if (zzpmVar.zzd(zzngVar)) {
                it.remove();
                boolean zEquals = zzpmVar.zze().equals(this.zzh);
                if (zEquals) {
                    zzm(zzpmVar);
                }
                if (zzpmVar.zzi()) {
                    boolean z = false;
                    if (i == 0 && zEquals && zzpmVar.zzk()) {
                        z = true;
                    }
                    this.zzf.zzd(zzngVar, zzpmVar.zze(), z);
                }
            }
        }
        zzl(zzngVar);
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized String zzf() {
        return this.zzh;
    }

    @Override // com.google.android.gms.internal.ads.zzpw
    public final synchronized void zzg(zzng zzngVar) {
        zzpv zzpvVar;
        String str = this.zzh;
        if (str != null) {
            zzpm zzpmVar = (zzpm) this.zze.get(str);
            if (zzpmVar == null) {
                throw null;
            }
            zzm(zzpmVar);
        }
        Iterator it = this.zze.values().iterator();
        while (it.hasNext()) {
            zzpm zzpmVar2 = (zzpm) it.next();
            it.remove();
            if (zzpmVar2.zzi() && (zzpvVar = this.zzf) != null) {
                zzpvVar.zzd(zzngVar, zzpmVar2.zze(), false);
            }
        }
    }

    final /* synthetic */ zzbe zzj() {
        return this.zzc;
    }

    final /* synthetic */ zzbd zzk() {
        return this.zzd;
    }
}
