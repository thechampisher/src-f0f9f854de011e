package com.google.android.gms.internal.ads;

import android.content.Context;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzczj implements zzdfc, zzdkp {
    private zzcab zza;
    private final Context zzc;
    private final zzfpm zzd;
    private final VersionInfoParcel zze;
    private final Executor zzf;
    private boolean zzg = false;
    private boolean zzh = false;
    private final AtomicBoolean zzb = new AtomicBoolean();

    zzczj(Context context, zzfpm zzfpmVar, VersionInfoParcel versionInfoParcel, Executor executor) {
        this.zzc = context;
        this.zzd = zzfpmVar;
        this.zze = versionInfoParcel;
        this.zzf = executor;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003a  */
    public final void zzc() {
        zzcab zzcabVar;
        int i;
        zzbtn zzbtnVarZzb;
        if (!this.zzb.getAndSet(true)) {
            if (((Boolean) zzbjv.zzo.zze()).booleanValue()) {
                i = 2;
            } else {
                i = 3;
                if (!((Boolean) zzbjv.zzp.zze()).booleanValue()) {
                    if (((Boolean) zzbjv.zzn.zze()).booleanValue()) {
                        try {
                            String strOptString = new JSONObject(com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi().zzd()).optString("local_flag_write");
                            if (TextUtils.equals(strOptString, "client")) {
                                i = 2;
                            } else if (!TextUtils.equals(strOptString, NotificationCompat.CATEGORY_SERVICE)) {
                                i = 1;
                            }
                        } catch (JSONException unused) {
                        }
                    } else {
                        i = 1;
                    }
                }
            }
            int i2 = i - 1;
            if (i2 == 1) {
                zzbtnVarZzb = com.google.android.gms.ads.internal.zzt.zzr().zzb(this.zzc, VersionInfoParcel.forPackage(), this.zzd);
            } else if (i2 == 2) {
                zzbtnVarZzb = com.google.android.gms.ads.internal.zzt.zzr().zza(this.zzc, VersionInfoParcel.forPackage(), this.zzd);
            }
            zzbth zzbthVar = zzbtk.zza;
            this.zza = new zzcae(this.zzc, zzbtnVarZzb.zza("google.afma.sdkConstants.getSdkConstants", zzbthVar, zzbthVar), this.zze, this.zzf);
            this.zzg = true;
        }
        if (this.zzg && (zzcabVar = this.zza) != null) {
            ListenableFuture listenableFutureZzb = zzcabVar.zzb();
            if (!this.zzh && ((Boolean) zzbjn.zzi.zze()).booleanValue()) {
                listenableFutureZzb.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzczi
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzf();
                    }
                }, this.zzf);
            }
            zzcez.zza(listenableFutureZzb, "persistFlagsClient", zzcew.zzh);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zzd(com.google.android.gms.ads.nonagon.signalgeneration.zzbc zzbcVar) {
        zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
        zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zze(String str) {
        zzc();
    }

    final /* synthetic */ void zzf() {
        zzbhg.zze(this.zzc);
        this.zzh = true;
    }
}
