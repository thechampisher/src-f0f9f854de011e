package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Build;
import androidx.exifinterface.media.ExifInterface;
import com.google.common.util.concurrent.ListenableFuture;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghi extends zzgib {
    private final Map zza;
    private final Context zzb;
    private final zzgdc zzc;
    private final long zzd;
    private final long zze;

    zzghi(zzaww zzawwVar, zzggx zzggxVar, Map map, Context context, zzgdc zzgdcVar, zzgcf zzgcfVar, zzgph zzgphVar) {
        super("kN9wmmUtRCnUAVC9u4QRogci/rTjcU6q8ujMKVnkylwnLJMFa0VvyxpeBzY2aAE5", "nMuBMFVnPTfF9g+gXCh875niJlDvuXOVwIB+1f90keo=", zzawwVar, zzggxVar, zzgphVar.zza(113));
        this.zzb = context;
        this.zza = map;
        this.zzc = zzgdcVar;
        this.zzd = zzgcfVar.zzl();
        this.zze = zzgcfVar.zzm();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        zzaxw zzaxwVar;
        Object[] objArr = (Object[]) method.invoke("", this.zzb, Integer.valueOf(this.zzc.ordinal()));
        objArr.getClass();
        Object[] objArr2 = objArr;
        String strZzb = ExifInterface.LONGITUDE_EAST;
        int i = 1;
        try {
            ListenableFuture listenableFuture = (ListenableFuture) this.zza.get("gs");
            if (listenableFuture != null && ((Build.VERSION.SDK_INT < 31 || listenableFuture.isDone()) && (zzaxwVar = (zzaxw) listenableFuture.get(this.zzd, TimeUnit.MILLISECONDS)) != null && zzaxwVar.zzb().length() > 1)) {
                strZzb = zzaxwVar.zzb();
            }
        } catch (ClassCastException | InterruptedException | ExecutionException | TimeoutException unused) {
        }
        if (strZzb.equals(ExifInterface.LONGITUDE_EAST)) {
            try {
                ListenableFuture listenableFuture2 = (ListenableFuture) this.zza.get("ai");
                if (listenableFuture2 != null) {
                    String str = (String) listenableFuture2.get(this.zze, TimeUnit.MILLISECONDS);
                    if (!zzgta.zzc(str)) {
                        strZzb = str;
                    }
                }
            } catch (ClassCastException | InterruptedException | ExecutionException | TimeoutException unused2) {
            }
        }
        Boolean bool = (Boolean) objArr2[5];
        synchronized (zzawwVar) {
            zzawwVar.zzu(((Long) objArr2[0]).longValue());
            zzawwVar.zzt((String) objArr2[1]);
            zzawwVar.zzD((String) objArr2[2]);
            zzawwVar.zzE((String) objArr2[3]);
            zzgyh zzgyhVarZzi = zzgyh.zzn().zzi();
            byte[] bArr = (byte[]) objArr2[4];
            zzawwVar.zzp(zzgyhVarZzi.zzj(bArr, 0, bArr.length));
            zzawwVar.zzo(strZzb);
            if (bool != null) {
                if (true == bool.booleanValue()) {
                    i = 2;
                }
                zzawwVar.zzai(i);
            }
        }
    }
}
