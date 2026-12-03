package com.gunes.tv;

import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigComponent;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.net.URI;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: CloseLoadResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000|\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u0012\n\u0002\b\r\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002efB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0017\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u0005H\u0000¢\u0006\u0002\b\u0018J\u0017\u0010\u0019\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000¢\u0006\u0002\b\u001aJ\u0017\u0010\u001b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000¢\u0006\u0002\b\u001cJ\u0015\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000¢\u0006\u0002\b\u001eJ\u0015\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005H\u0000¢\u0006\u0002\b!J*\u0010\"\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\b\b\u0002\u0010&\u001a\u00020'H\u0002J\u001e\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010)2\u0006\u0010*\u001a\u00020\u0005H\u0002J\u0010\u0010+\u001a\u00020'2\b\u0010,\u001a\u0004\u0018\u00010\u0005J\u0010\u0010-\u001a\u00020'2\b\u0010,\u001a\u0004\u0018\u00010\u0005J\u0010\u0010.\u001a\u00020'2\b\u0010,\u001a\u0004\u0018\u00010\u0005J\u0018\u0010/\u001a\u0004\u0018\u00010\u00052\u0006\u00100\u001a\u00020\u00052\u0006\u00101\u001a\u00020\u0005J$\u00102\u001a\u0004\u0018\u00010\u00052\u0006\u00103\u001a\u00020\u00052\b\b\u0002\u0010#\u001a\u00020$2\b\b\u0002\u0010%\u001a\u00020$J\u0017\u00104\u001a\u0004\u0018\u00010\u00052\u0006\u00105\u001a\u00020\u0005H\u0000¢\u0006\u0002\b6J\u0012\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u00108\u001a\u00020\u0005H\u0002J,\u00109\u001a\b\u0012\u0004\u0012\u00020;0:2\u0006\u00100\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u00052\u000e\b\u0002\u0010=\u001a\b\u0012\u0004\u0012\u00020\u00050:J\u0017\u0010>\u001a\u0004\u0018\u00010\u00052\u0006\u0010?\u001a\u00020\u0005H\u0000¢\u0006\u0002\b@J\u001d\u0010A\u001a\u00020$2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u0005H\u0000¢\u0006\u0002\bCJa\u0010D\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050:\u0012\n\u0012\b\u0012\u0004\u0012\u00020;0:0)2\u0006\u00100\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u00052\u0010\b\u0002\u0010E\u001a\n\u0012\u0004\u0012\u00020F\u0018\u00010:2\u0018\b\u0002\u0010G\u001a\u0012\u0012\u0004\u0012\u00020I\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0018\u00010HH\u0000¢\u0006\u0002\bJJ\u0018\u0010K\u001a\u0004\u0018\u00010L2\u0006\u00100\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u0005J\u0018\u0010M\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u0005H\u0002J\u001d\u0010N\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u0005H\u0000¢\u0006\u0002\bOJ&\u0010P\u001a\u0004\u0018\u00010\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\u0006\u0010S\u001a\u00020\u0005H\u0002J.\u0010T\u001a\u00020U2\u0006\u0010,\u001a\u00020\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\b\u0010V\u001a\u0004\u0018\u00010\u0005H\u0002J0\u0010W\u001a\u0004\u0018\u00010\u00052\u0006\u0010,\u001a\u00020\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\b\u0010V\u001a\u0004\u0018\u00010\u0005H\u0002J&\u0010X\u001a\u0004\u0018\u00010Y2\u0006\u0010,\u001a\u00020\u00052\u0014\b\u0002\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RJ\u0018\u0010[\u001a\u00020'2\u0006\u0010\\\u001a\u00020\u00052\u0006\u0010]\u001a\u00020\u0005H\u0002J&\u0010^\u001a\u00020\u00052\u0006\u0010_\u001a\u00020\u00052\f\u0010=\u001a\b\u0012\u0004\u0012\u00020\u00050:2\u0006\u0010`\u001a\u00020$H\u0002J7\u0010a\u001a\u0010\u0012\u0004\u0012\u00020I\u0012\u0006\u0012\u0004\u0018\u00010\u00050H2\u0006\u0010<\u001a\u00020\u00052\u0012\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RH\u0000¢\u0006\u0002\bbJ0\u0010c\u001a\u0004\u0018\u00010Y2\u0006\u0010?\u001a\u00020\u00052\b\u0010d\u001a\u0004\u0018\u00010\u00052\u0012\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006g"}, d2 = {"Lcom/gunes/tv/CloseLoadResolver;", "", "<init>", "()V", "TAG", "", "BASE64_INV", "", "SOURCES_FILE_REGEX", "Lkotlin/text/Regex;", "PROP_STREAM_REGEX", "WINDOW_ASSIGN_B64_REGEX", "QUOTED_B64_TOKEN_REGEX", "GENERIC_DECODE_CALL_REGEX", "HEX_ESCAPE_REGEX", "DIRECT_STREAM_REGEX", "TRACK_TAG_REGEX", "ATTR_REGEX", "JS_SUB_OBJECT_REGEX", "JS_SUB_SIMPLE_REGEX", "IFRAME_ATTR_FALLBACK_REGEX", "safeBase64DecodeBytes", "", TvContractCompat.PARAM_INPUT, "safeBase64DecodeBytes$app_release", "safeBase64DecodeUtf8", "safeBase64DecodeUtf8$app_release", "safeBase64DecodeLatin1", "safeBase64DecodeLatin1$app_release", "rot13", "rot13$app_release", "unescapeHexEscapes", "text", "unescapeHexEscapes$app_release", "shiftString", "shiftMod", "", "shiftOffset", "subtract", "", "parseHostAndPath", "Lkotlin/Pair;", "rawUrl", "isCloseLoadEmbedUrl", ImagesContract.URL, "isFilmMakinesiPageUrl", "isSupportedUrl", "extractEmbedIframeFromPageHtml", "html", "pageUrl", "decodeCloseLoadToken", "token", "normalizeAndValidateStreamCandidate", "raw", "normalizeAndValidateStreamCandidate$app_release", "extractUrlFromJsonPayload", "jsonText", "extractSubtitlesFromHtml", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "baseUrl", "unpackedScripts", "extractEmbedVideoId", "embedUrl", "extractEmbedVideoId$app_release", "scoreStreamCandidate", "candidateUrl", "scoreStreamCandidate$app_release", "extractRankedCandidatesFromEmbedHtml", "pipelinesOverride", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;", "httpExecutor", "Lkotlin/Function1;", "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;", "extractRankedCandidatesFromEmbedHtml$app_release", "extractFromEmbedHtml", "Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;", "resolveRelativeUrlIfRooted", "resolveRelativeUrl", "resolveRelativeUrl$app_release", "findHeaderCaseInsensitive", "headers", "", "name", "buildHttpRequest", "Lokhttp3/Request;", "refererOverride", "fetchHtmlSync", "resolveSync", "Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;", "initialHeaders", "sharesRootDomain", "urlA", "urlB", "buildDiagnosticHints", "embedHtml", "candidateCount", "buildRecipeHttpExecutor", "buildRecipeHttpExecutor$app_release", "resolveEmbedSync", "refererPageUrl", "ExtractedEmbed", "ResolvedMedia", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CloseLoadResolver {
    public static final int $stable;
    private static final Regex ATTR_REGEX;
    private static final int[] BASE64_INV;
    private static final Regex DIRECT_STREAM_REGEX;
    private static final Regex GENERIC_DECODE_CALL_REGEX;
    private static final Regex HEX_ESCAPE_REGEX;
    private static final Regex IFRAME_ATTR_FALLBACK_REGEX;
    public static final CloseLoadResolver INSTANCE = new CloseLoadResolver();
    private static final Regex JS_SUB_OBJECT_REGEX;
    private static final Regex JS_SUB_SIMPLE_REGEX;
    private static final Regex PROP_STREAM_REGEX;
    private static final Regex QUOTED_B64_TOKEN_REGEX;
    private static final Regex SOURCES_FILE_REGEX;
    private static final String TAG = "CloseLoadResolver";
    private static final Regex TRACK_TAG_REGEX;
    private static final Regex WINDOW_ASSIGN_B64_REGEX;

    private CloseLoadResolver() {
    }

    /* JADX INFO: compiled from: CloseLoadResolver.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J#\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;", "", "streamUrl", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/List;)V", "getStreamUrl", "()Ljava/lang/String;", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ExtractedEmbed {
        public static final int $stable = 8;
        private final String streamUrl;
        private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ExtractedEmbed copy$default(ExtractedEmbed extractedEmbed, String str, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = extractedEmbed.streamUrl;
            }
            if ((i & 2) != 0) {
                list = extractedEmbed.subtitles;
            }
            return extractedEmbed.copy(str, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> component2() {
            return this.subtitles;
        }

        public final ExtractedEmbed copy(String streamUrl, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            return new ExtractedEmbed(streamUrl, subtitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ExtractedEmbed)) {
                return false;
            }
            ExtractedEmbed extractedEmbed = (ExtractedEmbed) other;
            return Intrinsics.areEqual(this.streamUrl, extractedEmbed.streamUrl) && Intrinsics.areEqual(this.subtitles, extractedEmbed.subtitles);
        }

        public int hashCode() {
            return (this.streamUrl.hashCode() * 31) + this.subtitles.hashCode();
        }

        public String toString() {
            return "ExtractedEmbed(streamUrl=" + this.streamUrl + ", subtitles=" + this.subtitles + ")";
        }

        public ExtractedEmbed(String streamUrl, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            this.streamUrl = streamUrl;
            this.subtitles = subtitles;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public /* synthetic */ ExtractedEmbed(String str, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, (i & 2) != 0 ? CollectionsKt.emptyList() : list);
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
            return this.subtitles;
        }
    }

    /* JADX INFO: compiled from: CloseLoadResolver.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\t0\bHÆ\u0003JC\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;", "", "streamUrl", "", "headers", "", "detectedReferer", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getDetectedReferer", "getSubtitles", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ResolvedMedia {
        public static final int $stable = 8;
        private final String detectedReferer;
        private final Map<String, String> headers;
        private final String streamUrl;
        private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ResolvedMedia copy$default(ResolvedMedia resolvedMedia, String str, Map map, String str2, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = resolvedMedia.streamUrl;
            }
            if ((i & 2) != 0) {
                map = resolvedMedia.headers;
            }
            if ((i & 4) != 0) {
                str2 = resolvedMedia.detectedReferer;
            }
            if ((i & 8) != 0) {
                list = resolvedMedia.subtitles;
            }
            return resolvedMedia.copy(str, map, str2, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> component2() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDetectedReferer() {
            return this.detectedReferer;
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> component4() {
            return this.subtitles;
        }

        public final ResolvedMedia copy(String streamUrl, Map<String, String> headers, String detectedReferer, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            return new ResolvedMedia(streamUrl, headers, detectedReferer, subtitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ResolvedMedia)) {
                return false;
            }
            ResolvedMedia resolvedMedia = (ResolvedMedia) other;
            return Intrinsics.areEqual(this.streamUrl, resolvedMedia.streamUrl) && Intrinsics.areEqual(this.headers, resolvedMedia.headers) && Intrinsics.areEqual(this.detectedReferer, resolvedMedia.detectedReferer) && Intrinsics.areEqual(this.subtitles, resolvedMedia.subtitles);
        }

        public int hashCode() {
            return (((((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.detectedReferer.hashCode()) * 31) + this.subtitles.hashCode();
        }

        public String toString() {
            return "ResolvedMedia(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", detectedReferer=" + this.detectedReferer + ", subtitles=" + this.subtitles + ")";
        }

        public ResolvedMedia(String streamUrl, Map<String, String> headers, String detectedReferer, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            this.streamUrl = streamUrl;
            this.headers = headers;
            this.detectedReferer = detectedReferer;
            this.subtitles = subtitles;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final String getDetectedReferer() {
            return this.detectedReferer;
        }

        public /* synthetic */ ResolvedMedia(String str, Map map, String str2, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, str2, (i & 8) != 0 ? CollectionsKt.emptyList() : list);
        }

        public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
            return this.subtitles;
        }
    }

    static {
        int[] iArr = new int[256];
        for (int i = 0; i < 256; i++) {
            iArr[i] = -1;
        }
        for (char c = 'A'; c < '['; c = (char) (c + 1)) {
            iArr[c] = c - 'A';
        }
        for (char c2 = 'a'; c2 < '{'; c2 = (char) (c2 + 1)) {
            iArr[c2] = c2 - 'G';
        }
        for (char c3 = '0'; c3 < ':'; c3 = (char) (c3 + 1)) {
            iArr[c3] = c3 + 4;
        }
        iArr[43] = 62;
        iArr[47] = 63;
        BASE64_INV = iArr;
        SOURCES_FILE_REGEX = new Regex("sources\\s*:\\s*\\[\\s*\\{[^}]*?\\b(?:file|src)\\s*:\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE);
        PROP_STREAM_REGEX = new Regex("[\"']?(?:file|src|source|hls|stream|video_url|stream_url|playlist)[\"']?\\s*[:=]\\s*[\"']([^\"'\\s<>]{12,})[\"']", RegexOption.IGNORE_CASE);
        WINDOW_ASSIGN_B64_REGEX = new Regex("window\\s*\\[\\s*[\"'][^\"']+[\"']\\s*\\]\\s*=\\s*[\"']([A-Za-z0-9+/=_-]{24,})[\"']", RegexOption.IGNORE_CASE);
        QUOTED_B64_TOKEN_REGEX = new Regex("[\"']([A-Za-z0-9+/=_-]{32,})[\"']");
        GENERIC_DECODE_CALL_REGEX = new Regex("(?:dc_\\w+|getSC|getFile|decode\\w*|atob)\\s*\\(\\s*[\"']([A-Za-z0-9+/=_-]{20,})[\"']\\s*\\)", RegexOption.IGNORE_CASE);
        HEX_ESCAPE_REGEX = new Regex("\\\\x([0-9a-fA-F]{2})");
        DIRECT_STREAM_REGEX = new Regex("(https?://[^\\s\"'<>\\\\]+?(?:\\.(?:m3u8|mpd|mp4)|master\\.txt|playlist\\.txt|/hls/)[^\\s\"'<>\\\\]*)", RegexOption.IGNORE_CASE);
        TRACK_TAG_REGEX = new Regex("<track\\b([^>]+)>", RegexOption.IGNORE_CASE);
        ATTR_REGEX = new Regex("([a-zA-Z_:][-a-zA-Z0-9_:.]*)\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)')");
        JS_SUB_OBJECT_REGEX = new Regex("\\{[^{}]{0,400}\\b(?:file|src|url)\\s*:\\s*[\"']([^\"']+\\.(?:vtt|srt)[^\"']*)[\"'][^{}]{0,400}\\}", (Set<? extends RegexOption>) SetsKt.setOf((Object[]) new RegexOption[]{RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL}));
        JS_SUB_SIMPLE_REGEX = new Regex("[\"']?(?:file|src|url)[\"']?\\s*:\\s*[\"']([^\"']+\\.(?:vtt|srt)[^\"']*)[\"']", RegexOption.IGNORE_CASE);
        IFRAME_ATTR_FALLBACK_REGEX = new Regex("<iframe[^>]+(?:data-src|data-lazy-src|data-embed|data-url|src)\\s*=\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE);
        $stable = 8;
    }

    public final byte[] safeBase64DecodeBytes$app_release(String input) {
        byte[] bArr;
        int i;
        Intrinsics.checkNotNullParameter(input, "input");
        StringBuilder sb = new StringBuilder(input.length());
        int length = input.length();
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = input.charAt(i2);
            if (!CharsKt.isWhitespace(cCharAt)) {
                if (cCharAt == '-') {
                    sb.append('+');
                } else if (cCharAt == '_') {
                    sb.append('/');
                } else {
                    sb.append(cCharAt);
                }
            }
        }
        String string = sb.toString();
        byte[] bArr2 = null;
        if (string.length() == 0 || string.length() % 4 == 1) {
            return null;
        }
        int length2 = string.length() % 4;
        if (length2 == 2) {
            string = string + "==";
        } else if (length2 == 3) {
            string = string + "=";
        }
        byte[] bArr3 = new byte[(string.length() / 4) * 3];
        int i3 = 0;
        int i4 = 0;
        while (i3 < string.length()) {
            char cCharAt2 = string.charAt(i3);
            char cCharAt3 = string.charAt(i3 + 1);
            char cCharAt4 = string.charAt(i3 + 2);
            char cCharAt5 = string.charAt(i3 + 3);
            int i5 = -1;
            int i6 = cCharAt2 < 256 ? BASE64_INV[cCharAt2] : -1;
            int i7 = cCharAt3 < 256 ? BASE64_INV[cCharAt3] : -1;
            if (i6 < 0 || i7 < 0) {
                return bArr2;
            }
            boolean z = cCharAt4 == '=';
            boolean z2 = cCharAt5 == '=';
            if (z && !z2) {
                return bArr2;
            }
            if (z || z2) {
                bArr = bArr2;
                if (i3 + 4 != string.length()) {
                    return bArr;
                }
            } else {
                bArr = bArr2;
            }
            if (z) {
                i = 0;
            } else {
                i = cCharAt4 < 256 ? BASE64_INV[cCharAt4] : -1;
            }
            if (z2) {
                i5 = 0;
            } else if (cCharAt5 < 256) {
                i5 = BASE64_INV[cCharAt5];
            }
            if (i < 0 || i5 < 0) {
                return bArr;
            }
            int i8 = (i << 6) | (i6 << 18) | (i7 << 12) | i5;
            int i9 = i4 + 1;
            bArr3[i4] = (byte) ((i8 >> 16) & 255);
            if (!z) {
                bArr3[i9] = (byte) ((i8 >> 8) & 255);
                i9 = i4 + 2;
            }
            if (z2) {
                i4 = i9;
            } else {
                i4 = i9 + 1;
                bArr3[i9] = (byte) (i8 & 255);
            }
            i3 += 4;
            bArr2 = bArr;
        }
        byte[] bArrCopyOf = Arrays.copyOf(bArr3, i4);
        Intrinsics.checkNotNullExpressionValue(bArrCopyOf, "copyOf(...)");
        return bArrCopyOf;
    }

    public final String safeBase64DecodeUtf8$app_release(String input) {
        Intrinsics.checkNotNullParameter(input, "input");
        byte[] bArrSafeBase64DecodeBytes$app_release = safeBase64DecodeBytes$app_release(input);
        if (bArrSafeBase64DecodeBytes$app_release == null) {
            return null;
        }
        return new String(bArrSafeBase64DecodeBytes$app_release, Charsets.UTF_8);
    }

    public final String safeBase64DecodeLatin1$app_release(String input) {
        Intrinsics.checkNotNullParameter(input, "input");
        byte[] bArrSafeBase64DecodeBytes$app_release = safeBase64DecodeBytes$app_release(input);
        if (bArrSafeBase64DecodeBytes$app_release == null) {
            return null;
        }
        return new String(bArrSafeBase64DecodeBytes$app_release, Charsets.ISO_8859_1);
    }

    public final String rot13$app_release(String input) {
        int i;
        Intrinsics.checkNotNullParameter(input, "input");
        StringBuilder sb = new StringBuilder(input.length());
        int length = input.length();
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = input.charAt(i2);
            int i3 = 97;
            if ('a' <= cCharAt && cCharAt < '{') {
                i = (cCharAt - 'T') % 26;
            } else {
                i3 = 65;
                if ('A' <= cCharAt && cCharAt < '[') {
                    i = (cCharAt - '4') % 26;
                }
                sb.append(cCharAt);
            }
            cCharAt = (char) (i + i3);
            sb.append(cCharAt);
        }
        return sb.toString();
    }

    public final String unescapeHexEscapes$app_release(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        String str = text;
        return !StringsKt.contains$default((CharSequence) str, (CharSequence) "\\x", false, 2, (Object) null) ? text : HEX_ESCAPE_REGEX.replace(str, new Function1() { // from class: com.gunes.tv.CloseLoadResolver$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CloseLoadResolver.unescapeHexEscapes$lambda$0((MatchResult) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence unescapeHexEscapes$lambda$0(MatchResult m) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(m, "m");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(String.valueOf((char) Integer.parseInt(m.getGroupValues().get(1), CharsKt.checkRadix(16))));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String value = m.getValue();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = value;
        }
        return (CharSequence) objM11376constructorimpl;
    }

    static /* synthetic */ String shiftString$default(CloseLoadResolver closeLoadResolver, String str, int i, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 8) != 0) {
            z = true;
        }
        return closeLoadResolver.shiftString(str, i, i2, z);
    }

    private final String shiftString(String input, int shiftMod, int shiftOffset, boolean subtract) {
        int iCoerceAtLeast = RangesKt.coerceAtLeast(shiftOffset, 1);
        StringBuilder sb = new StringBuilder(input.length());
        int length = input.length();
        for (int i = 0; i < length; i++) {
            int i2 = shiftMod % (i + iCoerceAtLeast);
            char cCharAt = input.charAt(i);
            sb.append((char) ((subtract ? cCharAt - i2 : cCharAt + i2) & 255));
        }
        return sb.toString();
    }

    private final Pair<String, String> parseHostAndPath(String rawUrl) {
        Object objM11376constructorimpl;
        String lowerCase;
        Pair pair;
        String lowerCase2;
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            if (StringsKt.startsWith$default(rawUrl, "//", false, 2, (Object) null)) {
                rawUrl = "https:" + rawUrl;
            }
            URI uri = new URI(StringsKt.trim((CharSequence) rawUrl).toString());
            String host = uri.getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            String str = "";
            if (lowerCase == null) {
                lowerCase = "";
            }
            if (StringsKt.isBlank(lowerCase)) {
                pair = null;
            } else {
                String path = uri.getPath();
                if (path != null) {
                    lowerCase2 = path.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                } else {
                    lowerCase2 = null;
                }
                if (lowerCase2 != null) {
                    str = lowerCase2;
                }
                pair = new Pair(lowerCase, str);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(pair);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (Pair) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    public final boolean isCloseLoadEmbedUrl(String url) {
        Pair<String, String> hostAndPath;
        String str = url;
        if (str == null || StringsKt.isBlank(str) || (hostAndPath = parseHostAndPath(url)) == null) {
            return false;
        }
        String strComponent1 = hostAndPath.component1();
        String strComponent2 = hostAndPath.component2();
        RemoteResolverManager.CloseLoadConfig closeLoadConfig = RemoteResolverManager.INSTANCE.getCloseLoadConfig();
        List<String> embedHostKeywords = closeLoadConfig.getEmbedHostKeywords();
        if (!(embedHostKeywords instanceof Collection) || !embedHostKeywords.isEmpty()) {
            for (String str2 : embedHostKeywords) {
                if (!StringsKt.isBlank(str2)) {
                    String lowerCase = str2.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) strComponent1, (CharSequence) lowerCase, false, 2, (Object) null)) {
                        return true;
                    }
                }
            }
        }
        List<String> pageDomains = closeLoadConfig.getPageDomains();
        if (!(pageDomains instanceof Collection) || !pageDomains.isEmpty()) {
            for (String str3 : pageDomains) {
                if (!StringsKt.isBlank(str3)) {
                    String lowerCase2 = str3.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) strComponent1, (CharSequence) lowerCase2, false, 2, (Object) null)) {
                        String str4 = strComponent2;
                        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "/video/embed/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "/embed/", false, 2, (Object) null)) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    public final boolean isFilmMakinesiPageUrl(String url) {
        Pair<String, String> hostAndPath;
        String str = url;
        if (str == null || StringsKt.isBlank(str) || isCloseLoadEmbedUrl(url) || (hostAndPath = parseHostAndPath(url)) == null) {
            return false;
        }
        String strComponent1 = hostAndPath.component1();
        List<String> pageDomains = RemoteResolverManager.INSTANCE.getCloseLoadConfig().getPageDomains();
        if ((pageDomains instanceof Collection) && pageDomains.isEmpty()) {
            return false;
        }
        for (String str2 : pageDomains) {
            if (!StringsKt.isBlank(str2)) {
                String lowerCase = str2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (StringsKt.contains$default((CharSequence) strComponent1, (CharSequence) lowerCase, false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean isSupportedUrl(String url) {
        return isCloseLoadEmbedUrl(url) || isFilmMakinesiPageUrl(url);
    }

    public final String extractEmbedIframeFromPageHtml(String html, String pageUrl) {
        String string;
        String string2;
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        String str = html;
        if (StringsKt.isBlank(str)) {
            return null;
        }
        Iterator it = Regex.findAll$default(RemoteResolverManager.INSTANCE.getCloseLoadConfig().getPageIframeRegexObj(), str, 0, 2, null).iterator();
        while (true) {
            if (it.hasNext()) {
                String str2 = (String) CollectionsKt.getOrNull(((MatchResult) it.next()).getGroupValues(), 1);
                String strReplace$default = (str2 == null || (string2 = StringsKt.trim((CharSequence) str2).toString()) == null) ? null : StringsKt.replace$default(string2, "\\/", "/", false, 4, (Object) null);
                String str3 = strReplace$default != null ? strReplace$default : "";
                String str4 = str3;
                if (!StringsKt.isBlank(str4) && !StringsKt.contains((CharSequence) str4, (CharSequence) "about:blank", true)) {
                    String strResolveRelativeUrl$app_release = resolveRelativeUrl$app_release(str3, pageUrl);
                    if (isCloseLoadEmbedUrl(strResolveRelativeUrl$app_release)) {
                        return strResolveRelativeUrl$app_release;
                    }
                }
            } else {
                Iterator it2 = Regex.findAll$default(IFRAME_ATTR_FALLBACK_REGEX, str, 0, 2, null).iterator();
                while (it2.hasNext()) {
                    String str5 = (String) CollectionsKt.getOrNull(((MatchResult) it2.next()).getGroupValues(), 1);
                    String strReplace$default2 = (str5 == null || (string = StringsKt.trim((CharSequence) str5).toString()) == null) ? null : StringsKt.replace$default(string, "\\/", "/", false, 4, (Object) null);
                    if (strReplace$default2 == null) {
                        strReplace$default2 = "";
                    }
                    String str6 = strReplace$default2;
                    if (!StringsKt.isBlank(str6) && !StringsKt.contains((CharSequence) str6, (CharSequence) "about:blank", true)) {
                        String strResolveRelativeUrl$app_release2 = resolveRelativeUrl$app_release(strReplace$default2, pageUrl);
                        if (isCloseLoadEmbedUrl(strResolveRelativeUrl$app_release2)) {
                            return strResolveRelativeUrl$app_release2;
                        }
                    }
                }
                return null;
            }
        }
    }

    public static /* synthetic */ String decodeCloseLoadToken$default(CloseLoadResolver closeLoadResolver, String str, int i, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i = RemoteResolverManager.INSTANCE.getCloseLoadConfig().getShiftMod();
        }
        if ((i3 & 4) != 0) {
            i2 = RemoteResolverManager.INSTANCE.getCloseLoadConfig().getShiftOffset();
        }
        return closeLoadResolver.decodeCloseLoadToken(str, i, i2);
    }

    public final String decodeCloseLoadToken(String token, int shiftMod, int shiftOffset) {
        String strNormalizeAndValidateStreamCandidate$app_release;
        String strNormalizeAndValidateStreamCandidate$app_release2;
        String strNormalizeAndValidateStreamCandidate$app_release3;
        String strNormalizeAndValidateStreamCandidate$app_release4;
        String strNormalizeAndValidateStreamCandidate$app_release5;
        String strNormalizeAndValidateStreamCandidate$app_release6;
        String strNormalizeAndValidateStreamCandidate$app_release7;
        String strNormalizeAndValidateStreamCandidate$app_release8;
        String strNormalizeAndValidateStreamCandidate$app_release9;
        String strNormalizeAndValidateStreamCandidate$app_release10;
        String strNormalizeAndValidateStreamCandidate$app_release11;
        Intrinsics.checkNotNullParameter(token, "token");
        String strTrim = StringsKt.trim(StringsKt.trim((CharSequence) token).toString(), '\"', '\'');
        if (strTrim.length() < 12) {
            return null;
        }
        String strSafeBase64DecodeUtf8$app_release = safeBase64DecodeUtf8$app_release(strTrim);
        if (strSafeBase64DecodeUtf8$app_release != null) {
            CloseLoadResolver closeLoadResolver = INSTANCE;
            String strNormalizeAndValidateStreamCandidate$app_release12 = closeLoadResolver.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release);
            if (strNormalizeAndValidateStreamCandidate$app_release12 != null) {
                return strNormalizeAndValidateStreamCandidate$app_release12;
            }
            String strSafeBase64DecodeUtf8$app_release2 = closeLoadResolver.safeBase64DecodeUtf8$app_release(strSafeBase64DecodeUtf8$app_release);
            if (strSafeBase64DecodeUtf8$app_release2 != null && (strNormalizeAndValidateStreamCandidate$app_release11 = closeLoadResolver.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release2)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release11;
            }
            String strRot13$app_release = closeLoadResolver.rot13$app_release(strSafeBase64DecodeUtf8$app_release);
            String strNormalizeAndValidateStreamCandidate$app_release13 = closeLoadResolver.normalizeAndValidateStreamCandidate$app_release(strRot13$app_release);
            if (strNormalizeAndValidateStreamCandidate$app_release13 != null) {
                return strNormalizeAndValidateStreamCandidate$app_release13;
            }
            String strSafeBase64DecodeUtf8$app_release3 = closeLoadResolver.safeBase64DecodeUtf8$app_release(strRot13$app_release);
            if (strSafeBase64DecodeUtf8$app_release3 != null && (strNormalizeAndValidateStreamCandidate$app_release10 = closeLoadResolver.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release3)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release10;
            }
            String strSafeBase64DecodeUtf8$app_release4 = closeLoadResolver.safeBase64DecodeUtf8$app_release(StringsKt.reversed((CharSequence) strRot13$app_release).toString());
            if (strSafeBase64DecodeUtf8$app_release4 != null && (strNormalizeAndValidateStreamCandidate$app_release9 = closeLoadResolver.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release4)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release9;
            }
        }
        String string = StringsKt.reversed((CharSequence) strTrim).toString();
        String strSafeBase64DecodeUtf8$app_release5 = safeBase64DecodeUtf8$app_release(string);
        if (strSafeBase64DecodeUtf8$app_release5 != null && (strNormalizeAndValidateStreamCandidate$app_release8 = INSTANCE.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release5)) != null) {
            return strNormalizeAndValidateStreamCandidate$app_release8;
        }
        String strSafeBase64DecodeUtf8$app_release6 = safeBase64DecodeUtf8$app_release(rot13$app_release(string));
        if (strSafeBase64DecodeUtf8$app_release6 != null && (strNormalizeAndValidateStreamCandidate$app_release7 = INSTANCE.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release6)) != null) {
            return strNormalizeAndValidateStreamCandidate$app_release7;
        }
        String strSafeBase64DecodeUtf8$app_release7 = safeBase64DecodeUtf8$app_release(StringsKt.reversed((CharSequence) rot13$app_release(strTrim)).toString());
        if (strSafeBase64DecodeUtf8$app_release7 != null && (strNormalizeAndValidateStreamCandidate$app_release6 = INSTANCE.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release7)) != null) {
            return strNormalizeAndValidateStreamCandidate$app_release6;
        }
        String strSafeBase64DecodeLatin1$app_release = safeBase64DecodeLatin1$app_release(strTrim);
        if (strSafeBase64DecodeLatin1$app_release != null) {
            String string2 = StringsKt.reversed((CharSequence) strSafeBase64DecodeLatin1$app_release).toString();
            CloseLoadResolver closeLoadResolver2 = INSTANCE;
            String strNormalizeAndValidateStreamCandidate$app_release14 = closeLoadResolver2.normalizeAndValidateStreamCandidate$app_release(string2);
            if (strNormalizeAndValidateStreamCandidate$app_release14 != null) {
                return strNormalizeAndValidateStreamCandidate$app_release14;
            }
            String strSafeBase64DecodeUtf8$app_release8 = closeLoadResolver2.safeBase64DecodeUtf8$app_release(string2);
            if (strSafeBase64DecodeUtf8$app_release8 != null && (strNormalizeAndValidateStreamCandidate$app_release5 = closeLoadResolver2.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release8)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release5;
            }
            boolean[] zArr = {true, false};
            for (int i = 0; i < 2; i++) {
                boolean z = zArr[i];
                CloseLoadResolver closeLoadResolver3 = INSTANCE;
                String strShiftString = closeLoadResolver3.shiftString(string2, shiftMod, shiftOffset, z);
                String strNormalizeAndValidateStreamCandidate$app_release15 = closeLoadResolver3.normalizeAndValidateStreamCandidate$app_release(strShiftString);
                if (strNormalizeAndValidateStreamCandidate$app_release15 != null) {
                    return strNormalizeAndValidateStreamCandidate$app_release15;
                }
                String strSafeBase64DecodeUtf8$app_release9 = closeLoadResolver3.safeBase64DecodeUtf8$app_release(strShiftString);
                if (strSafeBase64DecodeUtf8$app_release9 != null && (strNormalizeAndValidateStreamCandidate$app_release4 = closeLoadResolver3.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release9)) != null) {
                    return strNormalizeAndValidateStreamCandidate$app_release4;
                }
                String string3 = StringsKt.reversed((CharSequence) closeLoadResolver3.shiftString(strSafeBase64DecodeLatin1$app_release, shiftMod, shiftOffset, z)).toString();
                String strNormalizeAndValidateStreamCandidate$app_release16 = closeLoadResolver3.normalizeAndValidateStreamCandidate$app_release(string3);
                if (strNormalizeAndValidateStreamCandidate$app_release16 != null) {
                    return strNormalizeAndValidateStreamCandidate$app_release16;
                }
                String strSafeBase64DecodeUtf8$app_release10 = closeLoadResolver3.safeBase64DecodeUtf8$app_release(string3);
                if (strSafeBase64DecodeUtf8$app_release10 != null && (strNormalizeAndValidateStreamCandidate$app_release3 = closeLoadResolver3.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release10)) != null) {
                    return strNormalizeAndValidateStreamCandidate$app_release3;
                }
            }
            CloseLoadResolver closeLoadResolver4 = INSTANCE;
            String strRot13$app_release2 = closeLoadResolver4.rot13$app_release(string2);
            String strNormalizeAndValidateStreamCandidate$app_release17 = closeLoadResolver4.normalizeAndValidateStreamCandidate$app_release(strRot13$app_release2);
            if (strNormalizeAndValidateStreamCandidate$app_release17 != null) {
                return strNormalizeAndValidateStreamCandidate$app_release17;
            }
            String strSafeBase64DecodeUtf8$app_release11 = closeLoadResolver4.safeBase64DecodeUtf8$app_release(strRot13$app_release2);
            if (strSafeBase64DecodeUtf8$app_release11 != null && (strNormalizeAndValidateStreamCandidate$app_release2 = closeLoadResolver4.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release11)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release2;
            }
        }
        String strSafeBase64DecodeUtf8$app_release12 = safeBase64DecodeUtf8$app_release(rot13$app_release(strTrim));
        if (strSafeBase64DecodeUtf8$app_release12 != null) {
            CloseLoadResolver closeLoadResolver5 = INSTANCE;
            String strNormalizeAndValidateStreamCandidate$app_release18 = closeLoadResolver5.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release12);
            if (strNormalizeAndValidateStreamCandidate$app_release18 != null) {
                return strNormalizeAndValidateStreamCandidate$app_release18;
            }
            String strSafeBase64DecodeUtf8$app_release13 = closeLoadResolver5.safeBase64DecodeUtf8$app_release(StringsKt.reversed((CharSequence) strSafeBase64DecodeUtf8$app_release12).toString());
            if (strSafeBase64DecodeUtf8$app_release13 != null && (strNormalizeAndValidateStreamCandidate$app_release = closeLoadResolver5.normalizeAndValidateStreamCandidate$app_release(strSafeBase64DecodeUtf8$app_release13)) != null) {
                return strNormalizeAndValidateStreamCandidate$app_release;
            }
        }
        return null;
    }

    public final String normalizeAndValidateStreamCandidate$app_release(String raw) {
        Object objM11376constructorimpl;
        String lowerCase;
        Intrinsics.checkNotNullParameter(raw, "raw");
        String strTrim = StringsKt.trim(StringsKt.trim((CharSequence) StringsKt.replace$default(IframeVideoExtractorNavigationKt.unescapeUnicode(raw), "\\/", "/", false, 4, (Object) null)).toString(), '\"', '\'');
        if (StringsKt.isBlank(strTrim)) {
            return null;
        }
        if (StringsKt.startsWith$default(strTrim, "{", false, 2, (Object) null)) {
            return extractUrlFromJsonPayload(strTrim);
        }
        if (StringsKt.startsWith$default(strTrim, "//", false, 2, (Object) null)) {
            strTrim = "https:" + strTrim;
        } else if (!StringsKt.startsWith(strTrim, "http://", true) && !StringsKt.startsWith(strTrim, "https://", true)) {
            return null;
        }
        String str = strTrim;
        for (int i = 0; i < str.length(); i++) {
            if (Intrinsics.compare((int) str.charAt(i), 32) <= 0) {
                return null;
            }
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            objM11376constructorimpl = Result.m11376constructorimpl(new URI(strTrim));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        URI uri = (URI) objM11376constructorimpl;
        if (uri == null) {
            return null;
        }
        String host = uri.getHost();
        if (host != null) {
            lowerCase = host.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str2 = lowerCase;
        if (StringsKt.isBlank(str2) || !StringsKt.contains$default((CharSequence) str2, '.', false, 2, (Object) null)) {
            return null;
        }
        String lowerCase2 = StringsKt.substringBefore$default(StringsKt.substringBefore$default(strTrim, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String lowerCase3 = strTrim.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        if (StringsKt.endsWith$default(lowerCase2, ".png", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".jpg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".jpeg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".webp", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".gif", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".svg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".css", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".js", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".srt", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".ico", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".woff", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".woff2", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".html", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".htm", false, 2, (Object) null)) {
            return null;
        }
        String str3 = lowerCase3;
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/video/embed/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/ad/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "doubleclick", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "googlesyndication", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "pixel", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "favicon", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "preview.", false, 2, (Object) null) || UnifiedNetworkInterceptor.INSTANCE.isAdOrPreviewMediaUrl(lowerCase3)) {
            return null;
        }
        List<String> extraBlockedHosts = RemoteResolverManager.INSTANCE.getBrowserRules().getExtraBlockedHosts();
        if (!(extraBlockedHosts instanceof Collection) || !extraBlockedHosts.isEmpty()) {
            for (String str4 : extraBlockedHosts) {
                if (!StringsKt.isBlank(str4)) {
                    String lowerCase4 = str4.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) str3, (CharSequence) lowerCase4, false, 2, (Object) null)) {
                        return null;
                    }
                }
            }
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/hls/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/manifest", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/stream/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/playlist", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/video/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/play/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mkv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mov", false, 2, (Object) null)) {
            return strTrim;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0073  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:5:0x0010 A[EDGE_INSN: B:5:0x0010->B:52:0x00e7 BREAK  A[LOOP:0: B:7:0x0032->B:68:0x0032]] */
    private final String extractUrlFromJsonPayload(String jsonText) {
        Object objM11376constructorimpl;
        JsonArray asJsonArray;
        String asString;
        String strNormalizeAndValidateStreamCandidate$app_release;
        String strNormalizeAndValidateStreamCandidate$app_release2;
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            JsonElement string = JsonParser.parseString(jsonText);
            if (!string.isJsonObject()) {
                strNormalizeAndValidateStreamCandidate$app_release2 = null;
                break;
            }
            JsonObject asJsonObject = string.getAsJsonObject();
            Iterator it = CollectionsKt.listOf((Object[]) new String[]{"file", "src", "stream", "playlist", "tm", "cm"}).iterator();
            while (true) {
                if (it.hasNext()) {
                    JsonElement jsonElement = asJsonObject.get((String) it.next());
                    if (jsonElement != null && jsonElement.isJsonPrimitive()) {
                        String asString2 = jsonElement.getAsString();
                        Intrinsics.checkNotNullExpressionValue(asString2, "getAsString(...)");
                        strNormalizeAndValidateStreamCandidate$app_release2 = normalizeAndValidateStreamCandidate$app_release(asString2);
                        if (strNormalizeAndValidateStreamCandidate$app_release2 != null) {
                            break;
                        }
                    }
                } else {
                    JsonElement jsonElement2 = asJsonObject.get("sources");
                    if (jsonElement2 == null) {
                        asJsonArray = null;
                    } else {
                        if (!jsonElement2.isJsonArray()) {
                            jsonElement2 = null;
                        }
                        if (jsonElement2 != null) {
                            asJsonArray = jsonElement2.getAsJsonArray();
                        } else {
                            asJsonArray = null;
                        }
                    }
                    if (asJsonArray == null) {
                        strNormalizeAndValidateStreamCandidate$app_release2 = null;
                        break;
                    }
                    Iterator<JsonElement> it2 = asJsonArray.iterator();
                    Intrinsics.checkNotNullExpressionValue(it2, "iterator(...)");
                    loop1: while (true) {
                        if (!it2.hasNext()) {
                            strNormalizeAndValidateStreamCandidate$app_release2 = null;
                            break;
                        }
                        JsonElement next = it2.next();
                        if (next.isJsonObject()) {
                            JsonObject asJsonObject2 = next.getAsJsonObject();
                            Iterator it3 = CollectionsKt.listOf((Object[]) new String[]{"file", "src", ImagesContract.URL}).iterator();
                            while (true) {
                                if (it3.hasNext()) {
                                    JsonElement jsonElement3 = asJsonObject2.get((String) it3.next());
                                    if (jsonElement3 != null) {
                                        if (!jsonElement3.isJsonPrimitive()) {
                                            jsonElement3 = null;
                                        }
                                        if (jsonElement3 != null && (asString = jsonElement3.getAsString()) != null && (strNormalizeAndValidateStreamCandidate$app_release = normalizeAndValidateStreamCandidate$app_release(asString)) != null) {
                                            strNormalizeAndValidateStreamCandidate$app_release2 = strNormalizeAndValidateStreamCandidate$app_release;
                                            break;
                                        }
                                    }
                                } else {
                                    continue;
                                }
                            }
                        } else if (next.isJsonPrimitive()) {
                            String asString3 = next.getAsString();
                            Intrinsics.checkNotNullExpressionValue(asString3, "getAsString(...)");
                            strNormalizeAndValidateStreamCandidate$app_release2 = normalizeAndValidateStreamCandidate$app_release(asString3);
                            if (strNormalizeAndValidateStreamCandidate$app_release2 != null) {
                                break;
                            }
                        } else {
                            continue;
                        }
                        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                    }
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(strNormalizeAndValidateStreamCandidate$app_release2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ List extractSubtitlesFromHtml$default(CloseLoadResolver closeLoadResolver, String str, String str2, List list, int i, Object obj) {
        if ((i & 4) != 0) {
            list = CollectionsKt.emptyList();
        }
        return closeLoadResolver.extractSubtitlesFromHtml(str, str2, list);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final List<IframeVideoExtractor.ExtractedSubtitle> extractSubtitlesFromHtml(String html, String baseUrl, List<String> unpackedScripts) {
        List<String> groupValues;
        List<String> groupValues2;
        List<String> groupValues3;
        Intrinsics.checkNotNullParameter(html, "html");
        String baseUrl2 = baseUrl;
        Intrinsics.checkNotNullParameter(baseUrl2, "baseUrl");
        Intrinsics.checkNotNullParameter(unpackedScripts, "unpackedScripts");
        ArrayList arrayList = new ArrayList();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        int i = 0;
        Iterator it = Regex.findAll$default(TRACK_TAG_REGEX, html, 0, 2, null).iterator();
        while (true) {
            int i2 = 1;
            String str = "";
            if (it.hasNext()) {
                String str2 = (String) CollectionsKt.getOrNull(((MatchResult) it.next()).getGroupValues(), 1);
                if (str2 == null) {
                    str2 = "";
                }
                String str3 = "";
                String str4 = str3;
                String str5 = str4;
                for (MatchResult matchResult : Regex.findAll$default(ATTR_REGEX, str2, i, 2, null)) {
                    String lowerCase = matchResult.getGroupValues().get(i2).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str6 = matchResult.getGroupValues().get(2);
                    if (str6.length() == 0) {
                        str6 = matchResult.getGroupValues().get(3);
                    }
                    String str7 = str6;
                    switch (lowerCase.hashCode()) {
                        case -1952793134:
                            if (lowerCase.equals("srclang")) {
                                str4 = str7;
                            }
                            break;
                        case 114148:
                            if (lowerCase.equals("src")) {
                                str = str7;
                            }
                            break;
                        case 3292052:
                            if (lowerCase.equals("kind")) {
                                str5 = str7;
                            }
                            break;
                        case 102727412:
                            if (lowerCase.equals(Constants.ScionAnalytics.PARAM_LABEL)) {
                                str3 = str7;
                            }
                            break;
                    }
                    i2 = 1;
                }
                if (!StringsKt.isBlank(str)) {
                    extractSubtitlesFromHtml$addSub(baseUrl2, linkedHashSet, arrayList, str, str3, str4, str5);
                }
                baseUrl2 = baseUrl;
                i = 0;
            } else {
                for (String str8 : CollectionsKt.plus((Collection) unpackedScripts, (Iterable) CollectionsKt.listOf(html))) {
                    for (MatchResult matchResult2 : Regex.findAll$default(JS_SUB_OBJECT_REGEX, str8, 0, 2, null)) {
                        String value = matchResult2.getValue();
                        String str9 = (String) CollectionsKt.getOrNull(matchResult2.getGroupValues(), 1);
                        if (str9 == null) {
                            str9 = "";
                        }
                        String str10 = value;
                        MatchResult matchResultFind$default = Regex.find$default(new Regex("[\"']?label[\"']?\\s*:\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str10, 0, 2, null);
                        String str11 = (matchResultFind$default == null || (groupValues3 = matchResultFind$default.getGroupValues()) == null) ? null : (String) CollectionsKt.getOrNull(groupValues3, 1);
                        if (str11 == null) {
                            str11 = "";
                        }
                        MatchResult matchResultFind$default2 = Regex.find$default(new Regex("[\"']?(?:srclang|lang|language)[\"']?\\s*:\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str10, 0, 2, null);
                        String str12 = (matchResultFind$default2 == null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null) ? null : (String) CollectionsKt.getOrNull(groupValues2, 1);
                        if (str12 == null) {
                            str12 = "";
                        }
                        MatchResult matchResultFind$default3 = Regex.find$default(new Regex("[\"']?kind[\"']?\\s*:\\s*[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str10, 0, 2, null);
                        String str13 = (matchResultFind$default3 == null || (groupValues = matchResultFind$default3.getGroupValues()) == null) ? null : (String) CollectionsKt.getOrNull(groupValues, 1);
                        extractSubtitlesFromHtml$addSub(baseUrl, linkedHashSet, arrayList, str9, str11, str12, str13 == null ? "" : str13);
                    }
                    Iterator it2 = Regex.findAll$default(JS_SUB_SIMPLE_REGEX, str8, 0, 2, null).iterator();
                    while (it2.hasNext()) {
                        String str14 = (String) CollectionsKt.getOrNull(((MatchResult) it2.next()).getGroupValues(), 1);
                        extractSubtitlesFromHtml$addSub(baseUrl, linkedHashSet, arrayList, str14 == null ? "" : str14, "", "", "");
                    }
                }
                return arrayList;
            }
        }
    }

    private static final void extractSubtitlesFromHtml$addSub(String str, LinkedHashSet<String> linkedHashSet, List<IframeVideoExtractor.ExtractedSubtitle> list, String str2, String str3, String str4, String str5) {
        String string = StringsKt.trim((CharSequence) StringsKt.replace$default(IframeVideoExtractorNavigationKt.unescapeUnicode(str2), "\\/", "/", false, 4, (Object) null)).toString();
        if (StringsKt.isBlank(string) || StringsKt.equals(str5, "chapters", true)) {
            return;
        }
        String strResolveRelativeUrl$app_release = INSTANCE.resolveRelativeUrl$app_release(string, str);
        if ((StringsKt.startsWith(strResolveRelativeUrl$app_release, "http://", true) || StringsKt.startsWith(strResolveRelativeUrl$app_release, "https://", true)) && linkedHashSet.add(strResolveRelativeUrl$app_release)) {
            String lowerCase = strResolveRelativeUrl$app_release.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (!StringsKt.equals(str5, "thumbnails", true)) {
                String str6 = lowerCase;
                if (!StringsKt.contains$default((CharSequence) str6, (CharSequence) "thumb", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str6, (CharSequence) "sprite", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str6, (CharSequence) "storyboard", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str6, (CharSequence) "preview", false, 2, (Object) null)) {
                    String strUnescapeUnicode = IframeVideoExtractorNavigationKt.unescapeUnicode(StringsKt.trim((CharSequence) str3).toString());
                    Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(strResolveRelativeUrl$app_release, strUnescapeUnicode, StringsKt.trim((CharSequence) str4).toString());
                    String strComponent1 = pairGuessSubtitleLanguage.component1();
                    String strComponent2 = pairGuessSubtitleLanguage.component2();
                    if (StringsKt.isBlank(strUnescapeUnicode) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(strUnescapeUnicode)) {
                        strUnescapeUnicode = strComponent2;
                    }
                    list.add(new IframeVideoExtractor.ExtractedSubtitle(strResolveRelativeUrl$app_release, strUnescapeUnicode, strComponent1));
                    return;
                }
            }
            list.add(new IframeVideoExtractor.ExtractedSubtitle(strResolveRelativeUrl$app_release, "thumbnails", "thumbnails"));
        }
    }

    public final String extractEmbedVideoId$app_release(String embedUrl) {
        Object objM11376constructorimpl;
        String string;
        List<String> groupValues;
        String str;
        Intrinsics.checkNotNullParameter(embedUrl, "embedUrl");
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            if (StringsKt.startsWith$default(embedUrl, "//", false, 2, (Object) null)) {
                embedUrl = "https:" + embedUrl;
            }
            String path = new URI(StringsKt.trim((CharSequence) embedUrl).toString()).getPath();
            if (path == null) {
                path = "";
            }
            MatchResult matchResultFind$default = Regex.find$default(new Regex("/embed/([^/?#]+)", RegexOption.IGNORE_CASE), path, 0, 2, null);
            if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = (String) CollectionsKt.getOrNull(groupValues, 1)) == null || (string = StringsKt.trim((CharSequence) str).toString()) == null || string.length() < 6) {
                string = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x006b  */
    public final int scoreStreamCandidate$app_release(String candidateUrl, String embedUrl) {
        String lowerCase;
        Intrinsics.checkNotNullParameter(candidateUrl, "candidateUrl");
        Intrinsics.checkNotNullParameter(embedUrl, "embedUrl");
        String lowerCase2 = candidateUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String strExtractEmbedVideoId$app_release = extractEmbedVideoId$app_release(embedUrl);
        if (strExtractEmbedVideoId$app_release != null) {
            lowerCase = strExtractEmbedVideoId$app_release.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        String str = lowerCase;
        int i = (str == null || StringsKt.isBlank(str) || !StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) str, false, 2, (Object) null)) ? 0 : 100;
        if (UnifiedNetworkInterceptor.INSTANCE.hasAuthToken(candidateUrl)) {
            i += 40;
        } else {
            String str2 = lowerCase2;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "?s=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "&s=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "&o=", false, 2, (Object) null)) {
                i += 40;
            }
        }
        String str3 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".m3u8", false, 2, (Object) null)) {
            i += 20;
        }
        return (StringsKt.contains$default((CharSequence) str3, (CharSequence) "balancehls", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/hls/", false, 2, (Object) null)) ? i + 10 : i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Pair extractRankedCandidatesFromEmbedHtml$app_release$default(CloseLoadResolver closeLoadResolver, String str, String str2, List list, Function1 function1, int i, Object obj) {
        if ((i & 4) != 0) {
            list = null;
        }
        if ((i & 8) != 0) {
            function1 = null;
        }
        return closeLoadResolver.extractRankedCandidatesFromEmbedHtml$app_release(str, str2, list, function1);
    }

    public final Pair<List<String>, List<IframeVideoExtractor.ExtractedSubtitle>> extractRankedCandidatesFromEmbedHtml$app_release(String html, final String embedUrl, List<DeclarativeRecipeEngine.RecipePipeline> pipelinesOverride, Function1<? super DeclarativeRecipeEngine.HttpSpec, String> httpExecutor) {
        LinkedHashSet linkedHashSet;
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(embedUrl, "embedUrl");
        if (StringsKt.isBlank(html)) {
            return new Pair<>(CollectionsKt.emptyList(), CollectionsKt.emptyList());
        }
        List listUnpackAll$default = DeanEdwardsUnpacker.unpackAll$default(DeanEdwardsUnpacker.INSTANCE, html, 0, 2, null);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listUnpackAll$default, 10));
        Iterator it = listUnpackAll$default.iterator();
        while (it.hasNext()) {
            arrayList.add(INSTANCE.unescapeHexEscapes$app_release((String) it.next()));
        }
        ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        Iterator it2 = arrayList3.iterator();
        while (it2.hasNext()) {
            arrayList4.add(TuplesKt.to((String) it2.next(), true));
        }
        List<Pair> listPlus = CollectionsKt.plus((Collection) arrayList4, (Iterable) CollectionsKt.listOf(TuplesKt.to(unescapeHexEscapes$app_release(html), false)));
        RemoteResolverManager.CloseLoadConfig closeLoadConfig = RemoteResolverManager.INSTANCE.getCloseLoadConfig();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        for (DeclarativeRecipeEngine.RecipePipeline recipePipeline : pipelinesOverride == null ? closeLoadConfig.getPipelines() : pipelinesOverride) {
            try {
                Result.Companion companion = Result.INSTANCE;
                CloseLoadResolver closeLoadResolver = this;
                LinkedHashSet linkedHashSet3 = linkedHashSet2;
                try {
                    linkedHashSet = linkedHashSet3;
                    try {
                        objM11376constructorimpl = Result.m11376constructorimpl(DeclarativeRecipeEngine.execute$default(DeclarativeRecipeEngine.INSTANCE, recipePipeline, embedUrl, html, arrayList2, null, httpExecutor, 16, null));
                    } catch (Throwable th) {
                        th = th;
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                } catch (Throwable th2) {
                    th = th2;
                    linkedHashSet = linkedHashSet3;
                }
            } catch (Throwable th3) {
                th = th3;
                linkedHashSet = linkedHashSet2;
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            DeclarativeRecipeEngine.ExecutionResult executionResult = (DeclarativeRecipeEngine.ExecutionResult) objM11376constructorimpl;
            if (executionResult != null) {
                String strNormalizeAndValidateStreamCandidate$app_release = normalizeAndValidateStreamCandidate$app_release(executionResult.getStreamUrl());
                if (strNormalizeAndValidateStreamCandidate$app_release == null) {
                    strNormalizeAndValidateStreamCandidate$app_release = decodeCloseLoadToken(executionResult.getStreamUrl(), closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset());
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet, strNormalizeAndValidateStreamCandidate$app_release);
            }
            linkedHashSet2 = linkedHashSet;
        }
        LinkedHashSet linkedHashSet4 = linkedHashSet2;
        for (Pair pair : listPlus) {
            String str = (String) pair.component1();
            boolean zBooleanValue = ((Boolean) pair.component2()).booleanValue();
            String str2 = str;
            Iterator it3 = Regex.findAll$default(closeLoadConfig.getDcHelloRegexObj(), str2, 0, 2, null).iterator();
            while (true) {
                String str3 = "";
                if (!it3.hasNext()) {
                    break;
                }
                String str4 = (String) CollectionsKt.getOrNull(((MatchResult) it3.next()).getGroupValues(), 1);
                if (str4 != null) {
                    str3 = str4;
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, decodeCloseLoadToken(str3, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset()));
            }
            Iterator it4 = Regex.findAll$default(GENERIC_DECODE_CALL_REGEX, str2, 0, 2, null).iterator();
            while (it4.hasNext()) {
                String str5 = (String) CollectionsKt.getOrNull(((MatchResult) it4.next()).getGroupValues(), 1);
                if (str5 == null) {
                    str5 = "";
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, decodeCloseLoadToken(str5, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset()));
            }
            Iterator it5 = Regex.findAll$default(SOURCES_FILE_REGEX, str2, 0, 2, null).iterator();
            while (it5.hasNext()) {
                String str6 = (String) CollectionsKt.getOrNull(((MatchResult) it5.next()).getGroupValues(), 1);
                if (str6 == null) {
                    str6 = "";
                }
                String strNormalizeAndValidateStreamCandidate$app_release2 = normalizeAndValidateStreamCandidate$app_release(resolveRelativeUrlIfRooted(str6, embedUrl));
                if (strNormalizeAndValidateStreamCandidate$app_release2 == null) {
                    strNormalizeAndValidateStreamCandidate$app_release2 = decodeCloseLoadToken(str6, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset());
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, strNormalizeAndValidateStreamCandidate$app_release2);
            }
            Iterator it6 = Regex.findAll$default(PROP_STREAM_REGEX, str2, 0, 2, null).iterator();
            while (it6.hasNext()) {
                String str7 = (String) CollectionsKt.getOrNull(((MatchResult) it6.next()).getGroupValues(), 1);
                if (str7 == null) {
                    str7 = "";
                }
                String strNormalizeAndValidateStreamCandidate$app_release3 = normalizeAndValidateStreamCandidate$app_release(resolveRelativeUrlIfRooted(str7, embedUrl));
                if (strNormalizeAndValidateStreamCandidate$app_release3 == null) {
                    strNormalizeAndValidateStreamCandidate$app_release3 = decodeCloseLoadToken(str7, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset());
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, strNormalizeAndValidateStreamCandidate$app_release3);
            }
            Iterator it7 = Regex.findAll$default(WINDOW_ASSIGN_B64_REGEX, str2, 0, 2, null).iterator();
            while (it7.hasNext()) {
                String str8 = (String) CollectionsKt.getOrNull(((MatchResult) it7.next()).getGroupValues(), 1);
                if (str8 == null) {
                    str8 = "";
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, decodeCloseLoadToken(str8, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset()));
            }
            if (zBooleanValue || StringsKt.contains((CharSequence) str2, (CharSequence) "atob", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "dc_", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "getSC", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "source", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "file", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "jwplayer", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "videojs", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "var ", true)) {
                Iterator it8 = Regex.findAll$default(QUOTED_B64_TOKEN_REGEX, str2, 0, 2, null).iterator();
                while (it8.hasNext()) {
                    String str9 = (String) CollectionsKt.getOrNull(((MatchResult) it8.next()).getGroupValues(), 1);
                    if (str9 == null) {
                        str9 = "";
                    }
                    extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, decodeCloseLoadToken(str9, closeLoadConfig.getShiftMod(), closeLoadConfig.getShiftOffset()));
                }
            }
            Iterator it9 = Regex.findAll$default(DIRECT_STREAM_REGEX, str2, 0, 2, null).iterator();
            while (it9.hasNext()) {
                String str10 = (String) CollectionsKt.getOrNull(((MatchResult) it9.next()).getGroupValues(), 1);
                if (str10 == null) {
                    str10 = "";
                }
                extractRankedCandidatesFromEmbedHtml$addIfValid(linkedHashSet4, normalizeAndValidateStreamCandidate$app_release(str10));
            }
        }
        return new Pair<>(CollectionsKt.sortedWith(linkedHashSet4, new Comparator() { // from class: com.gunes.tv.CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(CloseLoadResolver.INSTANCE.scoreStreamCandidate$app_release((String) t2, embedUrl)), Integer.valueOf(CloseLoadResolver.INSTANCE.scoreStreamCandidate$app_release((String) t, embedUrl)));
            }
        }), extractSubtitlesFromHtml(html, embedUrl, arrayList2));
    }

    private static final void extractRankedCandidatesFromEmbedHtml$addIfValid(LinkedHashSet<String> linkedHashSet, String str) {
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return;
        }
        linkedHashSet.add(str);
    }

    public final ExtractedEmbed extractFromEmbedHtml(String html, String embedUrl) {
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(embedUrl, "embedUrl");
        Pair pairExtractRankedCandidatesFromEmbedHtml$app_release$default = extractRankedCandidatesFromEmbedHtml$app_release$default(this, html, embedUrl, null, null, 12, null);
        List list = (List) pairExtractRankedCandidatesFromEmbedHtml$app_release$default.component1();
        List list2 = (List) pairExtractRankedCandidatesFromEmbedHtml$app_release$default.component2();
        String str = (String) CollectionsKt.firstOrNull(list);
        if (str == null) {
            return null;
        }
        return new ExtractedEmbed(str, list2);
    }

    private final String resolveRelativeUrlIfRooted(String rawUrl, String baseUrl) {
        String string = StringsKt.trim((CharSequence) rawUrl).toString();
        return (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true) || StringsKt.startsWith$default(string, "//", false, 2, (Object) null) || StringsKt.startsWith$default(string, "/", false, 2, (Object) null)) ? resolveRelativeUrl$app_release(string, baseUrl) : string;
    }

    public final String resolveRelativeUrl$app_release(String rawUrl, String baseUrl) {
        Object objM11376constructorimpl;
        String str;
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        String string = StringsKt.trim((CharSequence) rawUrl).toString();
        if (StringsKt.isBlank(string)) {
            return "";
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            URI uri = new URI(StringsKt.trim((CharSequence) baseUrl).toString());
            String scheme = uri.getScheme();
            if (scheme == null) {
                scheme = ProxyConfig.MATCH_HTTPS;
            }
            if (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true)) {
                str = string;
            } else if (StringsKt.startsWith$default(string, "//", false, 2, (Object) null)) {
                str = scheme + ":" + string;
            } else {
                String string2 = uri.resolve(string).toString();
                Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                str = string2;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(str);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Object obj = string;
        if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) == null) {
            obj = objM11376constructorimpl;
        }
        return (String) obj;
    }

    private final String findHeaderCaseInsensitive(Map<String, String> headers, String name) {
        Object next;
        String str;
        Iterator<T> it = headers.entrySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), name, true));
        Map.Entry entry = (Map.Entry) next;
        if (entry == null || (str = (String) entry.getValue()) == null || StringsKt.isBlank(str)) {
            return null;
        }
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0024  */
    private final Request buildHttpRequest(String url, Map<String, String> headers, String refererOverride) {
        Object objM11376constructorimpl;
        String str;
        String host;
        String strFindHeaderCaseInsensitive = findHeaderCaseInsensitive(headers, "User-Agent");
        if (strFindHeaderCaseInsensitive == null) {
            strFindHeaderCaseInsensitive = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
        }
        String str2 = null;
        if (refererOverride == null) {
            refererOverride = findHeaderCaseInsensitive(headers, HttpHeaders.REFERER);
        } else {
            if (StringsKt.isBlank(refererOverride) || Intrinsics.areEqual(refererOverride, "about:blank")) {
                refererOverride = null;
            }
            if (refererOverride == null) {
                refererOverride = findHeaderCaseInsensitive(headers, HttpHeaders.REFERER);
            }
        }
        String strFindHeaderCaseInsensitive2 = findHeaderCaseInsensitive(headers, HttpHeaders.ORIGIN);
        if (strFindHeaderCaseInsensitive2 != null) {
            str2 = strFindHeaderCaseInsensitive2;
        } else if (refererOverride != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                URI uri = new URI(refererOverride);
                String scheme = uri.getScheme();
                if (scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) {
                    str = null;
                } else {
                    str = uri.getScheme() + "://" + uri.getHost();
                }
                objM11376constructorimpl = Result.m11376constructorimpl(str);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            str2 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        }
        String strFindHeaderCaseInsensitive3 = findHeaderCaseInsensitive(headers, HttpHeaders.COOKIE);
        Request.Builder builderHeader = new Request.Builder().url(url).header("User-Agent", strFindHeaderCaseInsensitive).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
        String str3 = refererOverride;
        if (str3 != null && !StringsKt.isBlank(str3)) {
            builderHeader.header(HttpHeaders.REFERER, refererOverride);
        }
        String str4 = str2;
        if (str4 != null && !StringsKt.isBlank(str4)) {
            builderHeader.header(HttpHeaders.ORIGIN, str2);
        }
        String str5 = strFindHeaderCaseInsensitive3;
        if (str5 != null && !StringsKt.isBlank(str5)) {
            builderHeader.header(HttpHeaders.COOKIE, strFindHeaderCaseInsensitive3);
        }
        return builderHeader.build();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x006f  */
    /* JADX WARN: Code duplicated, block: B:27:0x0093  */
    /* JADX WARN: Instruction removed from duplicated block: B:23:0x006f, please report this as an issue */
    private final String fetchHtmlSync(String url, Map<String, String> headers, String refererOverride) {
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        String strString;
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(buildHttpRequest(url, headers, refererOverride)).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    if (responseBodyBody != null) {
                        strString = responseBodyBody.string();
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(strString);
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl != null) {
                        Log.d(TAG, "CloseLoad ağ hatası (" + url + "): " + thM11379exceptionOrNullimpl.getMessage());
                    }
                    return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                }
                Log.d(TAG, "CloseLoad HTTP " + response.code() + ": " + url);
                strString = null;
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(strString);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.d(TAG, "CloseLoad ağ hatası (" + url + "): " + thM11379exceptionOrNullimpl.getMessage());
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedMedia resolveSync$default(CloseLoadResolver closeLoadResolver, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return closeLoadResolver.resolveSync(str, map);
    }

    public final ResolvedMedia resolveSync(String url, Map<String, String> initialHeaders) {
        String strExtractEmbedIframeFromPageHtml;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        if (!isSupportedUrl(url)) {
            return null;
        }
        if (isFilmMakinesiPageUrl(url)) {
            String strFetchHtmlSync = fetchHtmlSync(url, initialHeaders, url);
            if (strFetchHtmlSync == null || (strExtractEmbedIframeFromPageHtml = extractEmbedIframeFromPageHtml(strFetchHtmlSync, url)) == null) {
                return null;
            }
            return resolveEmbedSync(strExtractEmbedIframeFromPageHtml, url, initialHeaders);
        }
        return resolveEmbedSync(url, findHeaderCaseInsensitive(initialHeaders, HttpHeaders.REFERER), initialHeaders);
    }

    private final boolean sharesRootDomain(String urlA, String urlB) {
        Object objM11376constructorimpl;
        String strJoinToString$default;
        boolean zAreEqual;
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            String host = new URI(StringsKt.trim((CharSequence) urlA).toString()).getHost();
            String lowerCase = null;
            if (host != null) {
                strJoinToString$default = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(strJoinToString$default, "toLowerCase(...)");
            } else {
                strJoinToString$default = null;
            }
            String strJoinToString$default2 = "";
            if (strJoinToString$default == null) {
                strJoinToString$default = "";
            }
            String host2 = new URI(StringsKt.trim((CharSequence) urlB).toString()).getHost();
            if (host2 != null) {
                lowerCase = host2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            }
            if (lowerCase != null) {
                strJoinToString$default2 = lowerCase;
            }
            if (StringsKt.isBlank(strJoinToString$default) || StringsKt.isBlank(strJoinToString$default2)) {
                zAreEqual = false;
            } else {
                List listSplit$default = StringsKt.split$default((CharSequence) strJoinToString$default, new char[]{'.'}, false, 0, 6, (Object) null);
                if (listSplit$default.size() >= 2) {
                    strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.takeLast(listSplit$default, 2), ".", null, null, 0, null, null, 62, null);
                }
                List listSplit$default2 = StringsKt.split$default((CharSequence) strJoinToString$default2, new char[]{'.'}, false, 0, 6, (Object) null);
                if (listSplit$default2.size() >= 2) {
                    strJoinToString$default2 = CollectionsKt.joinToString$default(CollectionsKt.takeLast(listSplit$default2, 2), ".", null, null, 0, null, null, 62, null);
                }
                zAreEqual = Intrinsics.areEqual(strJoinToString$default, strJoinToString$default2);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(zAreEqual));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    private final String buildDiagnosticHints(String embedHtml, List<String> unpackedScripts, int candidateCount) {
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"jwplayer", "dc_", "atob", "playmix", "sources", RemoteConfigComponent.FETCH_FILE_NAME, "ajax"});
        List list = SequencesKt.toList(SequencesKt.map(SequencesKt.take(SequencesKt.distinct(SequencesKt.filter(SequencesKt.map(StringsKt.lineSequence(CollectionsKt.joinToString$default(CollectionsKt.plus((Collection) unpackedScripts, (Iterable) CollectionsKt.listOf(embedHtml)), "\n", null, null, 0, null, null, 62, null)), new Function1() { // from class: com.gunes.tv.CloseLoadResolver$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CloseLoadResolver.buildDiagnosticHints$lambda$0((String) obj);
            }
        }), new Function1() { // from class: com.gunes.tv.CloseLoadResolver$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(CloseLoadResolver.buildDiagnosticHints$lambda$1(listListOf, (String) obj));
            }
        })), 3), new Function1() { // from class: com.gunes.tv.CloseLoadResolver$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CloseLoadResolver.buildDiagnosticHints$lambda$2((String) obj);
            }
        }));
        return "unpacked=" + unpackedScripts.size() + ", htmlLen=" + embedHtml.length() + ", candidates=" + candidateCount + ", hints=" + list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildDiagnosticHints$lambda$0(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.trim((CharSequence) it).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean buildDiagnosticHints$lambda$1(List list, String line) {
        Intrinsics.checkNotNullParameter(line, "line");
        if (line.length() < 10) {
            return false;
        }
        List list2 = list;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            return false;
        }
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            if (StringsKt.contains((CharSequence) line, (CharSequence) it.next(), true)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildDiagnosticHints$lambda$2(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.take(it, 120);
    }

    public final Function1<DeclarativeRecipeEngine.HttpSpec, String> buildRecipeHttpExecutor$app_release(final String baseUrl, final Map<String, String> initialHeaders) {
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        return new Function1() { // from class: com.gunes.tv.CloseLoadResolver$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CloseLoadResolver.buildRecipeHttpExecutor$lambda$0(initialHeaders, baseUrl, (DeclarativeRecipeEngine.HttpSpec) obj);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildRecipeHttpExecutor$lambda$0(Map map, String str, DeclarativeRecipeEngine.HttpSpec spec) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String host;
        ResponseBody responseBodyBody;
        Intrinsics.checkNotNullParameter(spec, "spec");
        CloseLoadResolver closeLoadResolver = INSTANCE;
        try {
            Result.Companion companion = Result.INSTANCE;
            String strFindHeaderCaseInsensitive = closeLoadResolver.findHeaderCaseInsensitive(spec.getHeaders(), "User-Agent");
            if (strFindHeaderCaseInsensitive == null && (strFindHeaderCaseInsensitive = closeLoadResolver.findHeaderCaseInsensitive(map, "User-Agent")) == null) {
                strFindHeaderCaseInsensitive = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
            }
            String strFindHeaderCaseInsensitive2 = closeLoadResolver.findHeaderCaseInsensitive(spec.getHeaders(), HttpHeaders.REFERER);
            if (strFindHeaderCaseInsensitive2 == null) {
                strFindHeaderCaseInsensitive2 = str;
            }
            String strFindHeaderCaseInsensitive3 = closeLoadResolver.findHeaderCaseInsensitive(spec.getHeaders(), HttpHeaders.ORIGIN);
            if (strFindHeaderCaseInsensitive3 == null) {
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    URI uri = new URI(strFindHeaderCaseInsensitive2);
                    String scheme = uri.getScheme();
                    objM11376constructorimpl2 = Result.m11376constructorimpl((scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) ? null : uri.getScheme() + "://" + uri.getHost());
                } catch (Throwable th) {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                strFindHeaderCaseInsensitive3 = (String) objM11376constructorimpl2;
            }
            String strFindHeaderCaseInsensitive4 = closeLoadResolver.findHeaderCaseInsensitive(spec.getHeaders(), HttpHeaders.COOKIE);
            if (strFindHeaderCaseInsensitive4 == null && ((strFindHeaderCaseInsensitive4 = closeLoadResolver.findHeaderCaseInsensitive(map, HttpHeaders.COOKIE)) == null || !closeLoadResolver.sharesRootDomain(spec.getUrl(), str))) {
                strFindHeaderCaseInsensitive4 = null;
            }
            Request.Builder builderHeader = new Request.Builder().url(spec.getUrl()).header("User-Agent", strFindHeaderCaseInsensitive).header("Accept", "*/*").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
            if (!StringsKt.isBlank(strFindHeaderCaseInsensitive2)) {
                builderHeader.header(HttpHeaders.REFERER, strFindHeaderCaseInsensitive2);
            }
            String str2 = strFindHeaderCaseInsensitive3;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                builderHeader.header(HttpHeaders.ORIGIN, strFindHeaderCaseInsensitive3);
            }
            String str3 = strFindHeaderCaseInsensitive4;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                builderHeader.header(HttpHeaders.COOKIE, strFindHeaderCaseInsensitive4);
            }
            for (Map.Entry<String, String> entry : spec.getHeaders().entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                if (!StringsKt.equals(key, "User-Agent", true) && !StringsKt.equals(key, HttpHeaders.REFERER, true) && !StringsKt.equals(key, HttpHeaders.ORIGIN, true) && !StringsKt.equals(key, HttpHeaders.COOKIE, true)) {
                    builderHeader.header(key, value);
                }
            }
            if (StringsKt.equals(spec.getMethod(), "POST", true)) {
                MediaType mediaType = MediaType.INSTANCE.parse(spec.getContentType());
                RequestBody.Companion companion4 = RequestBody.INSTANCE;
                String body = spec.getBody();
                if (body == null) {
                    body = "";
                }
                builderHeader.post(companion4.create(body, mediaType));
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderHeader.build()).execute();
            try {
                Response response = responseExecute;
                String strString = (response.getIsSuccessful() && (responseBodyBody = response.body()) != null) ? responseBodyBody.string() : null;
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(strString);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(responseExecute, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            Result.Companion companion5 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th4));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.d(TAG, "Recipe HTTP hatası (" + spec.getMethod() + " " + spec.getUrl() + "): " + thM11379exceptionOrNullimpl.getMessage());
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final ResolvedMedia resolveEmbedSync(String embedUrl, String refererPageUrl, Map<String, String> initialHeaders) {
        Object objM11376constructorimpl;
        String host;
        String strFetchHtmlSync = fetchHtmlSync(embedUrl, initialHeaders, refererPageUrl);
        if (strFetchHtmlSync == null) {
            return null;
        }
        DeanEdwardsUnpacker.unpackAll$default(DeanEdwardsUnpacker.INSTANCE, strFetchHtmlSync, 0, 2, null);
        Pair pairExtractRankedCandidatesFromEmbedHtml$app_release$default = extractRankedCandidatesFromEmbedHtml$app_release$default(this, strFetchHtmlSync, embedUrl, null, buildRecipeHttpExecutor$app_release(embedUrl, initialHeaders), 4, null);
        List list = (List) pairExtractRankedCandidatesFromEmbedHtml$app_release$default.component1();
        List list2 = (List) pairExtractRankedCandidatesFromEmbedHtml$app_release$default.component2();
        String strFindHeaderCaseInsensitive = findHeaderCaseInsensitive(initialHeaders, "User-Agent");
        if (strFindHeaderCaseInsensitive == null) {
            strFindHeaderCaseInsensitive = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
        }
        String str = strFindHeaderCaseInsensitive;
        String strFindHeaderCaseInsensitive2 = findHeaderCaseInsensitive(initialHeaders, HttpHeaders.COOKIE);
        try {
            Result.Companion companion = Result.INSTANCE;
            CloseLoadResolver closeLoadResolver = this;
            URI uri = new URI(embedUrl);
            String scheme = uri.getScheme();
            objM11376constructorimpl = Result.m11376constructorimpl((scheme == null || StringsKt.isBlank(scheme) || (host = uri.getHost()) == null || StringsKt.isBlank(host)) ? null : uri.getScheme() + "://" + uri.getHost());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str2 = (String) objM11376constructorimpl;
        if (str2 == null) {
            str2 = "https://closeload.filmmakinesi.to";
        }
        String str3 = str2 + "/";
        for (String str4 : CollectionsKt.take(list, 4)) {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put(HttpHeaders.REFERER, str3);
            linkedHashMap.put(HttpHeaders.ORIGIN, str2);
            linkedHashMap.put("User-Agent", str);
            String str5 = strFindHeaderCaseInsensitive2;
            if (str5 != null && !StringsKt.isBlank(str5) && INSTANCE.sharesRootDomain(str4, embedUrl)) {
                linkedHashMap.put(HttpHeaders.COOKIE, strFindHeaderCaseInsensitive2);
            }
            LinkedHashMap linkedHashMap2 = linkedHashMap;
            StreamProbeValidator.ValidationResult validationResultProbeStreamSync = StreamProbeValidator.INSTANCE.probeStreamSync(str4, linkedHashMap2);
            if (!(validationResultProbeStreamSync instanceof StreamProbeValidator.ValidationResult.Invalid)) {
                Log.i(TAG, "✅ CloseLoad çözüldü (doğrulandı): " + StringsKt.take(str4, 120) + " (altyazı=" + list2.size() + ")");
                return new ResolvedMedia(str4, linkedHashMap2, str3, list2);
            }
            Log.w(TAG, "⚠️ CloseLoad aday elendi (" + ((StreamProbeValidator.ValidationResult.Invalid) validationResultProbeStreamSync).getReason() + "): " + StringsKt.take(str4, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
        }
        Log.d(TAG, "CloseLoad embed HTML çözümlenemedi: " + embedUrl);
        return null;
    }
}
