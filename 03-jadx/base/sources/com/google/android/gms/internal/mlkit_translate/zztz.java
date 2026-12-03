package com.google.android.gms.internal.mlkit_translate;

import android.util.Log;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import okhttp3.Headers;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zztz {
    private static final MediaType zzb = MediaType.parse("application/json; charset=utf-8");
    public final zzua zza;
    private final zzue zze;
    private final OkHttpClient zzc = new OkHttpClient.Builder().connectTimeout(10000, TimeUnit.MILLISECONDS).readTimeout(10000, TimeUnit.MILLISECONDS).writeTimeout(10000, TimeUnit.MILLISECONDS).build();
    private zzuh zzd = null;
    private final String zzf = "https://firebaseinstallations.googleapis.com/v1";

    public zztz(zzua zzuaVar, zzue zzueVar) {
        this.zza = zzuaVar;
        this.zze = zzueVar;
    }

    private static long zze(long j, String str) {
        return j + (Long.parseLong(str.replaceFirst("s$", "")) * 1000);
    }

    private final String zzf(Headers headers, String str, String str2, zzud zzudVar, zzud zzudVar2) {
        String strString;
        try {
            Response responseExecute = this.zzc.newCall(new Request.Builder().headers(headers).url(str).post(RequestBody.create(zzb, str2)).build()).execute();
            int iCode = responseExecute.code();
            zzudVar2.zzf(iCode);
            if (iCode >= 200 && iCode < 300) {
                try {
                    ResponseBody responseBodyBody = responseExecute.body();
                    try {
                        String strString2 = responseBodyBody.string();
                        if (responseBodyBody != null) {
                            responseBodyBody.close();
                        }
                        return strString2;
                    } catch (Throwable th) {
                        if (responseBodyBody != null) {
                            try {
                                responseBodyBody.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    Log.e("MLKitFbInstsRestClient", "Error retrieving response body from HTTPS POST request to <" + str + ">", e);
                    zzudVar2.zzd(zzsi.RPC_ERROR);
                    zzudVar.zzb(zzsi.RPC_ERROR);
                    return null;
                }
            }
            Log.e("MLKitFbInstsRestClient", "Got HTTP status " + iCode + " from HTTPS POST request to <" + str + ">");
            try {
                ResponseBody responseBodyBody2 = responseExecute.body();
                try {
                    strString = responseBodyBody2.string();
                    if (responseBodyBody2 != null) {
                        responseBodyBody2.close();
                    }
                    Log.d("MLKitFbInstsRestClient", "HTTP Response Body:\n".concat(String.valueOf(strString)));
                    zzudVar2.zzd(zzsi.RPC_ERROR);
                    zzudVar.zzb(zzsi.RPC_ERROR);
                    return null;
                } catch (Throwable th3) {
                    if (responseBodyBody2 != null) {
                        try {
                            responseBodyBody2.close();
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                        }
                    }
                    throw th3;
                }
            } catch (IOException unused) {
                strString = "<none>";
            }
        } catch (IOException e2) {
            Log.e("MLKitFbInstsRestClient", "Connection error (or timeout) sending HTTPS POST request to <" + str + ">", e2);
            zzudVar2.zzd(zzsi.NO_CONNECTION);
            zzudVar.zzb(zzsi.NO_CONNECTION);
            return null;
        }
    }

    public final zzuh zza() {
        return this.zzd;
    }

    /* JADX WARN: Not initialized variable reg: 22, insn: 0x0145: MOVE (r6 I:??[OBJECT, ARRAY]) = (r22 I:??[OBJECT, ARRAY]), block:B:27:0x0145 */
    final /* synthetic */ boolean zzb(zztw zztwVar, zzud zzudVar) throws Throwable {
        boolean z;
        zzud zzudVar2;
        String str;
        zzce zzceVar;
        zzud zzudVar3;
        String str2 = String.format("%s/projects/%s/installations", this.zzf, this.zza.zzc());
        Headers headersBuild = new Headers.Builder().add("x-goog-api-key", this.zza.zza()).build();
        String str3 = String.format("{fid: '%s', appId: '%s', authVersion: '%s', sdkVersion: '%s'}", zztwVar.zza(), this.zza.zzb(), "FIS_v2", "o:a:mlkit:1.0.0");
        long jCurrentTimeMillis = System.currentTimeMillis();
        zzud zzudVar4 = new zzud();
        zzudVar4.zzg();
        String strZzf = zzf(headersBuild, str2, str3, zzudVar, zzudVar4);
        zzudVar4.zze();
        try {
            if (strZzf == null) {
                z = false;
            } else {
                try {
                    try {
                        zzce zzceVarZzb = zzcg.zzb(strZzf).zzb();
                        try {
                            String strZze = zzceVarZzb.zzd("name").zze();
                            zzudVar3 = zzudVar4;
                            try {
                                str = strZzf;
                                try {
                                    zztw zztwVar2 = new zztw(zzceVarZzb.zzd("fid").zze());
                                    String strZze2 = zzceVarZzb.zzd("refreshToken").zze();
                                    zzce zzceVarZzc = zzceVarZzb.zzc("authToken");
                                    zzceVar = zzceVarZzb;
                                    try {
                                        String strZze3 = zzceVarZzc.zzd("token").zze();
                                        String strZze4 = zzceVarZzc.zzd("expiresIn").zze();
                                        long jZze = zze(jCurrentTimeMillis, strZze4);
                                        Log.i("MLKitFbInstsRestClient", "installation name: " + strZze);
                                        Log.d("MLKitFbInstsRestClient", "fid: " + zztwVar2.zza());
                                        Log.d("MLKitFbInstsRestClient", "refresh_token: " + strZze2);
                                        Log.d("MLKitFbInstsRestClient", "auth token: " + String.valueOf(zzceVarZzc));
                                        Log.d("MLKitFbInstsRestClient", "auth token expires in: " + strZze4);
                                        Log.d("MLKitFbInstsRestClient", "auth token expiry: " + jZze);
                                        this.zzd = new zzuh(zztwVar2, strZze2, strZze3, jZze);
                                        z = true;
                                        zzudVar4 = zzudVar3;
                                    } catch (ClassCastException e) {
                                        e = e;
                                        Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                        zzudVar4 = zzudVar3;
                                        zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        z = false;
                                    } catch (IllegalStateException e2) {
                                        e = e2;
                                        Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                        zzudVar4 = zzudVar3;
                                        zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        z = false;
                                    } catch (NullPointerException e3) {
                                        e = e3;
                                        Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                        zzudVar4 = zzudVar3;
                                        zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                        z = false;
                                    }
                                } catch (ClassCastException e4) {
                                    e = e4;
                                    zzceVar = zzceVarZzb;
                                    Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                    zzudVar4 = zzudVar3;
                                    zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    z = false;
                                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                                    return z;
                                } catch (IllegalStateException e5) {
                                    e = e5;
                                    zzceVar = zzceVarZzb;
                                    Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                    zzudVar4 = zzudVar3;
                                    zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    z = false;
                                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                                    return z;
                                } catch (NullPointerException e6) {
                                    e = e6;
                                    zzceVar = zzceVarZzb;
                                    Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                                    zzudVar4 = zzudVar3;
                                    zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                                    z = false;
                                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                                    return z;
                                }
                            } catch (ClassCastException | IllegalStateException | NullPointerException e7) {
                                e = e7;
                                str = strZzf;
                            }
                        } catch (ClassCastException e8) {
                            e = e8;
                            str = strZzf;
                            zzceVar = zzceVarZzb;
                            zzudVar3 = zzudVar4;
                            Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                            zzudVar4 = zzudVar3;
                            zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                            zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                            z = false;
                            this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                            return z;
                        } catch (IllegalStateException e9) {
                            e = e9;
                            str = strZzf;
                            zzceVar = zzceVarZzb;
                            zzudVar3 = zzudVar4;
                            Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                            zzudVar4 = zzudVar3;
                            zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                            zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                            z = false;
                            this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                            return z;
                        } catch (NullPointerException e10) {
                            e = e10;
                            str = strZzf;
                            zzceVar = zzceVarZzb;
                            zzudVar3 = zzudVar4;
                            Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from url <" + str2 + ">:\nraw json:\n" + str + "\nparsed json:\n" + zzceVar.toString(), e);
                            zzudVar4 = zzudVar3;
                            zzudVar4.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                            zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                            z = false;
                            this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                            return z;
                        } catch (Throwable th) {
                            th = th;
                            this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        zzudVar4 = zzudVar2;
                    }
                } catch (zzci e11) {
                    e = e11;
                    Log.e("MLKitFbInstsRestClient", "Error parsing JSON object returned from <" + str2 + ">:\n" + strZzf, e);
                    zzudVar4.zzd(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    zzudVar.zzb(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    z = false;
                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                    return z;
                } catch (IllegalStateException e12) {
                    e = e12;
                    Log.e("MLKitFbInstsRestClient", "Error parsing JSON object returned from <" + str2 + ">:\n" + strZzf, e);
                    zzudVar4.zzd(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    zzudVar.zzb(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    z = false;
                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                    return z;
                } catch (NullPointerException e13) {
                    e = e13;
                    Log.e("MLKitFbInstsRestClient", "Error parsing JSON object returned from <" + str2 + ">:\n" + strZzf, e);
                    zzudVar4.zzd(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    zzudVar.zzb(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    z = false;
                    this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
                    return z;
                }
            }
            this.zze.zza(zzoq.INSTALLATION_ID_FIS_CREATE_INSTALLATION, zzudVar4);
            return z;
        } catch (Throwable th3) {
            th = th3;
        }
    }

    public final boolean zzc(final zzud zzudVar) throws InterruptedException {
        if (this.zzd == null) {
            return false;
        }
        boolean zZza = zzwh.zza(new zzwg() { // from class: com.google.android.gms.internal.mlkit_translate.zztx
            @Override // com.google.android.gms.internal.mlkit_translate.zzwg
            public final boolean zza() {
                return this.zza.zzd(zzudVar);
            }
        });
        if (!zZza) {
            zzudVar.zzc(zzsi.RPC_EXPONENTIAL_BACKOFF_FAILED);
        }
        return zZza;
    }

    public final boolean zzd(zzud zzudVar) {
        boolean z;
        String str = String.format("%s/projects/%s/installations/%s/authTokens:generate", this.zzf, this.zza.zzc(), this.zzd.zzb().zza());
        Headers headersBuild = new Headers.Builder().add("authorization", "FIS_v2 ".concat(String.valueOf(this.zzd.zzc()))).add("x-goog-api-key", this.zza.zza()).build();
        String str2 = String.format("{installation:{sdkVersion:'%s'}}", "o:a:mlkit:1.0.0");
        long jCurrentTimeMillis = System.currentTimeMillis();
        zzud zzudVar2 = new zzud();
        zzudVar2.zzg();
        String strZzf = zzf(headersBuild, str, str2, zzudVar, zzudVar2);
        zzudVar2.zze();
        try {
            if (strZzf == null) {
                z = false;
            } else {
                try {
                    zzce zzceVarZzb = zzcg.zzb(strZzf).zzb();
                    try {
                        String strZze = zzceVarZzb.zzd("token").zze();
                        String strZze2 = zzceVarZzb.zzd("expiresIn").zze();
                        long jZze = zze(jCurrentTimeMillis, strZze2);
                        Log.d("MLKitFbInstsRestClient", "refreshed auth token: " + strZze);
                        Log.d("MLKitFbInstsRestClient", "auth token expires in: " + strZze2);
                        Log.d("MLKitFbInstsRestClient", "auth token expiry: " + jZze);
                        this.zzd = new zzuh(this.zzd.zzb(), this.zzd.zzc(), strZze, jZze);
                        z = true;
                    } catch (ClassCastException | IllegalStateException | NullPointerException e) {
                        zzudVar2.zzd(zzsi.RPC_RETURNED_INVALID_RESULT);
                        zzudVar.zzb(zzsi.RPC_RETURNED_INVALID_RESULT);
                        Log.e("MLKitFbInstsRestClient", "Error traversing JSON object returned from <" + str + ">:\nraw json:\n" + strZzf + "\nparsed json:\n" + zzceVarZzb.toString(), e);
                        z = false;
                    }
                } catch (zzci e2) {
                    Log.e("MLKitFbInstsRestClient", "Error parsing JSON object returned from <" + str + ">:\n" + strZzf, e2);
                    zzudVar2.zzd(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                    zzudVar.zzb(zzsi.RPC_RETURNED_MALFORMED_RESULT);
                }
            }
            return z;
        } finally {
            this.zze.zza(zzoq.INSTALLATION_ID_FIS_GENERATE_AUTH_TOKEN, zzudVar2);
        }
    }
}
