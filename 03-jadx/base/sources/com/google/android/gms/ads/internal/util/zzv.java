package com.google.android.gms.ads.internal.util;

import android.app.Activity;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.telephony.TelephonyManager;
import androidx.activity.BackEventCompat$$ExternalSyntheticApiModelOutline0;
import androidx.media3.common.C$$ExternalSyntheticApiModelOutline0;
import com.google.android.gms.internal.ads.zzbgu;
import com.google.android.gms.internal.ads.zzbha;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzcjz;
import com.google.android.gms.internal.ads.zzckk;
import com.google.android.gms.internal.ads.zzclo;
import com.google.android.gms.internal.ads.zzejw;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzv extends zzu {
    @Override // com.google.android.gms.ads.internal.util.zzt, com.google.android.gms.ads.internal.util.zzz
    public final zzckk zzb(zzcjz zzcjzVar, zzbgu zzbguVar, boolean z, zzejw zzejwVar) {
        return new zzclo(zzcjzVar, zzbguVar, z, zzejwVar);
    }

    @Override // com.google.android.gms.ads.internal.util.zzz
    public final zzbha.zzq zzf(Context context, TelephonyManager telephonyManager) {
        com.google.android.gms.ads.internal.zzt.zzc();
        if (zzs.zzD(context, "android.permission.ACCESS_NETWORK_STATE")) {
            return telephonyManager.isDataEnabled() ? zzbha.zzq.ENUM_TRUE : zzbha.zzq.ENUM_FALSE;
        }
        return zzbha.zzq.ENUM_FALSE;
    }

    @Override // com.google.android.gms.ads.internal.util.zzz
    public final void zzg(Context context, String str, String str2) {
        C$$ExternalSyntheticApiModelOutline0.m9426m();
        NotificationChannel notificationChannelM = BackEventCompat$$ExternalSyntheticApiModelOutline0.m("offline_notification_channel", "AdMob Offline Notifications", ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjK)).intValue());
        notificationChannelM.setShowBadge(false);
        ((NotificationManager) context.getSystemService(NotificationManager.class)).createNotificationChannel(notificationChannelM);
    }

    @Override // com.google.android.gms.ads.internal.util.zzz
    public final boolean zzh(Context context, String str) {
        NotificationChannel notificationChannel = ((NotificationManager) context.getSystemService(NotificationManager.class)).getNotificationChannel("offline_notification_channel");
        return notificationChannel != null && notificationChannel.getImportance() == 0;
    }

    @Override // com.google.android.gms.ads.internal.util.zzz
    public final Intent zzi(Activity activity) {
        Intent intent = new Intent();
        intent.setAction("android.settings.APP_NOTIFICATION_SETTINGS");
        intent.putExtra("android.provider.extra.APP_PACKAGE", activity.getPackageName());
        return intent;
    }
}
