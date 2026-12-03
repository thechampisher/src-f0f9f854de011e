package com.google.android.gms.internal.ads;

import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeip implements zzhas {
    final /* synthetic */ boolean zza;
    final /* synthetic */ zzeiq zzb;

    zzeip(zzeiq zzeiqVar, boolean z) {
        this.zza = z;
        Objects.requireNonNull(zzeiqVar);
        this.zzb = zzeiqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzf("Failed to get signals bundle");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:21:0x0058  */
    /* JADX WARN: Code duplicated, block: B:24:0x0066  */
    /* JADX WARN: Code duplicated, block: B:26:0x006e  */
    /* JADX WARN: Code duplicated, block: B:27:0x0071  */
    /* JADX WARN: Code duplicated, block: B:29:0x0079  */
    /* JADX WARN: Code duplicated, block: B:30:0x007c  */
    /* JADX WARN: Code duplicated, block: B:32:0x0084  */
    /* JADX WARN: Code duplicated, block: B:33:0x0087  */
    /* JADX WARN: Code duplicated, block: B:35:0x008f  */
    /* JADX WARN: Code duplicated, block: B:36:0x0092  */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        List listUnmodifiableList;
        List listAsList;
        final ArrayList arrayList;
        Iterator it;
        zzbha.zzd.zza zzaVar;
        zzeiq zzeiqVar = this.zzb;
        Bundle bundle = (Bundle) obj;
        if (zzeiqVar.zzf()) {
            return;
        }
        Object obj2 = bundle.get("ad_types");
        if (!(obj2 instanceof List)) {
            if (obj2 instanceof String[]) {
                listAsList = Arrays.asList((String[]) obj2);
            } else {
                listUnmodifiableList = Collections.EMPTY_LIST;
            }
            arrayList = new ArrayList();
            it = listUnmodifiableList.iterator();
            while (it.hasNext()) {
                switch ((String) it.next()) {
                    case "banner":
                        zzaVar = zzbha.zzd.zza.BANNER;
                        break;
                    case "native":
                        zzaVar = zzbha.zzd.zza.NATIVE_APP_INSTALL;
                        break;
                    case "rewarded":
                        zzaVar = zzbha.zzd.zza.REWARD_BASED_VIDEO_AD;
                        break;
                    case "interstitial":
                        zzaVar = zzbha.zzd.zza.INTERSTITIAL;
                        break;
                    default:
                        zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                        break;
                }
                arrayList.add(zzaVar);
            }
            final zzbha.zzaf.zzd zzdVarZze = zzeiq.zze(bundle);
            final zzbha.zzab zzabVarZzb = zzeiqVar.zzb(bundle);
            final boolean z = this.zza;
            zzeiqVar.zza.zza(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzeio
                @Override // com.google.android.gms.internal.ads.zzfnp
                public final /* synthetic */ Object zza(Object obj3) {
                    zzeiq zzeiqVar2 = this.zza.zzb;
                    SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj3;
                    if (zzeiqVar2.zzf()) {
                        return null;
                    }
                    zzbha.zzaf.zzd zzdVar = zzdVarZze;
                    zzbha.zzab zzabVar = zzabVarZzb;
                    ArrayList arrayList2 = arrayList;
                    boolean z2 = z;
                    byte[] bArrZzc = zzeiqVar2.zzc(z2, arrayList2, zzabVar, zzdVar);
                    zzeit.zzf(sQLiteDatabase, z2, true);
                    zzeit.zze(sQLiteDatabase, zzeiqVar2.zzd().zzb(), bArrZzc);
                    return null;
                }
            });
        }
        listAsList = (List) obj2;
        ArrayList arrayList2 = new ArrayList(listAsList.size());
        for (Object obj3 : listAsList) {
            if (obj3 instanceof String) {
                arrayList2.add((String) obj3);
            }
        }
        listUnmodifiableList = Collections.unmodifiableList(arrayList2);
        arrayList = new ArrayList();
        it = listUnmodifiableList.iterator();
        while (it.hasNext()) {
            switch ((String) it.next()) {
                case -1396342996:
                    if (!r2.equals("banner")) {
                        zzaVar = zzbha.zzd.zza.BANNER;
                    } else {
                        zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                    }
                    break;
                case -1052618729:
                    if (!r2.equals("native")) {
                        zzaVar = zzbha.zzd.zza.NATIVE_APP_INSTALL;
                    } else {
                        zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                    }
                    break;
                case -239580146:
                    if (!r2.equals("rewarded")) {
                        zzaVar = zzbha.zzd.zza.REWARD_BASED_VIDEO_AD;
                    } else {
                        zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                    }
                    break;
                case 604727084:
                    if (!r2.equals("interstitial")) {
                        zzaVar = zzbha.zzd.zza.INTERSTITIAL;
                    } else {
                        zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                    }
                    break;
                default:
                    zzaVar = zzbha.zzd.zza.AD_FORMAT_TYPE_UNSPECIFIED;
                    break;
            }
            arrayList.add(zzaVar);
        }
        final zzbha.zzaf.zzd zzdVarZze2 = zzeiq.zze(bundle);
        final zzbha.zzab zzabVarZzb2 = zzeiqVar.zzb(bundle);
        final boolean z2 = this.zza;
        zzeiqVar.zza.zza(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzeio
            @Override // com.google.android.gms.internal.ads.zzfnp
            public final /* synthetic */ Object zza(Object obj4) {
                zzeiq zzeiqVar2 = this.zza.zzb;
                SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj4;
                if (zzeiqVar2.zzf()) {
                    return null;
                }
                zzbha.zzaf.zzd zzdVar = zzdVarZze2;
                zzbha.zzab zzabVar = zzabVarZzb2;
                ArrayList arrayList3 = arrayList;
                boolean z3 = z2;
                byte[] bArrZzc = zzeiqVar2.zzc(z3, arrayList3, zzabVar, zzdVar);
                zzeit.zzf(sQLiteDatabase, z3, true);
                zzeit.zze(sQLiteDatabase, zzeiqVar2.zzd().zzb(), bArrZzc);
                return null;
            }
        });
    }
}
