package com.google.android.gms.internal.ads;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Build;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeiz {
    private final zzbgu zza;
    private final Context zzb;
    private final zzeie zzc;
    private final VersionInfoParcel zzd;

    public zzeiz(Context context, VersionInfoParcel versionInfoParcel, zzbgu zzbguVar, zzeie zzeieVar) {
        this.zzb = context;
        this.zzd = versionInfoParcel;
        this.zza = zzbguVar;
        this.zzc = zzeieVar;
    }

    public final void zza(final boolean z) {
        try {
            this.zzc.zza(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzeiy
                @Override // com.google.android.gms.internal.ads.zzfnp
                public final /* synthetic */ Object zza(Object obj) {
                    this.zza.zzb(z, (SQLiteDatabase) obj);
                    return null;
                }
            });
        } catch (Exception e) {
            String message = e.getMessage();
            String.valueOf(message);
            String strValueOf = String.valueOf(message);
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Error in offline signals database startup: ".concat(strValueOf));
        }
    }

    final /* synthetic */ Void zzb(boolean z, SQLiteDatabase sQLiteDatabase) {
        if (z) {
            this.zzb.deleteDatabase("OfflineUpload.db");
        } else {
            ArrayList arrayList = new ArrayList();
            Cursor cursorQuery = sQLiteDatabase.query("offline_signal_contents", new String[]{"serialized_proto_data"}, null, null, null, null, null);
            while (cursorQuery.moveToNext()) {
                try {
                    arrayList.add(zzbha.zzaf.zza.zzk(cursorQuery.getBlob(cursorQuery.getColumnIndexOrThrow("serialized_proto_data"))));
                } catch (zzids e) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzf("Unable to deserialize proto from offline signals database:");
                    com.google.android.gms.ads.internal.util.client.zzo.zzf(e.getMessage());
                }
            }
            cursorQuery.close();
            Context context = this.zzb;
            zzbha.zzaf.zzc zzcVarZzB = zzbha.zzaf.zzB();
            zzcVarZzB.zzB(context.getPackageName());
            zzcVarZzB.zzH(Build.MODEL);
            zzcVarZzB.zzo(zzeit.zzc(sQLiteDatabase, 0));
            zzcVarZzB.zzj(arrayList);
            zzcVarZzB.zzs(zzeit.zzc(sQLiteDatabase, 1));
            zzcVarZzB.zzQ(zzeit.zzc(sQLiteDatabase, 3));
            zzcVarZzB.zzw(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
            zzcVarZzB.zzM(zzeit.zzd(sQLiteDatabase, 2));
            final zzbha.zzaf zzafVarZzbu = zzcVarZzB.zzbu();
            int size = arrayList.size();
            long jZzb = 0;
            for (int i2 = 0; i2 < size; i2++) {
                zzbha.zzaf.zza zzaVar = (zzbha.zzaf.zza) arrayList.get(i2);
                if (zzaVar.zzf() == zzbha.zzq.ENUM_TRUE && zzaVar.zzb() > jZzb) {
                    jZzb = zzaVar.zzb();
                }
            }
            if (jZzb != 0) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("value", Long.valueOf(jZzb));
                sQLiteDatabase.update("offline_signal_statistics", contentValues, "statistic_name = 'last_successful_request_time'", null);
            }
            zzbgu zzbguVar = this.zza;
            zzbguVar.zzb(new zzbgt() { // from class: com.google.android.gms.internal.ads.zzeiw
                @Override // com.google.android.gms.internal.ads.zzbgt
                public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar2) {
                    zzaVar2.zzaf(zzafVarZzbu);
                }
            });
            VersionInfoParcel versionInfoParcel = this.zzd;
            zzbha.zzar.zza zzaVarZzs = zzbha.zzar.zzs();
            zzaVarZzs.zzc(versionInfoParcel.buddyApkVersion);
            zzaVarZzs.zzg(versionInfoParcel.clientJarVersion);
            zzaVarZzs.zzk(true == versionInfoParcel.isClientJar ? 0 : 2);
            final zzbha.zzar zzarVarZzbu = zzaVarZzs.zzbu();
            zzbguVar.zzb(new zzbgt() { // from class: com.google.android.gms.internal.ads.zzeix
                @Override // com.google.android.gms.internal.ads.zzbgt
                public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar2) {
                    zzbha.zzm.zza zzaVarZzcc = zzaVar2.zzG().zzcc();
                    zzaVarZzcc.zzs(zzarVarZzbu);
                    zzaVar2.zzI(zzaVarZzcc);
                }
            });
            zzbguVar.zzc(10004);
            zzeit.zzb(sQLiteDatabase);
        }
        return null;
    }
}
