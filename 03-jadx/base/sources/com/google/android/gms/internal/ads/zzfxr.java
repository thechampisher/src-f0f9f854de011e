package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.google.android.gms.common.util.Hex;
import java.io.File;
import java.util.HashSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfxr {
    final File zza;
    private final File zzb;
    private final SharedPreferences zzc;
    private final zzbcy zzd;

    public zzfxr(Context context, zzbcy zzbcyVar) {
        this.zzc = context.getSharedPreferences("pcvmspf", 0);
        File dir = context.getDir("pccache", 0);
        zzfxs.zzd(dir, false);
        this.zzb = dir;
        File dir2 = context.getDir("tmppccache", 0);
        zzfxs.zzd(dir2, true);
        this.zza = dir2;
        this.zzd = zzbcyVar;
    }

    private final File zzd() {
        File file = new File(this.zzb, Integer.toString(this.zzd.zza()));
        if (!file.exists()) {
            file.mkdir();
        }
        return file;
    }

    private final String zze() {
        int iZza = this.zzd.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 6);
        sb.append("FBAMTD");
        sb.append(iZza);
        return sb.toString();
    }

    private final String zzf() {
        int iZza = this.zzd.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 6);
        sb.append("LATMTD");
        sb.append(iZza);
        return sb.toString();
    }

    /* JADX WARN: Code duplicated, block: B:24:0x007c  */
    public final boolean zza(zzbda zzbdaVar, zzfxx zzfxxVar) {
        boolean z;
        String strZza = zzbdaVar.zza().zza();
        byte[] bArrZzz = zzbdaVar.zzb().zzz();
        byte[] bArrZzz2 = zzbdaVar.zzc().zzz();
        if (!TextUtils.isEmpty(strZza) && bArrZzz2 != null && bArrZzz2.length != 0) {
            File file = this.zza;
            zzfxs.zze(file);
            file.mkdirs();
            zzfxs.zzc(strZza, file).mkdirs();
            File fileZza = zzfxs.zza(strZza, "pcam.jar", file);
            if ((bArrZzz == null || bArrZzz.length <= 0 || zzfxs.zzb(fileZza, bArrZzz)) && zzfxs.zzb(zzfxs.zza(strZza, "pcbc", file), bArrZzz2)) {
                File fileZza2 = zzfxs.zza(zzbdaVar.zza().zza(), "pcam.jar", file);
                if (fileZza2.exists() && zzfxxVar != null && !zzfxxVar.zza(fileZza2)) {
                    return false;
                }
                String strZza2 = zzbdaVar.zza().zza();
                if (TextUtils.isEmpty(strZza2)) {
                    z = false;
                } else {
                    File fileZza3 = zzfxs.zza(strZza2, "pcam.jar", file);
                    File fileZza4 = zzfxs.zza(strZza2, "pcbc", file);
                    File fileZza5 = zzfxs.zza(strZza2, "pcam.jar", zzd());
                    File fileZza6 = zzfxs.zza(strZza2, "pcbc", zzd());
                    if ((!fileZza3.exists() || fileZza3.renameTo(fileZza5)) && fileZza4.exists() && fileZza4.renameTo(fileZza6)) {
                        zzbdf zzbdfVarZzi = zzbdg.zzi();
                        zzbdfVarZzi.zza(zzbdaVar.zza().zza());
                        zzbdfVarZzi.zzb(zzbdaVar.zza().zzb());
                        zzbdfVarZzi.zzd(zzbdaVar.zza().zzd());
                        zzbdfVarZzi.zze(zzbdaVar.zza().zze());
                        zzbdfVarZzi.zzc(zzbdaVar.zza().zzc());
                        zzbdg zzbdgVar = (zzbdg) zzbdfVarZzi.zzbu();
                        zzbdg zzbdgVarZzc = zzc(1);
                        SharedPreferences.Editor editorEdit = this.zzc.edit();
                        if (zzbdgVarZzc != null && !zzbdgVar.zza().equals(zzbdgVarZzc.zza())) {
                            editorEdit.putString(zze(), Hex.bytesToStringLowercase(zzbdgVarZzc.zzaN()));
                        }
                        editorEdit.putString(zzf(), Hex.bytesToStringLowercase(zzbdgVar.zzaN()));
                        if (editorEdit.commit()) {
                            z = true;
                        } else {
                            z = false;
                        }
                    } else {
                        z = false;
                    }
                }
                HashSet hashSet = new HashSet();
                zzbdg zzbdgVarZzc2 = zzc(1);
                if (zzbdgVarZzc2 != null) {
                    hashSet.add(zzbdgVarZzc2.zza());
                }
                zzbdg zzbdgVarZzc3 = zzc(2);
                if (zzbdgVarZzc3 != null) {
                    hashSet.add(zzbdgVarZzc3.zza());
                }
                for (File file2 : zzd().listFiles()) {
                    String name = file2.getName();
                    if (!hashSet.contains(name)) {
                        zzfxs.zze(zzfxs.zzc(name, zzd()));
                    }
                }
                return z;
            }
        }
        return false;
    }

    public final zzfxq zzb(int i) {
        zzbdg zzbdgVarZzc = zzc(1);
        if (zzbdgVarZzc == null) {
            return null;
        }
        String strZza = zzbdgVarZzc.zza();
        File fileZza = zzfxs.zza(strZza, "pcam.jar", zzd());
        if (!fileZza.exists()) {
            fileZza = zzfxs.zza(strZza, "pcam", zzd());
        }
        return new zzfxq(zzbdgVarZzc, fileZza, zzfxs.zza(strZza, "pcbc", zzd()), zzfxs.zza(strZza, "pcopt", zzd()));
    }

    final zzbdg zzc(int i) {
        String string = i == 1 ? this.zzc.getString(zzf(), null) : this.zzc.getString(zze(), null);
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        try {
            byte[] bArrStringToBytes = Hex.stringToBytes(string);
            zzibz zzibzVar = zzibz.zza;
            zzbdg zzbdgVarZzg = zzbdg.zzg(zzibz.zzs(bArrStringToBytes, 0, bArrStringToBytes.length));
            String strZza = zzbdgVarZzg.zza();
            File fileZza = zzfxs.zza(strZza, "pcam.jar", zzd());
            if (!fileZza.exists()) {
                fileZza = zzfxs.zza(strZza, "pcam", zzd());
            }
            File fileZza2 = zzfxs.zza(strZza, "pcbc", zzd());
            if (fileZza.exists() && fileZza2.exists()) {
                return zzbdgVarZzg;
            }
            return null;
        } catch (zzids unused) {
        }
    }
}
