package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.NetworkInfo;
import android.os.Bundle;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.util.SparseArray;
import androidx.autofill.HintConstants;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeiq extends zzeir {
    private static final SparseArray zzg;
    private final Context zzb;
    private final zzdbb zzc;
    private final TelephonyManager zzd;
    private final zzeii zze;
    private zzbha.zzq zzf;

    static {
        SparseArray sparseArray = new SparseArray();
        zzg = sparseArray;
        sparseArray.put(NetworkInfo.DetailedState.CONNECTED.ordinal(), zzbha.zzaf.zzd.CONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.AUTHENTICATING.ordinal(), zzbha.zzaf.zzd.CONNECTING);
        sparseArray.put(NetworkInfo.DetailedState.CONNECTING.ordinal(), zzbha.zzaf.zzd.CONNECTING);
        sparseArray.put(NetworkInfo.DetailedState.OBTAINING_IPADDR.ordinal(), zzbha.zzaf.zzd.CONNECTING);
        sparseArray.put(NetworkInfo.DetailedState.DISCONNECTING.ordinal(), zzbha.zzaf.zzd.DISCONNECTING);
        sparseArray.put(NetworkInfo.DetailedState.BLOCKED.ordinal(), zzbha.zzaf.zzd.DISCONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.DISCONNECTED.ordinal(), zzbha.zzaf.zzd.DISCONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.FAILED.ordinal(), zzbha.zzaf.zzd.DISCONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.IDLE.ordinal(), zzbha.zzaf.zzd.DISCONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.SCANNING.ordinal(), zzbha.zzaf.zzd.DISCONNECTED);
        sparseArray.put(NetworkInfo.DetailedState.SUSPENDED.ordinal(), zzbha.zzaf.zzd.SUSPENDED);
        sparseArray.put(NetworkInfo.DetailedState.CAPTIVE_PORTAL_CHECK.ordinal(), zzbha.zzaf.zzd.CONNECTING);
        sparseArray.put(NetworkInfo.DetailedState.VERIFYING_POOR_LINK.ordinal(), zzbha.zzaf.zzd.CONNECTING);
    }

    zzeiq(Context context, zzdbb zzdbbVar, zzeii zzeiiVar, zzeie zzeieVar, com.google.android.gms.ads.internal.util.zzg zzgVar) {
        super(zzeieVar, zzgVar);
        this.zzb = context;
        this.zzc = zzdbbVar;
        this.zze = zzeiiVar;
        this.zzd = (TelephonyManager) context.getSystemService(HintConstants.AUTOFILL_HINT_PHONE);
    }

    static final /* synthetic */ zzbha.zzaf.zzd zze(Bundle bundle) {
        return (zzbha.zzaf.zzd) zzg.get(zzfks.zza(zzfks.zza(bundle, "device"), "network").getInt("active_network_state", -1), zzbha.zzaf.zzd.UNSPECIFIED);
    }

    private static final zzbha.zzq zzg(boolean z) {
        return z ? zzbha.zzq.ENUM_TRUE : zzbha.zzq.ENUM_FALSE;
    }

    public final void zza(boolean z) {
        zzhav.zzr(this.zzc.zza(new Bundle()), new zzeip(this, z), zzcew.zzh);
    }

    final /* synthetic */ zzbha.zzab zzb(Bundle bundle) {
        zzbha.zzab.zzb zzbVar;
        zzbha.zzab.zza zzaVarZzq = zzbha.zzab.zzq();
        int i = bundle.getInt("cnt", -2);
        int i2 = bundle.getInt("gnt", 0);
        if (i == -1) {
            this.zzf = zzbha.zzq.ENUM_TRUE;
        } else {
            this.zzf = zzbha.zzq.ENUM_FALSE;
            if (i == 0) {
                zzaVarZzq.zzc(zzbha.zzab.zzc.CELL);
            } else if (i != 1) {
                zzaVarZzq.zzc(zzbha.zzab.zzc.NETWORKTYPE_UNSPECIFIED);
            } else {
                zzaVarZzq.zzc(zzbha.zzab.zzc.WIFI);
            }
            switch (i2) {
                case 1:
                case 2:
                case 4:
                case 7:
                case 11:
                case 16:
                    zzbVar = zzbha.zzab.zzb.TWO_G;
                    break;
                case 3:
                case 5:
                case 6:
                case 8:
                case 9:
                case 10:
                case 12:
                case 14:
                case 15:
                case 17:
                    zzbVar = zzbha.zzab.zzb.THREE_G;
                    break;
                case 13:
                    zzbVar = zzbha.zzab.zzb.LTE;
                    break;
                default:
                    zzbVar = zzbha.zzab.zzb.CELLULAR_NETWORK_TYPE_UNSPECIFIED;
                    break;
            }
            zzaVarZzq.zzg(zzbVar);
        }
        return zzaVarZzq.zzbu();
    }

    final /* synthetic */ byte[] zzc(boolean z, ArrayList arrayList, zzbha.zzab zzabVar, zzbha.zzaf.zzd zzdVar) {
        zzbha.zzaf.zza.C0107zza c0107zzaZzz = zzbha.zzaf.zza.zzz();
        c0107zzaZzz.zzv(arrayList);
        Context context = this.zzb;
        c0107zzaZzz.zzJ(zzg(Settings.Global.getInt(context.getContentResolver(), "airplane_mode_on", 0) != 0));
        c0107zzaZzz.zzN(com.google.android.gms.ads.internal.zzt.zzf().zzf(context, this.zzd));
        zzeii zzeiiVar = this.zze;
        c0107zzaZzz.zzk(zzeiiVar.zzf());
        c0107zzaZzz.zzo(zzeiiVar.zzj());
        c0107zzaZzz.zzR(zzeiiVar.zzd());
        c0107zzaZzz.zzZ(zzdVar);
        c0107zzaZzz.zzz(zzabVar);
        c0107zzaZzz.zzV(this.zzf);
        c0107zzaZzz.zzg(zzg(z));
        c0107zzaZzz.zzad(zzeiiVar.zzb());
        c0107zzaZzz.zzc(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        c0107zzaZzz.zzF(zzg(Settings.Global.getInt(context.getContentResolver(), "wifi_on", 0) != 0));
        return c0107zzaZzz.zzbu().zzaN();
    }

    final /* synthetic */ zzeii zzd() {
        return this.zze;
    }
}
