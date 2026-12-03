package com.gunes.tv;

import android.util.Log;
import androidx.media3.common.C;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import fi.iki.elonen.NanoHTTPD;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: StreamProbeValidator.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0004\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u0014B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J,\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\b\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0011H\u0086@¢\u0006\u0002\u0010\u0012J$\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\b\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u0016\u0010\b\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator;", "", "<init>", "()V", "TAG", "", "PRE_ROLL_AD_MAX_DURATION_SEC", "", "EXTINF_REGEX", "Ljava/util/regex/Pattern;", "kotlin.jvm.PlatformType", "probeClient", "Lokhttp3/OkHttpClient;", "probeStream", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", ImagesContract.URL, "headers", "", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "probeStreamSync", "ValidationResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class StreamProbeValidator {
    public static final double PRE_ROLL_AD_MAX_DURATION_SEC = 180.0d;
    private static final String TAG = "StreamProbeValidator";
    public static final StreamProbeValidator INSTANCE = new StreamProbeValidator();
    private static final Pattern EXTINF_REGEX = Pattern.compile("#EXTINF:(\\d+(?:\\.\\d+)?)(?:,[^\\n]*)?");
    private static final OkHttpClient probeClient = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newBuilder().connectTimeout(C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS, TimeUnit.MILLISECONDS).readTimeout(C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS, TimeUnit.MILLISECONDS).followRedirects(true).followSslRedirects(true).build();
    public static final int $stable = 8;

    private StreamProbeValidator() {
    }

    /* JADX INFO: compiled from: StreamProbeValidator.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0004\u0004\u0005\u0006\u0007B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0004\b\t\n\u000b¨\u0006\f"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "", "<init>", "()V", "ValidLive", "ValidVod", "Invalid", "Indeterminate", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static abstract class ValidationResult {
        public static final int $stable = 0;

        public /* synthetic */ ValidationResult(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: StreamProbeValidator.kt */
        @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "format", "Lcom/gunes/tv/MediaSourceType;", "details", "", "<init>", "(Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V", "getFormat", "()Lcom/gunes/tv/MediaSourceType;", "getDetails", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class ValidLive extends ValidationResult {
            public static final int $stable = 0;
            private final String details;
            private final MediaSourceType format;

            public static /* synthetic */ ValidLive copy$default(ValidLive validLive, MediaSourceType mediaSourceType, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    mediaSourceType = validLive.format;
                }
                if ((i & 2) != 0) {
                    str = validLive.details;
                }
                return validLive.copy(mediaSourceType, str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final MediaSourceType getFormat() {
                return this.format;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getDetails() {
                return this.details;
            }

            public final ValidLive copy(MediaSourceType format, String details) {
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(details, "details");
                return new ValidLive(format, details);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof ValidLive)) {
                    return false;
                }
                ValidLive validLive = (ValidLive) other;
                return this.format == validLive.format && Intrinsics.areEqual(this.details, validLive.details);
            }

            public int hashCode() {
                return (this.format.hashCode() * 31) + this.details.hashCode();
            }

            public String toString() {
                return "ValidLive(format=" + this.format + ", details=" + this.details + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ValidLive(MediaSourceType format, String details) {
                super(null);
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(details, "details");
                this.format = format;
                this.details = details;
            }

            public final String getDetails() {
                return this.details;
            }

            public final MediaSourceType getFormat() {
                return this.format;
            }
        }

        private ValidationResult() {
        }

        /* JADX INFO: compiled from: StreamProbeValidator.kt */
        @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0017HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "durationSec", "", "format", "Lcom/gunes/tv/MediaSourceType;", "details", "", "<init>", "(DLcom/gunes/tv/MediaSourceType;Ljava/lang/String;)V", "getDurationSec", "()D", "getFormat", "()Lcom/gunes/tv/MediaSourceType;", "getDetails", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class ValidVod extends ValidationResult {
            public static final int $stable = 0;
            private final String details;
            private final double durationSec;
            private final MediaSourceType format;

            public static /* synthetic */ ValidVod copy$default(ValidVod validVod, double d, MediaSourceType mediaSourceType, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    d = validVod.durationSec;
                }
                if ((i & 2) != 0) {
                    mediaSourceType = validVod.format;
                }
                if ((i & 4) != 0) {
                    str = validVod.details;
                }
                return validVod.copy(d, mediaSourceType, str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final double getDurationSec() {
                return this.durationSec;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final MediaSourceType getFormat() {
                return this.format;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getDetails() {
                return this.details;
            }

            public final ValidVod copy(double durationSec, MediaSourceType format, String details) {
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(details, "details");
                return new ValidVod(durationSec, format, details);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof ValidVod)) {
                    return false;
                }
                ValidVod validVod = (ValidVod) other;
                return Double.compare(this.durationSec, validVod.durationSec) == 0 && this.format == validVod.format && Intrinsics.areEqual(this.details, validVod.details);
            }

            public int hashCode() {
                return (((Double.hashCode(this.durationSec) * 31) + this.format.hashCode()) * 31) + this.details.hashCode();
            }

            public String toString() {
                return "ValidVod(durationSec=" + this.durationSec + ", format=" + this.format + ", details=" + this.details + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ValidVod(double d, MediaSourceType format, String details) {
                super(null);
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(details, "details");
                this.durationSec = d;
                this.format = format;
                this.details = details;
            }

            public final String getDetails() {
                return this.details;
            }

            public final double getDurationSec() {
                return this.durationSec;
            }

            public final MediaSourceType getFormat() {
                return this.format;
            }
        }

        /* JADX INFO: compiled from: StreamProbeValidator.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "reason", "", "<init>", "(Ljava/lang/String;)V", "getReason", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Invalid extends ValidationResult {
            public static final int $stable = 0;
            private final String reason;

            public static /* synthetic */ Invalid copy$default(Invalid invalid, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = invalid.reason;
                }
                return invalid.copy(str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getReason() {
                return this.reason;
            }

            public final Invalid copy(String reason) {
                Intrinsics.checkNotNullParameter(reason, "reason");
                return new Invalid(reason);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof Invalid) && Intrinsics.areEqual(this.reason, ((Invalid) other).reason);
            }

            public int hashCode() {
                return this.reason.hashCode();
            }

            public String toString() {
                return "Invalid(reason=" + this.reason + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Invalid(String reason) {
                super(null);
                Intrinsics.checkNotNullParameter(reason, "reason");
                this.reason = reason;
            }

            public final String getReason() {
                return this.reason;
            }
        }

        /* JADX INFO: compiled from: StreamProbeValidator.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "reason", "", "<init>", "(Ljava/lang/String;)V", "getReason", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Indeterminate extends ValidationResult {
            public static final int $stable = 0;
            private final String reason;

            public static /* synthetic */ Indeterminate copy$default(Indeterminate indeterminate, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = indeterminate.reason;
                }
                return indeterminate.copy(str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getReason() {
                return this.reason;
            }

            public final Indeterminate copy(String reason) {
                Intrinsics.checkNotNullParameter(reason, "reason");
                return new Indeterminate(reason);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof Indeterminate) && Intrinsics.areEqual(this.reason, ((Indeterminate) other).reason);
            }

            public int hashCode() {
                return this.reason.hashCode();
            }

            public String toString() {
                return "Indeterminate(reason=" + this.reason + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Indeterminate(String reason) {
                super(null);
                Intrinsics.checkNotNullParameter(reason, "reason");
                this.reason = reason;
            }

            public final String getReason() {
                return this.reason;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.StreamProbeValidator$probeStream$2, reason: invalid class name */
    /* JADX INFO: compiled from: StreamProbeValidator.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.StreamProbeValidator$probeStream$2", f = "StreamProbeValidator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ValidationResult>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$url, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ValidationResult> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return StreamProbeValidator.INSTANCE.probeStreamSync(this.$url, this.$headers);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object probeStream$default(StreamProbeValidator streamProbeValidator, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return streamProbeValidator.probeStream(str, map, continuation);
    }

    public final Object probeStream(String str, Map<String, String> map, Continuation<? super ValidationResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ValidationResult probeStreamSync$default(StreamProbeValidator streamProbeValidator, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return streamProbeValidator.probeStreamSync(str, map);
    }

    /* JADX WARN: Code duplicated, block: B:142:0x0377 A[Catch: all -> 0x047e, TryCatch #5 {all -> 0x047e, blocks: (B:41:0x0103, B:51:0x011e, B:55:0x0128, B:56:0x0145, B:60:0x0150, B:62:0x017c, B:64:0x0187, B:65:0x0193, B:70:0x01b6, B:73:0x01bd, B:76:0x01cf, B:78:0x01e0, B:80:0x01ed, B:82:0x01fa, B:84:0x0207, B:95:0x025f, B:97:0x026c, B:99:0x0279, B:102:0x0286, B:104:0x028c, B:106:0x0292, B:108:0x0299, B:120:0x02d5, B:123:0x02dc, B:125:0x02e0, B:127:0x02e6, B:129:0x02f1, B:131:0x02fa, B:133:0x0307, B:139:0x0320, B:140:0x032c, B:141:0x0357, B:119:0x02cb, B:142:0x0377, B:144:0x0384, B:145:0x0392, B:86:0x0213, B:88:0x0220, B:89:0x022e, B:91:0x024a, B:146:0x03a5, B:159:0x03d5, B:163:0x03dd, B:164:0x03ea, B:166:0x03f0, B:168:0x03f7, B:170:0x03fd, B:172:0x0403, B:177:0x0414, B:178:0x0435, B:158:0x03cb, B:69:0x01ac, B:179:0x045b, B:148:0x03b3, B:150:0x03bb, B:155:0x03c5, B:112:0x02a3, B:114:0x02b1, B:116:0x02c5, B:66:0x019d), top: B:207:0x0103, outer: #1, inners: #2, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:144:0x0384 A[Catch: all -> 0x047e, TryCatch #5 {all -> 0x047e, blocks: (B:41:0x0103, B:51:0x011e, B:55:0x0128, B:56:0x0145, B:60:0x0150, B:62:0x017c, B:64:0x0187, B:65:0x0193, B:70:0x01b6, B:73:0x01bd, B:76:0x01cf, B:78:0x01e0, B:80:0x01ed, B:82:0x01fa, B:84:0x0207, B:95:0x025f, B:97:0x026c, B:99:0x0279, B:102:0x0286, B:104:0x028c, B:106:0x0292, B:108:0x0299, B:120:0x02d5, B:123:0x02dc, B:125:0x02e0, B:127:0x02e6, B:129:0x02f1, B:131:0x02fa, B:133:0x0307, B:139:0x0320, B:140:0x032c, B:141:0x0357, B:119:0x02cb, B:142:0x0377, B:144:0x0384, B:145:0x0392, B:86:0x0213, B:88:0x0220, B:89:0x022e, B:91:0x024a, B:146:0x03a5, B:159:0x03d5, B:163:0x03dd, B:164:0x03ea, B:166:0x03f0, B:168:0x03f7, B:170:0x03fd, B:172:0x0403, B:177:0x0414, B:178:0x0435, B:158:0x03cb, B:69:0x01ac, B:179:0x045b, B:148:0x03b3, B:150:0x03bb, B:155:0x03c5, B:112:0x02a3, B:114:0x02b1, B:116:0x02c5, B:66:0x019d), top: B:207:0x0103, outer: #1, inners: #2, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:145:0x0392 A[Catch: all -> 0x047e, TryCatch #5 {all -> 0x047e, blocks: (B:41:0x0103, B:51:0x011e, B:55:0x0128, B:56:0x0145, B:60:0x0150, B:62:0x017c, B:64:0x0187, B:65:0x0193, B:70:0x01b6, B:73:0x01bd, B:76:0x01cf, B:78:0x01e0, B:80:0x01ed, B:82:0x01fa, B:84:0x0207, B:95:0x025f, B:97:0x026c, B:99:0x0279, B:102:0x0286, B:104:0x028c, B:106:0x0292, B:108:0x0299, B:120:0x02d5, B:123:0x02dc, B:125:0x02e0, B:127:0x02e6, B:129:0x02f1, B:131:0x02fa, B:133:0x0307, B:139:0x0320, B:140:0x032c, B:141:0x0357, B:119:0x02cb, B:142:0x0377, B:144:0x0384, B:145:0x0392, B:86:0x0213, B:88:0x0220, B:89:0x022e, B:91:0x024a, B:146:0x03a5, B:159:0x03d5, B:163:0x03dd, B:164:0x03ea, B:166:0x03f0, B:168:0x03f7, B:170:0x03fd, B:172:0x0403, B:177:0x0414, B:178:0x0435, B:158:0x03cb, B:69:0x01ac, B:179:0x045b, B:148:0x03b3, B:150:0x03bb, B:155:0x03c5, B:112:0x02a3, B:114:0x02b1, B:116:0x02c5, B:66:0x019d), top: B:207:0x0103, outer: #1, inners: #2, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:193:0x0498  */
    /* JADX WARN: Code duplicated, block: B:95:0x025f A[Catch: all -> 0x047e, TryCatch #5 {all -> 0x047e, blocks: (B:41:0x0103, B:51:0x011e, B:55:0x0128, B:56:0x0145, B:60:0x0150, B:62:0x017c, B:64:0x0187, B:65:0x0193, B:70:0x01b6, B:73:0x01bd, B:76:0x01cf, B:78:0x01e0, B:80:0x01ed, B:82:0x01fa, B:84:0x0207, B:95:0x025f, B:97:0x026c, B:99:0x0279, B:102:0x0286, B:104:0x028c, B:106:0x0292, B:108:0x0299, B:120:0x02d5, B:123:0x02dc, B:125:0x02e0, B:127:0x02e6, B:129:0x02f1, B:131:0x02fa, B:133:0x0307, B:139:0x0320, B:140:0x032c, B:141:0x0357, B:119:0x02cb, B:142:0x0377, B:144:0x0384, B:145:0x0392, B:86:0x0213, B:88:0x0220, B:89:0x022e, B:91:0x024a, B:146:0x03a5, B:159:0x03d5, B:163:0x03dd, B:164:0x03ea, B:166:0x03f0, B:168:0x03f7, B:170:0x03fd, B:172:0x0403, B:177:0x0414, B:178:0x0435, B:158:0x03cb, B:69:0x01ac, B:179:0x045b, B:148:0x03b3, B:150:0x03bb, B:155:0x03c5, B:112:0x02a3, B:114:0x02b1, B:116:0x02c5, B:66:0x019d), top: B:207:0x0103, outer: #1, inners: #2, #3, #4 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:193:0x0498, please report this as an issue */
    public final ValidationResult probeStreamSync(String url, Map<String, String> headers) {
        ValidationResult.Indeterminate indeterminateM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        ValidationResult.Invalid invalid;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Double doubleOrNull;
        Object objM11376constructorimpl3;
        Long longOrNull;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (StringsKt.isBlank(url) || !StringsKt.startsWith(url, ProxyConfig.MATCH_HTTP, true)) {
            return new ValidationResult.Invalid("Geçersiz URL şeması");
        }
        String strNormalizeStreamUrl = FormatDetector.INSTANCE.normalizeStreamUrl(url);
        String lowerCase = strNormalizeStreamUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (UnifiedNetworkInterceptor.INSTANCE.isAdOrPreviewMediaUrl(lowerCase)) {
            return new ValidationResult.Invalid("Reklam veya önizleme URL filtresi");
        }
        if (FormatDetector.INSTANCE.isAudioOnlyStreamUrl(lowerCase)) {
            return new ValidationResult.Invalid("Yalnızca ses akışı (Audio-only HLS elendi)");
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            StreamProbeValidator streamProbeValidator = this;
            Request.Builder builderUrl = new Request.Builder().url(strNormalizeStreamUrl);
            for (Map.Entry<String, String> entry : headers.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                if (!StringsKt.equals(key, HttpHeaders.HOST, true) && !StringsKt.equals(key, "Content-Length", true)) {
                    builderUrl.addHeader(key, value);
                }
            }
            boolean z = StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "playlist", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "stream.php", false, 2, (Object) null);
            if (!z) {
                builderUrl.addHeader("Range", "bytes=0-8192");
            }
            Response responseExecute = probeClient.newCall(builderUrl.build()).execute();
            try {
                Response response = responseExecute;
                int iCode = response.code();
                if (iCode == 401 || iCode == 403 || iCode == 404 || iCode >= 500) {
                    invalid = new ValidationResult.Invalid("Upstream HTTP " + iCode + " reddedildi");
                } else if (!response.getIsSuccessful() && iCode != 206) {
                    invalid = new ValidationResult.Invalid("Upstream HTTP " + iCode + " başarısız");
                } else {
                    String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                    String str = "";
                    if (strHeader$default == null) {
                        strHeader$default = "";
                    }
                    String lowerCase2 = strHeader$default.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    String lowerCase3 = response.request().url().getUrl().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) NanoHTTPD.MIME_HTML, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                        invalid = new ValidationResult.Invalid("HTML yanıtı döndü (medya değil)");
                    } else {
                        byte[] bArrBytes = response.peekBody(8192L).bytes();
                        try {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(new String(bArrBytes, Charsets.UTF_8));
                        } catch (Throwable th) {
                            Result.Companion companion3 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            objM11376constructorimpl = "";
                        }
                        Object obj = (String) objM11376constructorimpl;
                        if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "mpegurl", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/hls/", false, 2, (Object) null)) {
                            if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "#EXT-X-STREAM-INF", false, 2, (Object) null)) {
                                invalid = new ValidationResult.ValidLive(MediaSourceType.HLS, "HLS Master Playlist (#EXT-X-STREAM-INF)");
                            } else {
                                boolean zContains$default = StringsKt.contains$default((CharSequence) obj, (CharSequence) "#EXT-X-ENDLIST", false, 2, (Object) null);
                                boolean zContains$default2 = StringsKt.contains$default((CharSequence) obj, (CharSequence) "#EXT-X-MEDIA-SEQUENCE", false, 2, (Object) null);
                                if (!zContains$default) {
                                    if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "#EXTINF:", false, 2, (Object) null) || zContains$default2) {
                                        invalid = new ValidationResult.ValidLive(MediaSourceType.HLS, "Canlı TV (#EXTINF mevcut, ENDLIST yok)");
                                    } else if (!StringsKt.contains$default((CharSequence) obj, (CharSequence) "<MPD", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "dash+xml", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mpd", false, 2, (Object) null)) {
                                        if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "type=\"dynamic\"", false, 2, (Object) null)) {
                                            invalid = new ValidationResult.ValidLive(MediaSourceType.DASH, "DASH Dinamik Canlı Akış");
                                        } else {
                                            invalid = new ValidationResult.ValidVod(3600.0d, MediaSourceType.DASH, "DASH Statik VOD");
                                        }
                                    } else {
                                        String strHeader$default2 = Response.header$default(response, "Content-Length", null, 2, null);
                                        long jLongValue = (strHeader$default2 == null || (longOrNull = StringsKt.toLongOrNull(strHeader$default2)) == null) ? 0L : longOrNull.longValue();
                                        String strHeader$default3 = Response.header$default(response, HttpHeaders.CONTENT_RANGE, null, 2, null);
                                        str = strHeader$default3 != null ? strHeader$default3 : "";
                                        try {
                                            Result.Companion companion4 = Result.INSTANCE;
                                            objM11376constructorimpl3 = Result.m11376constructorimpl(StringsKt.contains$default((CharSequence) str, (CharSequence) "/", false, 2, (Object) null) ? StringsKt.toLongOrNull(StringsKt.trim((CharSequence) StringsKt.substringAfter$default(str, "/", (String) null, 2, (Object) null)).toString()) : null);
                                        } catch (Throwable th2) {
                                            Result.Companion companion5 = Result.INSTANCE;
                                            objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
                                            objM11376constructorimpl3 = null;
                                        }
                                        Long l = (Long) objM11376constructorimpl3;
                                        if (l != null) {
                                            jLongValue = l.longValue();
                                        }
                                        if (z || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/hls/", false, 2, (Object) null) || !(StringsKt.startsWith$default(lowerCase2, "video/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".mkv", false, 2, (Object) null))) {
                                            invalid = new ValidationResult.Indeterminate("200 OK alındı (tip: " + lowerCase2 + ")");
                                        } else if (1 <= jLongValue && jLongValue < 10000001) {
                                            invalid = new ValidationResult.Invalid("Küçük video dosyası / reklam (<10MB)");
                                        } else {
                                            invalid = new ValidationResult.ValidVod(1800.0d, MediaSourceType.PROGRESSIVE, "Progresif Video (" + (jLongValue / ((long) 1048576)) + " MB)");
                                        }
                                    }
                                } else {
                                    try {
                                        Result.Companion companion6 = Result.INSTANCE;
                                        ResponseBody responseBodyBody = response.body();
                                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                        if (strString != null) {
                                            str = strString;
                                        }
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(str);
                                    } catch (Throwable th3) {
                                        Result.Companion companion7 = Result.INSTANCE;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                                    }
                                    if (!Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                        obj = objM11376constructorimpl2;
                                    }
                                    Matcher matcher = EXTINF_REGEX.matcher((String) obj);
                                    double dDoubleValue = 0.0d;
                                    while (matcher.find()) {
                                        String strGroup = matcher.group(1);
                                        dDoubleValue += (strGroup == null || (doubleOrNull = StringsKt.toDoubleOrNull(strGroup)) == null) ? 0.0d : doubleOrNull.doubleValue();
                                    }
                                    if (1.0d <= dDoubleValue && dDoubleValue <= 180.0d) {
                                        invalid = new ValidationResult.Invalid("Kısa video / reklam elendi (" + ((int) dDoubleValue) + "s < 3dk)");
                                    } else {
                                        invalid = new ValidationResult.ValidVod(dDoubleValue, MediaSourceType.HLS, "Dizi/Film VOD (" + ((int) (dDoubleValue / ((double) 60))) + " dakika)");
                                    }
                                }
                            }
                        } else if (!StringsKt.contains$default((CharSequence) obj, (CharSequence) "<MPD", false, 2, (Object) null)) {
                            if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "type=\"dynamic\"", false, 2, (Object) null)) {
                                invalid = new ValidationResult.ValidLive(MediaSourceType.DASH, "DASH Dinamik Canlı Akış");
                            } else {
                                invalid = new ValidationResult.ValidVod(3600.0d, MediaSourceType.DASH, "DASH Statik VOD");
                            }
                        } else if (StringsKt.contains$default((CharSequence) obj, (CharSequence) "type=\"dynamic\"", false, 2, (Object) null)) {
                            invalid = new ValidationResult.ValidLive(MediaSourceType.DASH, "DASH Dinamik Canlı Akış");
                        } else {
                            invalid = new ValidationResult.ValidVod(3600.0d, MediaSourceType.DASH, "DASH Statik VOD");
                        }
                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(indeterminateM11376constructorimpl);
                        if (thM11379exceptionOrNullimpl != null) {
                            Log.d(TAG, "Probe istisnası: " + thM11379exceptionOrNullimpl.getMessage());
                            indeterminateM11376constructorimpl = new ValidationResult.Indeterminate("Ağ hatası: " + thM11379exceptionOrNullimpl.getMessage());
                        }
                        return (ValidationResult) indeterminateM11376constructorimpl;
                    }
                }
                CloseableKt.closeFinally(responseExecute, null);
                indeterminateM11376constructorimpl = Result.m11376constructorimpl(invalid);
                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(indeterminateM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.d(TAG, "Probe istisnası: " + thM11379exceptionOrNullimpl.getMessage());
                    indeterminateM11376constructorimpl = new ValidationResult.Indeterminate("Ağ hatası: " + thM11379exceptionOrNullimpl.getMessage());
                }
                return (ValidationResult) indeterminateM11376constructorimpl;
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    CloseableKt.closeFinally(responseExecute, th4);
                    throw th5;
                }
            }
        } catch (Throwable th6) {
            Result.Companion companion8 = Result.INSTANCE;
            indeterminateM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th6));
        }
    }
}
