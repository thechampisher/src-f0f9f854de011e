package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.Uri;
import android.os.RemoteException;
import android.text.TextUtils;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.util.Clock;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfrb {
    private final zzeoi zza;
    private final String zzb;
    private final String zzc;
    private final String zzd;
    private final Context zze;
    private final zzfjw zzf;
    private final zzfjx zzg;
    private final Clock zzh;
    private final zzazz zzi;

    public zzfrb(zzeoi zzeoiVar, VersionInfoParcel versionInfoParcel, String str, String str2, Context context, zzfjw zzfjwVar, zzfjx zzfjxVar, Clock clock, zzazz zzazzVar) {
        this.zza = zzeoiVar;
        this.zzb = versionInfoParcel.afmaVersion;
        this.zzc = str;
        this.zzd = str2;
        this.zze = context;
        this.zzf = zzfjwVar;
        this.zzg = zzfjxVar;
        this.zzh = clock;
        this.zzi = zzazzVar;
    }

    public static String zzd(String str, String str2, String str3) {
        if (true == TextUtils.isEmpty(str3)) {
            str3 = "";
        }
        return str.replaceAll(str2, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String zzg(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        return com.google.android.gms.ads.internal.util.client.zzl.zzj() ? "fakeForAdDebugLog" : str;
    }

    public final List zza(zzfjv zzfjvVar, zzfjk zzfjkVar, List list) {
        return zzb(zzfjvVar, zzfjkVar, false, "", "", list, null, null);
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0190  */
    public final List zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, boolean z, String str, String str2, List list, zzdas zzdasVar, zzcej zzcejVar) {
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str3 = SessionDescription.SUPPORTED_SDP_VERSION;
            boolean z2 = true;
            String strZzd = zzd(zzd(zzd((String) it.next(), "@gw_adlocid@", zzfjvVar.zza.zza.zzg), "@gw_adnetrefresh@", true != z ? SessionDescription.SUPPORTED_SDP_VERSION : "1"), "@gw_sdkver@", this.zzb);
            if (zzfjkVar != null) {
                String strZzd2 = zzd(zzd(zzd(strZzd, "@gw_qdata@", zzfjkVar.zzy), "@gw_adnetid@", zzfjkVar.zzx), "@gw_allocid@", zzfjkVar.zzw);
                Context context = this.zze;
                strZzd = zzcdg.zza(strZzd2, context, zzfjkVar.zzW, zzfjkVar.zzaw);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoX)).booleanValue() && zzfjkVar.zze == 4) {
                    com.google.android.gms.ads.internal.zzt.zzc();
                    if (true == com.google.android.gms.ads.internal.util.zzs.zzJ(context)) {
                        str3 = "1";
                    }
                    strZzd = zzd(strZzd, "@gw_aps@", str3);
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpi)).booleanValue() && zzcejVar != null) {
                    int i = zzcejVar.zza;
                    String strZzd3 = zzd(strZzd, "@gw_is@", i >= 0 ? Integer.toString(i) : "");
                    int i2 = zzcejVar.zzb;
                    String strZzd4 = zzd(strZzd3, "@gw_fis@", i2 >= 0 ? Integer.toString(i2) : "");
                    int i3 = zzcejVar.zzc;
                    strZzd = zzd(strZzd4, "@gw_sfis@", i3 >= 0 ? Integer.toString(i3) : "");
                }
            }
            zzeoi zzeoiVar = this.zza;
            String strZzd5 = zzd(zzd(zzd(zzd(strZzd, "@gw_adnetstatus@", zzeoiVar.zzg()), "@gw_ttr@", Long.toString(zzeoiVar.zzh(), 10)), "@gw_seqnum@", this.zzc), "@gw_sessid@", this.zzd);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpg)).booleanValue()) {
                strZzd5 = (zzdasVar == null || zzdasVar.zza() <= 0) ? zzd(strZzd5, "@gw_placement_id@", "") : zzd(strZzd5, "@gw_placement_id@", Long.toString(zzdasVar.zza(), 10));
            }
            boolean z3 = false;
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzet)).booleanValue() && !TextUtils.isEmpty(str)) {
                z3 = true;
            }
            boolean zIsEmpty = TextUtils.isEmpty(str2);
            boolean z4 = !zIsEmpty;
            if (z3) {
                z2 = z4;
            } else {
                if (!zIsEmpty) {
                }
                arrayList.add(strZzd5);
            }
            if (this.zzi.zza(Uri.parse(strZzd5))) {
                Uri.Builder builderBuildUpon = Uri.parse(strZzd5).buildUpon();
                if (z3) {
                    builderBuildUpon = builderBuildUpon.appendQueryParameter(TranslateLanguage.MALAY, str);
                }
                if (z2) {
                    builderBuildUpon = builderBuildUpon.appendQueryParameter("attok", str2);
                }
                strZzd5 = builderBuildUpon.build().toString();
            }
            arrayList.add(strZzd5);
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x005f A[LOOP:0: B:13:0x0059->B:15:0x005f, LOOP_END] */
    public final List zzc(zzfjk zzfjkVar, List list, zzcau zzcauVar) {
        zzfjw zzfjwVar;
        zzgsh zzgshVarZzd;
        String str;
        String str2;
        Iterator it;
        ArrayList arrayList = new ArrayList();
        long jCurrentTimeMillis = this.zzh.currentTimeMillis();
        try {
            String strZzb = zzcauVar.zzb();
            String string = Integer.toString(zzcauVar.zzc());
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeu)).booleanValue()) {
                zzfjx zzfjxVar = this.zzg;
                if (zzfjxVar == null) {
                    zzgshVarZzd = zzgsh.zzc();
                } else {
                    zzfjwVar = zzfjxVar.zza;
                }
                str = (String) zzgshVarZzd.zzb(zzfra.zza).zza("");
                str2 = (String) zzgshVarZzd.zzb(zzfqz.zza).zza("");
                it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(zzcdg.zza(zzd(zzd(zzd(zzd(zzd(zzd((String) it.next(), "@gw_rwd_userid@", Uri.encode(str)), "@gw_rwd_custom_data@", Uri.encode(str2)), "@gw_tmstmp@", Long.toString(jCurrentTimeMillis)), "@gw_rwd_itm@", Uri.encode(strZzb)), "@gw_rwd_amt@", string), "@gw_sdkver@", this.zzb), this.zze, zzfjkVar.zzW, zzfjkVar.zzaw));
                }
                return arrayList;
            }
            zzfjwVar = this.zzf;
            zzgshVarZzd = zzgsh.zzd(zzfjwVar);
            str = (String) zzgshVarZzd.zzb(zzfra.zza).zza("");
            str2 = (String) zzgshVarZzd.zzb(zzfqz.zza).zza("");
            it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(zzcdg.zza(zzd(zzd(zzd(zzd(zzd(zzd((String) it.next(), "@gw_rwd_userid@", Uri.encode(str)), "@gw_rwd_custom_data@", Uri.encode(str2)), "@gw_tmstmp@", Long.toString(jCurrentTimeMillis)), "@gw_rwd_itm@", Uri.encode(strZzb)), "@gw_rwd_amt@", string), "@gw_sdkver@", this.zzb), this.zze, zzfjkVar.zzW, zzfjkVar.zzaw));
            }
            return arrayList;
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("Unable to determine award type and amount.", e);
            return arrayList;
        }
    }
}
