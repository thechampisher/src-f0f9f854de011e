package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import com.google.common.util.concurrent.ListenableFuture;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzglu implements zzgli {
    private final Context zza;
    private final ExecutorService zzb;
    private final zzgde zzc;
    private final String zzd;
    private final String zze;
    private final zzgph zzf;
    private final zzglw zzg;

    zzglu(Context context, ExecutorService executorService, zzgcf zzgcfVar, zzgde zzgdeVar, zzgph zzgphVar, zzglw zzglwVar) {
        this.zza = context;
        this.zzb = executorService;
        this.zzc = zzgdeVar;
        this.zzf = zzgphVar;
        this.zzg = zzglwVar;
        this.zzd = zzgcfVar.zzd();
        this.zze = zzgcfVar.zzk().zzc();
    }

    private static zzges zze(int i) {
        zzger zzgerVarZzd = zzges.zzd();
        zzgerVarZzd.zze(i);
        return (zzges) zzgerVarZzd.zzbu();
    }

    @Override // com.google.android.gms.internal.ads.zzgli
    public final ListenableFuture zza() {
        int i;
        zzbct zzbctVarZza = zzbcu.zza();
        byte[] bArrZza = zzauk.zza();
        zzibz zzibzVar = zzibz.zza;
        zzbctVarZza.zza(zzibz.zzs(bArrZza, 0, bArrZza.length));
        zzbctVarZza.zzb(Build.VERSION.SDK_INT);
        zzbctVarZza.zzc(Build.MODEL);
        Context context = this.zza;
        zzbctVarZza.zzd(context.getPackageName());
        try {
            i = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode;
        } catch (PackageManager.NameNotFoundException unused) {
            i = -1;
        }
        zzgde zzgdeVar = this.zzc;
        zzgph zzgphVar = this.zzf;
        zzbctVarZza.zze(i);
        zzbctVarZza.zzf(this.zzd);
        zzhan zzhanVar = (zzhan) zzhav.zzg((zzhan) zzhav.zzg((zzhan) zzhav.zzk(zzhan.zzw(zzgdeVar.zza(Uri.parse(this.zze).buildUpon().appendQueryParameter("aspq", zzgda.zza(((zzbcu) zzbctVarZza.zzbu()).zzaN(), true)).build().toString())), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzglt
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzb((zzgdd) obj);
            }
        }, this.zzb), UnknownHostException.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzglr
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzc((UnknownHostException) obj);
            }
        }, zzhbm.zza()), SocketException.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgls
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzd((SocketException) obj);
            }
        }, zzhbm.zza());
        zzgphVar.zze(20002, zzhanVar);
        return zzhanVar;
    }

    final /* synthetic */ zzges zzb(zzgdd zzgddVar) {
        if (zzgddVar.zza() != 200) {
            this.zzf.zzc(20003, new String(zzauk.zza(), StandardCharsets.UTF_8));
            return zze(7);
        }
        try {
            String strZzb = zzgddVar.zzb();
            if (TextUtils.isEmpty(strZzb)) {
                this.zzf.zzb(20004);
                return zze(8);
            }
            zzbcw zzbcwVarZzb = zzbcw.zzb(zzgda.zzb(strZzb, true), zzicn.zzb());
            if (zzbcwVarZzb.zza().zzc() && zzbcwVarZzb.zza().zza()) {
                if (!this.zzg.zza(zzbcwVarZzb)) {
                    this.zzf.zzb(20006);
                    return zze(12);
                }
                zzger zzgerVarZzd = zzges.zzd();
                zzget zzgetVarZze = zzgeu.zze();
                zzgetVarZze.zzb(zzbcwVarZzb.zza().zzb());
                zzgerVarZzd.zzb(zzgetVarZze);
                zzgerVarZzd.zzc(zzbcwVarZzb.zza().zzd());
                zzgerVarZzd.zze(2);
                return (zzges) zzgerVarZzd.zzbu();
            }
            this.zzf.zzb(20004);
            return zze(8);
        } catch (Throwable th) {
            this.zzf.zzd(20005, th);
            return zze(6);
        }
    }

    final /* synthetic */ zzges zzc(UnknownHostException unknownHostException) {
        this.zzf.zzb(20007);
        return zze(13);
    }

    final /* synthetic */ zzges zzd(SocketException socketException) {
        this.zzf.zzb(20008);
        return zze(13);
    }
}
