package com.google.android.gms.internal.mlkit_translate;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Log;
import com.google.android.gms.common.util.AndroidUtilsLight;
import com.google.android.gms.common.util.Hex;
import com.google.common.net.HttpHeaders;
import com.google.firebase.remoteconfig.RemoteConfigComponent;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Scanner;
import java.util.TimeZone;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvr {
    private static final Pattern zza = Pattern.compile("^[^:]+:([0-9]+):(android|ios|web):([0-9a-f]+)");
    private final Context zzb;
    private final String zzc;
    private final String zzd;
    private final String zze;
    private final zzwb zzf;

    public zzvr(Context context, String str, String str2, String str3, long j, long j2, zzwb zzwbVar) {
        this.zzb = context;
        this.zzc = str;
        this.zzd = str2;
        Matcher matcher = zza.matcher(str);
        this.zze = matcher.matches() ? matcher.group(1) : null;
        this.zzf = zzwbVar;
    }

    final zzvt zza(HttpURLConnection httpURLConnection, String str, String str2, Map map, String str3, Map map2, Date date, String str4, String str5, zzud zzudVar) throws zzwa {
        String strBytesToStringUppercase;
        String str6;
        InputStream errorStream;
        JSONObject jSONObject;
        zzvt zzvtVarZzc;
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setConnectTimeout((int) TimeUnit.SECONDS.toMillis(5L));
        httpURLConnection.setReadTimeout((int) TimeUnit.SECONDS.toMillis(5L));
        JSONArray jSONArray = null;
        httpURLConnection.setRequestProperty(HttpHeaders.IF_NONE_MATCH, null);
        httpURLConnection.setRequestProperty("X-Goog-Api-Key", this.zzd);
        httpURLConnection.setRequestProperty("X-Android-Package", this.zzb.getPackageName());
        try {
            Context context = this.zzb;
            byte[] packageCertificateHashBytes = AndroidUtilsLight.getPackageCertificateHashBytes(context, context.getPackageName());
            if (packageCertificateHashBytes == null) {
                Log.e("MLKitRemoteConfigFetch", "Could not get fingerprint hash for package: " + this.zzb.getPackageName());
                strBytesToStringUppercase = null;
            } else {
                strBytesToStringUppercase = Hex.bytesToStringUppercase(packageCertificateHashBytes, false);
            }
        } catch (PackageManager.NameNotFoundException e) {
            Log.e("MLKitRemoteConfigFetch", "No such package: ".concat(String.valueOf(this.zzb.getPackageName())), e);
        }
        httpURLConnection.setRequestProperty("X-Android-Cert", strBytesToStringUppercase);
        httpURLConnection.setRequestProperty("X-Google-GFE-Can-Retry", "yes");
        httpURLConnection.setRequestProperty("Content-Type", "application/json");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        for (Map.Entry entry : ((zzw) map2).entrySet()) {
            httpURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
        }
        if (Log.isLoggable("MLKitRemoteConfigFetch", 3)) {
            for (Map.Entry<String, List<String>> entry2 : httpURLConnection.getRequestProperties().entrySet()) {
                String key = entry2.getKey();
                if (!zzb.zza(key).contains("api-key") && !zzb.zza(key).contains("android-cert")) {
                    Iterator<String> it = entry2.getValue().iterator();
                    while (it.hasNext()) {
                        Log.d("MLKitRemoteConfigFetch", "HTTP Request Header: " + key + ": " + it.next());
                    }
                }
            }
        }
        HashMap map3 = new HashMap();
        if (str == null) {
            throw new zzvz("Fetch failed: Firebase instance id is null.");
        }
        map3.put(RemoteConfigConstants.RequestFieldKey.INSTANCE_ID, str);
        map3.put(RemoteConfigConstants.RequestFieldKey.INSTANCE_ID_TOKEN, str2);
        map3.put(RemoteConfigConstants.RequestFieldKey.APP_ID, this.zzc);
        Locale locale = this.zzb.getResources().getConfiguration().locale;
        map3.put(RemoteConfigConstants.RequestFieldKey.COUNTRY_CODE, locale.getCountry());
        map3.put(RemoteConfigConstants.RequestFieldKey.LANGUAGE_CODE, locale.toString());
        map3.put(RemoteConfigConstants.RequestFieldKey.PLATFORM_VERSION, Integer.toString(Build.VERSION.SDK_INT));
        map3.put(RemoteConfigConstants.RequestFieldKey.TIME_ZONE, TimeZone.getDefault().getID());
        try {
            PackageInfo packageInfo = this.zzb.getPackageManager().getPackageInfo(this.zzb.getPackageName(), 0);
            str6 = packageInfo != null ? packageInfo.versionName : null;
        } catch (PackageManager.NameNotFoundException unused) {
        }
        String str7 = String.format("%s-MLKit-%s", str6, null);
        Log.d("MLKitRemoteConfigFetch", "APP_VERSION: ".concat(String.valueOf(str7)));
        map3.put(RemoteConfigConstants.RequestFieldKey.APP_VERSION, str7);
        map3.put(RemoteConfigConstants.RequestFieldKey.PACKAGE_NAME, this.zzb.getPackageName());
        map3.put(RemoteConfigConstants.RequestFieldKey.SDK_VERSION, "o:a:mlkit:1.0.0");
        map3.put(RemoteConfigConstants.RequestFieldKey.ANALYTICS_USER_PROPERTIES, new JSONObject(map));
        JSONObject jSONObject2 = new JSONObject(map3);
        if (Log.isLoggable("MLKitRemoteConfigFetch", 3)) {
            JSONObject jSONObject3 = new JSONObject();
            Iterator<String> itKeys = jSONObject2.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                try {
                    jSONObject3.put(next, jSONObject2.get(next));
                } catch (JSONException e2) {
                    throw new IllegalStateException("shallowCopyJsonObject: concurrent mutation?", e2);
                }
            }
            jSONObject3.remove(RemoteConfigConstants.RequestFieldKey.INSTANCE_ID_TOKEN);
            Log.d("MLKitRemoteConfigFetch", "HTTP Request Body: ".concat(jSONObject3.toString()));
        }
        byte[] bytes = jSONObject2.toString().getBytes(StandardCharsets.UTF_8);
        zzud zzudVar2 = new zzud();
        zzudVar2.zzg();
        try {
            Log.d("MLKitRemoteConfigFetch", "Getting remote config");
            Log.d("MLKitRemoteConfigFetch", "Connecting: ".concat(String.valueOf(String.valueOf(httpURLConnection))));
            try {
                httpURLConnection.setFixedLengthStreamingMode(bytes.length);
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(httpURLConnection.getOutputStream());
                bufferedOutputStream.write(bytes);
                bufferedOutputStream.flush();
                bufferedOutputStream.close();
                httpURLConnection.connect();
                int responseCode = httpURLConnection.getResponseCode();
                try {
                    zzudVar2.zzf(responseCode);
                    Log.d("MLKitRemoteConfigFetch", "Remote config: got response code " + responseCode);
                    if (responseCode != 200) {
                        zzudVar2.zzd(zzsi.RPC_ERROR);
                        zzudVar.zzb(zzsi.RPC_ERROR);
                        if (Log.isLoggable("MLKitRemoteConfigFetch", 4)) {
                            for (Map.Entry<String, List<String>> entry3 : httpURLConnection.getHeaderFields().entrySet()) {
                                for (String str8 : entry3.getValue()) {
                                    Log.i("MLKitRemoteConfigFetch", "HTTP Response Header: " + entry3.getKey() + ": " + str8);
                                }
                            }
                        }
                        if (Log.isLoggable("MLKitRemoteConfigFetch", 5) && (errorStream = httpURLConnection.getErrorStream()) != null) {
                            Scanner scannerUseDelimiter = new Scanner(errorStream).useDelimiter("\\A");
                            if (scannerUseDelimiter.hasNext()) {
                                Log.w("MLKitRemoteConfigFetch", "HTTP Error Stream: ".concat(String.valueOf(scannerUseDelimiter.next())));
                            }
                        }
                        try {
                            throw new zzwe(responseCode, httpURLConnection.getResponseMessage());
                        } catch (IOException e3) {
                            throw new zzwe(responseCode, "<error reading HTTP response>", e3);
                        }
                    }
                    if (Log.isLoggable("MLKitRemoteConfigFetch", 3)) {
                        for (Map.Entry<String, List<String>> entry4 : httpURLConnection.getHeaderFields().entrySet()) {
                            for (String str9 : entry4.getValue()) {
                                Log.d("MLKitRemoteConfigFetch", "HTTP Response Header: " + entry4.getKey() + ": " + str9);
                            }
                        }
                    }
                    String headerField = httpURLConnection.getHeaderField(HttpHeaders.ETAG);
                    try {
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), StandardCharsets.UTF_8));
                        StringBuilder sb = new StringBuilder();
                        while (true) {
                            int i = bufferedReader.read();
                            if (i == -1) {
                                break;
                            }
                            sb.append((char) i);
                        }
                        JSONObject jSONObject4 = new JSONObject(sb.toString());
                        Log.d("MLKitRemoteConfigFetch", "Remote config: got response ETag: " + headerField);
                        Log.d("MLKitRemoteConfigFetch", "Remote config: got response: " + jSONObject4.toString());
                        Log.d("MLKitRemoteConfigFetch", "Remote config: disconnecting...");
                        httpURLConnection.disconnect();
                        Log.d("MLKitRemoteConfigFetch", "Remote config: disconnected");
                        try {
                            if (jSONObject4.get(RemoteConfigConstants.ResponseFieldKey.STATE).equals("NO_CHANGE")) {
                                zzvtVarZzc = zzvt.zzb(date);
                            } else {
                                try {
                                    zzvp zzvpVar = new zzvp(null);
                                    zzvpVar.zzc(date);
                                    try {
                                        jSONObject = jSONObject4.getJSONObject(RemoteConfigConstants.ResponseFieldKey.ENTRIES);
                                    } catch (JSONException unused2) {
                                        jSONObject = null;
                                    }
                                    if (jSONObject != null) {
                                        zzvpVar.zza(jSONObject);
                                    }
                                    try {
                                        jSONArray = jSONObject4.getJSONArray(RemoteConfigConstants.ResponseFieldKey.EXPERIMENT_DESCRIPTIONS);
                                    } catch (JSONException unused3) {
                                    }
                                    if (jSONArray != null) {
                                        zzvpVar.zzb(jSONArray);
                                    }
                                    zzvtVarZzc = zzvt.zzc(zzvpVar.zzd(), headerField);
                                } catch (JSONException e4) {
                                    zzudVar2.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    throw new zzvz("Fetch failed: fetch response could not be parsed.", e4);
                                }
                            }
                        } catch (JSONException unused4) {
                        }
                        zzudVar2.zze();
                        this.zzf.zzd(zzudVar2);
                        return zzvtVarZzc;
                    } catch (IOException e5) {
                        zzudVar2.zzd(zzsi.RPC_ERROR);
                        zzudVar.zzb(zzsi.RPC_ERROR);
                        throw new zzvz("The client had an error while calling the backend!", e5);
                    } catch (JSONException e6) {
                        zzudVar2.zzd(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                        zzudVar.zzb(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                        throw new zzvz("Error parsing the server output", e6);
                    }
                } catch (Throwable th) {
                    Log.d("MLKitRemoteConfigFetch", "Remote config: disconnecting...");
                    httpURLConnection.disconnect();
                    Log.d("MLKitRemoteConfigFetch", "Remote config: disconnected");
                    throw th;
                }
            } catch (IOException e7) {
                zzudVar2.zzd(zzsi.NO_CONNECTION);
                zzudVar.zzb(zzsi.NO_CONNECTION);
                throw new zzvz("Error connecting to ".concat(String.valueOf(String.valueOf(httpURLConnection))), e7);
            }
        } catch (Throwable th2) {
            zzudVar2.zze();
            this.zzf.zzd(zzudVar2);
            throw th2;
        }
    }

    public final HttpURLConnection zzb() throws zzwa {
        try {
            return (HttpURLConnection) new URL(String.format(RemoteConfigConstants.FETCH_REGEX_URL, this.zze, RemoteConfigComponent.DEFAULT_NAMESPACE)).openConnection();
        } catch (IOException e) {
            throw new zzwa(e.getMessage());
        }
    }
}
