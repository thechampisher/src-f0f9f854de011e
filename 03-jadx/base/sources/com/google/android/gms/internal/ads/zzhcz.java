package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcz implements zzhky {
    private final List zza;
    private final zzhlg zzb;

    @Nullable
    private final zzhcz zzc;

    private zzhcz(List list, zzhlg zzhlgVar) throws GeneralSecurityException {
        this.zza = list;
        this.zzb = zzhlgVar;
        if (zzhjq.zza.zza()) {
            HashSet hashSet = new HashSet();
            Iterator it = list.iterator();
            boolean zZzd = false;
            while (it.hasNext()) {
                zzhcx zzhcxVar = (zzhcx) it.next();
                if (hashSet.contains(Integer.valueOf(zzhcxVar.zzc()))) {
                    int iZzc = zzhcxVar.zzc();
                    StringBuilder sb = new StringBuilder(String.valueOf(iZzc).length() + 121);
                    sb.append("KeyID ");
                    sb.append(iZzc);
                    sb.append(" is duplicated in the keyset, and Tink is configured to reject such keysets with the flag validateKeysetsOnParsing.");
                    throw new GeneralSecurityException(sb.toString());
                }
                hashSet.add(Integer.valueOf(zzhcxVar.zzc()));
                zZzd |= zzhcxVar.zzd();
            }
            if (!zZzd) {
                throw new GeneralSecurityException("Primary key id not found in keyset, and Tink is configured to reject such keysets with the flag validateKeysetsOnParsing.");
            }
        }
        this.zzc = null;
    }

    private zzhcz(List list, zzhlg zzhlgVar, zzhcz zzhczVar) {
        this.zza = list;
        this.zzb = zzhlgVar;
        this.zzc = zzhczVar;
    }

    /* synthetic */ zzhcz(List list, zzhlg zzhlgVar, byte[] bArr) {
        this(list, zzhlgVar);
    }

    static final zzhcz zza(zzhsa zzhsaVar) throws GeneralSecurityException {
        if (zzhsaVar == null || zzhsaVar.zzc() <= 0) {
            throw new GeneralSecurityException("empty keyset");
        }
        return new zzhcz(zzi(zzhsaVar), zzhlg.zza);
    }

    public static final zzhcz zzf(zzhde zzhdeVar) throws GeneralSecurityException {
        zzhcu zzhcuVar = new zzhcu();
        zzhcs zzhcsVar = new zzhcs(zzhdeVar, null);
        zzhcsVar.zzb();
        zzhcsVar.zza();
        zzhcuVar.zza(zzhcsVar);
        return zzhcuVar.zzb();
    }

    static /* synthetic */ zzhcz zzh(final zzhcz zzhczVar) {
        final zzhlg zzhlgVar = zzhczVar.zzb;
        if (zzhlgVar.zza()) {
            return zzhczVar;
        }
        zzhcv zzhcvVar = new zzhcv() { // from class: com.google.android.gms.internal.ads.zzhcy
            @Override // com.google.android.gms.internal.ads.zzhcv
            public final /* synthetic */ void zza(zzhcx zzhcxVar) {
                zzhlq.zza().zzb().zza(this.zza, zzhlgVar, "keyset_handle", "get_key");
            }
        };
        List<zzhcx> list = zzhczVar.zza;
        ArrayList arrayList = new ArrayList(list.size());
        for (zzhcx zzhcxVar : list) {
            arrayList.add(new zzhcx(zzhcxVar.zzf(), zzhcxVar.zzj(), zzhcxVar.zzg(), zzhcxVar.zzh(), zzhcxVar.zzi(), zzhcvVar, null));
        }
        return new zzhcz(arrayList, zzhlgVar, zzhczVar);
    }

    private static List zzi(zzhsa zzhsaVar) throws GeneralSecurityException {
        zzhco zzhldVar;
        boolean z;
        ArrayList arrayList = new ArrayList(zzhsaVar.zzc());
        for (zzhrz zzhrzVar : zzhsaVar.zzb()) {
            int iZzc = zzhrzVar.zzc();
            try {
                zzhmq zzhmqVarZzk = zzk(zzhrzVar);
                zzhlv zzhlvVarZza = zzhlv.zza();
                zzhdi zzhdiVarZza = zzhdi.zza();
                zzhldVar = !zzhlvVarZza.zzf(zzhmqVarZzk) ? new zzhld(zzhmqVarZzk, zzhdiVarZza) : zzhlvVarZza.zzg(zzhmqVarZzk, zzhdiVarZza);
                z = false;
            } catch (GeneralSecurityException e) {
                if (zzhjq.zza.zza()) {
                    throw e;
                }
                zzhldVar = new zzhld(zzk(zzhrzVar), zzhdi.zza());
                z = true;
            }
            if (zzhjq.zza.zza() && !zzl(zzhrzVar.zzk())) {
                throw new GeneralSecurityException("Parsing of a single key failed (wrong status) and Tink is configured via validateKeysetsOnParsing to reject such keysets.");
            }
            boolean z2 = false;
            int iZzk = zzhrzVar.zzk();
            if (iZzc == zzhsaVar.zza()) {
                z2 = true;
            }
            arrayList.add(new zzhcx(zzhldVar, iZzk, iZzc, z2, z, zzhcx.zza, null));
        }
        return Collections.unmodifiableList(arrayList);
    }

    private final zzhcz zzj() {
        zzhcz zzhczVar = this.zzc;
        return zzhczVar == null ? this : zzhczVar;
    }

    private static zzhmq zzk(zzhrz zzhrzVar) throws GeneralSecurityException {
        return zzhmq.zza(zzhrzVar.zzb().zza(), zzhrzVar.zzb().zzb(), zzhrzVar.zzb().zzc(), zzhrzVar.zzd(), zzhrzVar.zzd() == zzhsn.RAW ? null : Integer.valueOf(zzhrzVar.zzc()));
    }

    private static boolean zzl(int i) {
        int i2 = i - 2;
        return i2 == 1 || i2 == 2 || i2 == 3;
    }

    public final String toString() {
        zzhsa zzhsaVarZzb = zzb();
        int i = zzhdl.zza;
        zzhsb zzhsbVarZza = zzhse.zza();
        zzhsbVarZza.zza(zzhsaVarZzb.zza());
        for (zzhrz zzhrzVar : zzhsaVarZzb.zzb()) {
            zzhsc zzhscVarZza = zzhsd.zza();
            zzhscVarZza.zza(zzhrzVar.zzb().zza());
            zzhscVarZza.zzd(zzhrzVar.zzk());
            zzhscVarZza.zzc(zzhrzVar.zzd());
            zzhscVarZza.zzb(zzhrzVar.zzc());
            zzhsbVarZza.zzb((zzhsd) zzhscVarZza.zzbu());
        }
        return ((zzhse) zzhsbVarZza.zzbu()).toString();
    }

    final zzhsa zzb() {
        try {
            zzhrx zzhrxVarZzh = zzhsa.zzh();
            for (zzhcx zzhcxVar : this.zza) {
                zzhco zzhcoVarZza = zzhcxVar.zza();
                int iZzj = zzhcxVar.zzj();
                int iZzc = zzhcxVar.zzc();
                zzhmq zzhmqVar = (zzhmq) zzhlv.zza().zzh(zzhcoVarZza, zzhmq.class, zzhdi.zza());
                Integer numZzb = zzhcoVarZza.zzb();
                if (numZzb != null && numZzb.intValue() != iZzc) {
                    throw new GeneralSecurityException("Wrong ID set for key with ID requirement");
                }
                zzhry zzhryVarZze = zzhrz.zze();
                zzhrp zzhrpVarZzd = zzhrr.zzd();
                zzhrpVarZzd.zza(zzhmqVar.zzg());
                zzhrpVarZzd.zzb(zzhmqVar.zzb());
                zzhrpVarZzd.zzc(zzhmqVar.zzc());
                zzhryVarZze.zzb(zzhrpVarZzd);
                zzhryVarZze.zze(iZzj);
                zzhryVarZze.zzc(iZzc);
                zzhryVarZze.zzd(zzhmqVar.zzd());
                zzhrxVarZzh.zzb((zzhrz) zzhryVarZze.zzbu());
                if (zzhcxVar.zzd()) {
                    zzhrxVarZzh.zza(zzhcxVar.zzc());
                }
            }
            return (zzhsa) zzhrxVarZzh.zzbu();
        } catch (GeneralSecurityException e) {
            throw new zzhnb(e);
        }
    }

    public final zzhcx zzc() {
        for (zzhcx zzhcxVar : this.zza) {
            if (zzhcxVar != null && zzhcxVar.zzd()) {
                if (zzhcxVar.zzb() == zzhcq.zza) {
                    return zzhcxVar;
                }
                throw new IllegalStateException("Keyset has primary which isn't enabled");
            }
        }
        throw new IllegalStateException("Keyset has no valid primary");
    }

    @Override // com.google.android.gms.internal.ads.zzhky
    public final int zzd() {
        return this.zza.size();
    }

    public final zzhcx zze(int i) {
        if (i < 0 || i >= zzd()) {
            int iZzd = zzd();
            StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 34 + String.valueOf(iZzd).length());
            sb.append("Invalid index ");
            sb.append(i);
            sb.append(" for keyset of size ");
            sb.append(iZzd);
            throw new IndexOutOfBoundsException(sb.toString());
        }
        List list = this.zza;
        zzhcx zzhcxVar = (zzhcx) list.get(i);
        if (!zzl(zzhcxVar.zzj())) {
            StringBuilder sb2 = new StringBuilder(String.valueOf(i).length() + 42);
            sb2.append("Keyset-Entry at position ");
            sb2.append(i);
            sb2.append(" has wrong status");
            throw new IllegalStateException(sb2.toString());
        }
        if (!zzhcxVar.zzi()) {
            return (zzhcx) list.get(i);
        }
        StringBuilder sb3 = new StringBuilder(String.valueOf(i).length() + 48);
        sb3.append("Keyset-Entry at position ");
        sb3.append(i);
        sb3.append(" didn't parse correctly");
        throw new IllegalStateException(sb3.toString());
    }

    public final Object zzg(zzhcl zzhclVar, Class cls) throws GeneralSecurityException {
        if (!(zzhclVar instanceof zzhkm)) {
            throw new GeneralSecurityException("Currently only subclasses of InternalConfiguration are accepted");
        }
        zzhkm zzhkmVar = (zzhkm) zzhclVar;
        zzhsa zzhsaVarZzb = zzj().zzb();
        int i = zzhdl.zza;
        int iZza = zzhsaVarZzb.zza();
        boolean z = true;
        int i2 = 0;
        boolean z2 = false;
        for (zzhrz zzhrzVar : zzhsaVarZzb.zzb()) {
            if (zzhrzVar.zzk() == 3) {
                if (!zzhrzVar.zza()) {
                    throw new GeneralSecurityException(String.format("key %d has no key data", Integer.valueOf(zzhrzVar.zzc())));
                }
                if (zzhrzVar.zzd() == zzhsn.UNKNOWN_PREFIX) {
                    throw new GeneralSecurityException(String.format("key %d has unknown prefix", Integer.valueOf(zzhrzVar.zzc())));
                }
                if (zzhrzVar.zzk() == 2) {
                    throw new GeneralSecurityException(String.format("key %d has unknown status", Integer.valueOf(zzhrzVar.zzc())));
                }
                if (zzhrzVar.zzc() == iZza) {
                    if (z2) {
                        throw new GeneralSecurityException("keyset contains multiple primary keys");
                    }
                    z2 = true;
                }
                z &= zzhrzVar.zzb().zzc() == zzhrq.ASYMMETRIC_PUBLIC;
                i2++;
            }
        }
        if (i2 == 0) {
            throw new GeneralSecurityException("keyset must contain at least one ENABLED key");
        }
        if (!z2 && !z) {
            throw new GeneralSecurityException("keyset doesn't contain a valid primary key");
        }
        for (int i3 = 0; i3 < zzd(); i3++) {
            List list = this.zza;
            if (((zzhcx) list.get(i3)).zzi() || !zzl(((zzhcx) list.get(i3)).zzj())) {
                String strZza = zzhsaVarZzb.zzd(i3).zzb().zza();
                StringBuilder sb = new StringBuilder(String.valueOf(i3).length() + 44 + String.valueOf(strZza).length() + 32);
                sb.append("Key parsing of key with index ");
                sb.append(i3);
                sb.append(" and type_url ");
                sb.append(strZza);
                sb.append(" failed, unable to get primitive");
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhkmVar.zza(zzj(), this.zzb, cls);
    }
}
