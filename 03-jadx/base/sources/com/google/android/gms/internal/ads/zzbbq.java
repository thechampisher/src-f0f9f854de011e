package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import androidx.exifinterface.media.ExifInterface;
import java.io.ByteArrayInputStream;
import java.lang.reflect.InvocationTargetException;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.util.ArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbbq extends zzbcp {
    private static final zzbcq zzh = new zzbcq();
    private final zzawp zzi;
    private final Context zzj;
    private final zzayw zzk;

    public zzbbq(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, Context context, zzawi zzawiVar, zzawp zzawpVar, zzayw zzaywVar) {
        super(zzbbcVar, "Y4Si1UCd8xFA1yCw6ohazV+GUSwhVa9ffV9ZnN++nWMAkqLsgU7cmmd4wBpbGVgj", "1k+Az7ZOHMkdpE7lGA2cF/gUEsamDqjjLqQDV0dmR3A=", zzawwVar, i, 27);
        this.zzj = context;
        this.zzi = zzawpVar;
        this.zzk = zzaywVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final zzayt zzc() throws IllegalAccessException, InvocationTargetException {
        String str;
        zzbhm zzbhmVar = zzbhv.zzdE;
        int iZzb = (((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue() <= 0 || ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue() >= this.zzi.zzb()) ? this.zzi.zzb() : ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue();
        zzayt zzaytVar = new zzayt((String) this.zze.invoke(null, this.zzj, false, ""));
        zzayw zzaywVar = this.zzk;
        if (zzaywVar == null || zzaywVar.zza() == null) {
            str = ExifInterface.LONGITUDE_EAST;
        } else {
            try {
                str = (String) zzaywVar.zza().get(iZzb, TimeUnit.MILLISECONDS);
            } catch (InterruptedException | ExecutionException | TimeoutException unused) {
                str = ExifInterface.LONGITUDE_EAST;
            }
        }
        zzaytVar.zza = str;
        return zzaytVar;
    }

    private final String zzd() {
        try {
            zzbbc zzbbcVar = this.zza;
            if (zzbbcVar.zzm() != null) {
                zzbbcVar.zzm().get();
            }
            zzaxw zzaxwVarZzl = zzbbcVar.zzl();
            if (zzaxwVarZzl == null || !zzaxwVarZzl.zza()) {
                return null;
            }
            return zzaxwVarZzl.zzb();
        } catch (InterruptedException | ExecutionException unused) {
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        int i;
        zzayt zzaytVarZzc;
        zzayt zzaytVar;
        zzbcq zzbcqVar = zzh;
        Context context = this.zzj;
        AtomicReference atomicReferenceZza = zzbcqVar.zza(context.getPackageName());
        synchronized (atomicReferenceZza) {
            zzayt zzaytVar2 = (zzayt) atomicReferenceZza.get();
            if (zzaytVar2 == null || zzbbf.zzc(zzaytVar2.zza) || zzaytVar2.zza.equals(ExifInterface.LONGITUDE_EAST) || zzaytVar2.zza.equals("0000000000000000000000000000000000000000000000000000000000000000")) {
                boolean z = false;
                if (zzbbf.zzc(null)) {
                    (!zzbbf.zzc(null) ? false : false).booleanValue();
                    i = 3;
                } else {
                    i = 5;
                }
                if (this.zzk != null) {
                    zzaytVarZzc = zzc();
                } else {
                    if (i == 3 && !this.zzi.zza()) {
                        z = true;
                    }
                    Boolean boolValueOf = Boolean.valueOf(z);
                    Boolean bool = (Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdq);
                    String strZzb = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdp)).booleanValue() ? zzb() : null;
                    if (bool.booleanValue() && this.zza.zzi() && zzbbf.zzc(strZzb)) {
                        strZzb = zzd();
                    }
                    zzayt zzaytVar3 = new zzayt((String) this.zze.invoke(null, context, boolValueOf, strZzb));
                    String str = zzaytVar3.zza;
                    if (zzbbf.zzc(str) || str.equals(ExifInterface.LONGITUDE_EAST)) {
                        int i2 = i - 1;
                        if (i2 == 3) {
                            String strZzd = zzd();
                            if (!zzbbf.zzc(strZzd)) {
                                zzaytVar3.zza = strZzd;
                            }
                        } else if (i2 == 4) {
                            throw null;
                        }
                    }
                    zzaytVarZzc = zzaytVar3;
                }
                atomicReferenceZza.set(zzaytVarZzc);
            }
            zzaytVar = (zzayt) atomicReferenceZza.get();
        }
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            if (zzaytVar != null) {
                zzawwVar.zzo(zzaytVar.zza);
                zzawwVar.zzu(zzaytVar.zzb);
                zzawwVar.zzt(zzaytVar.zzc);
                zzawwVar.zzD(zzaytVar.zzd);
                zzawwVar.zzE(zzaytVar.zze);
            }
        }
    }

    protected final String zzb() {
        try {
            CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
            byte[] bArrZzb = zzbbf.zzb((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdr));
            ArrayList arrayList = new ArrayList();
            arrayList.add(certificateFactory.generateCertificate(new ByteArrayInputStream(bArrZzb)));
            if (!Build.TYPE.equals("user")) {
                arrayList.add(certificateFactory.generateCertificate(new ByteArrayInputStream(zzbbf.zzb((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzds)))));
            }
            Context context = this.zzj;
            return zzbcs.zza(context, context.getPackageName(), arrayList, this.zza.zzd());
        } catch (PackageManager.NameNotFoundException | InterruptedException | NoClassDefFoundError | CertificateEncodingException | CertificateException | ExecutionException unused) {
            return null;
        }
    }
}
