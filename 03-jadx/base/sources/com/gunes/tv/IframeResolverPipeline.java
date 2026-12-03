package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.function.Predicate;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0007\bÇ\u0002\u0018\u00002\u00020\u0001:\u000212B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0005J\u0012\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J\u0012\u0010\u001c\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J\u0010\u0010\u001d\u001a\u00020\u00052\b\u0010\u0011\u001a\u0004\u0018\u00010\u0005J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0005J\u001c\u0010!\u001a\u00020\u00192\b\u0010 \u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010\u0005J\u0006\u0010#\u001a\u00020\u0019J0\u0010$\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010 \u001a\u00020\u00052\u0006\u0010%\u001a\u00020\u001f2\u0006\u0010&\u001a\u00020\u00052\u0006\u0010'\u001a\u00020\tJ\u0018\u0010(\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010 \u001a\u00020\u0005J$\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010 \u001a\u00020\u00052\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050,J.\u0010-\u001a\u0004\u0018\u00010*2\u0006\u0010 \u001a\u00020\u00052\u0014\b\u0002\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050,H\u0086@¢\u0006\u0002\u0010.J\u0018\u0010/\u001a\b\u0012\u0004\u0012\u00020\u00160\r2\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001bJ\u0006\u00100\u001a\u00020\u0019R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00160\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00063"}, d2 = {"Lcom/gunes/tv/IframeResolverPipeline;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "KEY_RECIPES_JSON", "STREAM_CACHE_TTL_MS", "", "MAX_CACHE_ENTRIES", "", "nativeResolvers", "", "Lcom/gunes/tv/NativeStreamResolver;", "canHandleNative", "", ImagesContract.URL, "streamCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;", "domainRecipes", "Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;", "recipesLoaded", "ensureRecipesLoaded", "", "context", "Landroid/content/Context;", "saveRecipesAsync", "extractHost", "getCachedStream", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;", "iframeUrl", "invalidateCachedStream", "resolvedVideoUrl", "clearCache", "recordExtractionSuccess", "result", "tierName", "durationMs", "recordExtractionFailure", "tryResolveNativeSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "tryResolveNative", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getAllRecipes", "clearMemoryCache", "DomainRecipe", "CachedExtraction", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class IframeResolverPipeline {
    private static final String KEY_RECIPES_JSON = "domain_recipes_json";
    private static final int MAX_CACHE_ENTRIES = 120;
    private static final String PREFS_NAME = "iframe_domain_recipes_v2";
    private static final long STREAM_CACHE_TTL_MS = 1080000;
    private static final String TAG = "IframePipeline";
    private static volatile boolean recipesLoaded;
    public static final IframeResolverPipeline INSTANCE = new IframeResolverPipeline();
    private static final List<NativeStreamResolver> nativeResolvers = CollectionsKt.listOf((Object[]) new NativeStreamResolver[]{DynamicRemoteStreamResolver.INSTANCE, TurkuvazStreamResolver.INSTANCE, PilavyerStreamResolver.INSTANCE, RapidVidStreamResolver.INSTANCE, CloseLoadStreamResolver.INSTANCE, DizipalStreamResolver.INSTANCE});
    private static final ConcurrentHashMap<String, CachedExtraction> streamCache = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, DomainRecipe> domainRecipes = new ConcurrentHashMap<>();
    public static final int $stable = 8;

    private IframeResolverPipeline() {
    }

    /* JADX INFO: compiled from: IframeResolverPipeline.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0014\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001a\u001a\u00020\tHÆ\u0003J\t\u0010\u001b\u001a\u00020\tHÆ\u0003JE\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00062\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020\u0006HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014¨\u0006\""}, d2 = {"Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;", "", "host", "", "preferredTier", "successCount", "", "failureCount", "avgDurationMs", "", "lastUpdatedMs", "<init>", "(Ljava/lang/String;Ljava/lang/String;IIJJ)V", "getHost", "()Ljava/lang/String;", "getPreferredTier", "getSuccessCount", "()I", "getFailureCount", "getAvgDurationMs", "()J", "getLastUpdatedMs", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class DomainRecipe {
        public static final int $stable = 0;
        private final long avgDurationMs;
        private final int failureCount;
        private final String host;
        private final long lastUpdatedMs;
        private final String preferredTier;
        private final int successCount;

        public static /* synthetic */ DomainRecipe copy$default(DomainRecipe domainRecipe, String str, String str2, int i, int i2, long j, long j2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                str = domainRecipe.host;
            }
            if ((i3 & 2) != 0) {
                str2 = domainRecipe.preferredTier;
            }
            if ((i3 & 4) != 0) {
                i = domainRecipe.successCount;
            }
            if ((i3 & 8) != 0) {
                i2 = domainRecipe.failureCount;
            }
            if ((i3 & 16) != 0) {
                j = domainRecipe.avgDurationMs;
            }
            if ((i3 & 32) != 0) {
                j2 = domainRecipe.lastUpdatedMs;
            }
            long j3 = j2;
            long j4 = j;
            return domainRecipe.copy(str, str2, i, i2, j4, j3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getHost() {
            return this.host;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getPreferredTier() {
            return this.preferredTier;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getSuccessCount() {
            return this.successCount;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getFailureCount() {
            return this.failureCount;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final long getAvgDurationMs() {
            return this.avgDurationMs;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final long getLastUpdatedMs() {
            return this.lastUpdatedMs;
        }

        public final DomainRecipe copy(String host, String preferredTier, int successCount, int failureCount, long avgDurationMs, long lastUpdatedMs) {
            Intrinsics.checkNotNullParameter(host, "host");
            Intrinsics.checkNotNullParameter(preferredTier, "preferredTier");
            return new DomainRecipe(host, preferredTier, successCount, failureCount, avgDurationMs, lastUpdatedMs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DomainRecipe)) {
                return false;
            }
            DomainRecipe domainRecipe = (DomainRecipe) other;
            return Intrinsics.areEqual(this.host, domainRecipe.host) && Intrinsics.areEqual(this.preferredTier, domainRecipe.preferredTier) && this.successCount == domainRecipe.successCount && this.failureCount == domainRecipe.failureCount && this.avgDurationMs == domainRecipe.avgDurationMs && this.lastUpdatedMs == domainRecipe.lastUpdatedMs;
        }

        public int hashCode() {
            return (((((((((this.host.hashCode() * 31) + this.preferredTier.hashCode()) * 31) + Integer.hashCode(this.successCount)) * 31) + Integer.hashCode(this.failureCount)) * 31) + Long.hashCode(this.avgDurationMs)) * 31) + Long.hashCode(this.lastUpdatedMs);
        }

        public String toString() {
            return "DomainRecipe(host=" + this.host + ", preferredTier=" + this.preferredTier + ", successCount=" + this.successCount + ", failureCount=" + this.failureCount + ", avgDurationMs=" + this.avgDurationMs + ", lastUpdatedMs=" + this.lastUpdatedMs + ")";
        }

        public DomainRecipe(String host, String preferredTier, int i, int i2, long j, long j2) {
            Intrinsics.checkNotNullParameter(host, "host");
            Intrinsics.checkNotNullParameter(preferredTier, "preferredTier");
            this.host = host;
            this.preferredTier = preferredTier;
            this.successCount = i;
            this.failureCount = i2;
            this.avgDurationMs = j;
            this.lastUpdatedMs = j2;
        }

        public final String getHost() {
            return this.host;
        }

        public final String getPreferredTier() {
            return this.preferredTier;
        }

        public final int getSuccessCount() {
            return this.successCount;
        }

        public final int getFailureCount() {
            return this.failureCount;
        }

        public final long getAvgDurationMs() {
            return this.avgDurationMs;
        }

        public final long getLastUpdatedMs() {
            return this.lastUpdatedMs;
        }
    }

    /* JADX INFO: compiled from: IframeResolverPipeline.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\bHÆ\u0003J\t\u0010\u0018\u001a\u00020\bHÆ\u0003J;\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\bHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012¨\u0006 "}, d2 = {"Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;", "", "iframeUrl", "", "result", "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;", "resolverTier", "cachedAtMs", "", "expiresAtMs", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)V", "getIframeUrl", "()Ljava/lang/String;", "getResult", "()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;", "getResolverTier", "getCachedAtMs", "()J", "getExpiresAtMs", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class CachedExtraction {
        private final long cachedAtMs;
        private final long expiresAtMs;
        private final String iframeUrl;
        private final String resolverTier;
        private final IframeVideoExtractor.ExtractionResult.Success result;

        public static /* synthetic */ CachedExtraction copy$default(CachedExtraction cachedExtraction, String str, IframeVideoExtractor.ExtractionResult.Success success, String str2, long j, long j2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = cachedExtraction.iframeUrl;
            }
            if ((i & 2) != 0) {
                success = cachedExtraction.result;
            }
            if ((i & 4) != 0) {
                str2 = cachedExtraction.resolverTier;
            }
            if ((i & 8) != 0) {
                j = cachedExtraction.cachedAtMs;
            }
            if ((i & 16) != 0) {
                j2 = cachedExtraction.expiresAtMs;
            }
            long j3 = j2;
            String str3 = str2;
            return cachedExtraction.copy(str, success, str3, j, j3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getIframeUrl() {
            return this.iframeUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final IframeVideoExtractor.ExtractionResult.Success getResult() {
            return this.result;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getResolverTier() {
            return this.resolverTier;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getCachedAtMs() {
            return this.cachedAtMs;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final long getExpiresAtMs() {
            return this.expiresAtMs;
        }

        public final CachedExtraction copy(String iframeUrl, IframeVideoExtractor.ExtractionResult.Success result, String resolverTier, long cachedAtMs, long expiresAtMs) {
            Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
            Intrinsics.checkNotNullParameter(result, "result");
            Intrinsics.checkNotNullParameter(resolverTier, "resolverTier");
            return new CachedExtraction(iframeUrl, result, resolverTier, cachedAtMs, expiresAtMs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CachedExtraction)) {
                return false;
            }
            CachedExtraction cachedExtraction = (CachedExtraction) other;
            return Intrinsics.areEqual(this.iframeUrl, cachedExtraction.iframeUrl) && Intrinsics.areEqual(this.result, cachedExtraction.result) && Intrinsics.areEqual(this.resolverTier, cachedExtraction.resolverTier) && this.cachedAtMs == cachedExtraction.cachedAtMs && this.expiresAtMs == cachedExtraction.expiresAtMs;
        }

        public int hashCode() {
            return (((((((this.iframeUrl.hashCode() * 31) + this.result.hashCode()) * 31) + this.resolverTier.hashCode()) * 31) + Long.hashCode(this.cachedAtMs)) * 31) + Long.hashCode(this.expiresAtMs);
        }

        public String toString() {
            return "CachedExtraction(iframeUrl=" + this.iframeUrl + ", result=" + this.result + ", resolverTier=" + this.resolverTier + ", cachedAtMs=" + this.cachedAtMs + ", expiresAtMs=" + this.expiresAtMs + ")";
        }

        public CachedExtraction(String iframeUrl, IframeVideoExtractor.ExtractionResult.Success result, String resolverTier, long j, long j2) {
            Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
            Intrinsics.checkNotNullParameter(result, "result");
            Intrinsics.checkNotNullParameter(resolverTier, "resolverTier");
            this.iframeUrl = iframeUrl;
            this.result = result;
            this.resolverTier = resolverTier;
            this.cachedAtMs = j;
            this.expiresAtMs = j2;
        }

        public final String getIframeUrl() {
            return this.iframeUrl;
        }

        public final IframeVideoExtractor.ExtractionResult.Success getResult() {
            return this.result;
        }

        public final String getResolverTier() {
            return this.resolverTier;
        }

        public final long getCachedAtMs() {
            return this.cachedAtMs;
        }

        public final long getExpiresAtMs() {
            return this.expiresAtMs;
        }
    }

    public final boolean canHandleNative(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        List<NativeStreamResolver> list = nativeResolvers;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (((NativeStreamResolver) it.next()).canHandle(url)) {
                return true;
            }
        }
        return false;
    }

    private final void ensureRecipesLoaded(Context context) {
        if (recipesLoaded || context == null) {
            return;
        }
        synchronized (this) {
            if (recipesLoaded) {
                return;
            }
            int i = 1;
            recipesLoaded = true;
            try {
                Result.Companion companion = Result.INSTANCE;
                String string = context.getApplicationContext().getSharedPreferences(PREFS_NAME, 0).getString(KEY_RECIPES_JSON, null);
                if (string != null) {
                    JSONArray jSONArray = new JSONArray(string);
                    int length = jSONArray.length();
                    int i2 = 0;
                    while (i2 < length) {
                        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                        if (jSONObjectOptJSONObject != null) {
                            String strOptString = jSONObjectOptJSONObject.optString("host");
                            Intrinsics.checkNotNull(strOptString);
                            String str = !StringsKt.isBlank(strOptString) ? strOptString : null;
                            if (str != null) {
                                ConcurrentHashMap<String, DomainRecipe> concurrentHashMap = domainRecipes;
                                String strOptString2 = jSONObjectOptJSONObject.optString("preferredTier", "STEALTH_WEBVIEW");
                                Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                concurrentHashMap.put(str, new DomainRecipe(str, strOptString2, jSONObjectOptJSONObject.optInt("successCount", i), jSONObjectOptJSONObject.optInt("failureCount", 0), jSONObjectOptJSONObject.optLong("avgDurationMs", 0L), jSONObjectOptJSONObject.optLong("lastUpdatedMs", System.currentTimeMillis())));
                            }
                        }
                        i2++;
                        length = length;
                        i = 1;
                    }
                }
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    private final void saveRecipesAsync(Context context) {
        Context appContext;
        if ((context == null || (appContext = context.getApplicationContext()) == null) && (appContext = GunesTvApp.INSTANCE.getAppContext()) == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            IframeResolverPipeline iframeResolverPipeline = this;
            JSONArray jSONArray = new JSONArray();
            Collection<DomainRecipe> collectionValues = domainRecipes.values();
            Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
            for (DomainRecipe domainRecipe : CollectionsKt.take(CollectionsKt.sortedWith(collectionValues, new Comparator() { // from class: com.gunes.tv.IframeResolverPipeline$saveRecipesAsync$lambda$0$$inlined$sortedByDescending$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((IframeResolverPipeline.DomainRecipe) t2).getLastUpdatedMs()), Long.valueOf(((IframeResolverPipeline.DomainRecipe) t).getLastUpdatedMs()));
                }
            }), 200)) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("host", domainRecipe.getHost());
                jSONObject.put("preferredTier", domainRecipe.getPreferredTier());
                jSONObject.put("successCount", domainRecipe.getSuccessCount());
                jSONObject.put("failureCount", domainRecipe.getFailureCount());
                jSONObject.put("avgDurationMs", domainRecipe.getAvgDurationMs());
                jSONObject.put("lastUpdatedMs", domainRecipe.getLastUpdatedMs());
                jSONArray.put(jSONObject);
            }
            appContext.getSharedPreferences(PREFS_NAME, 0).edit().putString(KEY_RECIPES_JSON, jSONArray.toString()).apply();
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0035  */
    public final String extractHost(String url) {
        Object objM11376constructorimpl;
        String strRemovePrefix;
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return "";
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            IframeResolverPipeline iframeResolverPipeline = this;
            String host = Uri.parse(url).getHost();
            if (host != null) {
                String lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    strRemovePrefix = StringsKt.removePrefix(lowerCase, (CharSequence) "www.");
                } else {
                    strRemovePrefix = null;
                }
            } else {
                strRemovePrefix = null;
            }
            if (strRemovePrefix == null) {
                strRemovePrefix = "";
            }
            objM11376constructorimpl = Result.m11376constructorimpl(strRemovePrefix);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? "" : objM11376constructorimpl);
    }

    public final IframeVideoExtractor.ExtractionResult.Success getCachedStream(String iframeUrl) {
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        String string = StringsKt.trim((CharSequence) iframeUrl).toString();
        ConcurrentHashMap<String, CachedExtraction> concurrentHashMap = streamCache;
        CachedExtraction cachedExtraction = concurrentHashMap.get(string);
        if (cachedExtraction == null) {
            return null;
        }
        if (System.currentTimeMillis() >= cachedExtraction.getExpiresAtMs()) {
            concurrentHashMap.remove(string);
            return null;
        }
        String videoUrl = cachedExtraction.getResult().getVideoUrl();
        String strNormalizeStreamUrl = FormatDetector.INSTANCE.normalizeStreamUrl(videoUrl);
        if (FormatDetector.INSTANCE.isAudioOnlyStreamUrl(strNormalizeStreamUrl)) {
            Log.w(TAG, "⚡ [Tier 0 Cache] Önbellekteki akış yalnızca ses (audio-only) olduğu için temizlendi: " + StringsKt.take(videoUrl, 100));
            concurrentHashMap.remove(string);
            return null;
        }
        if (!cachedExtraction.getResult().getSubtitles().isEmpty()) {
            List<IframeVideoExtractor.ExtractedSubtitle> subtitles = cachedExtraction.getResult().getSubtitles();
            if (!(subtitles instanceof Collection) || !subtitles.isEmpty()) {
                for (IframeVideoExtractor.ExtractedSubtitle extractedSubtitle : subtitles) {
                    if (Intrinsics.areEqual(extractedSubtitle.getLabel(), "Bilinmeyen") || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(extractedSubtitle.getLabel())) {
                        Log.w(TAG, "⚡ [Tier 0 Cache] Önbellekteki altyazılar 'Bilinmeyen' veya genel olduğu için temizlendi: " + StringsKt.take(string, 100));
                        streamCache.remove(string);
                        return null;
                    }
                }
            }
        }
        if (!Intrinsics.areEqual(strNormalizeStreamUrl, videoUrl)) {
            Log.d(TAG, "⚡ [Tier 0 Cache] stream.php alt akışı master URL ile onarıldı: " + StringsKt.take(strNormalizeStreamUrl, 100));
            IframeVideoExtractor.ExtractionResult.Success successCopy$default = IframeVideoExtractor.ExtractionResult.Success.copy$default(cachedExtraction.getResult(), strNormalizeStreamUrl, null, null, null, null, 30, null);
            streamCache.put(string, CachedExtraction.copy$default(cachedExtraction, null, successCopy$default, null, 0L, 0L, 29, null));
            return successCopy$default;
        }
        return cachedExtraction.getResult();
    }

    public static /* synthetic */ void invalidateCachedStream$default(IframeResolverPipeline iframeResolverPipeline, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        iframeResolverPipeline.invalidateCachedStream(str, str2);
    }

    public final void invalidateCachedStream(String iframeUrl, String resolvedVideoUrl) {
        String str = iframeUrl;
        if (str != null && !StringsKt.isBlank(str)) {
            streamCache.remove(StringsKt.trim((CharSequence) str).toString());
        }
        String str2 = resolvedVideoUrl;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return;
        }
        final String string = StringsKt.trim((CharSequence) str2).toString();
        Set<Map.Entry<String, CachedExtraction>> setEntrySet = streamCache.entrySet();
        final Function1 function1 = new Function1() { // from class: com.gunes.tv.IframeResolverPipeline$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(IframeResolverPipeline.invalidateCachedStream$lambda$0(string, (Map.Entry) obj));
            }
        };
        setEntrySet.removeIf(new Predicate() { // from class: com.gunes.tv.IframeResolverPipeline$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return IframeResolverPipeline.invalidateCachedStream$lambda$1(function1, obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invalidateCachedStream$lambda$0(String str, Map.Entry it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(((CachedExtraction) it.getValue()).getResult().getVideoUrl(), str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invalidateCachedStream$lambda$1(Function1 function1, Object obj) {
        return ((Boolean) function1.invoke(obj)).booleanValue();
    }

    public final void clearCache() {
        streamCache.clear();
    }

    public final void recordExtractionSuccess(Context context, String iframeUrl, IframeVideoExtractor.ExtractionResult.Success result, String tierName, long durationMs) {
        Object next;
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        Intrinsics.checkNotNullParameter(result, "result");
        Intrinsics.checkNotNullParameter(tierName, "tierName");
        String strNormalizeStreamUrl = FormatDetector.INSTANCE.normalizeStreamUrl(result.getVideoUrl());
        if (FormatDetector.INSTANCE.isAudioOnlyStreamUrl(strNormalizeStreamUrl)) {
            Log.w(TAG, "🚫 Yalnızca ses taşıyan akış önbelleğe kaydedilmedi: " + StringsKt.take(result.getVideoUrl(), 100));
            return;
        }
        IframeVideoExtractor.ExtractionResult.Success successCopy$default = !Intrinsics.areEqual(strNormalizeStreamUrl, result.getVideoUrl()) ? IframeVideoExtractor.ExtractionResult.Success.copy$default(result, strNormalizeStreamUrl, null, null, null, null, 30, null) : result;
        ensureRecipesLoaded(context);
        long jCurrentTimeMillis = System.currentTimeMillis();
        ConcurrentHashMap<String, CachedExtraction> concurrentHashMap = streamCache;
        if (concurrentHashMap.size() >= MAX_CACHE_ENTRIES) {
            Set<Map.Entry<String, CachedExtraction>> setEntrySet = concurrentHashMap.entrySet();
            Intrinsics.checkNotNullExpressionValue(setEntrySet, "<get-entries>(...)");
            Iterator<T> it = setEntrySet.iterator();
            if (it.hasNext()) {
                next = it.next();
                if (it.hasNext()) {
                    long cachedAtMs = ((CachedExtraction) ((Map.Entry) next).getValue()).getCachedAtMs();
                    do {
                        Object next2 = it.next();
                        long cachedAtMs2 = ((CachedExtraction) ((Map.Entry) next2).getValue()).getCachedAtMs();
                        if (cachedAtMs > cachedAtMs2) {
                            next = next2;
                            cachedAtMs = cachedAtMs2;
                        }
                    } while (it.hasNext());
                }
            } else {
                next = null;
            }
            Map.Entry entry = (Map.Entry) next;
            String str = entry != null ? (String) entry.getKey() : null;
            if (str != null) {
                streamCache.remove(str);
            }
        }
        String str2 = iframeUrl;
        streamCache.put(StringsKt.trim((CharSequence) str2).toString(), new CachedExtraction(StringsKt.trim((CharSequence) str2).toString(), successCopy$default, tierName, jCurrentTimeMillis, STREAM_CACHE_TTL_MS + jCurrentTimeMillis));
        String strExtractHost = extractHost(iframeUrl);
        if (StringsKt.isBlank(strExtractHost)) {
            return;
        }
        ConcurrentHashMap<String, DomainRecipe> concurrentHashMap2 = domainRecipes;
        DomainRecipe domainRecipe = concurrentHashMap2.get(strExtractHost);
        concurrentHashMap2.put(strExtractHost, new DomainRecipe(strExtractHost, tierName, (domainRecipe != null ? domainRecipe.getSuccessCount() : 0) + 1, domainRecipe != null ? domainRecipe.getFailureCount() : 0, (domainRecipe == null || domainRecipe.getAvgDurationMs() <= 0) ? RangesKt.coerceAtLeast(durationMs, 1L) : ((domainRecipe.getAvgDurationMs() * ((long) 3)) + RangesKt.coerceAtLeast(durationMs, 1L)) / ((long) 4), jCurrentTimeMillis));
        saveRecipesAsync(context);
    }

    public final void recordExtractionFailure(Context context, String iframeUrl) {
        String preferredTier;
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        ensureRecipesLoaded(context);
        String strExtractHost = extractHost(iframeUrl);
        if (StringsKt.isBlank(strExtractHost)) {
            return;
        }
        ConcurrentHashMap<String, DomainRecipe> concurrentHashMap = domainRecipes;
        DomainRecipe domainRecipe = concurrentHashMap.get(strExtractHost);
        ConcurrentHashMap<String, DomainRecipe> concurrentHashMap2 = concurrentHashMap;
        if (domainRecipe == null || (preferredTier = domainRecipe.getPreferredTier()) == null) {
            preferredTier = "STEALTH_WEBVIEW";
        }
        concurrentHashMap2.put(strExtractHost, new DomainRecipe(strExtractHost, preferredTier, domainRecipe != null ? domainRecipe.getSuccessCount() : 0, (domainRecipe != null ? domainRecipe.getFailureCount() : 0) + 1, domainRecipe != null ? domainRecipe.getAvgDurationMs() : 0L, System.currentTimeMillis()));
        saveRecipesAsync(context);
    }

    public final ResolvedStreamCandidate tryResolveNativeSync(String iframeUrl, Map<String, String> initialHeaders) {
        Object next;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Intrinsics.checkNotNullParameter(iframeUrl, "iframeUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        Iterator<T> it = nativeResolvers.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!((NativeStreamResolver) next).canHandle(iframeUrl));
        NativeStreamResolver nativeStreamResolver = (NativeStreamResolver) next;
        if (nativeStreamResolver != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                IframeResolverPipeline iframeResolverPipeline = this;
                objM11376constructorimpl = Result.m11376constructorimpl(nativeStreamResolver.resolveSync(iframeUrl, initialHeaders));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w(TAG, "Tier 1 NativeResolver (" + nativeStreamResolver.getId() + ") hatası: " + thM11379exceptionOrNullimpl.getMessage());
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            ResolvedStreamCandidate resolvedStreamCandidate = (ResolvedStreamCandidate) objM11376constructorimpl;
            if (resolvedStreamCandidate != null && !StringsKt.isBlank(resolvedStreamCandidate.getStreamUrl())) {
                return resolvedStreamCandidate;
            }
        }
        if (UniversalIframeStreamResolver.INSTANCE.canHandle(iframeUrl)) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                IframeResolverPipeline iframeResolverPipeline2 = this;
                objM11376constructorimpl2 = Result.m11376constructorimpl(UniversalIframeStreamResolver.INSTANCE.resolveSync(iframeUrl, initialHeaders));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            Throwable thM11379exceptionOrNullimpl2 = Result.m11379exceptionOrNullimpl(objM11376constructorimpl2);
            if (thM11379exceptionOrNullimpl2 != null) {
                Log.w(TAG, "UniversalIframeStreamResolver hatası: " + thM11379exceptionOrNullimpl2.getMessage());
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            ResolvedStreamCandidate resolvedStreamCandidate2 = (ResolvedStreamCandidate) objM11376constructorimpl2;
            if (resolvedStreamCandidate2 != null && !StringsKt.isBlank(resolvedStreamCandidate2.getStreamUrl())) {
                return resolvedStreamCandidate2;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: com.gunes.tv.IframeResolverPipeline$tryResolveNative$2, reason: invalid class name */
    /* JADX INFO: compiled from: IframeResolverPipeline.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ResolvedStreamCandidate;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.IframeResolverPipeline$tryResolveNative$2", f = "IframeResolverPipeline.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ResolvedStreamCandidate>, Object> {
        final /* synthetic */ String $iframeUrl;
        final /* synthetic */ Map<String, String> $initialHeaders;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$iframeUrl = str;
            this.$initialHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$iframeUrl, this.$initialHeaders, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ResolvedStreamCandidate> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$iframeUrl, this.$initialHeaders);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object tryResolveNative$default(IframeResolverPipeline iframeResolverPipeline, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return iframeResolverPipeline.tryResolveNative(str, map, continuation);
    }

    public final Object tryResolveNative(String str, Map<String, String> map, Continuation<? super ResolvedStreamCandidate> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    public static /* synthetic */ List getAllRecipes$default(IframeResolverPipeline iframeResolverPipeline, Context context, int i, Object obj) {
        if ((i & 1) != 0) {
            context = null;
        }
        return iframeResolverPipeline.getAllRecipes(context);
    }

    public final List<DomainRecipe> getAllRecipes(Context context) {
        ensureRecipesLoaded(context);
        Collection<DomainRecipe> collectionValues = domainRecipes.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        return CollectionsKt.sortedWith(collectionValues, new Comparator() { // from class: com.gunes.tv.IframeResolverPipeline$getAllRecipes$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((IframeResolverPipeline.DomainRecipe) t2).getLastUpdatedMs()), Long.valueOf(((IframeResolverPipeline.DomainRecipe) t).getLastUpdatedMs()));
            }
        });
    }

    public final void clearMemoryCache() {
        streamCache.clear();
    }
}
