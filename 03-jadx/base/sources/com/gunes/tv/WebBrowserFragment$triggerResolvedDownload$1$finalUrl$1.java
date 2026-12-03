package com.gunes.tv;

import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1", f = "WebBrowserFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ String $lower;
    final /* synthetic */ String $rawUrl;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1(String str, String str2, Map<String, String> map, Continuation<? super WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1> continuation) {
        super(2, continuation);
        this.$lower = str;
        this.$rawUrl = str2;
        this.$headers = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1 webBrowserFragment$triggerResolvedDownload$1$finalUrl$1 = new WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1(this.$lower, this.$rawUrl, this.$headers, continuation);
        webBrowserFragment$triggerResolvedDownload$1$finalUrl$1.L$0 = obj;
        return webBrowserFragment$triggerResolvedDownload$1$finalUrl$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
        return ((WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (StringsKt.contains$default((CharSequence) this.$lower, (CharSequence) "dt-switch.akamaized.net", false, 2, (Object) null)) {
            String str = this.$rawUrl;
            Map<String, String> map = this.$headers;
            try {
                Result.Companion companion = Result.INSTANCE;
                URLConnection uRLConnectionOpenConnection = new URL(str).openConnection();
                Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setInstanceFollowRedirects(false);
                httpURLConnection.setRequestMethod("HEAD");
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
                }
                httpURLConnection.setConnectTimeout(3500);
                httpURLConnection.setReadTimeout(3500);
                String headerField = httpURLConnection.getHeaderField("Location");
                httpURLConnection.disconnect();
                String str2 = headerField;
                if (str2 != null && !StringsKt.isBlank(str2)) {
                    str = headerField;
                }
                objM11376constructorimpl = Result.m11376constructorimpl(str);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            String str3 = this.$rawUrl;
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = str3;
            }
            return (String) objM11376constructorimpl;
        }
        return this.$rawUrl;
    }
}
