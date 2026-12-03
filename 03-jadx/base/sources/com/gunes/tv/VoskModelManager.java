package com.gunes.tv;

import android.content.Context;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jdk7.AutoCloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import org.vosk.Model;
import org.vosk.Recognizer;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0006\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\b\bÇ\u0002\u0018\u00002\u00020\u0001:\u000245B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\r\u001a\u00020\u00052\b\u0010\u000e\u001a\u0004\u0018\u00010\u0005J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u0005J\u0012\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\u0014H\u0002J6\u0010\u0016\u001a\u00020\f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u00052\u0016\b\u0002\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018H\u0086@¢\u0006\u0002\u0010\u001aJ\u0018\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u00142\u0006\u0010\u001d\u001a\u00020\u0014H\u0002JT\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020 0\u001f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u00052\u0016\b\u0002\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018H\u0086@¢\u0006\u0002\u0010)J3\u0010*\u001a\u00020\u00192\b\u0010+\u001a\u0004\u0018\u00010\u00052\f\u0010,\u001a\b\u0012\u0004\u0012\u00020.0-2\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\u00050-H\u0000¢\u0006\u0002\b0J)\u00101\u001a\b\u0012\u0004\u0012\u00020 0\u001f2\f\u00102\u001a\b\u0012\u0004\u0012\u00020.0\u001f2\u0006\u0010%\u001a\u00020&H\u0000¢\u0006\u0002\b3R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u00066"}, d2 = {"Lcom/gunes/tv/VoskModelManager;", "", "<init>", "()V", "TAG", "", "MODEL_URLS", "", "modelMutex", "Lkotlinx/coroutines/sync/Mutex;", "loadedLangCode", "loadedModel", "Lorg/vosk/Model;", "resolveSupportedModelLang", "langCode", "isModelDownloaded", "", "context", "Landroid/content/Context;", "findValidExtractedModelRoot", "Ljava/io/File;", "dir", "getOrDownloadModel", "onProgress", "Lkotlin/Function1;", "", "(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "unzipSafely", "zipFile", "destDir", "transcribePcm16Mono", "", "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;", "pcm16Mono", "", "sampleCount", "", "chunkStartOffsetMs", "", "spokenLangCode", "onStatus", "(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseVoskResultJson", "rawJson", "outWords", "", "Lcom/gunes/tv/VoskModelManager$VoskWord;", "outFallbackTexts", "parseVoskResultJson$app_release", "segmentVoskWordsIntoPhrases", "words", "segmentVoskWordsIntoPhrases$app_release", "VoskWord", "RawPhraseSegment", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VoskModelManager {
    private static final String TAG = "VoskModelManager";
    private static String loadedLangCode;
    private static Model loadedModel;
    public static final VoskModelManager INSTANCE = new VoskModelManager();
    private static final Map<String, String> MODEL_URLS = MapsKt.mapOf(TuplesKt.to("en", "https://alphacephei.com/vosk/models/vosk-model-small-en-us-0.15.zip"), TuplesKt.to("de", "https://alphacephei.com/vosk/models/vosk-model-small-de-0.15.zip"), TuplesKt.to("fr", "https://alphacephei.com/vosk/models/vosk-model-small-fr-0.22.zip"), TuplesKt.to("es", "https://alphacephei.com/vosk/models/vosk-model-small-es-0.42.zip"), TuplesKt.to("tr", "https://alphacephei.com/vosk/models/vosk-model-small-tr-0.3.zip"), TuplesKt.to("ru", "https://alphacephei.com/vosk/models/vosk-model-small-ru-0.22.zip"), TuplesKt.to("it", "https://alphacephei.com/vosk/models/vosk-model-small-it-0.22.zip"), TuplesKt.to("nl", "https://alphacephei.com/vosk/models/vosk-model-small-nl-0.22.zip"), TuplesKt.to("pt", "https://alphacephei.com/vosk/models/vosk-model-small-pt-0.3.zip"), TuplesKt.to(TranslateLanguage.PERSIAN, "https://alphacephei.com/vosk/models/vosk-model-small-fa-0.42.zip"), TuplesKt.to(TranslateLanguage.UKRAINIAN, "https://alphacephei.com/vosk/models/vosk-model-small-uk-v3-nano.zip"), TuplesKt.to(TranslateLanguage.POLISH, "https://alphacephei.com/vosk/models/vosk-model-small-pl-0.22.zip"), TuplesKt.to("ja", "https://alphacephei.com/vosk/models/vosk-model-small-ja-0.22.zip"), TuplesKt.to(TranslateLanguage.KOREAN, "https://alphacephei.com/vosk/models/vosk-model-small-ko-0.22.zip"), TuplesKt.to(TranslateLanguage.CHINESE, "https://alphacephei.com/vosk/models/vosk-model-small-cn-0.22.zip"), TuplesKt.to(TranslateLanguage.HINDI, "https://alphacephei.com/vosk/models/vosk-model-small-hi-0.22.zip"), TuplesKt.to(TranslateLanguage.ARABIC, "https://alphacephei.com/vosk/models/vosk-model-ar-mgb2-0.4.zip"));
    private static final Mutex modelMutex = MutexKt.Mutex$default(false, 1, null);
    public static final int $stable = 8;

    /* JADX INFO: renamed from: com.gunes.tv.VoskModelManager$getOrDownloadModel$1, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VoskModelManager", f = "AiSubtitleProviderClients.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1}, l = {1174, 290}, m = "getOrDownloadModel", n = {"context", "langCode", "onProgress", "$this$withLock_u24default$iv", "$i$f$withLock", "context", "langCode", "onProgress", "$this$withLock_u24default$iv", "resolved", "existing", "$i$f$withLock", "$i$a$-withLock$default-VoskModelManager$getOrDownloadModel$2"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "I$0", "I$1"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VoskModelManager.this.getOrDownloadModel(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VoskModelManager$transcribePcm16Mono$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VoskModelManager", f = "AiSubtitleProviderClients.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1}, l = {404, 405}, m = "transcribePcm16Mono", n = {"context", "pcm16Mono", "spokenLangCode", "onStatus", "sampleCount", "chunkStartOffsetMs", "context", "pcm16Mono", "spokenLangCode", "onStatus", "model", "sampleCount", "chunkStartOffsetMs"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "J$0"}, v = 1)
    static final class C07351 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07351(Continuation<? super C07351> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VoskModelManager.this.transcribePcm16Mono(null, null, 0, 0L, null, null, this);
        }
    }

    private VoskModelManager() {
    }

    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/VoskModelManager$VoskWord;", "", "word", "", "startSec", "", "endSec", "<init>", "(Ljava/lang/String;DD)V", "getWord", "()Ljava/lang/String;", "getStartSec", "()D", "getEndSec", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class VoskWord {
        public static final int $stable = 0;
        private final double endSec;
        private final double startSec;
        private final String word;

        public static /* synthetic */ VoskWord copy$default(VoskWord voskWord, String str, double d, double d2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = voskWord.word;
            }
            if ((i & 2) != 0) {
                d = voskWord.startSec;
            }
            if ((i & 4) != 0) {
                d2 = voskWord.endSec;
            }
            return voskWord.copy(str, d, d2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getWord() {
            return this.word;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getStartSec() {
            return this.startSec;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getEndSec() {
            return this.endSec;
        }

        public final VoskWord copy(String word, double startSec, double endSec) {
            Intrinsics.checkNotNullParameter(word, "word");
            return new VoskWord(word, startSec, endSec);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof VoskWord)) {
                return false;
            }
            VoskWord voskWord = (VoskWord) other;
            return Intrinsics.areEqual(this.word, voskWord.word) && Double.compare(this.startSec, voskWord.startSec) == 0 && Double.compare(this.endSec, voskWord.endSec) == 0;
        }

        public int hashCode() {
            return (((this.word.hashCode() * 31) + Double.hashCode(this.startSec)) * 31) + Double.hashCode(this.endSec);
        }

        public String toString() {
            return "VoskWord(word=" + this.word + ", startSec=" + this.startSec + ", endSec=" + this.endSec + ")";
        }

        public VoskWord(String word, double d, double d2) {
            Intrinsics.checkNotNullParameter(word, "word");
            this.word = word;
            this.startSec = d;
            this.endSec = d2;
        }

        public final String getWord() {
            return this.word;
        }

        public final double getStartSec() {
            return this.startSec;
        }

        public final double getEndSec() {
            return this.endSec;
        }
    }

    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;", "", "startMs", "", "endMs", "text", "", "<init>", "(JJLjava/lang/String;)V", "getStartMs", "()J", "getEndMs", "getText", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class RawPhraseSegment {
        public static final int $stable = 0;
        private final long endMs;
        private final long startMs;
        private final String text;

        public static /* synthetic */ RawPhraseSegment copy$default(RawPhraseSegment rawPhraseSegment, long j, long j2, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                j = rawPhraseSegment.startMs;
            }
            long j3 = j;
            if ((i & 2) != 0) {
                j2 = rawPhraseSegment.endMs;
            }
            long j4 = j2;
            if ((i & 4) != 0) {
                str = rawPhraseSegment.text;
            }
            return rawPhraseSegment.copy(j3, j4, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getEndMs() {
            return this.endMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getText() {
            return this.text;
        }

        public final RawPhraseSegment copy(long startMs, long endMs, String text) {
            Intrinsics.checkNotNullParameter(text, "text");
            return new RawPhraseSegment(startMs, endMs, text);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RawPhraseSegment)) {
                return false;
            }
            RawPhraseSegment rawPhraseSegment = (RawPhraseSegment) other;
            return this.startMs == rawPhraseSegment.startMs && this.endMs == rawPhraseSegment.endMs && Intrinsics.areEqual(this.text, rawPhraseSegment.text);
        }

        public int hashCode() {
            return (((Long.hashCode(this.startMs) * 31) + Long.hashCode(this.endMs)) * 31) + this.text.hashCode();
        }

        public String toString() {
            return "RawPhraseSegment(startMs=" + this.startMs + ", endMs=" + this.endMs + ", text=" + this.text + ")";
        }

        public RawPhraseSegment(long j, long j2, String text) {
            Intrinsics.checkNotNullParameter(text, "text");
            this.startMs = j;
            this.endMs = j2;
            this.text = text;
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getEndMs() {
            return this.endMs;
        }

        public final String getText() {
            return this.text;
        }
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0020  */
    public final String resolveSupportedModelLang(String langCode) {
        String string;
        if (langCode != null) {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = langCode.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase != null) {
                string = StringsKt.trim((CharSequence) lowerCase).toString();
            } else {
                string = null;
            }
        } else {
            string = null;
        }
        if (string == null) {
            string = "";
        }
        return MODEL_URLS.containsKey(string) ? string : "en";
    }

    public final boolean isModelDownloaded(Context context, String langCode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(langCode, "langCode");
        return findValidExtractedModelRoot(new File(new File(context.getApplicationContext().getFilesDir(), "ai_vosk_models"), resolveSupportedModelLang(langCode))) != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final File findValidExtractedModelRoot(File dir) {
        if (!dir.exists() || !dir.isDirectory()) {
            return null;
        }
        if (new File(dir, "am").exists() || new File(dir, "conf").exists() || new File(dir, "ivector").exists()) {
            return dir;
        }
        File[] fileArrListFiles = dir.listFiles();
        if (fileArrListFiles != null) {
            ArrayList<File> arrayList = new ArrayList();
            for (File file : fileArrListFiles) {
                if (file.isDirectory()) {
                    arrayList.add(file);
                }
            }
            for (File file2 : arrayList) {
                if (new File(file2, "am").exists() || new File(file2, "conf").exists() || new File(file2, "ivector").exists()) {
                    return file2;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object getOrDownloadModel$default(VoskModelManager voskModelManager, Context context, String str, Function1 function1, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            function1 = null;
        }
        return voskModelManager.getOrDownloadModel(context, str, function1, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object getOrDownloadModel(Context context, String str, Function1<? super String, Unit> function1, Continuation<? super Model> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Mutex mutex;
        Function1<? super String, Unit> function2;
        int i;
        Throwable th;
        Mutex mutex2;
        Model model;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objWithContext = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = anonymousClass1.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(objWithContext);
                Mutex mutex3 = modelMutex;
                anonymousClass1.L$0 = context;
                anonymousClass1.L$1 = str;
                anonymousClass1.L$2 = function1;
                anonymousClass1.L$3 = mutex3;
                anonymousClass1.I$0 = 0;
                anonymousClass1.label = 1;
                if (mutex3.lock(null, anonymousClass1) != coroutine_suspended) {
                    str2 = str;
                    mutex = mutex3;
                    function2 = function1;
                    i = 0;
                }
                return coroutine_suspended;
            }
            if (i2 != 1) {
                if (i2 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                int i3 = anonymousClass1.I$1;
                int i4 = anonymousClass1.I$0;
                mutex2 = (Mutex) anonymousClass1.L$3;
                try {
                    ResultKt.throwOnFailure(objWithContext);
                    model = (Model) objWithContext;
                    mutex = mutex2;
                    mutex.unlock(null);
                    return model;
                } catch (Throwable th2) {
                    th = th2;
                    mutex2.unlock(null);
                    throw th;
                }
            }
            int i5 = anonymousClass1.I$0;
            mutex = (Mutex) anonymousClass1.L$3;
            Function1<? super String, Unit> function3 = (Function1) anonymousClass1.L$2;
            str2 = (String) anonymousClass1.L$1;
            Context context2 = (Context) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objWithContext);
            function2 = function3;
            i = i5;
            context = context2;
            String strResolveSupportedModelLang = INSTANCE.resolveSupportedModelLang(str2);
            model = loadedModel;
            if (model == null || !Intrinsics.areEqual(loadedLangCode, strResolveSupportedModelLang)) {
                CoroutineDispatcher io2 = Dispatchers.getIO();
                VoskModelManager$getOrDownloadModel$2$1 voskModelManager$getOrDownloadModel$2$1 = new VoskModelManager$getOrDownloadModel$2$1(context, strResolveSupportedModelLang, function2, null);
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(context);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str2);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(function2);
                anonymousClass1.L$3 = mutex;
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(strResolveSupportedModelLang);
                anonymousClass1.L$5 = SpillingKt.nullOutSpilledVariable(model);
                anonymousClass1.I$0 = i;
                anonymousClass1.I$1 = 0;
                anonymousClass1.label = 2;
                objWithContext = BuildersKt.withContext(io2, voskModelManager$getOrDownloadModel$2$1, anonymousClass1);
                if (objWithContext != coroutine_suspended) {
                    mutex2 = mutex;
                    model = (Model) objWithContext;
                    mutex = mutex2;
                }
                return coroutine_suspended;
            }
            mutex.unlock(null);
            return model;
        } catch (Throwable th3) {
            Mutex mutex4 = mutex;
            th = th3;
            mutex2 = mutex4;
            mutex2.unlock(null);
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void unzipSafely(File zipFile, File destDir) throws IOException {
        String str = destDir.getCanonicalPath() + File.separator;
        InputStream fileInputStream = new FileInputStream(zipFile);
        ZipInputStream zipInputStream = new ZipInputStream(fileInputStream instanceof BufferedInputStream ? (BufferedInputStream) fileInputStream : new BufferedInputStream(fileInputStream, 65536));
        try {
            ZipInputStream zipInputStream2 = zipInputStream;
            byte[] bArr = new byte[32768];
            for (ZipEntry nextEntry = zipInputStream2.getNextEntry(); nextEntry != null; nextEntry = zipInputStream2.getNextEntry()) {
                File file = new File(destDir, nextEntry.getName());
                String canonicalPath = file.getCanonicalPath();
                Intrinsics.checkNotNull(canonicalPath);
                if (!StringsKt.startsWith$default(canonicalPath, str, false, 2, (Object) null)) {
                    throw new SecurityException("Geçersiz ZIP yolu engellendi: " + nextEntry.getName());
                }
                if (nextEntry.isDirectory()) {
                    file.mkdirs();
                } else {
                    File parentFile = file.getParentFile();
                    if (parentFile != null) {
                        parentFile.mkdirs();
                    }
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        FileOutputStream fileOutputStream2 = fileOutputStream;
                        while (true) {
                            int i = zipInputStream2.read(bArr);
                            if (i <= 0) {
                                break;
                            } else {
                                fileOutputStream2.write(bArr, 0, i);
                            }
                        }
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(fileOutputStream, null);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(fileOutputStream, th);
                            throw th2;
                        }
                    }
                }
                zipInputStream2.closeEntry();
            }
            Unit unit2 = Unit.INSTANCE;
            CloseableKt.closeFinally(zipInputStream, null);
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                CloseableKt.closeFinally(zipInputStream, th3);
                throw th4;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object transcribePcm16Mono(Context context, short[] sArr, int i, long j, String str, Function1<? super String, Unit> function1, Continuation<? super List<RawPhraseSegment>> continuation) throws Throwable {
        C07351 c07351;
        if (continuation instanceof C07351) {
            c07351 = (C07351) continuation;
            if ((c07351.label & Integer.MIN_VALUE) != 0) {
                c07351.label -= Integer.MIN_VALUE;
            } else {
                c07351 = new C07351(continuation);
            }
        } else {
            c07351 = new C07351(continuation);
        }
        Object orDownloadModel = c07351.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c07351.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(orDownloadModel);
            c07351.L$0 = SpillingKt.nullOutSpilledVariable(context);
            c07351.L$1 = sArr;
            c07351.L$2 = SpillingKt.nullOutSpilledVariable(str);
            c07351.L$3 = SpillingKt.nullOutSpilledVariable(function1);
            c07351.I$0 = i;
            c07351.J$0 = j;
            c07351.label = 1;
            orDownloadModel = getOrDownloadModel(context, str, function1, c07351);
            if (orDownloadModel != coroutine_suspended) {
            }
        }
        if (i2 != 1) {
            if (i2 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = c07351.J$0;
            int i3 = c07351.I$0;
            ResultKt.throwOnFailure(orDownloadModel);
            return orDownloadModel;
        }
        j = c07351.J$0;
        i = c07351.I$0;
        function1 = (Function1) c07351.L$3;
        str = (String) c07351.L$2;
        sArr = (short[]) c07351.L$1;
        context = (Context) c07351.L$0;
        ResultKt.throwOnFailure(orDownloadModel);
        String str2 = str;
        Function1<? super String, Unit> function2 = function1;
        short[] sArr2 = sArr;
        int i4 = i;
        Model model = (Model) orDownloadModel;
        CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(model, j, i4, sArr2, null);
        c07351.L$0 = SpillingKt.nullOutSpilledVariable(context);
        c07351.L$1 = SpillingKt.nullOutSpilledVariable(sArr2);
        c07351.L$2 = SpillingKt.nullOutSpilledVariable(str2);
        c07351.L$3 = SpillingKt.nullOutSpilledVariable(function2);
        c07351.L$4 = SpillingKt.nullOutSpilledVariable(model);
        c07351.I$0 = i4;
        c07351.J$0 = j;
        c07351.label = 2;
        Object objWithContext = BuildersKt.withContext(coroutineDispatcher, anonymousClass2, c07351);
        return objWithContext == coroutine_suspended ? coroutine_suspended : objWithContext;
    }

    /* JADX INFO: renamed from: com.gunes.tv.VoskModelManager$transcribePcm16Mono$2, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VoskModelManager$transcribePcm16Mono$2", f = "AiSubtitleProviderClients.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends RawPhraseSegment>>, Object> {
        final /* synthetic */ long $chunkStartOffsetMs;
        final /* synthetic */ Model $model;
        final /* synthetic */ short[] $pcm16Mono;
        final /* synthetic */ int $sampleCount;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Model model, long j, int i, short[] sArr, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$model = model;
            this.$chunkStartOffsetMs = j;
            this.$sampleCount = i;
            this.$pcm16Mono = sArr;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$model, this.$chunkStartOffsetMs, this.$sampleCount, this.$pcm16Mono, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends RawPhraseSegment>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<RawPhraseSegment>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<RawPhraseSegment>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Exception {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            Recognizer recognizer = new Recognizer(this.$model, 16000.0f);
            int i = this.$sampleCount;
            short[] sArr = this.$pcm16Mono;
            try {
                Recognizer recognizer2 = recognizer;
                recognizer2.setWords(true);
                byte[] bArr = new byte[8000];
                int iMin = Math.min(i, sArr.length);
                int i2 = 0;
                while (i2 < iMin) {
                    int iMin2 = Math.min(4000, iMin - i2);
                    int i3 = 0;
                    for (int i4 = 0; i4 < iMin2; i4++) {
                        short s = sArr[i2 + i4];
                        int i5 = i3 + 1;
                        bArr[i3] = (byte) (s & 255);
                        i3 += 2;
                        bArr[i5] = (byte) ((s >> 8) & 255);
                    }
                    if (recognizer2.acceptWaveForm(bArr, iMin2 * 2)) {
                        VoskModelManager.INSTANCE.parseVoskResultJson$app_release(recognizer2.getResult(), arrayList, arrayList2);
                    }
                    i2 += iMin2;
                }
                VoskModelManager.INSTANCE.parseVoskResultJson$app_release(recognizer2.getFinalResult(), arrayList, arrayList2);
                Unit unit = Unit.INSTANCE;
                AutoCloseableKt.closeFinally(recognizer, null);
                if (!arrayList.isEmpty()) {
                    return VoskModelManager.INSTANCE.segmentVoskWordsIntoPhrases$app_release(arrayList, this.$chunkStartOffsetMs);
                }
                String string = StringsKt.trim((CharSequence) CollectionsKt.joinToString$default(arrayList2, " ", null, null, 0, null, null, 62, null)).toString();
                if (string.length() > 0) {
                    long jCoerceAtLeast = RangesKt.coerceAtLeast((((long) this.$sampleCount) * 1000) / ((long) 16000), 1200L);
                    long j = this.$chunkStartOffsetMs;
                    return CollectionsKt.listOf(new RawPhraseSegment(j, jCoerceAtLeast + j, string));
                }
                return CollectionsKt.emptyList();
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    AutoCloseableKt.closeFinally(recognizer, th);
                    throw th2;
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0079  */
    /* JADX WARN: Code duplicated, block: B:46:0x0099  */
    public final void parseVoskResultJson$app_release(String rawJson, List<VoskWord> outWords, List<String> outFallbackTexts) {
        String asString;
        JsonObject asJsonObject;
        String string;
        double asDouble;
        String asString2;
        Intrinsics.checkNotNullParameter(outWords, "outWords");
        Intrinsics.checkNotNullParameter(outFallbackTexts, "outFallbackTexts");
        String str = rawJson;
        if (str == null || StringsKt.isBlank(str)) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            VoskModelManager voskModelManager = this;
            JsonObject asJsonObject2 = JsonParser.parseString(rawJson).getAsJsonObject();
            JsonArray asJsonArray = asJsonObject2.getAsJsonArray("result");
            String str2 = "";
            String string2 = null;
            if (asJsonArray != null && asJsonArray.size() > 0) {
                int size = asJsonArray.size();
                for (int i = 0; i < size; i++) {
                    JsonElement jsonElement = asJsonArray.get(i);
                    if (jsonElement != null) {
                        if (!jsonElement.isJsonObject()) {
                            jsonElement = null;
                        }
                        if (jsonElement != null && (asJsonObject = jsonElement.getAsJsonObject()) != null) {
                            JsonElement jsonElement2 = asJsonObject.get("word");
                            if (jsonElement2 == null) {
                                string = null;
                            } else {
                                if (jsonElement2.isJsonNull()) {
                                    jsonElement2 = null;
                                }
                                if (jsonElement2 == null || (asString2 = jsonElement2.getAsString()) == null) {
                                    string = null;
                                } else {
                                    string = StringsKt.trim((CharSequence) asString2).toString();
                                }
                            }
                            String str3 = string == null ? "" : string;
                            JsonElement jsonElement3 = asJsonObject.get("start");
                            double asDouble2 = -1.0d;
                            if (jsonElement3 == null) {
                                asDouble = -1.0d;
                            } else {
                                if (jsonElement3.isJsonNull()) {
                                    jsonElement3 = null;
                                }
                                if (jsonElement3 != null) {
                                    asDouble = jsonElement3.getAsDouble();
                                } else {
                                    asDouble = -1.0d;
                                }
                            }
                            JsonElement jsonElement4 = asJsonObject.get("end");
                            if (jsonElement4 != null) {
                                if (jsonElement4.isJsonNull()) {
                                    jsonElement4 = null;
                                }
                                if (jsonElement4 != null) {
                                    asDouble2 = jsonElement4.getAsDouble();
                                }
                            }
                            double d = asDouble2;
                            if (str3.length() > 0 && asDouble >= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE && d >= asDouble) {
                                outWords.add(new VoskWord(str3, asDouble, d));
                            }
                        }
                    }
                }
            } else {
                JsonElement jsonElement5 = asJsonObject2.get("text");
                if (jsonElement5 != null) {
                    if (jsonElement5.isJsonNull()) {
                        jsonElement5 = null;
                    }
                    if (jsonElement5 != null && (asString = jsonElement5.getAsString()) != null) {
                        string2 = StringsKt.trim((CharSequence) asString).toString();
                    }
                }
                if (string2 != null) {
                    str2 = string2;
                }
                if (str2.length() > 0) {
                    outFallbackTexts.add(str2);
                }
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final List<RawPhraseSegment> segmentVoskWordsIntoPhrases$app_release(List<VoskWord> words, long chunkStartOffsetMs) {
        Intrinsics.checkNotNullParameter(words, "words");
        if (words.isEmpty()) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (VoskWord voskWord : words) {
            if (!arrayList2.isEmpty()) {
                double startSec = voskWord.getStartSec() - ((VoskWord) CollectionsKt.last((List) arrayList2)).getEndSec();
                double endSec = voskWord.getEndSec() - ((VoskWord) CollectionsKt.first((List) arrayList2)).getStartSec();
                Iterator it = arrayList2.iterator();
                int length = 0;
                while (it.hasNext()) {
                    length += ((VoskWord) it.next()).getWord().length() + 1;
                }
                if (startSec >= 0.52d || endSec >= 4.2d || (length + voskWord.getWord().length() > 56 && arrayList2.size() >= 4)) {
                    segmentVoskWordsIntoPhrases$flushCurrent(arrayList2, chunkStartOffsetMs, arrayList);
                }
            }
            arrayList2.add(voskWord);
        }
        segmentVoskWordsIntoPhrases$flushCurrent(arrayList2, chunkStartOffsetMs, arrayList);
        return arrayList;
    }

    private static final void segmentVoskWordsIntoPhrases$flushCurrent(List<VoskWord> list, long j, List<RawPhraseSegment> list2) {
        if (list.isEmpty()) {
            return;
        }
        long startSec = j + ((long) (((VoskWord) CollectionsKt.first((List) list)).getStartSec() * 1000.0d));
        long jCoerceAtLeast = RangesKt.coerceAtLeast(j + ((long) (((VoskWord) CollectionsKt.last((List) list)).getEndSec() * 1000.0d)) + 180, 750 + startSec);
        String string = StringsKt.trim((CharSequence) CollectionsKt.joinToString$default(list, " ", null, null, 0, null, new Function1() { // from class: com.gunes.tv.VoskModelManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VoskModelManager.segmentVoskWordsIntoPhrases$flushCurrent$lambda$0((VoskModelManager.VoskWord) obj);
            }
        }, 30, null)).toString();
        if (string.length() > 0) {
            list2.add(new RawPhraseSegment(startSec, jCoerceAtLeast, string));
        }
        list.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence segmentVoskWordsIntoPhrases$flushCurrent$lambda$0(VoskWord it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return it.getWord();
    }
}
