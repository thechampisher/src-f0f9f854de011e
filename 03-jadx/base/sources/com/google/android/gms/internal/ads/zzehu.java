package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import com.google.common.net.HttpHeaders;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPOutputStream;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzehu implements zzfnp {
    private static final Pattern zzd = Pattern.compile("([^;]+=[^;]+)(;\\s|$)", 2);
    private final String zza;
    private final zzfoz zzb;
    private final zzfpj zzc;

    public zzehu(String str, zzfpj zzfpjVar, zzfoz zzfozVar) {
        this.zza = str;
        this.zzc = zzfpjVar;
        this.zzb = zzfozVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfnp
    public final /* bridge */ /* synthetic */ Object zza(Object obj) throws Exception {
        zzedi zzediVar;
        String strJoin;
        byte[] bArr;
        JSONObject jSONObjectZza;
        String strConcat;
        zzeht zzehtVar = (zzeht) obj;
        int iOptInt = zzehtVar.zza().optInt("http_timeout_millis", 60000);
        zzcak zzcakVarZzb = zzehtVar.zzb();
        if (zzcakVarZzb.zza() != -2) {
            if (zzcakVarZzb.zza() == 1) {
                if (zzcakVarZzb.zzb() != null) {
                    strJoin = TextUtils.join(", ", zzcakVarZzb.zzb());
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzf(strJoin);
                } else {
                    strJoin = "";
                }
                String.valueOf(strJoin);
                zzediVar = new zzedi(2, "Error building request URL: ".concat(String.valueOf(strJoin)));
            } else {
                zzediVar = new zzedi(1);
            }
            zzfpj zzfpjVar = this.zzc;
            zzfoz zzfozVar = this.zzb;
            zzfozVar.zzj(zzediVar);
            zzfozVar.zzd(false);
            zzfpjVar.zza(zzfozVar);
            throw zzediVar;
        }
        HashMap map = new HashMap();
        if (zzehtVar.zzb().zzg()) {
            String str = this.zza;
            if (!TextUtils.isEmpty(str)) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbA)).booleanValue()) {
                    if (TextUtils.isEmpty(str)) {
                        strConcat = "";
                    } else {
                        Matcher matcher = zzd.matcher(str);
                        strConcat = "";
                        while (matcher.find()) {
                            String strGroup = matcher.group(1);
                            if (strGroup != null && (strGroup.toLowerCase(Locale.ROOT).startsWith("id=") || strGroup.toLowerCase(Locale.ROOT).startsWith("ide="))) {
                                if (!TextUtils.isEmpty(strConcat)) {
                                    strConcat = strConcat.concat("; ");
                                }
                                strConcat = strConcat.concat(strGroup);
                            }
                        }
                    }
                    if (!TextUtils.isEmpty(strConcat)) {
                        map.put(HttpHeaders.COOKIE, strConcat);
                    }
                } else {
                    map.put(HttpHeaders.COOKIE, str);
                }
            }
        }
        if (zzehtVar.zzb().zzf() && (jSONObjectZza = zzehtVar.zza()) != null) {
            JSONObject jSONObjectOptJSONObject = jSONObjectZza.optJSONObject("pii");
            if (jSONObjectOptJSONObject != null) {
                if (!TextUtils.isEmpty(jSONObjectOptJSONObject.optString("doritos", ""))) {
                    map.put("x-afma-drt-cookie", jSONObjectOptJSONObject.optString("doritos", ""));
                }
                if (!TextUtils.isEmpty(jSONObjectOptJSONObject.optString("doritos_v2", ""))) {
                    map.put("x-afma-drt-v2-cookie", jSONObjectOptJSONObject.optString("doritos_v2", ""));
                }
            } else {
                com.google.android.gms.ads.internal.util.zze.zza("DSID signal does not exist.");
            }
        }
        byte[] byteArray = new byte[0];
        if (TextUtils.isEmpty(zzehtVar.zzb().zzd())) {
            bArr = byteArray;
        } else {
            byte[] bytes = zzehtVar.zzb().zzd().getBytes(StandardCharsets.UTF_8);
            if (zzehtVar.zzb().zzm()) {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                    try {
                        gZIPOutputStream.write(bytes);
                        gZIPOutputStream.finish();
                        byteArray = byteArrayOutputStream.toByteArray();
                        gZIPOutputStream.close();
                    } catch (Throwable th) {
                        try {
                            gZIPOutputStream.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                } catch (IOException e) {
                    com.google.android.gms.ads.internal.util.zze.zzb("gzip compression failed, sending uncompressed.", e);
                    com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "PrepareRequestFunction.apply");
                    byteArray = null;
                }
                if (byteArray != null) {
                    map.put("Content-Encoding", "gzip");
                    bArr = byteArray;
                }
            }
            bArr = bytes;
        }
        String strZzl = !TextUtils.isEmpty(zzehtVar.zzb().zzl()) ? zzehtVar.zzb().zzl() : "";
        zzfpj zzfpjVar2 = this.zzc;
        zzfoz zzfozVar2 = this.zzb;
        zzfozVar2.zzd(true);
        zzfpjVar2.zza(zzfozVar2);
        return new zzehp(zzehtVar.zzb().zze(), iOptInt, map, bArr, strZzl, zzehtVar.zzb().zzf());
    }
}
