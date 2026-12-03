package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzicp extends zzico {
    zzicp() {
    }

    @Override // com.google.android.gms.internal.ads.zzico
    final void zza(Object obj) {
        ((zzicz) obj).zza.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzico
    final void zzb(zzigi zzigiVar, Map.Entry entry) throws IOException {
        zzida zzidaVar = (zzida) entry.getKey();
        if (!zzidaVar.zzc) {
            zzigg zziggVar = zzigg.DOUBLE;
            switch (zzidaVar.zzb) {
                case DOUBLE:
                    zzigiVar.zzf(zzidaVar.zza, ((Double) entry.getValue()).doubleValue());
                    break;
                case FLOAT:
                    zzigiVar.zze(zzidaVar.zza, ((Float) entry.getValue()).floatValue());
                    break;
                case INT64:
                    zzigiVar.zzc(zzidaVar.zza, ((Long) entry.getValue()).longValue());
                    break;
                case UINT64:
                    zzigiVar.zzh(zzidaVar.zza, ((Long) entry.getValue()).longValue());
                    break;
                case INT32:
                    zzigiVar.zzi(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case FIXED64:
                    zzigiVar.zzj(zzidaVar.zza, ((Long) entry.getValue()).longValue());
                    break;
                case FIXED32:
                    zzigiVar.zzk(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case BOOL:
                    zzigiVar.zzl(zzidaVar.zza, ((Boolean) entry.getValue()).booleanValue());
                    break;
                case STRING:
                    zzigiVar.zzm(zzidaVar.zza, (String) entry.getValue());
                    break;
                case GROUP:
                    zzigiVar.zzs(zzidaVar.zza, entry.getValue(), zziey.zza().zzb(entry.getValue().getClass()));
                    break;
                case MESSAGE:
                    zzigiVar.zzr(zzidaVar.zza, entry.getValue(), zziey.zza().zzb(entry.getValue().getClass()));
                    break;
                case BYTES:
                    zzigiVar.zzn(zzidaVar.zza, (zzibz) entry.getValue());
                    break;
                case UINT32:
                    zzigiVar.zzo(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case ENUM:
                    zzigiVar.zzi(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case SFIXED32:
                    zzigiVar.zzb(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case SFIXED64:
                    zzigiVar.zzd(zzidaVar.zza, ((Long) entry.getValue()).longValue());
                    break;
                case SINT32:
                    zzigiVar.zzp(zzidaVar.zza, ((Integer) entry.getValue()).intValue());
                    break;
                case SINT64:
                    zzigiVar.zzq(zzidaVar.zza, ((Long) entry.getValue()).longValue());
                    break;
            }
        }
        zzigg zziggVar2 = zzigg.DOUBLE;
        switch (zzidaVar.zzb) {
            case DOUBLE:
                zzifi.zza(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case FLOAT:
                zzifi.zzb(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case INT64:
                zzifi.zzc(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case UINT64:
                zzifi.zzd(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case INT32:
                zzifi.zzh(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case FIXED64:
                zzifi.zzf(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case FIXED32:
                zzifi.zzk(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case BOOL:
                zzifi.zzn(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case STRING:
                zzifi.zzo(zzidaVar.zza, (List) entry.getValue(), zzigiVar);
                break;
            case GROUP:
                List list = (List) entry.getValue();
                if (list != null && !list.isEmpty()) {
                    zzifi.zzr(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zziey.zza().zzb(list.get(0).getClass()));
                    break;
                }
                break;
            case MESSAGE:
                List list2 = (List) entry.getValue();
                if (list2 != null && !list2.isEmpty()) {
                    zzifi.zzq(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zziey.zza().zzb(list2.get(0).getClass()));
                    break;
                }
                break;
            case BYTES:
                zzifi.zzp(zzidaVar.zza, (List) entry.getValue(), zzigiVar);
                break;
            case UINT32:
                zzifi.zzi(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case ENUM:
                zzifi.zzh(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case SFIXED32:
                zzifi.zzl(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case SFIXED64:
                zzifi.zzg(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case SINT32:
                zzifi.zzj(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
            case SINT64:
                zzifi.zze(zzidaVar.zza, (List) entry.getValue(), zzigiVar, zzidaVar.zzd);
                break;
        }
    }
}
