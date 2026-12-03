package com.gunes.tv;

import androidx.browser.trusted.sharing.ShareTarget;
import androidx.compose.runtime.composer.linkbuffer.GroupFlagsKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.base.Ascii;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.net.URI;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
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
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: DeclarativeRecipeEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000t\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u001a\n\u0002\u0010\u0012\n\u0002\b\u0013\bÇ\u0002\u0018\u00002\u00020\u0001:\u0004VWXYB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e2\b\u0010\u0010\u001a\u0004\u0018\u00010\fJ\u0016\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00120\u000e2\b\u0010\u0010\u001a\u0004\u0018\u00010\fJ\u001b\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0014\u001a\u00020\u0015H\u0000¢\u0006\u0002\b\u0016J\u001b\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00120\u000e2\u0006\u0010\u0014\u001a\u00020\u0015H\u0000¢\u0006\u0002\b\u0018J\u0016\u0010\u0019\u001a\u0004\u0018\u00010\f*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\fH\u0002J\u001c\u0010\u001c\u001a\u00020\u0005*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\u0005H\u0002J\u001c\u0010\u001e\u001a\u00020\u001f*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\u001fH\u0002J\u001c\u0010 \u001a\u00020!*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020!H\u0002J`\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u000f2\u0006\u0010%\u001a\u00020\f2\u0006\u0010&\u001a\u00020\f2\u000e\b\u0002\u0010'\u001a\b\u0012\u0004\u0012\u00020\f0\u000e2\u0014\b\u0002\u0010(\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0)2\u0018\b\u0002\u0010*\u001a\u0012\u0012\u0004\u0012\u00020,\u0012\u0006\u0012\u0004\u0018\u00010\f\u0018\u00010+J)\u0010-\u001a\u00020\f2\u0006\u0010.\u001a\u00020\f2\u0012\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0)H\u0000¢\u0006\u0002\b0J$\u00101\u001a\u00020\f2\u0006\u00102\u001a\u00020\f2\u0012\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0)H\u0002JG\u00103\u001a\u00020\f2\u0006\u00104\u001a\u00020\f2\b\b\u0002\u00105\u001a\u00020\u001f2\b\b\u0002\u00106\u001a\u00020\u001f2\b\b\u0002\u00107\u001a\u00020\u00052\b\b\u0002\u00108\u001a\u00020\f2\b\b\u0002\u00109\u001a\u00020\fH\u0000¢\u0006\u0002\b:J=\u0010;\u001a\u00020\f2\u0006\u00104\u001a\u00020\f2\u0006\u0010<\u001a\u00020\f2\u0006\u0010=\u001a\u00020\u00052\u0006\u0010>\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\f2\u0006\u0010?\u001a\u00020!H\u0000¢\u0006\u0002\b@J=\u0010A\u001a\u0004\u0018\u00010\f2\u0006\u00104\u001a\u00020\f2\u0006\u0010\u001b\u001a\u00020\f2\b\b\u0002\u0010B\u001a\u00020\f2\b\b\u0002\u0010C\u001a\u00020\f2\b\b\u0002\u0010D\u001a\u00020\fH\u0000¢\u0006\u0002\bEJ\u001a\u0010F\u001a\u0004\u0018\u00010G2\u0006\u0010H\u001a\u00020\f2\u0006\u0010I\u001a\u00020\fH\u0002J\u0012\u0010J\u001a\u0004\u0018\u00010G2\u0006\u0010H\u001a\u00020\fH\u0002J\u0010\u0010K\u001a\u00020\f2\u0006\u0010L\u001a\u00020GH\u0002J\u001a\u0010M\u001a\u0004\u0018\u00010\f2\u0006\u00104\u001a\u00020\f2\u0006\u0010N\u001a\u00020\fH\u0002J\u0015\u0010O\u001a\u00020\f2\u0006\u0010L\u001a\u00020GH\u0000¢\u0006\u0002\bPJ\u001f\u0010Q\u001a\u0004\u0018\u00010\f2\u0006\u0010R\u001a\u00020\f2\u0006\u0010S\u001a\u00020\fH\u0000¢\u0006\u0002\bTJ\u0010\u0010U\u001a\u00020\f2\u0006\u0010H\u001a\u00020\fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082T¢\u0006\u0002\n\u0000¨\u0006Z"}, d2 = {"Lcom/gunes/tv/DeclarativeRecipeEngine;", "", "<init>", "()V", "MAX_STEPS", "", "MAX_HTTP_CALLS", "MAX_FNV_ROUNDS", "PLACEHOLDER_REGEX", "Lkotlin/text/Regex;", "UNICODE_ESCAPE_REGEX", "BASE64_ALPHABET", "", "parsePipelinesFromJsonArray", "", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;", "rawArrayJson", "parseStepsFromJsonArray", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;", "parsePipelines", "arr", "Lcom/google/gson/JsonArray;", "parsePipelines$app_release", "parseSteps", "parseSteps$app_release", "str", "Lcom/google/gson/JsonObject;", "key", "int", "def", "long", "", "bool", "", "execute", "Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;", "pipeline", "pageUrl", "html", "unpackedScripts", "extraVars", "", "httpExecutor", "Lkotlin/Function1;", "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;", "renderTemplate", "template", "vars", "renderTemplate$app_release", "resolveInput", "inputRef", "computeFnv1a32", TvContractCompat.PARAM_INPUT, "seed", "prime", "rounds", "roundMode", "format", "computeFnv1a32$app_release", "applyCharShift", "mode", "mod", TypedValues.CycleType.S_WAVE_OFFSET, "subtract", "applyCharShift$app_release", "applyXor", "inputEncoding", "keyEncoding", "outputFormat", "applyXor$app_release", "decodeBytes", "", "raw", "encoding", "hexToBytes", "bytesToHex", "bytes", "digestHex", "algorithm", "base64Encode", "base64Encode$app_release", "extractJsonPath", "rawJson", "path", "extractJsonPath$app_release", "unescapeUnicode", "RecipeStep", "RecipePipeline", "HttpSpec", "ExecutionResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DeclarativeRecipeEngine {
    private static final String BASE64_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    private static final int MAX_FNV_ROUNDS = 64;
    private static final int MAX_HTTP_CALLS = 4;
    private static final int MAX_STEPS = 32;
    public static final DeclarativeRecipeEngine INSTANCE = new DeclarativeRecipeEngine();
    private static final Regex PLACEHOLDER_REGEX = new Regex("\\{([a-zA-Z0-9_]+)\\}");
    private static final Regex UNICODE_ESCAPE_REGEX = new Regex("\\\\u([0-9a-fA-F]{4})");
    public static final int $stable = 8;

    private DeclarativeRecipeEngine() {
    }

    /* JADX INFO: compiled from: DeclarativeRecipeEngine.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010$\n\u0002\bG\b\u0087\b\u0018\u00002\u00020\u0001B·\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003\u0012\b\b\u0002\u0010\r\u001a\u00020\t\u0012\b\b\u0002\u0010\u000e\u001a\u00020\t\u0012\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u0011\u0012\b\b\u0002\u0010\u0012\u001a\u00020\u0013\u0012\b\b\u0002\u0010\u0014\u001a\u00020\u0013\u0012\b\b\u0002\u0010\u0015\u001a\u00020\t\u0012\b\b\u0002\u0010\u0016\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0017\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0018\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0019\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u001d\u001a\u00020\u0003\u0012\u0014\b\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f\u0012\b\b\u0002\u0010 \u001a\u00020\u0011\u0012\b\b\u0002\u0010!\u001a\u00020\u0011\u0012\b\b\u0002\u0010\"\u001a\u00020\t¢\u0006\u0004\b#\u0010$J\t\u0010E\u001a\u00020\u0003HÆ\u0003J\t\u0010F\u001a\u00020\u0003HÆ\u0003J\t\u0010G\u001a\u00020\u0003HÆ\u0003J\u000b\u0010H\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010I\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010J\u001a\u00020\tHÆ\u0003J\u000b\u0010K\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010L\u001a\u00020\u0003HÆ\u0003J\t\u0010M\u001a\u00020\u0003HÆ\u0003J\t\u0010N\u001a\u00020\tHÆ\u0003J\t\u0010O\u001a\u00020\tHÆ\u0003J\u000b\u0010P\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010Q\u001a\u00020\u0011HÆ\u0003J\t\u0010R\u001a\u00020\u0013HÆ\u0003J\t\u0010S\u001a\u00020\u0013HÆ\u0003J\t\u0010T\u001a\u00020\tHÆ\u0003J\t\u0010U\u001a\u00020\u0003HÆ\u0003J\t\u0010V\u001a\u00020\u0003HÆ\u0003J\t\u0010W\u001a\u00020\u0003HÆ\u0003J\t\u0010X\u001a\u00020\u0003HÆ\u0003J\u000b\u0010Y\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010Z\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010[\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\\\u001a\u00020\u0003HÆ\u0003J\u0015\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001fHÆ\u0003J\t\u0010^\u001a\u00020\u0011HÆ\u0003J\t\u0010_\u001a\u00020\u0011HÆ\u0003J\t\u0010`\u001a\u00020\tHÆ\u0003J»\u0002\u0010a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\b\u001a\u00020\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\t2\b\b\u0002\u0010\u000e\u001a\u00020\t2\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132\b\b\u0002\u0010\u0015\u001a\u00020\t2\b\b\u0002\u0010\u0016\u001a\u00020\u00032\b\b\u0002\u0010\u0017\u001a\u00020\u00032\b\b\u0002\u0010\u0018\u001a\u00020\u00032\b\b\u0002\u0010\u0019\u001a\u00020\u00032\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u001d\u001a\u00020\u00032\u0014\b\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f2\b\b\u0002\u0010 \u001a\u00020\u00112\b\b\u0002\u0010!\u001a\u00020\u00112\b\b\u0002\u0010\"\u001a\u00020\tHÆ\u0001J\u0013\u0010b\u001a\u00020\u00112\b\u0010c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010d\u001a\u00020\tHÖ\u0001J\t\u0010e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b%\u0010&R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b'\u0010&R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b(\u0010&R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b)\u0010&R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b*\u0010&R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b+\u0010,R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b-\u0010&R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b.\u0010&R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u0010&R\u0011\u0010\r\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b0\u0010,R\u0011\u0010\u000e\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b1\u0010,R\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b2\u0010&R\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b3\u00104R\u0011\u0010\u0012\u001a\u00020\u0013¢\u0006\b\n\u0000\u001a\u0004\b5\u00106R\u0011\u0010\u0014\u001a\u00020\u0013¢\u0006\b\n\u0000\u001a\u0004\b7\u00106R\u0011\u0010\u0015\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b8\u0010,R\u0011\u0010\u0016\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b9\u0010&R\u0011\u0010\u0017\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b:\u0010&R\u0011\u0010\u0018\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b;\u0010&R\u0011\u0010\u0019\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b<\u0010&R\u0013\u0010\u001a\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b=\u0010&R\u0013\u0010\u001b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b>\u0010&R\u0013\u0010\u001c\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b?\u0010&R\u0011\u0010\u001d\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b@\u0010&R\u001d\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f¢\u0006\b\n\u0000\u001a\u0004\bA\u0010BR\u0011\u0010 \u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\bC\u00104R\u0011\u0010!\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b!\u00104R\u0011\u0010\"\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\bD\u0010,¨\u0006f"}, d2 = {"Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;", "", "op", "", TvContractCompat.PARAM_INPUT, "out", "pattern", "replacement", "group", "", "value", "charset", "mode", "mod", TypedValues.CycleType.S_WAVE_OFFSET, "key", "subtract", "", "seed", "", "prime", "rounds", "format", "roundMode", "inputEncoding", "keyEncoding", "path", ImagesContract.URL, "body", "contentType", "headers", "", "required", "isRegex", FirebaseAnalytics.Param.INDEX, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V", "getOp", "()Ljava/lang/String;", "getInput", "getOut", "getPattern", "getReplacement", "getGroup", "()I", "getValue", "getCharset", "getMode", "getMod", "getOffset", "getKey", "getSubtract", "()Z", "getSeed", "()J", "getPrime", "getRounds", "getFormat", "getRoundMode", "getInputEncoding", "getKeyEncoding", "getPath", "getUrl", "getBody", "getContentType", "getHeaders", "()Ljava/util/Map;", "getRequired", "getIndex", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "component21", "component22", "component23", "component24", "component25", "component26", "component27", "component28", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class RecipeStep {
        public static final int $stable = 8;
        private final String body;
        private final String charset;
        private final String contentType;
        private final String format;
        private final int group;
        private final Map<String, String> headers;
        private final int index;
        private final String input;
        private final String inputEncoding;
        private final boolean isRegex;
        private final String key;
        private final String keyEncoding;
        private final int mod;
        private final String mode;
        private final int offset;
        private final String op;
        private final String out;
        private final String path;
        private final String pattern;
        private final long prime;
        private final String replacement;
        private final boolean required;
        private final String roundMode;
        private final int rounds;
        private final long seed;
        private final boolean subtract;
        private final String url;
        private final String value;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ RecipeStep copy$default(RecipeStep recipeStep, String str, String str2, String str3, String str4, String str5, int i, String str6, String str7, String str8, int i2, int i3, String str9, boolean z, long j, long j2, int i4, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, Map map, boolean z2, boolean z3, int i5, int i6, Object obj) {
            int i7;
            boolean z4;
            String str18 = (i6 & 1) != 0 ? recipeStep.op : str;
            String str19 = (i6 & 2) != 0 ? recipeStep.input : str2;
            String str20 = (i6 & 4) != 0 ? recipeStep.out : str3;
            String str21 = (i6 & 8) != 0 ? recipeStep.pattern : str4;
            String str22 = (i6 & 16) != 0 ? recipeStep.replacement : str5;
            int i8 = (i6 & 32) != 0 ? recipeStep.group : i;
            String str23 = (i6 & 64) != 0 ? recipeStep.value : str6;
            String str24 = (i6 & 128) != 0 ? recipeStep.charset : str7;
            String str25 = (i6 & 256) != 0 ? recipeStep.mode : str8;
            int i9 = (i6 & 512) != 0 ? recipeStep.mod : i2;
            int i10 = (i6 & 1024) != 0 ? recipeStep.offset : i3;
            String str26 = (i6 & 2048) != 0 ? recipeStep.key : str9;
            boolean z5 = (i6 & 4096) != 0 ? recipeStep.subtract : z;
            String str27 = str18;
            String str28 = str19;
            long j3 = (i6 & 8192) != 0 ? recipeStep.seed : j;
            long j4 = (i6 & 16384) != 0 ? recipeStep.prime : j2;
            int i11 = (i6 & 32768) != 0 ? recipeStep.rounds : i4;
            String str29 = (i6 & 65536) != 0 ? recipeStep.format : str10;
            long j5 = j4;
            String str30 = (i6 & 131072) != 0 ? recipeStep.roundMode : str11;
            String str31 = (i6 & 262144) != 0 ? recipeStep.inputEncoding : str12;
            String str32 = str30;
            String str33 = (i6 & 524288) != 0 ? recipeStep.keyEncoding : str13;
            String str34 = (i6 & 1048576) != 0 ? recipeStep.path : str14;
            String str35 = (i6 & 2097152) != 0 ? recipeStep.url : str15;
            String str36 = (i6 & 4194304) != 0 ? recipeStep.body : str16;
            String str37 = (i6 & 8388608) != 0 ? recipeStep.contentType : str17;
            Map map2 = (i6 & 16777216) != 0 ? recipeStep.headers : map;
            boolean z6 = (i6 & GroupFlagsKt.HasAuxSlotFlag) != 0 ? recipeStep.required : z2;
            boolean z7 = (i6 & 67108864) != 0 ? recipeStep.isRegex : z3;
            if ((i6 & 134217728) != 0) {
                z4 = z7;
                i7 = recipeStep.index;
            } else {
                i7 = i5;
                z4 = z7;
            }
            return recipeStep.copy(str27, str28, str20, str21, str22, i8, str23, str24, str25, i9, i10, str26, z5, j3, j5, i11, str29, str32, str31, str33, str34, str35, str36, str37, map2, z6, z4, i7);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getOp() {
            return this.op;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final int getMod() {
            return this.mod;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final int getOffset() {
            return this.offset;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final String getKey() {
            return this.key;
        }

        /* JADX INFO: renamed from: component13, reason: from getter */
        public final boolean getSubtract() {
            return this.subtract;
        }

        /* JADX INFO: renamed from: component14, reason: from getter */
        public final long getSeed() {
            return this.seed;
        }

        /* JADX INFO: renamed from: component15, reason: from getter */
        public final long getPrime() {
            return this.prime;
        }

        /* JADX INFO: renamed from: component16, reason: from getter */
        public final int getRounds() {
            return this.rounds;
        }

        /* JADX INFO: renamed from: component17, reason: from getter */
        public final String getFormat() {
            return this.format;
        }

        /* JADX INFO: renamed from: component18, reason: from getter */
        public final String getRoundMode() {
            return this.roundMode;
        }

        /* JADX INFO: renamed from: component19, reason: from getter */
        public final String getInputEncoding() {
            return this.inputEncoding;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getInput() {
            return this.input;
        }

        /* JADX INFO: renamed from: component20, reason: from getter */
        public final String getKeyEncoding() {
            return this.keyEncoding;
        }

        /* JADX INFO: renamed from: component21, reason: from getter */
        public final String getPath() {
            return this.path;
        }

        /* JADX INFO: renamed from: component22, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component23, reason: from getter */
        public final String getBody() {
            return this.body;
        }

        /* JADX INFO: renamed from: component24, reason: from getter */
        public final String getContentType() {
            return this.contentType;
        }

        public final Map<String, String> component25() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component26, reason: from getter */
        public final boolean getRequired() {
            return this.required;
        }

        /* JADX INFO: renamed from: component27, reason: from getter */
        public final boolean getIsRegex() {
            return this.isRegex;
        }

        /* JADX INFO: renamed from: component28, reason: from getter */
        public final int getIndex() {
            return this.index;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getOut() {
            return this.out;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPattern() {
            return this.pattern;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getReplacement() {
            return this.replacement;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getGroup() {
            return this.group;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getValue() {
            return this.value;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getCharset() {
            return this.charset;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getMode() {
            return this.mode;
        }

        public final RecipeStep copy(String op, String input, String out, String pattern, String replacement, int group, String value, String charset, String mode, int mod, int offset, String key, boolean subtract, long seed, long prime, int rounds, String format, String roundMode, String inputEncoding, String keyEncoding, String path, String url, String body, String contentType, Map<String, String> headers, boolean required, boolean isRegex, int index) {
            Intrinsics.checkNotNullParameter(op, "op");
            Intrinsics.checkNotNullParameter(input, "input");
            Intrinsics.checkNotNullParameter(out, "out");
            Intrinsics.checkNotNullParameter(charset, "charset");
            Intrinsics.checkNotNullParameter(mode, "mode");
            Intrinsics.checkNotNullParameter(format, "format");
            Intrinsics.checkNotNullParameter(roundMode, "roundMode");
            Intrinsics.checkNotNullParameter(inputEncoding, "inputEncoding");
            Intrinsics.checkNotNullParameter(keyEncoding, "keyEncoding");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            Intrinsics.checkNotNullParameter(headers, "headers");
            return new RecipeStep(op, input, out, pattern, replacement, group, value, charset, mode, mod, offset, key, subtract, seed, prime, rounds, format, roundMode, inputEncoding, keyEncoding, path, url, body, contentType, headers, required, isRegex, index);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RecipeStep)) {
                return false;
            }
            RecipeStep recipeStep = (RecipeStep) other;
            return Intrinsics.areEqual(this.op, recipeStep.op) && Intrinsics.areEqual(this.input, recipeStep.input) && Intrinsics.areEqual(this.out, recipeStep.out) && Intrinsics.areEqual(this.pattern, recipeStep.pattern) && Intrinsics.areEqual(this.replacement, recipeStep.replacement) && this.group == recipeStep.group && Intrinsics.areEqual(this.value, recipeStep.value) && Intrinsics.areEqual(this.charset, recipeStep.charset) && Intrinsics.areEqual(this.mode, recipeStep.mode) && this.mod == recipeStep.mod && this.offset == recipeStep.offset && Intrinsics.areEqual(this.key, recipeStep.key) && this.subtract == recipeStep.subtract && this.seed == recipeStep.seed && this.prime == recipeStep.prime && this.rounds == recipeStep.rounds && Intrinsics.areEqual(this.format, recipeStep.format) && Intrinsics.areEqual(this.roundMode, recipeStep.roundMode) && Intrinsics.areEqual(this.inputEncoding, recipeStep.inputEncoding) && Intrinsics.areEqual(this.keyEncoding, recipeStep.keyEncoding) && Intrinsics.areEqual(this.path, recipeStep.path) && Intrinsics.areEqual(this.url, recipeStep.url) && Intrinsics.areEqual(this.body, recipeStep.body) && Intrinsics.areEqual(this.contentType, recipeStep.contentType) && Intrinsics.areEqual(this.headers, recipeStep.headers) && this.required == recipeStep.required && this.isRegex == recipeStep.isRegex && this.index == recipeStep.index;
        }

        public int hashCode() {
            int iHashCode = ((((this.op.hashCode() * 31) + this.input.hashCode()) * 31) + this.out.hashCode()) * 31;
            String str = this.pattern;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.replacement;
            int iHashCode3 = (((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + Integer.hashCode(this.group)) * 31;
            String str3 = this.value;
            int iHashCode4 = (((((((((iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31) + this.charset.hashCode()) * 31) + this.mode.hashCode()) * 31) + Integer.hashCode(this.mod)) * 31) + Integer.hashCode(this.offset)) * 31;
            String str4 = this.key;
            int iHashCode5 = (((((((((((((((((iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31) + Boolean.hashCode(this.subtract)) * 31) + Long.hashCode(this.seed)) * 31) + Long.hashCode(this.prime)) * 31) + Integer.hashCode(this.rounds)) * 31) + this.format.hashCode()) * 31) + this.roundMode.hashCode()) * 31) + this.inputEncoding.hashCode()) * 31) + this.keyEncoding.hashCode()) * 31;
            String str5 = this.path;
            int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.url;
            int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.body;
            return ((((((((((iHashCode7 + (str7 != null ? str7.hashCode() : 0)) * 31) + this.contentType.hashCode()) * 31) + this.headers.hashCode()) * 31) + Boolean.hashCode(this.required)) * 31) + Boolean.hashCode(this.isRegex)) * 31) + Integer.hashCode(this.index);
        }

        public String toString() {
            return "RecipeStep(op=" + this.op + ", input=" + this.input + ", out=" + this.out + ", pattern=" + this.pattern + ", replacement=" + this.replacement + ", group=" + this.group + ", value=" + this.value + ", charset=" + this.charset + ", mode=" + this.mode + ", mod=" + this.mod + ", offset=" + this.offset + ", key=" + this.key + ", subtract=" + this.subtract + ", seed=" + this.seed + ", prime=" + this.prime + ", rounds=" + this.rounds + ", format=" + this.format + ", roundMode=" + this.roundMode + ", inputEncoding=" + this.inputEncoding + ", keyEncoding=" + this.keyEncoding + ", path=" + this.path + ", url=" + this.url + ", body=" + this.body + ", contentType=" + this.contentType + ", headers=" + this.headers + ", required=" + this.required + ", isRegex=" + this.isRegex + ", index=" + this.index + ")";
        }

        public RecipeStep(String op, String input, String out, String str, String str2, int i, String str3, String charset, String mode, int i2, int i3, String str4, boolean z, long j, long j2, int i4, String format, String roundMode, String inputEncoding, String keyEncoding, String str5, String str6, String str7, String contentType, Map<String, String> headers, boolean z2, boolean z3, int i5) {
            Intrinsics.checkNotNullParameter(op, "op");
            Intrinsics.checkNotNullParameter(input, "input");
            Intrinsics.checkNotNullParameter(out, "out");
            Intrinsics.checkNotNullParameter(charset, "charset");
            Intrinsics.checkNotNullParameter(mode, "mode");
            Intrinsics.checkNotNullParameter(format, "format");
            Intrinsics.checkNotNullParameter(roundMode, "roundMode");
            Intrinsics.checkNotNullParameter(inputEncoding, "inputEncoding");
            Intrinsics.checkNotNullParameter(keyEncoding, "keyEncoding");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            Intrinsics.checkNotNullParameter(headers, "headers");
            this.op = op;
            this.input = input;
            this.out = out;
            this.pattern = str;
            this.replacement = str2;
            this.group = i;
            this.value = str3;
            this.charset = charset;
            this.mode = mode;
            this.mod = i2;
            this.offset = i3;
            this.key = str4;
            this.subtract = z;
            this.seed = j;
            this.prime = j2;
            this.rounds = i4;
            this.format = format;
            this.roundMode = roundMode;
            this.inputEncoding = inputEncoding;
            this.keyEncoding = keyEncoding;
            this.path = str5;
            this.url = str6;
            this.body = str7;
            this.contentType = contentType;
            this.headers = headers;
            this.required = z2;
            this.isRegex = z3;
            this.index = i5;
        }

        public final String getOp() {
            return this.op;
        }

        public /* synthetic */ RecipeStep(String str, String str2, String str3, String str4, String str5, int i, String str6, String str7, String str8, int i2, int i3, String str9, boolean z, long j, long j2, int i4, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, Map map, boolean z2, boolean z3, int i5, int i6, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, (i6 & 2) != 0 ? "html" : str2, (i6 & 4) != 0 ? "result" : str3, (i6 & 8) != 0 ? null : str4, (i6 & 16) != 0 ? null : str5, (i6 & 32) != 0 ? 1 : i, (i6 & 64) != 0 ? null : str6, (i6 & 128) != 0 ? "utf8" : str7, (i6 & 256) != 0 ? "mod" : str8, (i6 & 512) != 0 ? 3997569 : i2, (i6 & 1024) != 0 ? 5 : i3, (i6 & 2048) != 0 ? null : str9, (i6 & 4096) != 0 ? true : z, (i6 & 8192) != 0 ? 2166136261L : j, (i6 & 16384) != 0 ? 16777619L : j2, (32768 & i6) != 0 ? 1 : i4, (i6 & 65536) != 0 ? "hex" : str10, (i6 & 131072) != 0 ? "repeat_input" : str11, (i6 & 262144) != 0 ? "text" : str12, (i6 & 524288) == 0 ? str13 : "text", (i6 & 1048576) != 0 ? null : str14, (i6 & 2097152) != 0 ? null : str15, (i6 & 4194304) != 0 ? null : str16, (i6 & 8388608) != 0 ? "application/x-www-form-urlencoded" : str17, (i6 & 16777216) != 0 ? MapsKt.emptyMap() : map, (i6 & GroupFlagsKt.HasAuxSlotFlag) != 0 ? true : z2, (i6 & 67108864) == 0 ? z3 : true, (i6 & 134217728) != 0 ? 0 : i5);
        }

        public final String getInput() {
            return this.input;
        }

        public final String getOut() {
            return this.out;
        }

        public final String getPattern() {
            return this.pattern;
        }

        public final String getReplacement() {
            return this.replacement;
        }

        public final int getGroup() {
            return this.group;
        }

        public final String getValue() {
            return this.value;
        }

        public final String getCharset() {
            return this.charset;
        }

        public final String getMode() {
            return this.mode;
        }

        public final int getMod() {
            return this.mod;
        }

        public final int getOffset() {
            return this.offset;
        }

        public final String getKey() {
            return this.key;
        }

        public final boolean getSubtract() {
            return this.subtract;
        }

        public final long getSeed() {
            return this.seed;
        }

        public final long getPrime() {
            return this.prime;
        }

        public final int getRounds() {
            return this.rounds;
        }

        public final String getFormat() {
            return this.format;
        }

        public final String getRoundMode() {
            return this.roundMode;
        }

        public final String getInputEncoding() {
            return this.inputEncoding;
        }

        public final String getKeyEncoding() {
            return this.keyEncoding;
        }

        public final String getPath() {
            return this.path;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getBody() {
            return this.body;
        }

        public final String getContentType() {
            return this.contentType;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final boolean getRequired() {
            return this.required;
        }

        public final boolean isRegex() {
            return this.isRegex;
        }

        public final int getIndex() {
            return this.index;
        }
    }

    /* JADX INFO: compiled from: DeclarativeRecipeEngine.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J9\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0002\u0010\u0007\u001a\u00020\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\f¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;", "", "id", "", "steps", "", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;", "resultVar", "refererVar", "<init>", "(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getSteps", "()Ljava/util/List;", "getResultVar", "getRefererVar", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class RecipePipeline {
        public static final int $stable = 8;
        private final String id;
        private final String refererVar;
        private final String resultVar;
        private final List<RecipeStep> steps;

        public RecipePipeline() {
            this(null, null, null, null, 15, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ RecipePipeline copy$default(RecipePipeline recipePipeline, String str, List list, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = recipePipeline.id;
            }
            if ((i & 2) != 0) {
                list = recipePipeline.steps;
            }
            if ((i & 4) != 0) {
                str2 = recipePipeline.resultVar;
            }
            if ((i & 8) != 0) {
                str3 = recipePipeline.refererVar;
            }
            return recipePipeline.copy(str, list, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        public final List<RecipeStep> component2() {
            return this.steps;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getResultVar() {
            return this.resultVar;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getRefererVar() {
            return this.refererVar;
        }

        public final RecipePipeline copy(String id, List<RecipeStep> steps, String resultVar, String refererVar) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(steps, "steps");
            Intrinsics.checkNotNullParameter(resultVar, "resultVar");
            return new RecipePipeline(id, steps, resultVar, refererVar);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RecipePipeline)) {
                return false;
            }
            RecipePipeline recipePipeline = (RecipePipeline) other;
            return Intrinsics.areEqual(this.id, recipePipeline.id) && Intrinsics.areEqual(this.steps, recipePipeline.steps) && Intrinsics.areEqual(this.resultVar, recipePipeline.resultVar) && Intrinsics.areEqual(this.refererVar, recipePipeline.refererVar);
        }

        public int hashCode() {
            int iHashCode = ((((this.id.hashCode() * 31) + this.steps.hashCode()) * 31) + this.resultVar.hashCode()) * 31;
            String str = this.refererVar;
            return iHashCode + (str == null ? 0 : str.hashCode());
        }

        public String toString() {
            return "RecipePipeline(id=" + this.id + ", steps=" + this.steps + ", resultVar=" + this.resultVar + ", refererVar=" + this.refererVar + ")";
        }

        public RecipePipeline(String id, List<RecipeStep> steps, String resultVar, String str) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(steps, "steps");
            Intrinsics.checkNotNullParameter(resultVar, "resultVar");
            this.id = id;
            this.steps = steps;
            this.resultVar = resultVar;
            this.refererVar = str;
        }

        public /* synthetic */ RecipePipeline(String str, List list, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? "pipeline" : str, (i & 2) != 0 ? CollectionsKt.emptyList() : list, (i & 4) != 0 ? "stream_url" : str2, (i & 8) != 0 ? null : str3);
        }

        public final String getId() {
            return this.id;
        }

        public final List<RecipeStep> getSteps() {
            return this.steps;
        }

        public final String getResultVar() {
            return this.resultVar;
        }

        public final String getRefererVar() {
            return this.refererVar;
        }
    }

    /* JADX INFO: compiled from: DeclarativeRecipeEngine.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BC\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003JI\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\b\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u001d\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;", "", FirebaseAnalytics.Param.METHOD, "", ImagesContract.URL, "headers", "", "body", "contentType", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V", "getMethod", "()Ljava/lang/String;", "getUrl", "getHeaders", "()Ljava/util/Map;", "getBody", "getContentType", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class HttpSpec {
        public static final int $stable = 8;
        private final String body;
        private final String contentType;
        private final Map<String, String> headers;
        private final String method;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ HttpSpec copy$default(HttpSpec httpSpec, String str, String str2, Map map, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = httpSpec.method;
            }
            if ((i & 2) != 0) {
                str2 = httpSpec.url;
            }
            if ((i & 4) != 0) {
                map = httpSpec.headers;
            }
            if ((i & 8) != 0) {
                str3 = httpSpec.body;
            }
            if ((i & 16) != 0) {
                str4 = httpSpec.contentType;
            }
            String str5 = str4;
            Map map2 = map;
            return httpSpec.copy(str, str2, map2, str3, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getMethod() {
            return this.method;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final Map<String, String> component3() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getBody() {
            return this.body;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getContentType() {
            return this.contentType;
        }

        public final HttpSpec copy(String method, String url, Map<String, String> headers, String body, String contentType) {
            Intrinsics.checkNotNullParameter(method, "method");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            return new HttpSpec(method, url, headers, body, contentType);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HttpSpec)) {
                return false;
            }
            HttpSpec httpSpec = (HttpSpec) other;
            return Intrinsics.areEqual(this.method, httpSpec.method) && Intrinsics.areEqual(this.url, httpSpec.url) && Intrinsics.areEqual(this.headers, httpSpec.headers) && Intrinsics.areEqual(this.body, httpSpec.body) && Intrinsics.areEqual(this.contentType, httpSpec.contentType);
        }

        public int hashCode() {
            int iHashCode = ((((this.method.hashCode() * 31) + this.url.hashCode()) * 31) + this.headers.hashCode()) * 31;
            String str = this.body;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.contentType.hashCode();
        }

        public String toString() {
            return "HttpSpec(method=" + this.method + ", url=" + this.url + ", headers=" + this.headers + ", body=" + this.body + ", contentType=" + this.contentType + ")";
        }

        public HttpSpec(String method, String url, Map<String, String> headers, String str, String contentType) {
            Intrinsics.checkNotNullParameter(method, "method");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            this.method = method;
            this.url = url;
            this.headers = headers;
            this.body = str;
            this.contentType = contentType;
        }

        public final String getMethod() {
            return this.method;
        }

        public final String getUrl() {
            return this.url;
        }

        public /* synthetic */ HttpSpec(String str, String str2, Map map, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? MapsKt.emptyMap() : map, (i & 8) != 0 ? null : str3, (i & 16) != 0 ? "application/x-www-form-urlencoded" : str4);
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final String getBody() {
            return this.body;
        }

        public final String getContentType() {
            return this.contentType;
        }
    }

    /* JADX INFO: compiled from: DeclarativeRecipeEngine.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0003J5\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u001d\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;", "", "streamUrl", "", "referer", "vars", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V", "getStreamUrl", "()Ljava/lang/String;", "getReferer", "getVars", "()Ljava/util/Map;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ExecutionResult {
        public static final int $stable = 8;
        private final String referer;
        private final String streamUrl;
        private final Map<String, String> vars;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ExecutionResult copy$default(ExecutionResult executionResult, String str, String str2, Map map, int i, Object obj) {
            if ((i & 1) != 0) {
                str = executionResult.streamUrl;
            }
            if ((i & 2) != 0) {
                str2 = executionResult.referer;
            }
            if ((i & 4) != 0) {
                map = executionResult.vars;
            }
            return executionResult.copy(str, str2, map);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getReferer() {
            return this.referer;
        }

        public final Map<String, String> component3() {
            return this.vars;
        }

        public final ExecutionResult copy(String streamUrl, String referer, Map<String, String> vars) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(vars, "vars");
            return new ExecutionResult(streamUrl, referer, vars);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ExecutionResult)) {
                return false;
            }
            ExecutionResult executionResult = (ExecutionResult) other;
            return Intrinsics.areEqual(this.streamUrl, executionResult.streamUrl) && Intrinsics.areEqual(this.referer, executionResult.referer) && Intrinsics.areEqual(this.vars, executionResult.vars);
        }

        public int hashCode() {
            int iHashCode = this.streamUrl.hashCode() * 31;
            String str = this.referer;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.vars.hashCode();
        }

        public String toString() {
            return "ExecutionResult(streamUrl=" + this.streamUrl + ", referer=" + this.referer + ", vars=" + this.vars + ")";
        }

        public ExecutionResult(String streamUrl, String str, Map<String, String> vars) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(vars, "vars");
            this.streamUrl = streamUrl;
            this.referer = str;
            this.vars = vars;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final String getReferer() {
            return this.referer;
        }

        public /* synthetic */ ExecutionResult(String str, String str2, Map map, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? MapsKt.emptyMap() : map);
        }

        public final Map<String, String> getVars() {
            return this.vars;
        }
    }

    public final List<RecipePipeline> parsePipelinesFromJsonArray(String rawArrayJson) {
        Object objM11376constructorimpl;
        List<RecipePipeline> pipelines$app_release;
        String str = rawArrayJson;
        if (str == null || StringsKt.isBlank(str)) {
            return CollectionsKt.emptyList();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DeclarativeRecipeEngine declarativeRecipeEngine = this;
            JsonElement string = JsonParser.parseString(rawArrayJson);
            if (string.isJsonArray()) {
                JsonArray asJsonArray = string.getAsJsonArray();
                Intrinsics.checkNotNullExpressionValue(asJsonArray, "getAsJsonArray(...)");
                pipelines$app_release = parsePipelines$app_release(asJsonArray);
            } else {
                pipelines$app_release = CollectionsKt.emptyList();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(pipelines$app_release);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList;
        }
        return (List) objM11376constructorimpl;
    }

    public final List<RecipeStep> parseStepsFromJsonArray(String rawArrayJson) {
        Object objM11376constructorimpl;
        List<RecipeStep> steps$app_release;
        String str = rawArrayJson;
        if (str == null || StringsKt.isBlank(str)) {
            return CollectionsKt.emptyList();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DeclarativeRecipeEngine declarativeRecipeEngine = this;
            JsonElement string = JsonParser.parseString(rawArrayJson);
            if (string.isJsonArray()) {
                JsonArray asJsonArray = string.getAsJsonArray();
                Intrinsics.checkNotNullExpressionValue(asJsonArray, "getAsJsonArray(...)");
                steps$app_release = parseSteps$app_release(asJsonArray);
            } else {
                steps$app_release = CollectionsKt.emptyList();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(steps$app_release);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList;
        }
        return (List) objM11376constructorimpl;
    }

    public final List<RecipePipeline> parsePipelines$app_release(JsonArray arr) {
        JsonObject asJsonObject;
        JsonElement jsonElement;
        JsonArray asJsonArray;
        Intrinsics.checkNotNullParameter(arr, "arr");
        ArrayList arrayList = new ArrayList();
        Iterator<JsonElement> it = arr.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        while (it.hasNext()) {
            JsonElement next = it.next();
            if (next.isJsonObject() && (jsonElement = (asJsonObject = next.getAsJsonObject()).get("steps")) != null) {
                if (!jsonElement.isJsonArray()) {
                    jsonElement = null;
                }
                if (jsonElement != null && (asJsonArray = jsonElement.getAsJsonArray()) != null) {
                    List<RecipeStep> steps$app_release = parseSteps$app_release(asJsonArray);
                    if (!steps$app_release.isEmpty()) {
                        Intrinsics.checkNotNull(asJsonObject);
                        String str = str(asJsonObject, "id");
                        if (str == null) {
                            str = "pipeline_" + arrayList.size();
                        }
                        String str2 = str(asJsonObject, "result_var");
                        if (str2 == null) {
                            str2 = "stream_url";
                        }
                        arrayList.add(new RecipePipeline(str, steps$app_release, str2, str(asJsonObject, "referer_var")));
                    }
                }
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:63:0x01ce  */
    public final List<RecipeStep> parseSteps$app_release(JsonArray arr) {
        JsonObject asJsonObject;
        Set<Map.Entry<String, JsonElement>> setEntrySet;
        Intrinsics.checkNotNullParameter(arr, "arr");
        ArrayList arrayList = new ArrayList();
        Iterator<JsonElement> it = arr.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        while (it.hasNext()) {
            JsonElement next = it.next();
            if (next.isJsonObject()) {
                JsonObject asJsonObject2 = next.getAsJsonObject();
                Intrinsics.checkNotNull(asJsonObject2);
                String str = str(asJsonObject2, "op");
                if (str != null) {
                    String lowerCase = str.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (lowerCase != null) {
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        JsonElement jsonElement = asJsonObject2.get("headers");
                        if (jsonElement != null) {
                            if (!jsonElement.isJsonObject()) {
                                jsonElement = null;
                            }
                            if (jsonElement != null && (asJsonObject = jsonElement.getAsJsonObject()) != null && (setEntrySet = asJsonObject.entrySet()) != null) {
                                Iterator<T> it2 = setEntrySet.iterator();
                                while (it2.hasNext()) {
                                    Map.Entry entry = (Map.Entry) it2.next();
                                    Intrinsics.checkNotNull(entry);
                                    String str2 = (String) entry.getKey();
                                    JsonElement jsonElement2 = (JsonElement) entry.getValue();
                                    if (jsonElement2.isJsonPrimitive()) {
                                        String asString = jsonElement2.getAsString();
                                        Intrinsics.checkNotNullExpressionValue(asString, "getAsString(...)");
                                        String string = StringsKt.trim((CharSequence) asString).toString();
                                        if (!StringsKt.isBlank(string)) {
                                            linkedHashMap.put(str2, string);
                                        }
                                    }
                                }
                            }
                        }
                        String str3 = str(asJsonObject2, TvContractCompat.PARAM_INPUT);
                        if (str3 == null) {
                            str3 = "html";
                        }
                        String str4 = str3;
                        String str5 = str(asJsonObject2, "out");
                        if (str5 == null) {
                            str5 = "result";
                        }
                        String str6 = str5;
                        String str7 = str(asJsonObject2, "pattern");
                        String str8 = str(asJsonObject2, "replacement");
                        int iM10801int = m10801int(asJsonObject2, "group", 1);
                        String str9 = str(asJsonObject2, "value");
                        String str10 = str(asJsonObject2, "charset");
                        if (str10 == null) {
                            str10 = "utf8";
                        }
                        String str11 = str(asJsonObject2, "mode");
                        if (str11 == null) {
                            str11 = "mod";
                        }
                        int iM10801int2 = m10801int(asJsonObject2, "mod", 3997569);
                        int iM10801int3 = m10801int(asJsonObject2, TypedValues.CycleType.S_WAVE_OFFSET, 5);
                        String str12 = str(asJsonObject2, "key");
                        boolean zBool = bool(asJsonObject2, "subtract", true);
                        long jM10802long = m10802long(asJsonObject2, "seed", 2166136261L);
                        long jM10802long2 = m10802long(asJsonObject2, "prime", 16777619L);
                        int iM10801int4 = m10801int(asJsonObject2, "rounds", 1);
                        String str13 = str(asJsonObject2, "format");
                        if (str13 == null) {
                            str13 = "hex";
                        }
                        String str14 = str13;
                        String str15 = str(asJsonObject2, "round_mode");
                        if (str15 == null) {
                            str15 = "repeat_input";
                        }
                        String str16 = str15;
                        String str17 = str(asJsonObject2, "input_encoding");
                        String str18 = str17 == null ? "text" : str17;
                        String str19 = str(asJsonObject2, "key_encoding");
                        String str20 = str19 == null ? "text" : str19;
                        String str21 = str(asJsonObject2, "path");
                        String str22 = str(asJsonObject2, ImagesContract.URL);
                        String str23 = str(asJsonObject2, "body");
                        String str24 = str(asJsonObject2, FirebaseAnalytics.Param.CONTENT_TYPE);
                        if (str24 == null) {
                            str24 = "application/x-www-form-urlencoded";
                        }
                        arrayList.add(new RecipeStep(lowerCase, str4, str6, str7, str8, iM10801int, str9, str10, str11, iM10801int2, iM10801int3, str12, zBool, jM10802long, jM10802long2, iM10801int4, str14, str16, str18, str20, str21, str22, str23, str24, linkedHashMap, bool(asJsonObject2, "required", true), bool(asJsonObject2, "is_regex", true), m10801int(asJsonObject2, FirebaseAnalytics.Param.INDEX, 0)));
                        if (arrayList.size() >= 32) {
                            break;
                        }
                    }
                }
                it = it;
            }
        }
        return arrayList;
    }

    private final String str(JsonObject jsonObject, String str) {
        String asString;
        JsonElement jsonElement = jsonObject.get(str);
        if (jsonElement != null) {
            if (!jsonElement.isJsonPrimitive()) {
                jsonElement = null;
            }
            if (jsonElement != null && (asString = jsonElement.getAsString()) != null && !StringsKt.isBlank(asString)) {
                return asString;
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0017  */
    /* JADX INFO: renamed from: int, reason: not valid java name */
    private final int m10801int(JsonObject jsonObject, String str, int i) {
        Object objM11376constructorimpl;
        int asInt;
        try {
            Result.Companion companion = Result.INSTANCE;
            JsonElement jsonElement = jsonObject.get(str);
            if (jsonElement == null) {
                asInt = i;
            } else {
                if (!jsonElement.isJsonPrimitive()) {
                    jsonElement = null;
                }
                if (jsonElement != null) {
                    asInt = jsonElement.getAsInt();
                } else {
                    asInt = i;
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Integer.valueOf(asInt));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Integer numValueOf = Integer.valueOf(i);
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = numValueOf;
        }
        return ((Number) objM11376constructorimpl).intValue();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0017  */
    /* JADX INFO: renamed from: long, reason: not valid java name */
    private final long m10802long(JsonObject jsonObject, String str, long j) {
        Object objM11376constructorimpl;
        long asLong;
        try {
            Result.Companion companion = Result.INSTANCE;
            JsonElement jsonElement = jsonObject.get(str);
            if (jsonElement == null) {
                asLong = j;
            } else {
                if (!jsonElement.isJsonPrimitive()) {
                    jsonElement = null;
                }
                if (jsonElement != null) {
                    asLong = jsonElement.getAsLong();
                } else {
                    asLong = j;
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(asLong));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Long lValueOf = Long.valueOf(j);
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = lValueOf;
        }
        return ((Number) objM11376constructorimpl).longValue();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0017  */
    private final boolean bool(JsonObject jsonObject, String str, boolean z) {
        Object objM11376constructorimpl;
        boolean asBoolean;
        try {
            Result.Companion companion = Result.INSTANCE;
            JsonElement jsonElement = jsonObject.get(str);
            if (jsonElement == null) {
                asBoolean = z;
            } else {
                if (!jsonElement.isJsonPrimitive()) {
                    jsonElement = null;
                }
                if (jsonElement != null) {
                    asBoolean = jsonElement.getAsBoolean();
                } else {
                    asBoolean = z;
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(asBoolean));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Boolean boolValueOf = Boolean.valueOf(z);
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = boolValueOf;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ExecutionResult execute$default(DeclarativeRecipeEngine declarativeRecipeEngine, RecipePipeline recipePipeline, String str, String str2, List list, Map map, Function1 function1, int i, Object obj) {
        if ((i & 8) != 0) {
            list = CollectionsKt.emptyList();
        }
        List list2 = list;
        if ((i & 16) != 0) {
            map = MapsKt.emptyMap();
        }
        Map map2 = map;
        if ((i & 32) != 0) {
            function1 = null;
        }
        return declarativeRecipeEngine.execute(recipePipeline, str, str2, list2, map2, function1);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:128:0x0337 A[PHI: r3 r26
      0x0337: PHI (r3v29 int) = (r3v15 int), (r3v15 int), (r3v30 int) binds: [B:154:0x03f6, B:156:0x03fc, B:127:0x0335] A[DONT_GENERATE, DONT_INLINE]
      0x0337: PHI (r26v22 int) = (r26v12 int), (r26v12 int), (r26v23 int) binds: [B:154:0x03f6, B:156:0x03fc, B:127:0x0335] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:203:0x0502  */
    /* JADX WARN: Code duplicated, block: B:206:0x0509  */
    /* JADX WARN: Code duplicated, block: B:210:0x0517  */
    /* JADX WARN: Code duplicated, block: B:219:0x0555 A[LOOP:2: B:217:0x054f->B:219:0x0555, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:222:0x0581  */
    /* JADX WARN: Code duplicated, block: B:223:0x058a  */
    /* JADX WARN: Code duplicated, block: B:226:0x0596  */
    /* JADX WARN: Code duplicated, block: B:227:0x0599  */
    /* JADX WARN: Code duplicated, block: B:229:0x05b6  */
    /* JADX WARN: Code duplicated, block: B:294:0x0748 A[PHI: r14 r19 r25 r26 r27
      0x0748: PHI (r14v21 java.util.LinkedHashMap) = 
      (r14v3 java.util.LinkedHashMap)
      (r14v4 java.util.LinkedHashMap)
      (r14v4 java.util.LinkedHashMap)
      (r14v4 java.util.LinkedHashMap)
      (r14v5 java.util.LinkedHashMap)
      (r14v6 java.util.LinkedHashMap)
      (r14v7 java.util.LinkedHashMap)
      (r14v8 java.util.LinkedHashMap)
      (r14v10 java.util.LinkedHashMap)
      (r14v22 java.util.LinkedHashMap)
     binds: [B:288:0x0739, B:275:0x06fe, B:282:0x071b, B:284:0x0721, B:267:0x06cd, B:256:0x0689, B:245:0x0645, B:241:0x061b, B:234:0x05cd, B:51:0x0175] A[DONT_GENERATE, DONT_INLINE]
      0x0748: PHI (r19v21 boolean) = 
      (r19v0 boolean)
      (r19v1 boolean)
      (r19v1 boolean)
      (r19v1 boolean)
      (r19v2 boolean)
      (r19v3 boolean)
      (r19v4 boolean)
      (r19v5 boolean)
      (r19v7 boolean)
      (r9v1 boolean)
     binds: [B:288:0x0739, B:275:0x06fe, B:282:0x071b, B:284:0x0721, B:267:0x06cd, B:256:0x0689, B:245:0x0645, B:241:0x061b, B:234:0x05cd, B:51:0x0175] A[DONT_GENERATE, DONT_INLINE]
      0x0748: PHI (r25v24 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult) = 
      (r25v25 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v26 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v27 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v28 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v29 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v30 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v31 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v32 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r25v33 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
      (r14v23 com.gunes.tv.DeclarativeRecipeEngine$ExecutionResult)
     binds: [B:288:0x0739, B:275:0x06fe, B:282:0x071b, B:284:0x0721, B:267:0x06cd, B:256:0x0689, B:245:0x0645, B:241:0x061b, B:234:0x05cd, B:51:0x0175] A[DONT_GENERATE, DONT_INLINE]
      0x0748: PHI (r26v32 int) = 
      (r26v0 int)
      (r26v1 int)
      (r26v1 int)
      (r26v1 int)
      (r26v2 int)
      (r26v3 int)
      (r26v4 int)
      (r26v5 int)
      (r26v7 int)
      (r26v33 int)
     binds: [B:288:0x0739, B:275:0x06fe, B:282:0x071b, B:284:0x0721, B:267:0x06cd, B:256:0x0689, B:245:0x0645, B:241:0x061b, B:234:0x05cd, B:51:0x0175] A[DONT_GENERATE, DONT_INLINE]
      0x0748: PHI (r27v25 int) = 
      (r27v0 int)
      (r27v1 int)
      (r27v1 int)
      (r27v1 int)
      (r27v2 int)
      (r27v3 int)
      (r27v4 int)
      (r27v5 int)
      (r27v6 int)
      (r27v26 int)
     binds: [B:288:0x0739, B:275:0x06fe, B:282:0x071b, B:284:0x0721, B:267:0x06cd, B:256:0x0689, B:245:0x0645, B:241:0x061b, B:234:0x05cd, B:51:0x0175] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Failed to find 'out' block for switch in B:48:0x016a. Please report as an issue. */
    /* JADX WARN: Multi-variable type inference failed. Error: jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 20961. Try increasing type updates limit count.
    	at jadx.core.dex.visitors.typeinference.TypeUpdateInfo.requestUpdate(TypeUpdateInfo.java:61)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:298)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.applyWithWiderIgnSame(TypeUpdate.java:73)
    	at jadx.core.dex.visitors.typeinference.TypeSearch.applyResolvedVars(TypeSearch.java:100)
    	at jadx.core.dex.visitors.typeinference.TypeSearch.run(TypeSearch.java:76)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.runMultiVariableSearch(FixTypesVisitor.java:119)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final ExecutionResult execute(RecipePipeline pipeline, String pageUrl, String html, List<String> unpackedScripts, Map<String, String> extraVars, Function1<? super HttpSpec, String> httpExecutor) {
        int i;
        int i2;
        int i3;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        int i4;
        Object objM11376constructorimpl3;
        List<String> groupValues;
        Object objInvoke;
        ExecutionResult executionResult;
        String url;
        String strResolveInput;
        String strResolveRelativeUrl$app_release;
        LinkedHashMap linkedHashMap;
        ExecutionResult executionResult2;
        ExecutionResult executionResult3;
        String body;
        String strRenderTemplate$app_release;
        String str;
        ExecutionResult executionResult4;
        String strDigestHex;
        ExecutionResult executionResult5;
        String string;
        Object obj;
        byte[] bytes;
        Object objM11376constructorimpl4;
        String strSafeBase64DecodeLatin1$app_release;
        Object obj2;
        String strUnescapeHexEscapes$app_release;
        ExecutionResult executionResult6;
        Object obj3;
        ExecutionResult executionResult7;
        Object objRenderTemplate$app_release;
        ExecutionResult executionResult8;
        Object objPrevious;
        Intrinsics.checkNotNullParameter(pipeline, "pipeline");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(unpackedScripts, "unpackedScripts");
        Intrinsics.checkNotNullParameter(extraVars, "extraVars");
        ExecutionResult executionResult9 = null;
        if (pipeline.getSteps().isEmpty()) {
            return null;
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        LinkedHashMap linkedHashMap3 = linkedHashMap2;
        linkedHashMap3.put("page_url", pageUrl);
        linkedHashMap3.put("html", html);
        if (!unpackedScripts.isEmpty()) {
            linkedHashMap3.put("unpacked", CollectionsKt.joinToString$default(unpackedScripts, "\n", null, null, 0, null, null, 62, null));
        }
        boolean z = true;
        try {
            Result.Companion companion = Result.INSTANCE;
            DeclarativeRecipeEngine declarativeRecipeEngine = this;
            URI uri = new URI(StringsKt.trim((CharSequence) pageUrl).toString());
            String scheme = uri.getScheme();
            if (scheme == null) {
                scheme = ProxyConfig.MATCH_HTTPS;
            }
            String host = uri.getHost();
            if (host == null) {
                host = "";
            }
            String path = uri.getPath();
            if (path == null) {
                path = "";
            }
            if (StringsKt.isBlank(host)) {
                i = 0;
            } else {
                linkedHashMap2.put("host", host);
                i = 0;
                try {
                    linkedHashMap2.put("origin", scheme + "://" + host);
                } catch (Throwable th) {
                    th = th;
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            }
            linkedHashMap2.put("path", path);
            String str2 = path;
            char[] cArr = new char[1];
            cArr[i] = '/';
            List listSplit$default = StringsKt.split$default((CharSequence) str2, cArr, false, 0, 6, (Object) null);
            ListIterator listIterator = listSplit$default.listIterator(listSplit$default.size());
            do {
                if (!listIterator.hasPrevious()) {
                    objPrevious = null;
                    break;
                }
                objPrevious = listIterator.previous();
            } while (StringsKt.isBlank((String) objPrevious));
            String str3 = (String) objPrevious;
            if (str3 == null) {
                str3 = "";
            }
            if (!StringsKt.isBlank(str3)) {
                linkedHashMap2.put("embed_id", str3);
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            th = th2;
            i = 0;
        }
        linkedHashMap2.putAll(extraVars);
        int i5 = i;
        for (RecipeStep recipeStep : CollectionsKt.take(pipeline.getSteps(), 32)) {
            String op = recipeStep.getOp();
            switch (op.hashCode()) {
                case -1321546630:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult10 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult10;
                    if (op.equals("template")) {
                        String value = recipeStep.getValue();
                        if (value == null) {
                            value = "";
                        }
                        objRenderTemplate$app_release = renderTemplate$app_release(value, linkedHashMap3);
                        executionResult7 = executionResult10;
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -1082851044:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult11 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult11;
                    if (op.equals("json_path")) {
                        String strResolveInput2 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                        String path2 = recipeStep.getPath();
                        String strRenderTemplate$app_release2 = path2 != null ? INSTANCE.renderTemplate$app_release(path2, linkedHashMap3) : executionResult11;
                        CharSequence charSequence = strRenderTemplate$app_release2;
                        executionResult8 = executionResult11;
                        if (charSequence != null) {
                            executionResult8 = executionResult11;
                            if (StringsKt.isBlank(charSequence)) {
                                objRenderTemplate$app_release = executionResult8;
                                executionResult7 = executionResult8;
                            } else {
                                objRenderTemplate$app_release = extractJsonPath$app_release(strResolveInput2, strRenderTemplate$app_release2);
                                executionResult7 = executionResult11;
                            }
                        } else {
                            objRenderTemplate$app_release = executionResult8;
                            executionResult7 = executionResult8;
                        }
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -903629273:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult12 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult12;
                    if (op.equals("sha256")) {
                        objRenderTemplate$app_release = digestHex(recipeStep.getValue() != null ? renderTemplate$app_release(recipeStep.getValue(), linkedHashMap3) : resolveInput(recipeStep.getInput(), linkedHashMap3), "SHA-256");
                        executionResult7 = executionResult12;
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -790913346:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult13 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult13;
                    if (op.equals("url_decode")) {
                        try {
                            Result.Companion companion3 = Result.INSTANCE;
                            DeclarativeRecipeEngine declarativeRecipeEngine2 = this;
                            objM11376constructorimpl = Result.m11376constructorimpl(URLDecoder.decode(resolveInput(recipeStep.getInput(), linkedHashMap2), "UTF-8"));
                        } catch (Throwable th3) {
                            Result.Companion companion4 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                        }
                        boolean zM11382isFailureimpl = Result.m11382isFailureimpl(objM11376constructorimpl);
                        Object obj4 = objM11376constructorimpl;
                        if (zM11382isFailureimpl) {
                            obj4 = executionResult13;
                        }
                        objRenderTemplate$app_release = (String) obj4;
                        executionResult7 = executionResult13;
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -753972506:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult14 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult14;
                    if (op.equals("url_encode")) {
                        try {
                            Result.Companion companion5 = Result.INSTANCE;
                            DeclarativeRecipeEngine declarativeRecipeEngine3 = this;
                            objM11376constructorimpl2 = Result.m11376constructorimpl(URLEncoder.encode(resolveInput(recipeStep.getInput(), linkedHashMap2), "UTF-8"));
                        } catch (Throwable th4) {
                            Result.Companion companion6 = Result.INSTANCE;
                            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                        }
                        boolean zM11382isFailureimpl2 = Result.m11382isFailureimpl(objM11376constructorimpl2);
                        Object obj5 = objM11376constructorimpl2;
                        if (zM11382isFailureimpl2) {
                            obj5 = executionResult14;
                        }
                        objRenderTemplate$app_release = (String) obj5;
                        executionResult7 = executionResult14;
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -514507343:
                    i2 = i;
                    i3 = i5;
                    z = z;
                    ExecutionResult executionResult15 = executionResult9;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult15;
                    if (op.equals("lowercase")) {
                        String lowerCase = resolveInput(recipeStep.getInput(), linkedHashMap3).toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        objRenderTemplate$app_release = lowerCase;
                        executionResult7 = executionResult15;
                    } else {
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -354340160:
                    i2 = i;
                    ExecutionResult executionResult16 = executionResult9;
                    if (op.equals("fnv1a_32")) {
                        linkedHashMap3 = linkedHashMap3;
                        i3 = i5;
                        z = true;
                        objRenderTemplate$app_release = computeFnv1a32$app_release(recipeStep.getValue() != null ? renderTemplate$app_release(recipeStep.getValue(), linkedHashMap3) : resolveInput(recipeStep.getInput(), linkedHashMap3), recipeStep.getSeed(), recipeStep.getPrime(), recipeStep.getRounds(), recipeStep.getRoundMode(), recipeStep.getFormat());
                        executionResult7 = executionResult16;
                    } else {
                        i3 = i5;
                        linkedHashMap3 = linkedHashMap3;
                        z = true;
                        executionResult8 = executionResult16;
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                    }
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case -132758753:
                    i2 = i;
                    i3 = i5;
                    if (op.equals("http_get")) {
                        if (httpExecutor != null) {
                            i5 = i3;
                            if (i5 >= 4) {
                                url = recipeStep.getUrl();
                                if (url != null || (strResolveInput = INSTANCE.renderTemplate$app_release(url, linkedHashMap3)) == null) {
                                    strResolveInput = resolveInput(recipeStep.getInput(), linkedHashMap3);
                                }
                                strResolveRelativeUrl$app_release = CloseLoadResolver.INSTANCE.resolveRelativeUrl$app_release(strResolveInput, pageUrl);
                                if (StringsKt.startsWith(strResolveRelativeUrl$app_release, "http://", z) && !StringsKt.startsWith(strResolveRelativeUrl$app_release, "https://", z)) {
                                    z = z;
                                    ExecutionResult executionResult17 = executionResult9;
                                    executionResult4 = executionResult17;
                                    obj2 = executionResult17;
                                    linkedHashMap3 = linkedHashMap3;
                                    obj3 = obj2;
                                    executionResult6 = executionResult4;
                                } else {
                                    i5++;
                                    linkedHashMap = new LinkedHashMap();
                                    executionResult2 = executionResult9;
                                    for (Map.Entry<String, String> entry : recipeStep.getHeaders().entrySet()) {
                                        linkedHashMap.put(entry.getKey(), INSTANCE.renderTemplate$app_release(entry.getValue(), linkedHashMap3));
                                        executionResult2 = executionResult2;
                                    }
                                    executionResult3 = executionResult2;
                                    body = recipeStep.getBody();
                                    if (body != null) {
                                        strRenderTemplate$app_release = INSTANCE.renderTemplate$app_release(body, linkedHashMap3);
                                    } else {
                                        strRenderTemplate$app_release = executionResult3;
                                    }
                                    if (Intrinsics.areEqual(recipeStep.getOp(), "http_post")) {
                                        str = "POST";
                                    } else {
                                        str = ShareTarget.METHOD_GET;
                                    }
                                    objInvoke = httpExecutor.invoke(new HttpSpec(str, strResolveRelativeUrl$app_release, linkedHashMap, strRenderTemplate$app_release, recipeStep.getContentType()));
                                    executionResult = executionResult3;
                                }
                                break;
                            }
                            z = true;
                            obj3 = objInvoke;
                            executionResult6 = executionResult;
                        } else {
                            i5 = i3;
                        }
                        ExecutionResult executionResult18 = executionResult9;
                        objInvoke = executionResult18;
                        executionResult = executionResult18;
                        z = true;
                        obj3 = objInvoke;
                        executionResult6 = executionResult;
                    } else {
                        linkedHashMap3 = linkedHashMap3;
                        executionResult8 = executionResult9;
                        objRenderTemplate$app_release = executionResult8;
                        executionResult7 = executionResult8;
                        i5 = i3;
                        obj3 = objRenderTemplate$app_release;
                        executionResult6 = executionResult7;
                    }
                    break;
                case 107902:
                    i2 = i;
                    i3 = i5;
                    if (op.equals("md5")) {
                        strDigestHex = digestHex(recipeStep.getValue() != null ? renderTemplate$app_release(recipeStep.getValue(), linkedHashMap3) : resolveInput(recipeStep.getInput(), linkedHashMap3), "MD5");
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 118875:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("xor")) {
                        String strResolveInput3 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                        String key = recipeStep.getKey();
                        Object objRenderTemplate$app_release2 = key != null ? INSTANCE.renderTemplate$app_release(key, linkedHashMap3) : executionResult9;
                        if (objRenderTemplate$app_release2 == null) {
                            objRenderTemplate$app_release2 = "";
                        }
                        i2 = i4;
                        strDigestHex = applyXor$app_release(strResolveInput3, objRenderTemplate$app_release2, recipeStep.getInputEncoding(), recipeStep.getKeyEncoding(), recipeStep.getFormat());
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 3568674:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("trim")) {
                        string = StringsKt.trim((CharSequence) resolveInput(recipeStep.getInput(), linkedHashMap3)).toString();
                        i2 = i4;
                        strDigestHex = string;
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 108392519:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("regex")) {
                        String pattern = recipeStep.getPattern();
                        String strRenderTemplate$app_release3 = pattern != null ? INSTANCE.renderTemplate$app_release(pattern, linkedHashMap3) : executionResult9;
                        CharSequence charSequence2 = strRenderTemplate$app_release3;
                        if (charSequence2 == null || StringsKt.isBlank(charSequence2)) {
                            i2 = i4;
                            ExecutionResult executionResult19 = executionResult9;
                            executionResult5 = executionResult19;
                            obj = executionResult19;
                        } else {
                            String strResolveInput4 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                            try {
                                Result.Companion companion7 = Result.INSTANCE;
                                DeclarativeRecipeEngine declarativeRecipeEngine4 = this;
                                MatchResult matchResult = (MatchResult) CollectionsKt.getOrNull(SequencesKt.toList(Regex.findAll$default(new Regex(strRenderTemplate$app_release3, RegexOption.IGNORE_CASE), strResolveInput4, i4, 2, executionResult9)), RangesKt.coerceAtLeast(recipeStep.getIndex(), i4));
                                objM11376constructorimpl3 = Result.m11376constructorimpl((matchResult == null || (groupValues = matchResult.getGroupValues()) == null) ? executionResult9 : (String) CollectionsKt.getOrNull(groupValues, RangesKt.coerceAtLeast(recipeStep.getGroup(), i4)));
                            } catch (Throwable th5) {
                                Result.Companion companion8 = Result.INSTANCE;
                                objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th5));
                            }
                            boolean zM11382isFailureimpl3 = Result.m11382isFailureimpl(objM11376constructorimpl3);
                            Object obj6 = objM11376constructorimpl3;
                            if (zM11382isFailureimpl3) {
                                obj6 = executionResult9;
                            }
                            string = (String) obj6;
                            i2 = i4;
                            strDigestHex = string;
                            executionResult5 = executionResult9;
                            obj = strDigestHex;
                        }
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 108701241:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("rot13")) {
                        string = CloseLoadResolver.INSTANCE.rot13$app_release(resolveInput(recipeStep.getInput(), linkedHashMap3));
                        i2 = i4;
                        strDigestHex = string;
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 179723767:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("http_post")) {
                        i2 = i4;
                        if (httpExecutor != null) {
                            i5 = i3;
                            if (i5 >= 4) {
                                url = recipeStep.getUrl();
                                if (url != null) {
                                    strResolveInput = resolveInput(recipeStep.getInput(), linkedHashMap3);
                                } else {
                                    strResolveInput = resolveInput(recipeStep.getInput(), linkedHashMap3);
                                }
                                strResolveRelativeUrl$app_release = CloseLoadResolver.INSTANCE.resolveRelativeUrl$app_release(strResolveInput, pageUrl);
                                if (StringsKt.startsWith(strResolveRelativeUrl$app_release, "http://", z)) {
                                }
                                i5++;
                                linkedHashMap = new LinkedHashMap();
                                executionResult2 = executionResult9;
                                while (r4.hasNext()) {
                                    linkedHashMap.put(entry.getKey(), INSTANCE.renderTemplate$app_release(entry.getValue(), linkedHashMap3));
                                    executionResult2 = executionResult2;
                                }
                                executionResult3 = executionResult2;
                                body = recipeStep.getBody();
                                if (body != null) {
                                    strRenderTemplate$app_release = INSTANCE.renderTemplate$app_release(body, linkedHashMap3);
                                } else {
                                    strRenderTemplate$app_release = executionResult3;
                                }
                                if (Intrinsics.areEqual(recipeStep.getOp(), "http_post")) {
                                    str = "POST";
                                } else {
                                    str = ShareTarget.METHOD_GET;
                                }
                                objInvoke = httpExecutor.invoke(new HttpSpec(str, strResolveRelativeUrl$app_release, linkedHashMap, strRenderTemplate$app_release, recipeStep.getContentType()));
                                executionResult = executionResult3;
                                break;
                            }
                            z = true;
                            obj3 = objInvoke;
                            executionResult6 = executionResult;
                        } else {
                            i5 = i3;
                        }
                        ExecutionResult executionResult110 = executionResult9;
                        objInvoke = executionResult110;
                        executionResult = executionResult110;
                        z = true;
                        obj3 = objInvoke;
                        executionResult6 = executionResult;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 223523538:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("uppercase")) {
                        String upperCase = resolveInput(recipeStep.getInput(), linkedHashMap3).toUpperCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                        string = upperCase;
                        i2 = i4;
                        strDigestHex = string;
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 287298159:
                    i4 = i;
                    i3 = i5;
                    if (op.equals("closeload_decode")) {
                        string = CloseLoadResolver.INSTANCE.decodeCloseLoadToken(resolveInput(recipeStep.getInput(), linkedHashMap3), recipeStep.getMod(), recipeStep.getOffset());
                        i2 = i4;
                        strDigestHex = string;
                        executionResult5 = executionResult9;
                        obj = strDigestHex;
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i4;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 734138675:
                    i3 = i5;
                    if (op.equals("unpack_packer")) {
                        i4 = 0;
                        List listUnpackAll$default = DeanEdwardsUnpacker.unpackAll$default(DeanEdwardsUnpacker.INSTANCE, resolveInput(recipeStep.getInput(), linkedHashMap3), 0, 2, executionResult9);
                        if (listUnpackAll$default.isEmpty()) {
                            i2 = i4;
                            ExecutionResult executionResult111 = executionResult9;
                            executionResult5 = executionResult111;
                            obj = executionResult111;
                        } else {
                            string = CollectionsKt.joinToString$default(listUnpackAll$default, "\n", null, null, 0, null, null, 62, null);
                            i2 = i4;
                            strDigestHex = string;
                            executionResult5 = executionResult9;
                            obj = strDigestHex;
                        }
                        i5 = i3;
                        obj2 = obj;
                        executionResult4 = executionResult5;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = 0;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 774712030:
                    i3 = i5;
                    if (op.equals("base64_decode")) {
                        String string2 = StringsKt.trim((CharSequence) resolveInput(recipeStep.getInput(), linkedHashMap3)).toString();
                        strSafeBase64DecodeLatin1$app_release = StringsKt.equals(recipeStep.getCharset(), "latin1", z) ? CloseLoadResolver.INSTANCE.safeBase64DecodeLatin1$app_release(string2) : CloseLoadResolver.INSTANCE.safeBase64DecodeUtf8$app_release(string2);
                        z = z;
                        executionResult4 = executionResult9;
                        i5 = i3;
                        i2 = 0;
                        obj2 = strSafeBase64DecodeLatin1$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = 0;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 811652870:
                    i3 = i5;
                    if (op.equals("base64_encode")) {
                        String strResolveInput5 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                        if (StringsKt.equals(recipeStep.getCharset(), "latin1", z)) {
                            bytes = strResolveInput5.getBytes(Charsets.ISO_8859_1);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        } else {
                            bytes = strResolveInput5.getBytes(Charsets.UTF_8);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        }
                        strSafeBase64DecodeLatin1$app_release = base64Encode$app_release(bytes);
                        z = z;
                        executionResult4 = executionResult9;
                        i5 = i3;
                        i2 = 0;
                        obj2 = strSafeBase64DecodeLatin1$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = 0;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 1094496948:
                    i3 = i5;
                    if (op.equals("replace")) {
                        String strResolveInput6 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                        String pattern2 = recipeStep.getPattern();
                        Object objRenderTemplate$app_release3 = pattern2 != null ? INSTANCE.renderTemplate$app_release(pattern2, linkedHashMap3) : executionResult9;
                        String str4 = objRenderTemplate$app_release3 == null ? "" : objRenderTemplate$app_release3;
                        String replacement = recipeStep.getReplacement();
                        Object objRenderTemplate$app_release4 = replacement != null ? INSTANCE.renderTemplate$app_release(replacement, linkedHashMap3) : executionResult9;
                        String str5 = objRenderTemplate$app_release4 == null ? "" : objRenderTemplate$app_release4;
                        if (str4.length() == 0) {
                            strSafeBase64DecodeLatin1$app_release = strResolveInput6;
                        } else if (recipeStep.isRegex()) {
                            try {
                                Result.Companion companion9 = Result.INSTANCE;
                                DeclarativeRecipeEngine declarativeRecipeEngine5 = this;
                                objM11376constructorimpl4 = Result.m11376constructorimpl(new Regex(str4).replace(strResolveInput6, str5));
                            } catch (Throwable th6) {
                                Result.Companion companion10 = Result.INSTANCE;
                                objM11376constructorimpl4 = Result.m11376constructorimpl(ResultKt.createFailure(th6));
                            }
                            boolean zM11382isFailureimpl4 = Result.m11382isFailureimpl(objM11376constructorimpl4);
                            Object obj7 = objM11376constructorimpl4;
                            if (zM11382isFailureimpl4) {
                                obj7 = executionResult9;
                            }
                            strSafeBase64DecodeLatin1$app_release = (String) obj7;
                        } else {
                            strSafeBase64DecodeLatin1$app_release = StringsKt.replace$default(strResolveInput6, str4, str5, false, 4, (Object) null);
                        }
                        z = z;
                        executionResult4 = executionResult9;
                        i5 = i3;
                        i2 = 0;
                        obj2 = strSafeBase64DecodeLatin1$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = 0;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 1099846370:
                    i3 = i5;
                    if (op.equals("reverse")) {
                        strSafeBase64DecodeLatin1$app_release = StringsKt.reversed((CharSequence) resolveInput(recipeStep.getInput(), linkedHashMap3)).toString();
                        z = z;
                        executionResult4 = executionResult9;
                        i5 = i3;
                        i2 = 0;
                        obj2 = strSafeBase64DecodeLatin1$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = 0;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 1202588249:
                    if (op.equals("char_shift")) {
                        String strResolveInput7 = resolveInput(recipeStep.getInput(), linkedHashMap3);
                        String key2 = recipeStep.getKey();
                        Object objRenderTemplate$app_release5 = key2 != null ? INSTANCE.renderTemplate$app_release(key2, linkedHashMap3) : executionResult9;
                        i3 = i5;
                        strSafeBase64DecodeLatin1$app_release = applyCharShift$app_release(strResolveInput7, recipeStep.getMode(), recipeStep.getMod(), recipeStep.getOffset(), objRenderTemplate$app_release5 == null ? "" : objRenderTemplate$app_release5, recipeStep.getSubtract());
                        z = z;
                        executionResult4 = executionResult9;
                        i5 = i3;
                        i2 = 0;
                        obj2 = strSafeBase64DecodeLatin1$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i;
                    i3 = i5;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 1307272446:
                    if (op.equals("hex_unescape")) {
                        strUnescapeHexEscapes$app_release = CloseLoadResolver.INSTANCE.unescapeHexEscapes$app_release(resolveInput(recipeStep.getInput(), linkedHashMap3));
                        i2 = i;
                        z = z;
                        executionResult4 = executionResult9;
                        obj2 = strUnescapeHexEscapes$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i;
                    i3 = i5;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                case 1644435324:
                    if (op.equals("unicode_unescape")) {
                        strUnescapeHexEscapes$app_release = StringsKt.replace$default(unescapeUnicode(resolveInput(recipeStep.getInput(), linkedHashMap3)), "\\/", "/", false, 4, (Object) null);
                        i2 = i;
                        z = z;
                        executionResult4 = executionResult9;
                        obj2 = strUnescapeHexEscapes$app_release;
                        linkedHashMap3 = linkedHashMap3;
                        obj3 = obj2;
                        executionResult6 = executionResult4;
                    }
                    i2 = i;
                    i3 = i5;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
                default:
                    i2 = i;
                    i3 = i5;
                    linkedHashMap3 = linkedHashMap3;
                    executionResult8 = executionResult9;
                    objRenderTemplate$app_release = executionResult8;
                    executionResult7 = executionResult8;
                    i5 = i3;
                    obj3 = objRenderTemplate$app_release;
                    executionResult6 = executionResult7;
                    break;
            }
            CharSequence charSequence3 = (CharSequence) obj3;
            if (charSequence3 == null || charSequence3.length() == 0) {
                if (recipeStep.getRequired()) {
                    return executionResult6;
                }
            } else {
                linkedHashMap3.put(recipeStep.getOut(), obj3);
            }
            linkedHashMap3 = linkedHashMap3;
            z = z;
            executionResult9 = executionResult6;
            i = i2;
        }
        ExecutionResult executionResult20 = executionResult9;
        LinkedHashMap linkedHashMap4 = linkedHashMap3;
        String str6 = (String) linkedHashMap2.get(pipeline.getResultVar());
        Object string3 = str6 != null ? StringsKt.trim((CharSequence) str6).toString() : executionResult20;
        String str7 = string3 != null ? string3 : "";
        if (StringsKt.isBlank(str7)) {
            return executionResult20;
        }
        String strResolveRelativeUrl$app_release2 = CloseLoadResolver.INSTANCE.resolveRelativeUrl$app_release(str7, pageUrl);
        String refererVar = pipeline.getRefererVar();
        Object obj8 = executionResult20;
        if (refererVar != null) {
            String str8 = (String) linkedHashMap2.get(refererVar);
            obj8 = executionResult20;
            if (str8 != null) {
                String string4 = StringsKt.trim((CharSequence) str8).toString();
                obj8 = executionResult20;
                if (string4 != null) {
                    obj8 = executionResult20;
                    if (!StringsKt.isBlank(string4)) {
                        obj8 = string4;
                    }
                }
            }
        }
        return new ExecutionResult(strResolveRelativeUrl$app_release2, obj8, linkedHashMap4);
    }

    public final String renderTemplate$app_release(String template, final Map<String, String> vars) {
        Intrinsics.checkNotNullParameter(template, "template");
        Intrinsics.checkNotNullParameter(vars, "vars");
        String str = template;
        return !StringsKt.contains$default((CharSequence) str, AbstractJsonLexerKt.BEGIN_OBJ, false, 2, (Object) null) ? template : PLACEHOLDER_REGEX.replace(str, new Function1() { // from class: com.gunes.tv.DeclarativeRecipeEngine$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return DeclarativeRecipeEngine.renderTemplate$lambda$0(vars, (MatchResult) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence renderTemplate$lambda$0(Map map, MatchResult m) {
        Intrinsics.checkNotNullParameter(m, "m");
        String str = (String) map.get(m.getGroupValues().get(1));
        return str != null ? str : m.getValue();
    }

    private final String resolveInput(String inputRef, Map<String, String> vars) {
        if (StringsKt.contains$default((CharSequence) inputRef, AbstractJsonLexerKt.BEGIN_OBJ, false, 2, (Object) null)) {
            return renderTemplate$app_release(inputRef, vars);
        }
        String str = vars.get(inputRef);
        return str == null ? "" : str;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x00c3, code lost:
    
        if (r2.equals("decimal") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00cc, code lost:
    
        if (r2.equals("dec") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00cf, code lost:
    
        r0 = java.lang.Long.toString(r0, kotlin.text.CharsKt.checkRadix(10));
        kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r0, "toString(...)");
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00dc, code lost:
    
        return r0;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String computeFnv1a32$app_release(java.lang.String r18, long r19, long r21, int r23, java.lang.String r24, java.lang.String r25) {
        /*
            Method dump skipped, instruction units count: 320
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.DeclarativeRecipeEngine.computeFnv1a32$app_release(java.lang.String, long, long, int, java.lang.String, java.lang.String):java.lang.String");
    }

    public final String applyCharShift$app_release(String input, String mode, int mod, int offset, String key, boolean subtract) {
        int iCharAt;
        Intrinsics.checkNotNullParameter(input, "input");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(key, "key");
        int iCoerceAtLeast = RangesKt.coerceAtLeast(offset, 1);
        StringBuilder sb = new StringBuilder(input.length());
        int length = input.length();
        for (int i = 0; i < length; i++) {
            String lowerCase = mode.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (Intrinsics.areEqual(lowerCase, "key")) {
                iCharAt = key.length() == 0 ? 0 : key.charAt(i % key.length());
            } else {
                iCharAt = Intrinsics.areEqual(lowerCase, "const") ? offset : mod % (i + iCoerceAtLeast);
            }
            char cCharAt = input.charAt(i);
            sb.append((char) ((subtract ? cCharAt - iCharAt : cCharAt + iCharAt) & 255));
        }
        return sb.toString();
    }

    public static /* synthetic */ String applyXor$app_release$default(DeclarativeRecipeEngine declarativeRecipeEngine, String str, String str2, String str3, String str4, String str5, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = "text";
        }
        if ((i & 8) != 0) {
            str4 = "text";
        }
        if ((i & 16) != 0) {
            str5 = "text";
        }
        return declarativeRecipeEngine.applyXor$app_release(str, str2, str3, str4, str5);
    }

    public final String applyXor$app_release(String input, String key, String inputEncoding, String keyEncoding, String outputFormat) {
        byte[] bArrDecodeBytes;
        Intrinsics.checkNotNullParameter(input, "input");
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(inputEncoding, "inputEncoding");
        Intrinsics.checkNotNullParameter(keyEncoding, "keyEncoding");
        Intrinsics.checkNotNullParameter(outputFormat, "outputFormat");
        byte[] bArrDecodeBytes2 = decodeBytes(input, inputEncoding);
        if (bArrDecodeBytes2 == null || (bArrDecodeBytes = decodeBytes(key, keyEncoding)) == null || bArrDecodeBytes.length == 0) {
            return null;
        }
        byte[] bArr = new byte[bArrDecodeBytes2.length];
        int length = bArrDecodeBytes2.length;
        for (int i = 0; i < length; i++) {
            bArr[i] = (byte) (bArrDecodeBytes2[i] ^ bArrDecodeBytes[i % bArrDecodeBytes.length]);
        }
        String lowerCase = outputFormat.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int iHashCode = lowerCase.hashCode();
        if (iHashCode != -1396204209) {
            if (iHashCode != -1109877331) {
                if (iHashCode == 103195 && lowerCase.equals("hex")) {
                    return bytesToHex(bArr);
                }
            } else if (lowerCase.equals("latin1")) {
                return new String(bArr, Charsets.ISO_8859_1);
            }
        } else if (lowerCase.equals("base64")) {
            return base64Encode$app_release(bArr);
        }
        return new String(bArr, Charsets.UTF_8);
    }

    private final byte[] decodeBytes(String raw, String encoding) {
        String lowerCase = encoding.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int iHashCode = lowerCase.hashCode();
        if (iHashCode != -1396204209) {
            if (iHashCode != -1109877331) {
                if (iHashCode == 103195 && lowerCase.equals("hex")) {
                    return hexToBytes(raw);
                }
            } else if (lowerCase.equals("latin1")) {
                byte[] bytes = raw.getBytes(Charsets.ISO_8859_1);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                return bytes;
            }
        } else if (lowerCase.equals("base64")) {
            return CloseLoadResolver.INSTANCE.safeBase64DecodeBytes$app_release(raw);
        }
        byte[] bytes2 = raw.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
        return bytes2;
    }

    private final byte[] hexToBytes(String raw) {
        String strReplace$default = StringsKt.replace$default(StringsKt.trim((CharSequence) raw).toString(), " ", "", false, 4, (Object) null);
        if (strReplace$default.length() % 2 != 0) {
            return null;
        }
        int length = strReplace$default.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            int iDigit = Character.digit(strReplace$default.charAt(i2), 16);
            int iDigit2 = Character.digit(strReplace$default.charAt(i2 + 1), 16);
            if (iDigit < 0 || iDigit2 < 0) {
                return null;
            }
            bArr[i] = (byte) (iDigit2 | (iDigit << 4));
        }
        return bArr;
    }

    private final String bytesToHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) {
            sb.append(Character.forDigit((b & 255) >>> 4, 16));
            sb.append(Character.forDigit(b & Ascii.SI, 16));
        }
        return sb.toString();
    }

    private final String digestHex(String input, String algorithm) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            DeclarativeRecipeEngine declarativeRecipeEngine = this;
            MessageDigest messageDigest = MessageDigest.getInstance(algorithm);
            byte[] bytes = input.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            byte[] bArrDigest = messageDigest.digest(bytes);
            Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
            objM11376constructorimpl = Result.m11376constructorimpl(bytesToHex(bArrDigest));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        return (String) objM11376constructorimpl;
    }

    public final String base64Encode$app_release(byte[] bytes) {
        Intrinsics.checkNotNullParameter(bytes, "bytes");
        if (bytes.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder(((bytes.length + 2) / 3) * 4);
        for (int i = 0; i < bytes.length; i += 3) {
            int i2 = bytes[i] & 255;
            int i3 = i + 1;
            boolean z = i3 < bytes.length;
            int i4 = i + 2;
            boolean z2 = i4 < bytes.length;
            int i5 = (i2 << 16) | ((z ? bytes[i3] & 255 : 0) << 8) | (z2 ? bytes[i4] & 255 : 0);
            sb.append(BASE64_ALPHABET.charAt((i5 >>> 18) & 63));
            sb.append(BASE64_ALPHABET.charAt((i5 >>> 12) & 63));
            char cCharAt = '=';
            sb.append(z ? BASE64_ALPHABET.charAt((i5 >>> 6) & 63) : '=');
            if (z2) {
                cCharAt = BASE64_ALPHABET.charAt(i5 & 63);
            }
            sb.append(cCharAt);
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final String extractJsonPath$app_release(String rawJson, String path) {
        Object objM11376constructorimpl;
        String string;
        Integer intOrNull;
        Intrinsics.checkNotNullParameter(rawJson, "rawJson");
        Intrinsics.checkNotNullParameter(path, "path");
        try {
            Result.Companion companion = Result.INSTANCE;
            DeclarativeRecipeEngine declarativeRecipeEngine = this;
            JsonElement string2 = JsonParser.parseString(rawJson);
            Intrinsics.checkNotNullExpressionValue(string2, "parseString(...)");
            List listSplit$default = StringsKt.split$default((CharSequence) path, new char[]{'.'}, false, 0, 6, (Object) null);
            ArrayList arrayList = new ArrayList();
            for (Object obj : listSplit$default) {
                if (!StringsKt.isBlank((String) obj)) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (true) {
                if (it.hasNext()) {
                    String str = (String) it.next();
                    if (string2.isJsonObject()) {
                        string2 = string2.getAsJsonObject().get(str);
                        if (string2 == null) {
                        }
                    } else if (string2.isJsonArray() && (intOrNull = StringsKt.toIntOrNull(str)) != null) {
                        int iIntValue = intOrNull.intValue();
                        JsonArray asJsonArray = string2.getAsJsonArray();
                        if (iIntValue >= 0 && iIntValue < asJsonArray.size()) {
                            string2 = asJsonArray.get(iIntValue);
                            Intrinsics.checkNotNull(string2);
                        }
                    }
                } else {
                    if (!string2.isJsonNull()) {
                        if (!string2.isJsonPrimitive()) {
                            string = string2.toString();
                            break;
                        }
                        string = string2.getAsString();
                        break;
                    }
                    break;
                }
                string = null;
                break;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final String unescapeUnicode(String raw) {
        String str = raw;
        return !StringsKt.contains$default((CharSequence) str, (CharSequence) "\\u", false, 2, (Object) null) ? raw : UNICODE_ESCAPE_REGEX.replace(str, new Function1() { // from class: com.gunes.tv.DeclarativeRecipeEngine$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return DeclarativeRecipeEngine.unescapeUnicode$lambda$0((MatchResult) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence unescapeUnicode$lambda$0(MatchResult m) {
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
}
