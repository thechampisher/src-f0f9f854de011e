package com.google.android.gms.internal.ads;

import androidx.collection.SieveCacheKt;
import androidx.core.app.NotificationCompat;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcn implements zzhda {
    private static final Charset zza = Charset.forName("UTF-8");
    private final InputStream zzb;

    private zzhcn(InputStream inputStream) {
        this.zzb = inputStream;
    }

    public static zzhcn zza(String str) {
        return new zzhcn(new ByteArrayInputStream(str.getBytes(zza)));
    }

    private static int zzc(zziaf zziafVar) throws IOException {
        if (!(zziafVar instanceof zziaj)) {
            throw new IOException("invalid key id: not a JSON primitive");
        }
        if (!zziafVar.zzg().zzc()) {
            throw new IOException("invalid key id: not a JSON number");
        }
        try {
            long jZzc = zzhkp.zzc(zziafVar.zzg().zzh());
            if (jZzc > 4294967295L || jZzc < SieveCacheKt.NodeMetaAndPreviousMask) {
                throw new IOException("invalid key id");
            }
            return (int) jZzc;
        } catch (NumberFormatException e) {
            throw new IOException(e);
        }
    }

    /* JADX WARN: Code duplicated, block: B:130:0x01e2 A[DONT_GENERATE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:131:0x01e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:132:0x01e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:133:0x01e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x01e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:135:0x01da A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0103  */
    /* JADX WARN: Code duplicated, block: B:50:0x010b A[Catch: all -> 0x0238, IllegalStateException -> 0x023a, zziai | IllegalStateException -> 0x023c, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0238, blocks: (B:3:0x0014, B:4:0x0023, B:6:0x002d, B:7:0x0033, B:9:0x004a, B:11:0x0052, B:13:0x005c, B:15:0x0066, B:17:0x0072, B:19:0x0078, B:21:0x0086, B:23:0x008c, B:25:0x0092, B:27:0x0098, B:29:0x00a0, B:45:0x00e2, B:50:0x010b, B:63:0x012e, B:65:0x013b, B:67:0x0141, B:69:0x0147, B:74:0x0188, B:87:0x01ab, B:78:0x0193, B:82:0x019e, B:86:0x01a9, B:88:0x01c9, B:89:0x01d9, B:90:0x01da, B:91:0x01e1, B:54:0x0116, B:58:0x0121, B:62:0x012c, B:92:0x01e2, B:93:0x01f2, B:94:0x01f3, B:95:0x0203, B:96:0x0204, B:97:0x020b, B:98:0x020c, B:99:0x0213, B:100:0x0214, B:103:0x0220, B:104:0x0227, B:105:0x0228, B:106:0x022f, B:107:0x0230, B:108:0x0237, B:114:0x023d, B:115:0x0242), top: B:118:0x0014 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x010e  */
    /* JADX WARN: Code duplicated, block: B:54:0x0116 A[Catch: all -> 0x0238, IllegalStateException -> 0x023a, zziai | IllegalStateException -> 0x023c, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0238, blocks: (B:3:0x0014, B:4:0x0023, B:6:0x002d, B:7:0x0033, B:9:0x004a, B:11:0x0052, B:13:0x005c, B:15:0x0066, B:17:0x0072, B:19:0x0078, B:21:0x0086, B:23:0x008c, B:25:0x0092, B:27:0x0098, B:29:0x00a0, B:45:0x00e2, B:50:0x010b, B:63:0x012e, B:65:0x013b, B:67:0x0141, B:69:0x0147, B:74:0x0188, B:87:0x01ab, B:78:0x0193, B:82:0x019e, B:86:0x01a9, B:88:0x01c9, B:89:0x01d9, B:90:0x01da, B:91:0x01e1, B:54:0x0116, B:58:0x0121, B:62:0x012c, B:92:0x01e2, B:93:0x01f2, B:94:0x01f3, B:95:0x0203, B:96:0x0204, B:97:0x020b, B:98:0x020c, B:99:0x0213, B:100:0x0214, B:103:0x0220, B:104:0x0227, B:105:0x0228, B:106:0x022f, B:107:0x0230, B:108:0x0237, B:114:0x023d, B:115:0x0242), top: B:118:0x0014 }] */
    /* JADX WARN: Code duplicated, block: B:56:0x0119  */
    /* JADX WARN: Code duplicated, block: B:58:0x0121 A[Catch: all -> 0x0238, IllegalStateException -> 0x023a, zziai | IllegalStateException -> 0x023c, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0238, blocks: (B:3:0x0014, B:4:0x0023, B:6:0x002d, B:7:0x0033, B:9:0x004a, B:11:0x0052, B:13:0x005c, B:15:0x0066, B:17:0x0072, B:19:0x0078, B:21:0x0086, B:23:0x008c, B:25:0x0092, B:27:0x0098, B:29:0x00a0, B:45:0x00e2, B:50:0x010b, B:63:0x012e, B:65:0x013b, B:67:0x0141, B:69:0x0147, B:74:0x0188, B:87:0x01ab, B:78:0x0193, B:82:0x019e, B:86:0x01a9, B:88:0x01c9, B:89:0x01d9, B:90:0x01da, B:91:0x01e1, B:54:0x0116, B:58:0x0121, B:62:0x012c, B:92:0x01e2, B:93:0x01f2, B:94:0x01f3, B:95:0x0203, B:96:0x0204, B:97:0x020b, B:98:0x020c, B:99:0x0213, B:100:0x0214, B:103:0x0220, B:104:0x0227, B:105:0x0228, B:106:0x022f, B:107:0x0230, B:108:0x0237, B:114:0x023d, B:115:0x0242), top: B:118:0x0014 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x0124  */
    /* JADX WARN: Code duplicated, block: B:62:0x012c A[Catch: all -> 0x0238, IllegalStateException -> 0x023a, zziai | IllegalStateException -> 0x023c, TRY_ENTER, TryCatch #1 {all -> 0x0238, blocks: (B:3:0x0014, B:4:0x0023, B:6:0x002d, B:7:0x0033, B:9:0x004a, B:11:0x0052, B:13:0x005c, B:15:0x0066, B:17:0x0072, B:19:0x0078, B:21:0x0086, B:23:0x008c, B:25:0x0092, B:27:0x0098, B:29:0x00a0, B:45:0x00e2, B:50:0x010b, B:63:0x012e, B:65:0x013b, B:67:0x0141, B:69:0x0147, B:74:0x0188, B:87:0x01ab, B:78:0x0193, B:82:0x019e, B:86:0x01a9, B:88:0x01c9, B:89:0x01d9, B:90:0x01da, B:91:0x01e1, B:54:0x0116, B:58:0x0121, B:62:0x012c, B:92:0x01e2, B:93:0x01f2, B:94:0x01f3, B:95:0x0203, B:96:0x0204, B:97:0x020b, B:98:0x020c, B:99:0x0213, B:100:0x0214, B:103:0x0220, B:104:0x0227, B:105:0x0228, B:106:0x022f, B:107:0x0230, B:108:0x0237, B:114:0x023d, B:115:0x0242), top: B:118:0x0014 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x013b A[Catch: all -> 0x0238, IllegalStateException -> 0x023a, zziai | IllegalStateException -> 0x023c, TryCatch #1 {all -> 0x0238, blocks: (B:3:0x0014, B:4:0x0023, B:6:0x002d, B:7:0x0033, B:9:0x004a, B:11:0x0052, B:13:0x005c, B:15:0x0066, B:17:0x0072, B:19:0x0078, B:21:0x0086, B:23:0x008c, B:25:0x0092, B:27:0x0098, B:29:0x00a0, B:45:0x00e2, B:50:0x010b, B:63:0x012e, B:65:0x013b, B:67:0x0141, B:69:0x0147, B:74:0x0188, B:87:0x01ab, B:78:0x0193, B:82:0x019e, B:86:0x01a9, B:88:0x01c9, B:89:0x01d9, B:90:0x01da, B:91:0x01e1, B:54:0x0116, B:58:0x0121, B:62:0x012c, B:92:0x01e2, B:93:0x01f2, B:94:0x01f3, B:95:0x0203, B:96:0x0204, B:97:0x020b, B:98:0x020c, B:99:0x0213, B:100:0x0214, B:103:0x0220, B:104:0x0227, B:105:0x0228, B:106:0x022f, B:107:0x0230, B:108:0x0237, B:114:0x023d, B:115:0x0242), top: B:118:0x0014 }] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.google.android.gms.internal.ads.zzhda
    public final zzhsa zzb() throws IOException {
        int i;
        String strZzd;
        zzhsn zzhsnVar;
        zziah zziahVarZze;
        zzhrq zzhrqVar;
        String str = NotificationCompat.CATEGORY_STATUS;
        String str2 = "keyData";
        try {
            try {
                InputStream inputStream = this.zzb;
                int i2 = zzhdl.zza;
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[1024];
                while (true) {
                    int i3 = inputStream.read(bArr);
                    InputStream inputStream2 = inputStream;
                    if (i3 == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, i3);
                    inputStream = inputStream2;
                }
                zziah zziahVarZze2 = zzhkp.zzb(new String(byteArrayOutputStream.toByteArray(), zza)).zze();
                if (!zziahVarZze2.zzc("key")) {
                    throw new zziai("invalid keyset: no key");
                }
                zziaf zziafVarZzh = zziahVarZze2.zzh("key");
                if (!(zziafVarZzh instanceof zziae)) {
                    throw new zziai("invalid keyset: key must be an array");
                }
                zziae zziaeVarZzf = zziafVarZzh.zzf();
                if (zziaeVarZzf.zzb() == 0) {
                    throw new zziai("invalid keyset: key is empty");
                }
                zzhrx zzhrxVarZzh = zzhsa.zzh();
                if (zziahVarZze2.zzc("primaryKeyId")) {
                    zzhrxVarZzh.zza(zzc(zziahVarZze2.zzh("primaryKeyId")));
                }
                int i4 = 0;
                while (i4 < zziaeVarZzf.zzb()) {
                    zziah zziahVarZze3 = zziaeVarZzf.zzc(i4).zze();
                    if (!zziahVarZze3.zzc(str2) || !zziahVarZze3.zzc(str) || !zziahVarZze3.zzc("keyId") || !zziahVarZze3.zzc("outputPrefixType")) {
                        throw new zziai("invalid key");
                    }
                    zziaf zziafVarZzh2 = zziahVarZze3.zzh(str2);
                    if (!(zziafVarZzh2 instanceof zziah)) {
                        throw new zziai("invalid key: keyData must be an object");
                    }
                    zzhry zzhryVarZze = zzhrz.zze();
                    String strZzd2 = zziahVarZze3.zzh(str).zzd();
                    String str3 = str;
                    int iHashCode = strZzd2.hashCode();
                    String str4 = str2;
                    if (iHashCode == -891611359) {
                        if (!strZzd2.equals("ENABLED")) {
                            String.valueOf(strZzd2);
                            throw new zziai("unknown status: ".concat(String.valueOf(strZzd2)));
                        }
                        i = 3;
                        zzhryVarZze.zze(i);
                        zzhryVarZze.zzc(zzc(zziahVarZze3.zzh("keyId")));
                        strZzd = zziahVarZze3.zzh("outputPrefixType").zzd();
                        switch (strZzd.hashCode()) {
                            case -2053249079:
                                if (strZzd.equals("LEGACY")) {
                                    zzhsnVar = zzhsn.LEGACY;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 80904:
                                if (strZzd.equals("RAW")) {
                                    zzhsnVar = zzhsn.RAW;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 2575090:
                                if (strZzd.equals("TINK")) {
                                    zzhsnVar = zzhsn.TINK;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 1761684556:
                                if (strZzd.equals("CRUNCHY")) {
                                    zzhsnVar = zzhsn.CRUNCHY;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                        }
                        String.valueOf(strZzd);
                        throw new zziai("unknown output prefix type: ".concat(String.valueOf(strZzd)));
                    }
                    if (iHashCode == 478389753) {
                        if (!strZzd2.equals("DESTROYED")) {
                            String.valueOf(strZzd2);
                            throw new zziai("unknown status: ".concat(String.valueOf(strZzd2)));
                        }
                        i = 5;
                        zzhryVarZze.zze(i);
                        zzhryVarZze.zzc(zzc(zziahVarZze3.zzh("keyId")));
                        strZzd = zziahVarZze3.zzh("outputPrefixType").zzd();
                        switch (strZzd.hashCode()) {
                            case -2053249079:
                                if (strZzd.equals("LEGACY")) {
                                    zzhsnVar = zzhsn.LEGACY;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 80904:
                                if (strZzd.equals("RAW")) {
                                    zzhsnVar = zzhsn.RAW;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 2575090:
                                if (strZzd.equals("TINK")) {
                                    zzhsnVar = zzhsn.TINK;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                            case 1761684556:
                                if (strZzd.equals("CRUNCHY")) {
                                    zzhsnVar = zzhsn.CRUNCHY;
                                    zzhryVarZze.zzd(zzhsnVar);
                                    zziahVarZze = zziafVarZzh2.zze();
                                    if (zziahVarZze.zzc("typeUrl")) {
                                    }
                                    throw new zziai("invalid keyData");
                                }
                                break;
                        }
                        String.valueOf(strZzd);
                        throw new zziai("unknown output prefix type: ".concat(String.valueOf(strZzd)));
                    }
                    if (iHashCode != 1053567612 || !strZzd2.equals("DISABLED")) {
                        String.valueOf(strZzd2);
                        throw new zziai("unknown status: ".concat(String.valueOf(strZzd2)));
                    }
                    i = 4;
                    zzhryVarZze.zze(i);
                    zzhryVarZze.zzc(zzc(zziahVarZze3.zzh("keyId")));
                    strZzd = zziahVarZze3.zzh("outputPrefixType").zzd();
                    switch (strZzd.hashCode()) {
                        case -2053249079:
                            if (strZzd.equals("LEGACY")) {
                                zzhsnVar = zzhsn.LEGACY;
                                zzhryVarZze.zzd(zzhsnVar);
                                zziahVarZze = zziafVarZzh2.zze();
                                if (zziahVarZze.zzc("typeUrl") || !zziahVarZze.zzc("value") || !zziahVarZze.zzc("keyMaterialType")) {
                                    throw new zziai("invalid keyData");
                                }
                                byte[] bArrZza = zzhyj.zza(zziahVarZze.zzh("value").zzd(), 2);
                                zzhrp zzhrpVarZzd = zzhrr.zzd();
                                zzhrpVarZzd.zza(zziahVarZze.zzh("typeUrl").zzd());
                                zzibz zzibzVar = zzibz.zza;
                                zzhrpVarZzd.zzb(zzibz.zzs(bArrZza, 0, bArrZza.length));
                                String strZzd3 = zziahVarZze.zzh("keyMaterialType").zzd();
                                switch (strZzd3.hashCode()) {
                                    case -1881281466:
                                        if (!strZzd3.equals("REMOTE")) {
                                            String.valueOf(strZzd3);
                                            throw new zziai("unknown key material type: ".concat(String.valueOf(strZzd3)));
                                        }
                                        zzhrqVar = zzhrq.REMOTE;
                                        break;
                                        break;
                                    case -1609477353:
                                        if (!strZzd3.equals("SYMMETRIC")) {
                                            String.valueOf(strZzd3);
                                            throw new zziai("unknown key material type: ".concat(String.valueOf(strZzd3)));
                                        }
                                        zzhrqVar = zzhrq.SYMMETRIC;
                                        break;
                                        break;
                                    case 249237018:
                                        if (!strZzd3.equals("ASYMMETRIC_PRIVATE")) {
                                            String.valueOf(strZzd3);
                                            throw new zziai("unknown key material type: ".concat(String.valueOf(strZzd3)));
                                        }
                                        zzhrqVar = zzhrq.ASYMMETRIC_PRIVATE;
                                        break;
                                        break;
                                    case 1534613202:
                                        if (!strZzd3.equals("ASYMMETRIC_PUBLIC")) {
                                            String.valueOf(strZzd3);
                                            throw new zziai("unknown key material type: ".concat(String.valueOf(strZzd3)));
                                        }
                                        zzhrqVar = zzhrq.ASYMMETRIC_PUBLIC;
                                        break;
                                        break;
                                    default:
                                        String.valueOf(strZzd3);
                                        throw new zziai("unknown key material type: ".concat(String.valueOf(strZzd3)));
                                }
                                zzhrpVarZzd.zzc(zzhrqVar);
                                zzhryVarZze.zza((zzhrr) zzhrpVarZzd.zzbu());
                                zzhrxVarZzh.zzb((zzhrz) zzhryVarZze.zzbu());
                                i4++;
                                str = str3;
                                str2 = str4;
                            }
                            break;
                        case 80904:
                            if (strZzd.equals("RAW")) {
                                zzhsnVar = zzhsn.RAW;
                                zzhryVarZze.zzd(zzhsnVar);
                                zziahVarZze = zziafVarZzh2.zze();
                                if (zziahVarZze.zzc("typeUrl")) {
                                }
                                throw new zziai("invalid keyData");
                            }
                            break;
                        case 2575090:
                            if (strZzd.equals("TINK")) {
                                zzhsnVar = zzhsn.TINK;
                                zzhryVarZze.zzd(zzhsnVar);
                                zziahVarZze = zziafVarZzh2.zze();
                                if (zziahVarZze.zzc("typeUrl")) {
                                }
                                throw new zziai("invalid keyData");
                            }
                            break;
                        case 1761684556:
                            if (strZzd.equals("CRUNCHY")) {
                                zzhsnVar = zzhsn.CRUNCHY;
                                zzhryVarZze.zzd(zzhsnVar);
                                zziahVarZze = zziafVarZzh2.zze();
                                if (zziahVarZze.zzc("typeUrl")) {
                                }
                                throw new zziai("invalid keyData");
                            }
                            break;
                    }
                    String.valueOf(strZzd);
                    throw new zziai("unknown output prefix type: ".concat(String.valueOf(strZzd)));
                }
                zzhsa zzhsaVar = (zzhsa) zzhrxVarZzh.zzbu();
                this.zzb.close();
                return zzhsaVar;
            } catch (Throwable th) {
                this.zzb.close();
                throw th;
            }
        } catch (zziai | IllegalStateException e) {
            throw new IOException(e);
        }
    }
}
