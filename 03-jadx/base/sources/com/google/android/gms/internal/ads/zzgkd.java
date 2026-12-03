package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.google.android.gms.common.util.Hex;
import java.io.File;
import java.util.HashSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgkd {
    final File zza;
    private final File zzb;
    private final SharedPreferences zzc;
    private final zzilo zzd;
    private final zzgph zze;

    zzgkd(Context context, SharedPreferences sharedPreferences, zzilo zziloVar, zzgph zzgphVar) {
        this.zzc = sharedPreferences;
        File dir = context.getDir("pccache2", 0);
        zzfxs.zzd(dir, false);
        this.zzb = dir;
        File dir2 = context.getDir("tmppccache2", 0);
        zzfxs.zzd(dir2, true);
        this.zza = dir2;
        this.zzd = zziloVar;
        this.zze = zzgphVar;
    }

    private final File zzd() {
        File file = new File(this.zzb, Integer.toString(((zzbcy) this.zzd.zzb()).zza()));
        if (!file.exists()) {
            file.mkdir();
        }
        return file;
    }

    private final String zze() {
        int iZza = ((zzbcy) this.zzd.zzb()).zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 6);
        sb.append("FBAMTD");
        sb.append(iZza);
        return sb.toString();
    }

    private final String zzf() {
        int iZza = ((zzbcy) this.zzd.zzb()).zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 6);
        sb.append("LATMTD");
        sb.append(iZza);
        return sb.toString();
    }

    public final boolean zza(zzgeu zzgeuVar, byte[] bArr, byte[] bArr2) {
        boolean z;
        String strZza = zzgeuVar.zza().zza();
        if (!TextUtils.isEmpty(strZza) && bArr2.length != 0) {
            File file = this.zza;
            zzfxs.zze(file);
            file.mkdirs();
            File fileZzc = zzfxs.zzc(strZza, file);
            fileZzc.getClass();
            fileZzc.mkdirs();
            File fileZza = zzfxs.zza(strZza, "pcam.jar", file);
            fileZza.getClass();
            if (bArr == null || bArr.length <= 0 || zzfxs.zzb(fileZza, bArr)) {
                File fileZza2 = zzfxs.zza(strZza, "pcbc", file);
                fileZza2.getClass();
                if (zzfxs.zzb(fileZza2, bArr2)) {
                    String strZza2 = zzgeuVar.zza().zza();
                    if (TextUtils.isEmpty(strZza2)) {
                        z = false;
                    } else {
                        File fileZza3 = zzfxs.zza(strZza2, "pcam.jar", file);
                        fileZza3.getClass();
                        File fileZza4 = zzfxs.zza(strZza2, "pcbc", file);
                        fileZza4.getClass();
                        File fileZza5 = zzfxs.zza(strZza2, "pcam.jar", zzd());
                        fileZza5.getClass();
                        File fileZza6 = zzfxs.zza(strZza2, "pcbc", zzd());
                        fileZza6.getClass();
                        if (fileZza3.exists() && !fileZza3.renameTo(fileZza5)) {
                            this.zze.zzb(15318);
                        } else if (fileZza4.exists() && fileZza4.renameTo(fileZza6)) {
                            zzgeu zzgeuVarZzc = zzc(1);
                            SharedPreferences.Editor editorEdit = this.zzc.edit();
                            if (zzgeuVarZzc != null && !zzgeuVar.zza().zza().equals(zzgeuVarZzc.zza().zza())) {
                                editorEdit.putString(zze(), Hex.bytesToStringLowercase(zzgeuVarZzc.zzaN()));
                            }
                            editorEdit.putString(zzf(), Hex.bytesToStringLowercase(zzgeuVar.zzaN()));
                            if (editorEdit.commit()) {
                                z = true;
                            } else {
                                this.zze.zzb(15320);
                            }
                        } else {
                            this.zze.zzb(15319);
                        }
                        z = false;
                    }
                    HashSet hashSet = new HashSet();
                    zzgeu zzgeuVarZzc2 = zzc(1);
                    if (zzgeuVarZzc2 != null) {
                        hashSet.add(zzgeuVarZzc2.zza().zza());
                    }
                    zzgeu zzgeuVarZzc3 = zzc(2);
                    if (zzgeuVarZzc3 != null) {
                        hashSet.add(zzgeuVarZzc3.zza().zza());
                    }
                    File[] fileArrListFiles = zzd().listFiles();
                    if (fileArrListFiles != null) {
                        for (File file2 : fileArrListFiles) {
                            String name = file2.getName();
                            if (!hashSet.contains(name)) {
                                File fileZzc2 = zzfxs.zzc(name, zzd());
                                fileZzc2.getClass();
                                zzfxs.zze(fileZzc2);
                            }
                        }
                    }
                    return z;
                }
            }
        }
        this.zze.zzb(15316);
        return false;
    }

    public final zzfxq zzb(int i) {
        zzgeu zzgeuVarZzc = zzc(1);
        if (zzgeuVarZzc == null) {
            this.zze.zzb(15315);
            return null;
        }
        String strZza = zzgeuVarZzc.zza().zza();
        File fileZza = zzfxs.zza(strZza, "pcam.jar", zzd());
        fileZza.getClass();
        if (!fileZza.exists()) {
            fileZza = zzfxs.zza(strZza, "pcam", zzd());
            fileZza.getClass();
        }
        File fileZza2 = zzfxs.zza(strZza, "pcopt", zzd());
        fileZza2.getClass();
        File fileZza3 = zzfxs.zza(strZza, "pcbc", zzd());
        fileZza3.getClass();
        return new zzfxq(zzgeuVarZzc.zza(), fileZza, fileZza3, fileZza2);
    }

    public final zzgeu zzc(int i) {
        String string = i == 1 ? this.zzc.getString(zzf(), null) : this.zzc.getString(zze(), null);
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        try {
            byte[] bArrStringToBytes = Hex.stringToBytes(string);
            zzibz zzibzVar = zzibz.zza;
            zzgeu zzgeuVarZzd = zzgeu.zzd(zzibz.zzs(bArrStringToBytes, 0, bArrStringToBytes.length));
            String strZza = zzgeuVarZzd.zza().zza();
            File fileZza = zzfxs.zza(strZza, "pcam.jar", zzd());
            if (fileZza == null) {
                throw null;
            }
            File file = fileZza;
            if (!fileZza.exists()) {
                fileZza = zzfxs.zza(strZza, "pcam", zzd());
                if (fileZza == null) {
                    throw null;
                }
                File file2 = fileZza;
            }
            File fileZza2 = zzfxs.zza(strZza, "pcbc", zzd());
            if (fileZza2 == null) {
                throw null;
            }
            File file3 = fileZza2;
            if (fileZza.exists() && fileZza2.exists()) {
                return zzgeuVarZzd;
            }
            return null;
        } catch (zzids unused) {
            this.zze.zzb(15317);
        }
    }
}
