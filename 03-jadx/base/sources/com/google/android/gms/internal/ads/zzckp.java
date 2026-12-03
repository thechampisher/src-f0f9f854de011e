package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.TrafficStats;
import android.os.StrictMode;
import androidx.mediarouter.media.GlobalMediaRouter;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzckp {
    public static final zzcjz zza(final Context context, final zzcmj zzcmjVar, final String str, final boolean z, final boolean z2, final zzazz zzazzVar, final zzbjc zzbjcVar, final VersionInfoParcel versionInfoParcel, zzbik zzbikVar, final com.google.android.gms.ads.internal.zzn zznVar, final com.google.android.gms.ads.internal.zza zzaVar, final zzbgu zzbguVar, final zzfjk zzfjkVar, final zzfjn zzfjnVar, final zzejw zzejwVar, final zzfkh zzfkhVar, final zzdyq zzdyqVar) throws zzcko {
        zzbhv.zza(context);
        try {
            final zzbik zzbikVar2 = null;
            zzgtb zzgtbVar = new zzgtb(context, zzcmjVar, str, z, z2, zzazzVar, zzbjcVar, versionInfoParcel, zzbikVar2, zznVar, zzaVar, zzbguVar, zzfjkVar, zzfjnVar, zzfkhVar, zzdyqVar, zzejwVar) { // from class: com.google.android.gms.internal.ads.zzckl
                private final /* synthetic */ Context zza;
                private final /* synthetic */ zzcmj zzb;
                private final /* synthetic */ String zzc;
                private final /* synthetic */ boolean zzd;
                private final /* synthetic */ boolean zze;
                private final /* synthetic */ zzazz zzf;
                private final /* synthetic */ zzbjc zzg;
                private final /* synthetic */ VersionInfoParcel zzh;
                private final /* synthetic */ com.google.android.gms.ads.internal.zzn zzi;
                private final /* synthetic */ com.google.android.gms.ads.internal.zza zzj;
                private final /* synthetic */ zzbgu zzk;
                private final /* synthetic */ zzfjk zzl;
                private final /* synthetic */ zzfjn zzm;
                private final /* synthetic */ zzfkh zzn;
                private final /* synthetic */ zzdyq zzo;
                private final /* synthetic */ zzejw zzp;

                {
                    this.zzi = zznVar;
                    this.zzj = zzaVar;
                    this.zzk = zzbguVar;
                    this.zzl = zzfjkVar;
                    this.zzm = zzfjnVar;
                    this.zzn = zzfkhVar;
                    this.zzo = zzdyqVar;
                    this.zzp = zzejwVar;
                }

                @Override // com.google.android.gms.internal.ads.zzgtb
                public final /* synthetic */ Object zza() {
                    zzcmj zzcmjVar2 = this.zzb;
                    String str2 = this.zzc;
                    boolean z3 = this.zzd;
                    boolean z4 = this.zze;
                    zzejw zzejwVar2 = this.zzp;
                    zzdyq zzdyqVar2 = this.zzo;
                    com.google.android.gms.ads.internal.zzn zznVar2 = this.zzi;
                    com.google.android.gms.ads.internal.zza zzaVar2 = this.zzj;
                    zzbgu zzbguVar2 = this.zzk;
                    zzfjk zzfjkVar2 = this.zzl;
                    zzfjn zzfjnVar2 = this.zzm;
                    zzfkh zzfkhVar2 = this.zzn;
                    zzazz zzazzVar2 = this.zzf;
                    zzbjc zzbjcVar2 = this.zzg;
                    VersionInfoParcel versionInfoParcel2 = this.zzh;
                    Context context2 = this.zza;
                    try {
                        TrafficStats.setThreadStatsTag(GlobalMediaRouter.CallbackHandler.MSG_ROUTE_ANOTHER_SELECTED);
                        int i = zzclc.zza;
                        zzckv zzckvVar = new zzckv(new zzclc(new zzcmb(context2), zzcmjVar2, str2, z3, z4, zzazzVar2, zzbjcVar2, versionInfoParcel2, null, zznVar2, zzaVar2, zzbguVar2, zzfjkVar2, zzfjnVar2, zzfkhVar2), zzdyqVar2);
                        zzckvVar.setWebViewClient(com.google.android.gms.ads.internal.zzt.zzf().zzb(zzckvVar, zzbguVar2, z4, zzejwVar2));
                        zzckvVar.setWebChromeClient(new zzcjy(zzckvVar));
                        return zzckvVar;
                    } finally {
                        TrafficStats.clearThreadStatsTag();
                    }
                }
            };
            StrictMode.ThreadPolicy threadPolicy = StrictMode.getThreadPolicy();
            try {
                StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder(threadPolicy).permitDiskReads().permitDiskWrites().build());
                return (zzcjz) zzgtbVar.zza();
            } finally {
                StrictMode.setThreadPolicy(threadPolicy);
            }
        } catch (Throwable th) {
            throw new zzcko("Webview initialization failed.", th);
        }
    }

    public static final ListenableFuture zzb(final Context context, final VersionInfoParcel versionInfoParcel, final String str, final zzazz zzazzVar, final com.google.android.gms.ads.internal.zza zzaVar, final zzejw zzejwVar, final zzfkh zzfkhVar, final zzdyq zzdyqVar) {
        return zzhav.zzf(new zzhac() { // from class: com.google.android.gms.internal.ads.zzckn
            @Override // com.google.android.gms.internal.ads.zzhac
            public final /* synthetic */ ListenableFuture zza() throws zzcko {
                com.google.android.gms.ads.internal.zzt.zzd();
                Context context2 = context;
                zzcmj zzcmjVarZzb = zzcmj.zzb();
                com.google.android.gms.ads.internal.zza zzaVar2 = zzaVar;
                zzbgu zzbguVarZza = zzbgu.zza();
                zzejw zzejwVar2 = zzejwVar;
                zzfkh zzfkhVar2 = zzfkhVar;
                zzdyq zzdyqVar2 = zzdyqVar;
                zzcjz zzcjzVarZza = zzckp.zza(context2, zzcmjVarZzb, "", false, false, zzazzVar, null, versionInfoParcel, null, null, zzaVar2, zzbguVarZza, null, null, zzejwVar2, zzfkhVar2, zzdyqVar2);
                final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVarZza);
                zzcjzVarZza.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzckm
                    @Override // com.google.android.gms.internal.ads.zzclv
                    public final /* synthetic */ void zza(boolean z, int i, String str2, String str3) {
                        zzcfaVarZza.zzb();
                    }
                });
                zzcjzVarZza.loadUrl(str);
                return zzcfaVarZza;
            }
        }, zzcew.zzf);
    }
}
