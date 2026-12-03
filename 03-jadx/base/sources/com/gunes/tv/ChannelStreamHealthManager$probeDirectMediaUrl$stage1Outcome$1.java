package com.gunes.tv;

import fi.iki.elonen.NanoHTTPD;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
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
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import okhttp3.Call;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;", "response", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1 extends SuspendLambda implements Function2<Response, Continuation<? super ChannelStreamHealthManager.DirectProbeOutcome>, Object> {
    final /* synthetic */ Call $call;
    final /* synthetic */ Ref.BooleanRef $detectedHlsManifestAtRuntime;
    final /* synthetic */ Ref.ObjectRef<String> $finalManifestUrl;
    final /* synthetic */ boolean $isHlsLike;
    final /* synthetic */ Ref.ObjectRef<String> $manifestTextForSpeedProbe;
    final /* synthetic */ boolean $measureSegmentSpeed;
    final /* synthetic */ String $reportUrl;
    final /* synthetic */ Ref.IntRef $stage1Code;
    final /* synthetic */ Ref.LongRef $stage1Latency;
    final /* synthetic */ long $startMs;
    final /* synthetic */ String $targetUrl;
    /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1(long j, Ref.IntRef intRef, Ref.LongRef longRef, boolean z, String str, String str2, boolean z2, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<String> objectRef2, Ref.BooleanRef booleanRef, Call call, Continuation<? super ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1> continuation) {
        super(2, continuation);
        this.$startMs = j;
        this.$stage1Code = intRef;
        this.$stage1Latency = longRef;
        this.$isHlsLike = z;
        this.$targetUrl = str;
        this.$reportUrl = str2;
        this.$measureSegmentSpeed = z2;
        this.$manifestTextForSpeedProbe = objectRef;
        this.$finalManifestUrl = objectRef2;
        this.$detectedHlsManifestAtRuntime = booleanRef;
        this.$call = call;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1 channelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1 = new ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1(this.$startMs, this.$stage1Code, this.$stage1Latency, this.$isHlsLike, this.$targetUrl, this.$reportUrl, this.$measureSegmentSpeed, this.$manifestTextForSpeedProbe, this.$finalManifestUrl, this.$detectedHlsManifestAtRuntime, this.$call, continuation);
        channelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1.L$0 = obj;
        return channelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Response response, Continuation<? super ChannelStreamHealthManager.DirectProbeOutcome> continuation) {
        return ((ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Type inference failed for: r2v23, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v9, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v22, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v5, types: [T, java.lang.String] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IOException {
        int i;
        StreamHealthRecord streamHealthRecord;
        int i2;
        Response response = (Response) this.L$0;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        long jCoerceAtLeast = RangesKt.coerceAtLeast(ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - this.$startMs, 1L);
        int iCode = response.code();
        String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
        this.$stage1Code.element = iCode;
        this.$stage1Latency.element = jCoerceAtLeast;
        boolean z = true;
        if (!response.getIsSuccessful() && iCode != 206) {
            if (iCode == 403 && !this.$isHlsLike && ChannelStreamHealthManager.INSTANCE.looksLikeWebPageOrIframeUrl$app_release(this.$targetUrl) && strHeader$default != null && StringsKt.contains((CharSequence) strHeader$default, (CharSequence) NanoHTTPD.MIME_HTML, true)) {
                return new ChannelStreamHealthManager.DirectProbeOutcome.HtmlPageDetected(iCode, jCoerceAtLeast);
            }
            return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "HTTP " + iCode, 0, 0, 208, null));
        }
        ResponseBody responseBodyBody = response.body();
        InputStream inputStreamByteStream = responseBodyBody != null ? responseBodyBody.byteStream() : null;
        if (inputStreamByteStream == null) {
            return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "Boş yanıt", 0, 0, 208, null));
        }
        if (this.$isHlsLike) {
            byte[] boundedBytes = ChannelStreamHealthManager.INSTANCE.readBoundedBytes(inputStreamByteStream, this.$measureSegmentSpeed ? 32768 : 1024);
            if (boundedBytes.length == 0) {
                return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "Veri yok (EOF)", 0, 0, 208, null));
            }
            ?? str = new String(boundedBytes, Charsets.UTF_8);
            String string = StringsKt.trimStart((CharSequence) str).toString();
            boolean z2 = StringsKt.startsWith(string, "<!DOCTYPE html", true) || StringsKt.startsWith(string, "<html", true);
            String str2 = string;
            if (!StringsKt.contains((CharSequence) str2, (CharSequence) "#EXTM3U", true) && !StringsKt.contains((CharSequence) str2, (CharSequence) "#EXT-X-", true)) {
                z = false;
            }
            if (z2 && !z) {
                return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "Geçersiz manifest (HTML)", 0, 0, 208, null));
            }
            this.$manifestTextForSpeedProbe.element = str;
            this.$finalManifestUrl.element = response.request().url().getUrl();
            return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.HEALTHY, iCode, jCoerceAtLeast, 0L, null, 0, 0, 240, null));
        }
        if (this.$measureSegmentSpeed) {
            long jCurrentElapsedRealtimeMs$app_release = ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release();
            byte[] bArr = new byte[16384];
            try {
                int i3 = inputStreamByteStream.read(bArr, 0, 16384);
                if (i3 <= 0) {
                    return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "Veri yok (EOF)", 0, 0, 208, null));
                }
                String str3 = new String(bArr, 0, Math.min(i3, 2048), Charsets.UTF_8);
                if (ChannelStreamHealthManager.INSTANCE.isHtmlResponsePayload$app_release(strHeader$default, str3)) {
                    ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                    Call call = this.$call;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        call.cancel();
                        Result.m11376constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    return new ChannelStreamHealthManager.DirectProbeOutcome.HtmlPageDetected(iCode, jCoerceAtLeast);
                }
                String str4 = str3;
                if (StringsKt.contains((CharSequence) str4, (CharSequence) "#EXTM3U", true) || StringsKt.contains((CharSequence) str4, (CharSequence) "#EXT-X-", true)) {
                    this.$detectedHlsManifestAtRuntime.element = true;
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.min(32768, Math.max(i3, 4096)));
                    byteArrayOutputStream.write(bArr, 0, i3);
                    while (i3 < 32768) {
                        try {
                            i = inputStreamByteStream.read(bArr, 0, Math.min(16384, 32768 - i3));
                        } catch (IOException unused) {
                            i = -1;
                        }
                        if (i <= 0) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, i);
                        i3 += i;
                    }
                    Ref.ObjectRef<String> objectRef = this.$manifestTextForSpeedProbe;
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    Intrinsics.checkNotNullExpressionValue(byteArray, "toByteArray(...)");
                    objectRef.element = new String(byteArray, Charsets.UTF_8);
                    this.$finalManifestUrl.element = response.request().url().getUrl();
                    return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.HEALTHY, iCode, jCoerceAtLeast, 0L, null, 0, 0, 240, null));
                }
                while (i3 < 262144 && (ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release < 1600 || i3 <= 0)) {
                    try {
                        i2 = inputStreamByteStream.read(bArr, 0, Math.min(16384, 262144 - i3));
                    } catch (IOException unused2) {
                        if (i3 <= 0) {
                            throw new IOException("Segment okunamadı");
                        }
                        i2 = -1;
                    }
                    if (i2 <= 0) {
                        break;
                    }
                    i3 += i2;
                }
                if (i3 >= 262144 || ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release >= 1600) {
                    ChannelStreamHealthManager channelStreamHealthManager2 = ChannelStreamHealthManager.INSTANCE;
                    Call call2 = this.$call;
                    try {
                        Result.Companion companion3 = Result.INSTANCE;
                        call2.cancel();
                        Result.m11376constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th2) {
                        Result.Companion companion4 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th2));
                    }
                }
                int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((((long) i3) * 8) / RangesKt.coerceAtLeast(ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() - jCurrentElapsedRealtimeMs$app_release, 1L)), 1);
                if (1 <= iCoerceAtLeast && iCoerceAtLeast < 1200) {
                    streamHealthRecord = new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.DEGRADED, iCode, jCoerceAtLeast, 0L, "Yavaş (~" + iCoerceAtLeast + " kbps)", iCoerceAtLeast, 0, 144, null);
                } else {
                    streamHealthRecord = new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.HEALTHY, iCode, jCoerceAtLeast, 0L, null, iCoerceAtLeast, 0, 176, null);
                }
                return new ChannelStreamHealthManager.DirectProbeOutcome.Record(streamHealthRecord);
            } catch (IOException unused3) {
                throw new IOException("Segment okunamadı");
            }
        }
        byte[] bArr2 = new byte[1024];
        int i4 = inputStreamByteStream.read(bArr2);
        if (i4 <= 0) {
            return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.UNHEALTHY, iCode, jCoerceAtLeast, 0L, "Veri yok (EOF)", 0, 0, 208, null));
        }
        if (ChannelStreamHealthManager.INSTANCE.isHtmlResponsePayload$app_release(strHeader$default, new String(bArr2, 0, i4, Charsets.UTF_8))) {
            ChannelStreamHealthManager channelStreamHealthManager3 = ChannelStreamHealthManager.INSTANCE;
            Call call3 = this.$call;
            try {
                Result.Companion companion5 = Result.INSTANCE;
                call3.cancel();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            return new ChannelStreamHealthManager.DirectProbeOutcome.HtmlPageDetected(iCode, jCoerceAtLeast);
        }
        return new ChannelStreamHealthManager.DirectProbeOutcome.Record(new StreamHealthRecord(this.$reportUrl, StreamHealthStatus.HEALTHY, iCode, jCoerceAtLeast, 0L, null, 0, 0, 240, null));
    }
}
