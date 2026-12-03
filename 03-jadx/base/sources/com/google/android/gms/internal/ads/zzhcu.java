package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcu {
    private final List zza = new ArrayList();
    private final zzhlg zzb = zzhlg.zza;
    private boolean zzc = false;

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzd, reason: merged with bridge method [inline-methods] */
    public final void zzc() {
        Iterator it = this.zza.iterator();
        while (it.hasNext()) {
            ((zzhcs) it.next()).zzd(false);
        }
    }

    public final zzhcu zza(zzhcs zzhcsVar) {
        if (zzhcsVar.zzh() != null) {
            throw new IllegalStateException("Entry has already been added to a KeysetHandle.Builder");
        }
        if (zzhcsVar.zzc()) {
            zzc();
        }
        zzhcsVar.zzi(this);
        this.zza.add(zzhcsVar);
        return this;
    }

    public final zzhcz zzb() throws GeneralSecurityException {
        int i;
        if (this.zzc) {
            throw new GeneralSecurityException("KeysetHandle.Builder#build must only be called once");
        }
        this.zzc = true;
        List<zzhcs> list = this.zza;
        ArrayList arrayList = new ArrayList(list.size());
        int i2 = 0;
        while (i2 < list.size() - 1) {
            int i3 = i2 + 1;
            if (((zzhcs) list.get(i2)).zzg() == zzhct.zza && ((zzhcs) list.get(i3)).zzg() != zzhct.zza) {
                throw new GeneralSecurityException("Entries with 'withRandomId()' may only be followed by other entries with 'withRandomId()'.");
            }
            i2 = i3;
        }
        HashSet hashSet = new HashSet();
        byte[] bArr = null;
        Integer num = null;
        for (zzhcs zzhcsVar : list) {
            zzhcsVar.zze();
            if (zzhcsVar.zzg() == null) {
                throw new GeneralSecurityException("No ID was set (with withFixedId or withRandomId)");
            }
            int i4 = 3;
            if (zzhcsVar.zzg() == zzhct.zza) {
                int i5 = 0;
                while (true) {
                    if (i5 != 0 && !hashSet.contains(Integer.valueOf(i5))) {
                        break;
                    }
                    int i6 = zzhnc.zza;
                    i5 = 0;
                    while (i5 == 0) {
                        byte[] bArrZza = zzhmt.zza(4);
                        i5 = (bArrZza[3] & 255) | ((bArrZza[0] & 255) << 24) | ((bArrZza[1] & 255) << 16) | ((bArrZza[2] & 255) << 8);
                    }
                }
                i = i5;
            } else {
                zzhcsVar.zzg();
                i = 0;
            }
            Integer numValueOf = Integer.valueOf(i);
            if (hashSet.contains(numValueOf)) {
                int i7 = i;
                StringBuilder sb = new StringBuilder(String.valueOf(i7).length() + 31);
                sb.append("Id ");
                sb.append(i7);
                sb.append(" is used twice in the keyset");
                throw new GeneralSecurityException(sb.toString());
            }
            hashSet.add(numValueOf);
            zzhco zzhcoVarZzc = zzhlm.zza().zzc(zzhcsVar.zzf(), true != zzhcsVar.zzf().zza() ? null : numValueOf);
            zzhcq zzhcqVarZze = zzhcsVar.zze();
            zzhcq zzhcqVar = zzhcq.zza;
            if (!zzhcqVar.equals(zzhcqVarZze)) {
                if (zzhcq.zzb.equals(zzhcqVarZze)) {
                    i4 = 4;
                } else {
                    if (!zzhcq.zzc.equals(zzhcqVarZze)) {
                        throw new IllegalStateException("Unknown key status");
                    }
                    i4 = 5;
                }
            }
            zzhcx zzhcxVar = new zzhcx(zzhcoVarZzc, i4, i, zzhcsVar.zzc(), false, zzhcx.zza, null);
            if (zzhcsVar.zzc()) {
                if (num != null) {
                    throw new GeneralSecurityException("Two primaries were set");
                }
                if (zzhcsVar.zze() != zzhcqVar) {
                    throw new GeneralSecurityException("Primary key is not enabled");
                }
                num = numValueOf;
            }
            arrayList.add(zzhcxVar);
        }
        if (num != null) {
            return zzhcz.zzh(new zzhcz(arrayList, this.zzb, bArr));
        }
        throw new GeneralSecurityException("No primary was set");
    }
}
