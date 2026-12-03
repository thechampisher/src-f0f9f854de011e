package com.gunes.tv;

import android.util.Log;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.BufferedSource;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/TransferredFileType;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WifiTransferManager$Companion$detectUrlFormat$2", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WifiTransferManager$Companion$detectUrlFormat$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TransferredFileType>, Object> {
    final /* synthetic */ OkHttpClient $httpClient;
    final /* synthetic */ String $url;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WifiTransferManager$Companion$detectUrlFormat$2(String str, OkHttpClient okHttpClient, Continuation<? super WifiTransferManager$Companion$detectUrlFormat$2> continuation) {
        super(2, continuation);
        this.$url = str;
        this.$httpClient = okHttpClient;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WifiTransferManager$Companion$detectUrlFormat$2(this.$url, this.$httpClient, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TransferredFileType> continuation) {
        return ((WifiTransferManager$Companion$detectUrlFormat$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        TransferredFileType transferredFileType;
        String str = "";
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        String str2 = this.$url;
        Locale US = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US, "US");
        String lowerCase = str2.toLowerCase(US);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!StringsKt.endsWith$default(lowerCase, ".json", false, 2, (Object) null)) {
            String str3 = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "/json", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "format=json", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "type=json", false, 2, (Object) null)) {
                if (StringsKt.endsWith$default(lowerCase, ".m3u", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "m3u_plus", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "type=m3u", false, 2, (Object) null)) {
                    return TransferredFileType.M3U_PLAYLIST;
                }
                try {
                    Response responseExecute = this.$httpClient.newCall(new Request.Builder().url(this.$url).header("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)").get().build()).execute();
                    try {
                        Response response = responseExecute;
                        String strHeader = response.header("Content-Type", "");
                        if (strHeader != null) {
                            Locale US2 = Locale.US;
                            Intrinsics.checkNotNullExpressionValue(US2, "US");
                            String lowerCase2 = strHeader.toLowerCase(US2);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (lowerCase2 != null) {
                                str = lowerCase2;
                            }
                        }
                        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "json", false, 2, (Object) null)) {
                            transferredFileType = TransferredFileType.JSON_PLAYLIST;
                        } else {
                            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "mpegurl", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "m3u", false, 2, (Object) null)) {
                                ResponseBody responseBodyBody = response.body();
                                BufferedSource bodySource = responseBodyBody != null ? responseBodyBody.getBodySource() : null;
                                if (bodySource != null) {
                                    String string = StringsKt.trim((CharSequence) bodySource.getBuffer().clone().readUtf8(2048L)).toString();
                                    if (StringsKt.startsWith$default(string, "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "#EXTINF:", false, 2, (Object) null)) {
                                        transferredFileType = TransferredFileType.M3U_PLAYLIST;
                                    } else if ((StringsKt.startsWith$default(string, "{", false, 2, (Object) null) || StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) && (StringsKt.contains$default((CharSequence) string, (CharSequence) "channels", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "name", false, 2, (Object) null))) {
                                        transferredFileType = TransferredFileType.JSON_PLAYLIST;
                                    }
                                }
                                Unit unit = Unit.INSTANCE;
                                CloseableKt.closeFinally(responseExecute, null);
                                return TransferredFileType.M3U_PLAYLIST;
                            }
                            transferredFileType = TransferredFileType.M3U_PLAYLIST;
                        }
                        CloseableKt.closeFinally(responseExecute, null);
                        return transferredFileType;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(responseExecute, th);
                            throw th2;
                        }
                    }
                } catch (Exception e) {
                    Log.w("WifiTransferManager", "Smart URL format detection warning: " + e.getLocalizedMessage());
                }
            }
        }
        return TransferredFileType.JSON_PLAYLIST;
    }
}
