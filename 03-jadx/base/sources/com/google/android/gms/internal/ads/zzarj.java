package com.google.android.gms.internal.ads;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Bundle;
import android.os.Process;
import android.os.RemoteException;
import android.os.ext.SdkExtensions;
import androidx.core.os.BuildCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.List;
import kotlin.io.path.ExceptionsCollector$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzarj extends zzarh {
    private int zza = 0;
    private final Context zzb;
    private final String zzc;
    private zzbdo zzd;
    private ServiceConnection zze;

    public zzarj(Context context) {
        this.zzb = context.getApplicationContext();
        String packageName = (BuildCompat.isAtLeastU() && SdkExtensions.getExtensionVersion(34) >= 8 && Process.isSdkSandbox()) ? ExceptionsCollector$$ExternalSyntheticApiModelOutline0.m(context.getSystemService(ExceptionsCollector$$ExternalSyntheticApiModelOutline0.m12609m())).getClientPackageName() : context.getPackageName();
        this.zzc = packageName;
    }

    @Override // com.google.android.gms.internal.ads.zzarh
    public final boolean zza() {
        return (this.zza != 2 || this.zzd == null || this.zze == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzarh
    public final void zzb(zzark zzarkVar) {
        if (zza()) {
            zzarm.zza("InstallReferrerClient", "Service connection is valid. No need to re-initialize.");
            zzarkVar.zza(0);
            return;
        }
        int i = this.zza;
        if (i == 1) {
            zzarm.zzb("InstallReferrerClient", "Client is already in the process of connecting to the service.");
            zzarkVar.zza(3);
            return;
        }
        if (i == 3) {
            zzarm.zzb("InstallReferrerClient", "Client was already closed and can't be reused. Please create another instance.");
            zzarkVar.zza(3);
            return;
        }
        zzarm.zza("InstallReferrerClient", "Starting install referrer service setup.");
        Intent intent = new Intent("com.google.android.finsky.BIND_GET_INSTALL_REFERRER_SERVICE");
        intent.setComponent(new ComponentName("com.android.vending", "com.google.android.finsky.externalreferrer.GetInstallReferrerService"));
        Context context = this.zzb;
        List<ResolveInfo> listQueryIntentServices = context.getPackageManager().queryIntentServices(intent, 0);
        if (listQueryIntentServices != null && !listQueryIntentServices.isEmpty()) {
            ResolveInfo resolveInfo = listQueryIntentServices.get(0);
            if (resolveInfo.serviceInfo != null) {
                String str = resolveInfo.serviceInfo.packageName;
                String str2 = resolveInfo.serviceInfo.name;
                if ("com.android.vending".equals(str) && str2 != null) {
                    try {
                        if (context.getPackageManager().getPackageInfo("com.android.vending", 128).versionCode >= 80837300) {
                            Intent intent2 = new Intent(intent);
                            zzari zzariVar = new zzari(this, zzarkVar, null);
                            this.zze = zzariVar;
                            try {
                                if (this.zzb.bindService(intent2, zzariVar, 1)) {
                                    zzarm.zza("InstallReferrerClient", "Service was bonded successfully.");
                                    return;
                                }
                                zzarm.zzb("InstallReferrerClient", "Connection to service is blocked.");
                                this.zza = 0;
                                zzarkVar.zza(1);
                                return;
                            } catch (SecurityException unused) {
                                zzarm.zzb("InstallReferrerClient", "No permission to connect to service.");
                                this.zza = 0;
                                zzarkVar.zza(4);
                                return;
                            }
                        }
                    } catch (PackageManager.NameNotFoundException unused2) {
                    }
                }
                zzarm.zzb("InstallReferrerClient", "Play Store missing or incompatible. Version 8.3.73 or later required.");
                this.zza = 0;
                zzarkVar.zza(2);
                return;
            }
        }
        this.zza = 0;
        zzarm.zza("InstallReferrerClient", "Install Referrer service unavailable on device.");
        zzarkVar.zza(2);
    }

    @Override // com.google.android.gms.internal.ads.zzarh
    public final void zzc() {
        this.zza = 3;
        if (this.zze != null) {
            zzarm.zza("InstallReferrerClient", "Unbinding from service.");
            this.zzb.unbindService(this.zze);
            this.zze = null;
        }
        this.zzd = null;
    }

    @Override // com.google.android.gms.internal.ads.zzarh
    public final zzarl zzd() throws RemoteException {
        if (!zza()) {
            throw new IllegalStateException("Service not connected. Please start a connection before using the service.");
        }
        Bundle bundle = new Bundle();
        bundle.putString(TvContractCompat.BaseTvColumns.COLUMN_PACKAGE_NAME, this.zzc);
        try {
            return new zzarl(this.zzd.zze(bundle));
        } catch (RemoteException e) {
            zzarm.zzb("InstallReferrerClient", "RemoteException getting install referrer information");
            this.zza = 0;
            throw e;
        }
    }

    final /* synthetic */ void zze(int i) {
        this.zza = i;
    }

    final /* synthetic */ void zzf(zzbdo zzbdoVar) {
        this.zzd = zzbdoVar;
    }
}
