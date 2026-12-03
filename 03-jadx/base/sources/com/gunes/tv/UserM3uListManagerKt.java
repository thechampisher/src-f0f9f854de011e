package com.gunes.tv;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.FrameMetricsAggregator;
import androidx.core.content.FileProvider;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.common.net.HttpHeaders;
import com.google.firebase.crashlytics.internal.metadata.UserMetadata;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¦\u0001\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\"\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u001c\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0011\n\u0002\b\u0005\u001a\f\u0010\n\u001a\u00020\u000b*\u00020\fH\u0002\u001a\u0014\u0010\r\u001a\u00020\u000b*\u00020\f2\u0006\u0010\u000e\u001a\u00020\u0001H\u0002\u001a\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0000\u001a\u001e\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u0001H\u0000\u001a\u0016\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00152\u0006\u0010\u001a\u001a\u00020\u0001H\u0000\u001a*\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u001d\u001a\u00020\u001e2\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u0080@¢\u0006\u0002\u0010 \u001a\"\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010#\u001a\u00020\u00012\u0006\u0010$\u001a\u00020%H\u0000\u001a8\u0010&\u001a\u00020'*\u00020\u00182\u0006\u0010(\u001a\u00020)2\f\u0010*\u001a\b\u0012\u0004\u0012\u00020%0\u00152\u000e\b\u0002\u0010+\u001a\b\u0012\u0004\u0012\u00020\u00010,H\u0080@¢\u0006\u0002\u0010-\u001a\u001a\u0010.\u001a\u00020'*\u00020\u00182\u0006\u0010\u0012\u001a\u00020\u0013H\u0080@¢\u0006\u0002\u0010/\u001a\"\u00100\u001a\u0004\u0018\u0001012\u0006\u0010\u0011\u001a\u00020\f2\u0006\u0010\u001a\u001a\u00020\u00012\u0006\u00102\u001a\u00020\u0001H\u0000\u001a\u0010\u00103\u001a\u00020\u00102\u0006\u0010\u001a\u001a\u00020\u0001H\u0000\u001a,\u00104\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u00012\b\u0010\u001f\u001a\u0004\u0018\u00010\u00012\u0006\u00102\u001a\u00020\u0001H\u0002\u001a\u0018\u00105\u001a\u00020\u000b2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u0001H\u0002\u001a \u00106\u001a\u00020\u000b2\u0006\u0010\u0011\u001a\u00020\f2\u0006\u00107\u001a\u00020\u000b2\u0006\u00102\u001a\u00020\u0001H\u0002\u001a\u0016\u00108\u001a\b\u0012\u0004\u0012\u0002090\u00152\u0006\u0010:\u001a\u00020\u000bH\u0002\u001a\u001e\u0010;\u001a\u00020'2\u0006\u0010:\u001a\u00020\u000b2\f\u0010<\u001a\b\u0012\u0004\u0012\u0002090\u0015H\u0002\u001a\u0010\u0010=\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u0001H\u0002\u001a\u0016\u0010>\u001a\u00020?2\f\u0010@\u001a\b\u0012\u0004\u0012\u00020%0\u0015H\u0002\u001a,\u0010A\u001a\u0004\u0018\u00010%2\u0006\u0010B\u001a\u0002092\u0006\u0010C\u001a\u00020\u00012\u0006\u0010D\u001a\u00020?2\b\b\u0002\u0010E\u001a\u00020\u0010H\u0002\u001a\u001c\u0010F\u001a\u000209*\u0002092\u0006\u0010C\u001a\u00020\u00012\u0006\u0010$\u001a\u00020%H\u0002\u001a\u000e\u0010G\u001a\u0004\u0018\u00010\u0001*\u00020%H\u0002\u001a$\u0010H\u001a\u0004\u0018\u00010I*\u00020%2\b\u0010C\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010J\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u0014\u0010K\u001a\u0004\u0018\u00010\u00012\b\u0010L\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u001e\u0010M\u001a\u0004\u0018\u00010%*\n\u0012\u0004\u0012\u00020%\u0018\u00010\u00152\u0006\u0010B\u001a\u000209H\u0002\u001aG\u0010N\u001a\u0014\u0012\u0004\u0012\u0002HP\u0012\n\u0012\b\u0012\u0004\u0012\u0002HQ0\u00150O\"\u0004\b\u0000\u0010Q\"\u0004\b\u0001\u0010P*\b\u0012\u0004\u0012\u0002HQ0R2\u0014\u0010S\u001a\u0010\u0012\u0004\u0012\u0002HQ\u0012\u0006\u0012\u0004\u0018\u0001HP0TH\u0082\b\u001a\u0014\u0010U\u001a\u00020\u0010*\u0002092\u0006\u0010V\u001a\u000209H\u0002\u001a\u0016\u0010W\u001a\u0004\u0018\u00010\u0001*\u00020\u00012\u0006\u0010X\u001a\u00020\u0001H\u0002\u001a'\u0010Y\u001a\u0004\u0018\u00010\u0001*\u00020\u00012\u0012\u0010Z\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010[\"\u00020\u0001H\u0002¢\u0006\u0002\u0010\\\u001a\f\u0010]\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\f\u0010^\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\f\u0010_\u001a\u00020\u0001*\u00020\u0001H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006`"}, d2 = {"USER_M3U_ROOT_DIR", "", "USER_M3U_FILE_EXTENSION", "USER_M3U_SHARE_EXPORTS_DIR", "USER_M3U_SYNC_TAG", "USER_M3U_SOURCE_PROVIDER_STABLE_ID_TAG", "USER_M3U_SOURCE_CHANNEL_ID_TAG", "USER_M3U_SOURCE_TVG_ID_TAG", "USER_M3U_SOURCE_CHANNEL_NAME_TAG", "USER_M3U_LAST_SYNC_AT_TAG", "userM3uListsRootDir", "Ljava/io/File;", "Landroid/content/Context;", "userM3uListsDirFor", "contentType", "isManagedUserM3uProvider", "", "context", "provider", "Lcom/gunes/tv/Provider$M3u8;", "loadManagedUserM3uLists", "", "Lcom/gunes/tv/ManagedUserM3uListSummary;", "activity", "Lcom/gunes/tv/MainActivity;", "loadManagedUserM3uCategories", "filePath", "saveChannelToManagedUserM3uList", "Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;", "request", "Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;", "existingProviderId", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "removeChannelFromManagedUserM3uList", "Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;", "providerId", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "syncManagedUserM3uListsForSourceProvider", "", "sourceProvider", "Lcom/gunes/tv/Provider;", "sourceChannels", "fallbackSourceProviderStableIds", "", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "syncManagedUserM3uListFromAvailableSourceCaches", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "buildManagedUserM3uShareIntent", "Landroid/content/Intent;", "listName", "deleteManagedUserM3uFile", "resolveManagedUserM3uProvider", "buildManagedUserM3uFile", "buildManagedUserM3uShareFile", "sourceFile", "parseManagedUserM3uFile", "Lcom/gunes/tv/ManagedUserM3uEntry;", "file", "writeManagedUserM3uFile", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "sourceLabelForContentType", "buildManagedUserM3uSourceIndex", "Lcom/gunes/tv/ManagedUserM3uSourceIndex;", "channels", "findManagedUserM3uSourceMatch", "entry", "sourceProviderStableId", "sourceIndex", "allowSourceProviderMismatch", "syncedWithSourceChannel", "effectiveManagedUserM3uUserAgent", "toManagedUserM3uSyncInfo", "Lcom/gunes/tv/ManagedUserM3uSyncInfo;", "sourceChannelName", "normalizeManagedUserM3uName", "value", "pickBestManagedUserM3uMatch", "groupByNotNull", "", "K", "T", "", "keySelector", "Lkotlin/Function1;", "matches", "other", "extractManagedM3uValue", "key", "extractManagedM3uFirstValue", UserMetadata.KEYDATA_FILENAME, "", "(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;", "m3uEscapeAttr", "m3uEscapeText", "toManagedUserM3uShareFileName", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class UserM3uListManagerKt {
    private static final String USER_M3U_FILE_EXTENSION = ".m3u8";
    private static final String USER_M3U_LAST_SYNC_AT_TAG = "#EXT-GUNES-LAST-SYNC:";
    private static final String USER_M3U_ROOT_DIR = "user_channel_lists";
    private static final String USER_M3U_SHARE_EXPORTS_DIR = "share_exports";
    private static final String USER_M3U_SOURCE_CHANNEL_ID_TAG = "#EXT-GUNES-SOURCE-CHANNEL-ID:";
    private static final String USER_M3U_SOURCE_CHANNEL_NAME_TAG = "#EXT-GUNES-SOURCE-NAME:";
    private static final String USER_M3U_SOURCE_PROVIDER_STABLE_ID_TAG = "#EXT-GUNES-SOURCE-PROVIDER-STABLE-ID:";
    private static final String USER_M3U_SOURCE_TVG_ID_TAG = "#EXT-GUNES-SOURCE-TVG-ID:";
    private static final String USER_M3U_SYNC_TAG = "USER_M3U_SYNC";

    /* JADX INFO: renamed from: com.gunes.tv.UserM3uListManagerKt$saveChannelToManagedUserM3uList$1, reason: invalid class name */
    /* JADX INFO: compiled from: UserM3uListManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserM3uListManagerKt", f = "UserM3uListManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {215}, m = "saveChannelToManagedUserM3uList", n = {"activity", "request", "existingProviderId", "normalizedType", "listName", "categoryName", "channelName", "existingProvider", "targetFile", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "requestedSyncInfo", "requestedEntry", "newEntry", "provider", "existingIndex", "inserted"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "I$0", "I$1"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserM3uListManagerKt.saveChannelToManagedUserM3uList(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: UserM3uListManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserM3uListManagerKt", f = "UserM3uListManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3}, l = {TypedValues.CycleType.TYPE_ALPHA, 414, 450, 461}, m = "syncManagedUserM3uListFromAvailableSourceCaches", n = {"$this$syncManagedUserM3uListFromAvailableSourceCaches", "provider", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "sourceProviderStableIds", "missingLinkedStableIds", "$this$forEach$iv", "element$iv", "stableId", "linkedProvider", "$i$f$forEach", "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$2", "$this$syncManagedUserM3uListFromAvailableSourceCaches", "provider", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "sourceProviderStableIds", "missingLinkedStableIds", "$this$forEach$iv", "element$iv", "stableId", "payload", "channels", "linkedProvider", "$i$f$forEach", "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$2", "$this$syncManagedUserM3uListFromAvailableSourceCaches", "provider", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "sourceProviderStableIds", "missingLinkedStableIds", "unresolvedEntries", "candidateProviders", "processedStableIds", "$this$forEach$iv", "element$iv", "candidate", "$i$f$forEach", "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$4", "$this$syncManagedUserM3uListFromAvailableSourceCaches", "provider", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "sourceProviderStableIds", "missingLinkedStableIds", "unresolvedEntries", "candidateProviders", "processedStableIds", "$this$forEach$iv", "element$iv", "candidate", "payload", "channels", "$i$f$forEach", "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$4"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$7", "L$8", "L$9", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$7", "L$8", "L$9", "L$10", "L$11", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$11", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$11", "L$12", "L$13", "I$0", "I$1"}, v = 1)
    static final class C06921 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C06921(Continuation<? super C06921> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserM3uListManagerKt.syncManagedUserM3uListFromAvailableSourceCaches(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: UserM3uListManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserM3uListManagerKt", f = "UserM3uListManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {358}, m = "syncManagedUserM3uListsForSourceProvider", n = {"$this$syncManagedUserM3uListsForSourceProvider", "sourceProvider", "sourceChannels", "fallbackSourceProviderStableIds", "sourceProviderStableId", "normalizedFallbackStableIds", "managedLists", "sourceIndex", "$this$forEach$iv", "element$iv", "summary", "targetFile", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "hasChanges", "matchedCount", "updatedCount", "unmatchedCount", "syncedEntries", "$i$f$forEach", "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$2"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "L$18", "I$0", "I$1"}, v = 1)
    static final class C06931 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
        Object L$17;
        Object L$18;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C06931(Continuation<? super C06931> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return UserM3uListManagerKt.syncManagedUserM3uListsForSourceProvider(null, null, null, null, this);
        }
    }

    private static final File userM3uListsRootDir(Context context) {
        File file = new File(context.getFilesDir(), USER_M3U_ROOT_DIR);
        file.mkdirs();
        return file;
    }

    private static final File userM3uListsDirFor(Context context, String str) {
        File file = new File(userM3uListsRootDir(context), UserChannelListsDatabaseKt.normalizeLiveContentType(str));
        file.mkdirs();
        return file;
    }

    public static final boolean isManagedUserM3uProvider(Context context, Provider.M3u8 provider) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(provider, "provider");
        if (!provider.getM3u8Provider().isFile()) {
            return false;
        }
        File file = new File(provider.getM3u8Provider().getSource());
        if (!file.exists()) {
            return false;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            String canonicalPath = userM3uListsRootDir(context).getCanonicalPath();
            String canonicalPath2 = file.getCanonicalPath();
            Intrinsics.checkNotNull(canonicalPath2);
            Intrinsics.checkNotNull(canonicalPath);
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(StringsKt.startsWith$default(canonicalPath2, canonicalPath, false, 2, (Object) null)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    public static final List<ManagedUserM3uListSummary> loadManagedUserM3uLists(MainActivity activity, String contentType) {
        ManagedUserM3uListSummary managedUserM3uListSummary;
        Intrinsics.checkNotNullParameter(activity, "activity");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        String strNormalizeLiveContentType = UserChannelListsDatabaseKt.normalizeLiveContentType(contentType);
        List<Provider> providers = activity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.M3u8) {
                arrayList.add(obj);
            }
        }
        ArrayList<Provider.M3u8> arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            Provider.M3u8 m3u8 = (Provider.M3u8) obj2;
            if (StringsKt.equals(m3u8.getSource(), sourceLabelForContentType(strNormalizeLiveContentType), true) && isManagedUserM3uProvider(activity, m3u8)) {
                arrayList2.add(obj2);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (Provider.M3u8 m3u9 : arrayList2) {
            File file = new File(m3u9.getM3u8Provider().getSource());
            if (file.exists()) {
                String id = m3u9.getId();
                String name = m3u9.getName();
                String absolutePath = file.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                managedUserM3uListSummary = new ManagedUserM3uListSummary(id, name, strNormalizeLiveContentType, absolutePath, file.lastModified());
            } else {
                managedUserM3uListSummary = null;
            }
            if (managedUserM3uListSummary != null) {
                arrayList3.add(managedUserM3uListSummary);
            }
        }
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.UserM3uListManagerKt$loadManagedUserM3uLists$$inlined$compareByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((ManagedUserM3uListSummary) t2).getUpdatedAt()), Long.valueOf(((ManagedUserM3uListSummary) t).getUpdatedAt()));
            }
        };
        return CollectionsKt.sortedWith(arrayList3, new Comparator() { // from class: com.gunes.tv.UserM3uListManagerKt$loadManagedUserM3uLists$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                String name2 = ((ManagedUserM3uListSummary) t).getName();
                Locale locale = Locale.getDefault();
                Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
                String lowerCase = name2.toLowerCase(locale);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String name3 = ((ManagedUserM3uListSummary) t2).getName();
                Locale locale2 = Locale.getDefault();
                Intrinsics.checkNotNullExpressionValue(locale2, "getDefault(...)");
                String lowerCase2 = name3.toLowerCase(locale2);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                return ComparisonsKt.compareValues(lowerCase, lowerCase2);
            }
        });
    }

    public static final List<String> loadManagedUserM3uCategories(String filePath) {
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        List<ManagedUserM3uEntry> managedUserM3uFile = parseManagedUserM3uFile(new File(filePath));
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(managedUserM3uFile, 10));
        Iterator<T> it = managedUserM3uFile.iterator();
        while (it.hasNext()) {
            arrayList.add(StringsKt.trim((CharSequence) ((ManagedUserM3uEntry) it.next()).getCategory()).toString());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((String) obj).length() > 0) {
                arrayList2.add(obj);
            }
        }
        return CollectionsKt.sortedWith(CollectionsKt.distinct(arrayList2), new Comparator() { // from class: com.gunes.tv.UserM3uListManagerKt$loadManagedUserM3uCategories$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                Locale locale = Locale.getDefault();
                Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
                String lowerCase = ((String) t).toLowerCase(locale);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                Locale locale2 = Locale.getDefault();
                Intrinsics.checkNotNullExpressionValue(locale2, "getDefault(...)");
                String lowerCase2 = ((String) t2).toLowerCase(locale2);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                return ComparisonsKt.compareValues(lowerCase, lowerCase2);
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v3, types: [int] */
    /* JADX WARN: Type inference failed for: r6v4 */
    public static final Object saveChannelToManagedUserM3uList(MainActivity mainActivity, SaveChannelToManagedUserM3uListRequest saveChannelToManagedUserM3uListRequest, String str, Continuation<? super SaveChannelToManagedUserM3uListResult> continuation) {
        AnonymousClass1 anonymousClass1;
        String string;
        String string2;
        String string3;
        Provider.M3u8 m3u8;
        int i;
        ManagedUserM3uEntry managedUserM3uEntry;
        List list;
        ManagedUserM3uEntry managedUserM3uEntryCopy$default;
        boolean z;
        ManagedUserM3uEntry managedUserM3uEntry2;
        int i2;
        List list2;
        ?? r6;
        Provider.M3u8 m3u9;
        boolean z2;
        Provider.M3u8 m3u10;
        ?? r0;
        String string4;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = anonymousClass1.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            String strNormalizeLiveContentType = UserChannelListsDatabaseKt.normalizeLiveContentType(saveChannelToManagedUserM3uListRequest.getContentType());
            String string5 = StringsKt.trim((CharSequence) saveChannelToManagedUserM3uListRequest.getListName()).toString();
            String string6 = StringsKt.trim((CharSequence) saveChannelToManagedUserM3uListRequest.getCategoryName()).toString();
            String string7 = StringsKt.trim((CharSequence) saveChannelToManagedUserM3uListRequest.getChannel().getName()).toString();
            if (string5.length() <= 0) {
                throw new IllegalArgumentException("List name cannot be blank.".toString());
            }
            if (string6.length() <= 0) {
                throw new IllegalArgumentException("Category name cannot be blank.".toString());
            }
            if (string7.length() <= 0) {
                throw new IllegalArgumentException("Channel name cannot be blank.".toString());
            }
            Provider.M3u8 m3u8ResolveManagedUserM3uProvider = resolveManagedUserM3uProvider(mainActivity, strNormalizeLiveContentType, str, string5);
            File file = m3u8ResolveManagedUserM3uProvider != null ? new File(m3u8ResolveManagedUserM3uProvider.getM3u8Provider().getSource()) : buildManagedUserM3uFile(mainActivity, strNormalizeLiveContentType);
            List mutableList = CollectionsKt.toMutableList((Collection) parseManagedUserM3uFile(file));
            ManagedUserM3uSyncInfo managedUserM3uSyncInfo = toManagedUserM3uSyncInfo(saveChannelToManagedUserM3uListRequest.getChannel(), saveChannelToManagedUserM3uListRequest.getSourceProviderStableId(), saveChannelToManagedUserM3uListRequest.getSourceChannelName());
            String string8 = StringsKt.trim((CharSequence) saveChannelToManagedUserM3uListRequest.getChannel().getId()).toString();
            String str2 = null;
            if (string8.length() <= 0) {
                string8 = null;
            }
            String tvgId = saveChannelToManagedUserM3uListRequest.getChannel().getTvgId();
            if (tvgId == null || (string = StringsKt.trim((CharSequence) tvgId).toString()) == null || string.length() <= 0) {
                string = null;
            }
            String string9 = StringsKt.trim((CharSequence) saveChannelToManagedUserM3uListRequest.getChannel().getName()).toString();
            String url = saveChannelToManagedUserM3uListRequest.getChannel().getUrl();
            String logo = saveChannelToManagedUserM3uListRequest.getChannel().getLogo();
            if (logo == null || (string2 = StringsKt.trim((CharSequence) logo).toString()) == null || string2.length() <= 0) {
                string2 = null;
            }
            String strEffectiveManagedUserM3uUserAgent = effectiveManagedUserM3uUserAgent(saveChannelToManagedUserM3uListRequest.getChannel());
            String referrer = saveChannelToManagedUserM3uListRequest.getChannel().getReferrer();
            if (referrer == null || (string3 = StringsKt.trim((CharSequence) referrer).toString()) == null || string3.length() <= 0) {
                string3 = null;
            }
            String origin = saveChannelToManagedUserM3uListRequest.getChannel().getOrigin();
            if (origin != null && (string4 = StringsKt.trim((CharSequence) origin).toString()) != null && string4.length() > 0) {
                str2 = string4;
            }
            m3u8 = m3u8ResolveManagedUserM3uProvider;
            File file2 = file;
            ManagedUserM3uEntry managedUserM3uEntry3 = new ManagedUserM3uEntry(string8, string, string9, url, string2, string6, strEffectiveManagedUserM3uUserAgent, string3, str2, managedUserM3uSyncInfo);
            Iterator it = mutableList.iterator();
            int i4 = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                }
                if (matches((ManagedUserM3uEntry) it.next(), managedUserM3uEntry3)) {
                    i = i4;
                    break;
                }
                i4++;
            }
            if (i == -1 || managedUserM3uSyncInfo != null) {
                managedUserM3uEntry = managedUserM3uEntry3;
                list = mutableList;
                managedUserM3uEntryCopy$default = managedUserM3uEntry;
            } else {
                list = mutableList;
                managedUserM3uEntry = managedUserM3uEntry3;
                managedUserM3uEntryCopy$default = ManagedUserM3uEntry.copy$default(managedUserM3uEntry, null, null, null, null, null, null, null, null, null, ((ManagedUserM3uEntry) list.get(i)).getSyncInfo(), FrameMetricsAggregator.EVERY_DURATION, null);
            }
            if (i == -1) {
                list.add(managedUserM3uEntryCopy$default);
                z = true;
            } else {
                list.set(i, managedUserM3uEntryCopy$default);
                z = false;
            }
            writeManagedUserM3uFile(file2, list);
            Log.d(USER_M3U_SYNC_TAG, "saveChannelToManagedUserM3uList list=" + file2.getName() + " channel=" + string7 + " sourceStableId=" + saveChannelToManagedUserM3uListRequest.getSourceProviderStableId() + " inserted=" + z + " existingIndex=" + i);
            if (m3u8 == null) {
                ManagedUserM3uEntry managedUserM3uEntry4 = managedUserM3uEntryCopy$default;
                String absolutePath = file2.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                list2 = list;
                i2 = i;
                managedUserM3uEntry2 = managedUserM3uEntry4;
                r6 = z;
                m3u9 = new Provider.M3u8(new M3u8Provider(string5, absolutePath, true, null, null, null, null, null, null, TypedValues.PositionType.TYPE_PERCENT_HEIGHT, null), sourceLabelForContentType(strNormalizeLiveContentType));
                mainActivity.getProviders().add(m3u9);
                MainActivityProviderRepoKt.saveProviders(mainActivity);
            } else {
                managedUserM3uEntry2 = managedUserM3uEntryCopy$default;
                i2 = i;
                list2 = list;
                r6 = z;
                m3u9 = m3u8;
            }
            String id = m3u9.getId();
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity);
            anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(saveChannelToManagedUserM3uListRequest);
            anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(str);
            anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(strNormalizeLiveContentType);
            anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(string5);
            anonymousClass1.L$5 = SpillingKt.nullOutSpilledVariable(string6);
            anonymousClass1.L$6 = SpillingKt.nullOutSpilledVariable(string7);
            anonymousClass1.L$7 = m3u8;
            anonymousClass1.L$8 = SpillingKt.nullOutSpilledVariable(file2);
            anonymousClass1.L$9 = SpillingKt.nullOutSpilledVariable(list2);
            anonymousClass1.L$10 = SpillingKt.nullOutSpilledVariable(managedUserM3uSyncInfo);
            anonymousClass1.L$11 = SpillingKt.nullOutSpilledVariable(managedUserM3uEntry);
            anonymousClass1.L$12 = SpillingKt.nullOutSpilledVariable(managedUserM3uEntry2);
            anonymousClass1.L$13 = m3u9;
            anonymousClass1.I$0 = i2;
            anonymousClass1.I$1 = r6;
            z2 = true;
            anonymousClass1.label = 1;
            if (MainActivityChannelFetchKt.invalidateLiveChannelCache(mainActivity, id, anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
            m3u10 = m3u9;
            r0 = r6;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i5 = anonymousClass1.I$1;
            int i6 = anonymousClass1.I$0;
            m3u10 = (Provider.M3u8) anonymousClass1.L$13;
            Provider.M3u8 m3u11 = (Provider.M3u8) anonymousClass1.L$7;
            ResultKt.throwOnFailure(obj);
            m3u8 = m3u11;
            z2 = true;
            r0 = i5;
        }
        return new SaveChannelToManagedUserM3uListResult(r0 != 0 ? z2 : false, m3u8 == null ? z2 : false, m3u10.getName(), m3u10.getId());
    }

    public static /* synthetic */ Object saveChannelToManagedUserM3uList$default(MainActivity mainActivity, SaveChannelToManagedUserM3uListRequest saveChannelToManagedUserM3uListRequest, String str, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        return saveChannelToManagedUserM3uList(mainActivity, saveChannelToManagedUserM3uListRequest, str, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00fc  */
    public static final RemoveChannelFromManagedUserM3uListResult removeChannelFromManagedUserM3uList(MainActivity activity, String providerId, Channel channel) {
        Object next;
        String string;
        String string2;
        String string3;
        String string4;
        String string5;
        Intrinsics.checkNotNullParameter(activity, "activity");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(channel, "channel");
        List<Provider> providers = activity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.M3u8) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            Provider.M3u8 m3u8 = (Provider.M3u8) next;
            if (Intrinsics.areEqual(m3u8.getId(), providerId) && isManagedUserM3uProvider(activity, m3u8)) {
                break;
            }
        }
        Provider.M3u8 m3u9 = (Provider.M3u8) next;
        if (m3u9 == null) {
            return null;
        }
        File file = new File(m3u9.getM3u8Provider().getSource());
        List mutableList = CollectionsKt.toMutableList((Collection) parseManagedUserM3uFile(file));
        String string6 = StringsKt.trim((CharSequence) channel.getId()).toString();
        String str = string6.length() > 0 ? string6 : null;
        String tvgId = channel.getTvgId();
        String str2 = (tvgId == null || (string5 = StringsKt.trim((CharSequence) tvgId).toString()) == null || string5.length() <= 0) ? null : string5;
        String name = channel.getName();
        String url = channel.getUrl();
        String logo = channel.getLogo();
        String str3 = (logo == null || (string4 = StringsKt.trim((CharSequence) logo).toString()) == null || string4.length() <= 0) ? null : string4;
        String category = channel.getCategory();
        if (category == null || (string = StringsKt.trim((CharSequence) category).toString()) == null) {
            string = "Diger";
        } else {
            if (string.length() <= 0) {
                string = null;
            }
            if (string == null) {
                string = "Diger";
            }
        }
        String str4 = string;
        String strEffectiveManagedUserM3uUserAgent = effectiveManagedUserM3uUserAgent(channel);
        String referrer = channel.getReferrer();
        String str5 = (referrer == null || (string3 = StringsKt.trim((CharSequence) referrer).toString()) == null || string3.length() <= 0) ? null : string3;
        String origin = channel.getOrigin();
        ManagedUserM3uEntry managedUserM3uEntry = new ManagedUserM3uEntry(str, str2, name, url, str3, str4, strEffectiveManagedUserM3uUserAgent, str5, (origin == null || (string2 = StringsKt.trim((CharSequence) origin).toString()) == null || string2.length() <= 0) ? null : string2, null, 512, null);
        Iterator it2 = mutableList.iterator();
        boolean z = false;
        int i = 0;
        while (true) {
            if (!it2.hasNext()) {
                i = -1;
                break;
            }
            if (matches((ManagedUserM3uEntry) it2.next(), managedUserM3uEntry)) {
                break;
            }
            i++;
        }
        if (i != -1) {
            mutableList.remove(i);
            writeManagedUserM3uFile(file, mutableList);
            z = true;
        }
        return new RemoveChannelFromManagedUserM3uListResult(z, m3u9.getName(), m3u9.getId(), mutableList.size());
    }

    /* JADX WARN: Code duplicated, block: B:41:0x0192  */
    /* JADX WARN: Code duplicated, block: B:43:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:46:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:48:0x0200  */
    /* JADX WARN: Code duplicated, block: B:59:0x0232  */
    /* JADX WARN: Code duplicated, block: B:62:0x023f  */
    /* JADX WARN: Code duplicated, block: B:64:0x0261  */
    /* JADX WARN: Code duplicated, block: B:65:0x026c  */
    /* JADX WARN: Code duplicated, block: B:68:0x0275  */
    /* JADX WARN: Code duplicated, block: B:69:0x0280  */
    /* JADX WARN: Code duplicated, block: B:72:0x0289  */
    /* JADX WARN: Code duplicated, block: B:73:0x0294  */
    /* JADX WARN: Code duplicated, block: B:75:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:77:0x0313  */
    /* JADX WARN: Code duplicated, block: B:78:0x03b5  */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Code duplicated, block: B:83:0x048e  */
    /* JADX WARN: Code duplicated, block: B:85:0x050f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:86:0x0510  */
    /* JADX WARN: Code duplicated, block: B:89:0x055f  */
    /* JADX WARN: Code duplicated, block: B:90:0x0583  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:86:0x0510 -> B:87:0x0521). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:89:0x055f -> B:88:0x055c). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:90:0x0583 -> B:91:0x059d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object syncManagedUserM3uListsForSourceProvider(com.gunes.tv.MainActivity r42, com.gunes.tv.Provider r43, java.util.List<com.gunes.tv.Channel> r44, java.util.Set<java.lang.String> r45, kotlin.coroutines.Continuation<? super kotlin.Unit> r46) {
        /*
            Method dump skipped, instruction units count: 1452
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.UserM3uListManagerKt.syncManagedUserM3uListsForSourceProvider(com.gunes.tv.MainActivity, com.gunes.tv.Provider, java.util.List, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static /* synthetic */ Object syncManagedUserM3uListsForSourceProvider$default(MainActivity mainActivity, Provider provider, List list, Set set, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            set = SetsKt.emptySet();
        }
        return syncManagedUserM3uListsForSourceProvider(mainActivity, provider, list, set, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:112:0x054c  */
    /* JADX WARN: Code duplicated, block: B:114:0x055f  */
    /* JADX WARN: Code duplicated, block: B:115:0x0569  */
    /* JADX WARN: Code duplicated, block: B:118:0x0600  */
    /* JADX WARN: Code duplicated, block: B:121:0x0616  */
    /* JADX WARN: Code duplicated, block: B:122:0x061b  */
    /* JADX WARN: Code duplicated, block: B:124:0x061f  */
    /* JADX WARN: Code duplicated, block: B:127:0x065f  */
    /* JADX WARN: Code duplicated, block: B:130:0x06b1  */
    /* JADX WARN: Code duplicated, block: B:132:0x06ce  */
    /* JADX WARN: Code duplicated, block: B:163:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:165:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:114:0x055f -> B:133:0x06df). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:130:0x06b1 -> B:131:0x06bf). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:132:0x06ce -> B:133:0x06df). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:55:0x0299 -> B:74:0x041d). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:71:0x03f9 -> B:72:0x0400). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:73:0x040a -> B:74:0x041d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object syncManagedUserM3uListFromAvailableSourceCaches(com.gunes.tv.MainActivity r38, com.gunes.tv.Provider.M3u8 r39, kotlin.coroutines.Continuation<? super kotlin.Unit> r40) {
        /*
            Method dump skipped, instruction units count: 1771
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.UserM3uListManagerKt.syncManagedUserM3uListFromAvailableSourceCaches(com.gunes.tv.MainActivity, com.gunes.tv.Provider$M3u8, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence syncManagedUserM3uListFromAvailableSourceCaches$lambda$4(Provider it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return it.getName() + "/" + it.getId();
    }

    public static final Intent buildManagedUserM3uShareIntent(Context context, String filePath, String listName) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        Intrinsics.checkNotNullParameter(listName, "listName");
        File file = new File(filePath);
        if (!file.exists()) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(buildManagedUserM3uShareFile(context, file, listName));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        File file2 = (File) objM11376constructorimpl;
        if (file2 == null) {
            return null;
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(FileProvider.getUriForFile(context, "com.gunes.tv.fileprovider", file2));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = null;
        }
        Uri uri = (Uri) objM11376constructorimpl2;
        if (uri == null) {
            return null;
        }
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("audio/x-mpegurl");
        intent.putExtra("android.intent.extra.STREAM", uri);
        intent.putExtra("android.intent.extra.SUBJECT", listName);
        intent.putExtra("android.intent.extra.TITLE", file2.getName());
        intent.addFlags(1);
        return intent;
    }

    public static final boolean deleteManagedUserM3uFile(String filePath) {
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        File file = new File(filePath);
        return !file.exists() || file.delete();
    }

    private static final Provider.M3u8 resolveManagedUserM3uProvider(MainActivity mainActivity, String str, String str2, String str3) {
        Provider.M3u8 m3u8;
        Object next;
        String strSourceLabelForContentType = sourceLabelForContentType(str);
        List<Provider> providers = mainActivity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.M3u8) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            Provider.M3u8 m3u9 = (Provider.M3u8) obj2;
            if (StringsKt.equals(m3u9.getSource(), strSourceLabelForContentType, true) && isManagedUserM3uProvider(mainActivity, m3u9)) {
                arrayList2.add(obj2);
            }
        }
        ArrayList arrayList3 = arrayList2;
        Object obj3 = null;
        if (str2 != null) {
            Iterator it = arrayList3.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((Provider.M3u8) next).getId(), str2));
            m3u8 = (Provider.M3u8) next;
        } else {
            m3u8 = null;
        }
        if (m3u8 != null) {
            return m3u8;
        }
        for (Object obj4 : arrayList3) {
            if (StringsKt.equals(((Provider.M3u8) obj4).getName(), str3, true)) {
                obj3 = obj4;
                break;
            }
        }
        return (Provider.M3u8) obj3;
    }

    private static final File buildManagedUserM3uFile(MainActivity mainActivity, String str) {
        return new File(userM3uListsDirFor(mainActivity, str), UUID.randomUUID() + USER_M3U_FILE_EXTENSION);
    }

    private static final File buildManagedUserM3uShareFile(Context context, File file, String str) {
        File file2 = new File(userM3uListsRootDir(context), USER_M3U_SHARE_EXPORTS_DIR);
        file2.mkdirs();
        File file3 = new File(file2, toManagedUserM3uShareFileName(str));
        FilesKt.copyTo$default(file, file3, true, 0, 4, null);
        return file3;
    }

    /* JADX WARN: Code duplicated, block: B:171:0x0244 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0242  */
    private static final List<ManagedUserM3uEntry> parseManagedUserM3uFile(File file) {
        Object objM11376constructorimpl;
        List<String> listLines;
        LinkedHashMap linkedHashMap;
        int i;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        int i2;
        List<String> list;
        String str6;
        String str7;
        String str8;
        String str9;
        ArrayList arrayList;
        LinkedHashMap linkedHashMap2;
        String str10;
        Object obj;
        Object obj2;
        String str11;
        int i3;
        String str12;
        String string;
        String sourceChannelId;
        String sourceTvgId;
        String sourceChannelName;
        int i4;
        int i5;
        if (!file.exists()) {
            return CollectionsKt.emptyList();
        }
        boolean z = true;
        Object obj3 = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(FilesKt.readText$default(file, null, 1, null));
            while (true) {
                str = "#EXT-X-ORIGIN:";
                str2 = "#EXT-X-REFERER:";
                str3 = "#EXT-X-USER-AGENT:";
                str4 = "#EXTINF";
                str5 = ":";
                boolean z2 = z;
                i2 = 2;
                if (i >= listLines.size()) {
                    break;
                }
                String string2 = StringsKt.trim((CharSequence) listLines.get(i)).toString();
                if (StringsKt.startsWith$default(string2, "#EXTINF", false, 2, (Object) null)) {
                    break;
                }
                if (StringsKt.startsWith$default(string2, "#EXT-X-USER-AGENT:", false, 2, (Object) null)) {
                    linkedHashMap.put("User-Agent", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string2, ":", (String) null, 2, (Object) null)).toString());
                } else if (StringsKt.startsWith$default(string2, "#EXT-X-REFERER:", false, 2, (Object) null)) {
                    linkedHashMap.put(HttpHeaders.REFERER, StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string2, ":", (String) null, 2, (Object) null)).toString());
                } else if (StringsKt.startsWith$default(string2, "#EXT-X-ORIGIN:", false, 2, (Object) null)) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string2, ":", (String) null, 2, (Object) null)).toString());
                }
                i++;
                z = z2;
            }
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        listLines = StringsKt.lines((CharSequence) objM11376constructorimpl);
        ArrayList arrayList2 = new ArrayList();
        linkedHashMap = new LinkedHashMap();
        boolean z3 = false;
        i = 0;
        int i6 = 0;
        while (i6 < listLines.size()) {
            String string3 = StringsKt.trim((CharSequence) listLines.get(i6)).toString();
            if (StringsKt.startsWith$default(string3, str4, z3, i2, obj3)) {
                LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                LinkedHashMap linkedHashMap4 = new LinkedHashMap();
                int i7 = i6;
                int i8 = i6 + 1;
                while (true) {
                    arrayList = arrayList2;
                    linkedHashMap2 = linkedHashMap;
                    str10 = string3;
                    str9 = str4;
                    if (i8 >= listLines.size()) {
                        list = listLines;
                        str6 = str;
                        str7 = str2;
                        obj = "lastSyncedAt";
                        obj2 = "sourceChannelName";
                        str8 = str3;
                        str11 = null;
                        i3 = i7;
                        break;
                    }
                    String string4 = StringsKt.trim((CharSequence) listLines.get(i8)).toString();
                    list = listLines;
                    int i9 = i8;
                    if (StringsKt.startsWith$default(string4, str3, false, 2, (Object) null)) {
                        linkedHashMap3.put("User-Agent", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                    } else if (StringsKt.startsWith$default(string4, str2, false, 2, (Object) null)) {
                        linkedHashMap3.put(HttpHeaders.REFERER, StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                    } else {
                        if (StringsKt.startsWith$default(string4, str, false, 2, (Object) null)) {
                            linkedHashMap3.put(HttpHeaders.ORIGIN, StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                        } else {
                            str6 = str;
                            if (StringsKt.startsWith$default(string4, USER_M3U_SOURCE_PROVIDER_STABLE_ID_TAG, false, 2, (Object) null)) {
                                linkedHashMap4.put("sourceProviderStableId", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                            } else if (StringsKt.startsWith$default(string4, USER_M3U_SOURCE_CHANNEL_ID_TAG, false, 2, (Object) null)) {
                                linkedHashMap4.put("sourceChannelId", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                            } else if (StringsKt.startsWith$default(string4, USER_M3U_SOURCE_TVG_ID_TAG, false, 2, (Object) null)) {
                                linkedHashMap4.put("sourceTvgId", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                            } else if (StringsKt.startsWith$default(string4, USER_M3U_SOURCE_CHANNEL_NAME_TAG, false, 2, (Object) null)) {
                                linkedHashMap4.put("sourceChannelName", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                            } else {
                                obj2 = "sourceChannelName";
                                str7 = str2;
                                if (StringsKt.startsWith$default(string4, USER_M3U_LAST_SYNC_AT_TAG, false, 2, (Object) null)) {
                                    linkedHashMap4.put("lastSyncedAt", StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, str5, (String) null, 2, (Object) null)).toString());
                                    str8 = str3;
                                } else {
                                    obj = "lastSyncedAt";
                                    str8 = str3;
                                    if (StringsKt.startsWith$default(string4, str9, false, 2, (Object) null)) {
                                        i3 = i9 - 1;
                                        str11 = null;
                                        str9 = str9;
                                        break;
                                    }
                                    if (string4.length() > 0) {
                                        str9 = str9;
                                        if (!StringsKt.startsWith$default(string4, "#", false, 2, (Object) null)) {
                                            str11 = string4;
                                            i3 = i9;
                                            break;
                                        }
                                    } else {
                                        str9 = str9;
                                    }
                                }
                            }
                            str7 = str2;
                            str8 = str3;
                        }
                        i5 = i9 + 1;
                        str2 = str7;
                        i8 = i5;
                        if (i5 == list.size()) {
                            i7 = i8;
                        }
                        str = str6;
                        arrayList2 = arrayList;
                        linkedHashMap = linkedHashMap2;
                        string3 = str10;
                        str4 = str9;
                        str3 = str8;
                        listLines = list;
                    }
                    str6 = str;
                    str7 = str2;
                    str8 = str3;
                    i5 = i9 + 1;
                    str2 = str7;
                    i8 = i5;
                    if (i5 == list.size()) {
                        i7 = i8;
                    }
                    str = str6;
                    arrayList2 = arrayList;
                    linkedHashMap = linkedHashMap2;
                    string3 = str10;
                    str4 = str9;
                    str3 = str8;
                    listLines = list;
                }
                String str13 = str11;
                if (str13 == null || StringsKt.isBlank(str13)) {
                    arrayList2 = arrayList;
                    linkedHashMap = linkedHashMap2;
                } else {
                    int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) str10, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
                    if (iLastIndexOf$default != -1 && str10.length() > (i4 = iLastIndexOf$default + 1)) {
                        str12 = str10;
                        String strSubstring = str12.substring(i4);
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                        string = StringsKt.trim((CharSequence) strSubstring).toString();
                    } else {
                        str12 = str10;
                        string = "Isimsiz Liste Kanali";
                    }
                    String str14 = string;
                    String strExtractManagedM3uFirstValue = extractManagedM3uFirstValue(str12, "channel-id", "channel_id", "gunes-id", "gunes_id");
                    String strExtractManagedM3uFirstValue2 = extractManagedM3uFirstValue(str12, "tvg-id", "epg-id", "epg_id", "xmltv-id", "xmltv_id");
                    String strExtractManagedM3uValue = extractManagedM3uValue(str12, "tvg-logo");
                    String strExtractManagedM3uValue2 = extractManagedM3uValue(str12, "group-title");
                    if (strExtractManagedM3uValue2 == null) {
                        strExtractManagedM3uValue2 = "Diger";
                    }
                    String str15 = strExtractManagedM3uValue2;
                    String str16 = (String) linkedHashMap3.get("User-Agent");
                    linkedHashMap = linkedHashMap2;
                    if (str16 == null) {
                        str16 = (String) linkedHashMap.get("User-Agent");
                    }
                    String str17 = str16;
                    String str18 = (String) linkedHashMap3.get(HttpHeaders.REFERER);
                    if (str18 == null) {
                        str18 = (String) linkedHashMap.get(HttpHeaders.REFERER);
                    }
                    String str19 = str18;
                    String str20 = (String) linkedHashMap3.get(HttpHeaders.ORIGIN);
                    if (str20 == null) {
                        str20 = (String) linkedHashMap.get(HttpHeaders.ORIGIN);
                    }
                    String str21 = str20;
                    String str22 = (String) linkedHashMap4.get("sourceProviderStableId");
                    String str23 = (str22 == null || str22.length() <= 0) ? null : str22;
                    String str24 = (String) linkedHashMap4.get("sourceChannelId");
                    String str25 = (str24 == null || str24.length() <= 0) ? null : str24;
                    String str26 = (String) linkedHashMap4.get("sourceTvgId");
                    String str27 = (str26 == null || str26.length() <= 0) ? null : str26;
                    String str28 = (String) linkedHashMap4.get(obj2);
                    String str29 = (str28 == null || str28.length() <= 0) ? null : str28;
                    String str30 = (String) linkedHashMap4.get(obj);
                    ManagedUserM3uSyncInfo managedUserM3uSyncInfo = new ManagedUserM3uSyncInfo(str23, str25, str27, str29, str30 != null ? StringsKt.toLongOrNull(str30) : null);
                    String sourceProviderStableId = managedUserM3uSyncInfo.getSourceProviderStableId();
                    arrayList2 = arrayList;
                    arrayList2.add(new ManagedUserM3uEntry(strExtractManagedM3uFirstValue, strExtractManagedM3uFirstValue2, str14, str11, strExtractManagedM3uValue, str15, str17, str19, str21, ((sourceProviderStableId == null || StringsKt.isBlank(sourceProviderStableId)) && ((sourceChannelId = managedUserM3uSyncInfo.getSourceChannelId()) == null || StringsKt.isBlank(sourceChannelId)) && (((sourceTvgId = managedUserM3uSyncInfo.getSourceTvgId()) == null || StringsKt.isBlank(sourceTvgId)) && (((sourceChannelName = managedUserM3uSyncInfo.getSourceChannelName()) == null || StringsKt.isBlank(sourceChannelName)) && managedUserM3uSyncInfo.getLastSyncedAt() == null))) ? null : managedUserM3uSyncInfo));
                }
                i6 = i3;
            } else {
                list = listLines;
                str6 = str;
                str7 = str2;
                str8 = str3;
                str9 = str4;
                str5 = str5;
            }
            i6++;
            str2 = str7;
            str = str6;
            str4 = str9;
            str3 = str8;
            listLines = list;
            str5 = str5;
            i2 = 2;
            obj3 = null;
            z3 = false;
        }
        return arrayList2;
    }

    private static final void writeManagedUserM3uFile(File file, List<ManagedUserM3uEntry> list) {
        Long lastSyncedAt;
        String sourceChannelName;
        String sourceTvgId;
        String sourceChannelId;
        String sourceProviderStableId;
        File parentFile = file.getParentFile();
        if (parentFile != null) {
            parentFile.mkdirs();
        }
        StringBuilder sb = new StringBuilder("#EXTM3U\n");
        for (ManagedUserM3uEntry managedUserM3uEntry : list) {
            StringBuilder sb2 = new StringBuilder("#EXTINF:-1");
            String channelId = managedUserM3uEntry.getChannelId();
            if (channelId != null) {
                sb2.append(" channel-id=\"");
                sb2.append(m3uEscapeAttr(channelId));
                sb2.append("\"");
            }
            String tvgId = managedUserM3uEntry.getTvgId();
            if (tvgId != null) {
                sb2.append(" tvg-id=\"");
                sb2.append(m3uEscapeAttr(tvgId));
                sb2.append("\"");
            }
            sb2.append(" tvg-name=\"");
            sb2.append(m3uEscapeAttr(managedUserM3uEntry.getName()));
            sb2.append("\"");
            String logo = managedUserM3uEntry.getLogo();
            if (logo != null) {
                sb2.append(" tvg-logo=\"");
                sb2.append(m3uEscapeAttr(logo));
                sb2.append("\"");
            }
            sb2.append(" group-title=\"");
            sb2.append(m3uEscapeAttr(managedUserM3uEntry.getCategory()));
            sb2.append("\",");
            sb2.append(m3uEscapeText(managedUserM3uEntry.getName()));
            sb.append(sb2.toString());
            sb.append('\n');
            String userAgent = managedUserM3uEntry.getUserAgent();
            if (userAgent != null) {
                sb.append("#EXT-X-USER-AGENT:" + m3uEscapeText(userAgent));
                sb.append('\n');
            }
            String referer = managedUserM3uEntry.getReferer();
            if (referer != null) {
                sb.append("#EXT-X-REFERER:" + m3uEscapeText(referer));
                sb.append('\n');
            }
            String origin = managedUserM3uEntry.getOrigin();
            if (origin != null) {
                sb.append("#EXT-X-ORIGIN:" + m3uEscapeText(origin));
                sb.append('\n');
            }
            ManagedUserM3uSyncInfo syncInfo = managedUserM3uEntry.getSyncInfo();
            if (syncInfo != null && (sourceProviderStableId = syncInfo.getSourceProviderStableId()) != null) {
                sb.append(USER_M3U_SOURCE_PROVIDER_STABLE_ID_TAG + m3uEscapeText(sourceProviderStableId));
                sb.append('\n');
            }
            ManagedUserM3uSyncInfo syncInfo2 = managedUserM3uEntry.getSyncInfo();
            if (syncInfo2 != null && (sourceChannelId = syncInfo2.getSourceChannelId()) != null) {
                sb.append(USER_M3U_SOURCE_CHANNEL_ID_TAG + m3uEscapeText(sourceChannelId));
                sb.append('\n');
            }
            ManagedUserM3uSyncInfo syncInfo3 = managedUserM3uEntry.getSyncInfo();
            if (syncInfo3 != null && (sourceTvgId = syncInfo3.getSourceTvgId()) != null) {
                sb.append(USER_M3U_SOURCE_TVG_ID_TAG + m3uEscapeText(sourceTvgId));
                sb.append('\n');
            }
            ManagedUserM3uSyncInfo syncInfo4 = managedUserM3uEntry.getSyncInfo();
            if (syncInfo4 != null && (sourceChannelName = syncInfo4.getSourceChannelName()) != null) {
                sb.append(USER_M3U_SOURCE_CHANNEL_NAME_TAG + m3uEscapeText(sourceChannelName));
                sb.append('\n');
            }
            ManagedUserM3uSyncInfo syncInfo5 = managedUserM3uEntry.getSyncInfo();
            if (syncInfo5 != null && (lastSyncedAt = syncInfo5.getLastSyncedAt()) != null) {
                sb.append(USER_M3U_LAST_SYNC_AT_TAG + lastSyncedAt.longValue());
                sb.append('\n');
            }
            sb.append(StringsKt.trim((CharSequence) managedUserM3uEntry.getUrl()).toString());
            sb.append('\n');
        }
        FilesKt.writeText$default(file, sb.toString(), null, 2, null);
    }

    private static final String sourceLabelForContentType(String str) {
        return Intrinsics.areEqual(UserChannelListsDatabaseKt.normalizeLiveContentType(str), "radio") ? "Radio" : "TV";
    }

    private static final ManagedUserM3uSourceIndex buildManagedUserM3uSourceIndex(List<Channel> list) {
        List<Channel> list2 = list;
        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(list2, 10)), 16));
        for (Object obj : list2) {
            String string = StringsKt.trim((CharSequence) ((Channel) obj).getId()).toString();
            Locale locale = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
            String lowerCase = string.toLowerCase(locale);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            linkedHashMap.put(lowerCase, obj);
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : list2) {
            String tvgId = ((Channel) obj2).getTvgId();
            if (!(tvgId == null || StringsKt.isBlank(tvgId))) {
                arrayList.add(obj2);
            }
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Object obj3 : arrayList) {
            String tvgId2 = ((Channel) obj3).getTvgId();
            Intrinsics.checkNotNull(tvgId2);
            String string2 = StringsKt.trim((CharSequence) tvgId2).toString();
            Locale locale2 = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale2, "getDefault(...)");
            String lowerCase2 = string2.toLowerCase(locale2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            Object obj4 = linkedHashMap2.get(lowerCase2);
            if (obj4 == null) {
                obj4 = (List) new ArrayList();
                linkedHashMap2.put(lowerCase2, obj4);
            }
            ((List) obj4).add(obj3);
        }
        LinkedHashMap linkedHashMap3 = new LinkedHashMap();
        for (Object obj5 : list2) {
            String string3 = StringsKt.trim((CharSequence) ((Channel) obj5).getUrl()).toString();
            Locale locale3 = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale3, "getDefault(...)");
            String lowerCase3 = string3.toLowerCase(locale3);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            Object obj6 = linkedHashMap3.get(lowerCase3);
            if (obj6 == null) {
                obj6 = (List) new ArrayList();
                linkedHashMap3.put(lowerCase3, obj6);
            }
            ((List) obj6).add(obj5);
        }
        LinkedHashMap linkedHashMap4 = new LinkedHashMap();
        for (Object obj7 : list2) {
            String strNormalizeManagedUserM3uName = normalizeManagedUserM3uName(((Channel) obj7).getName());
            if (strNormalizeManagedUserM3uName != null) {
                LinkedHashMap linkedHashMap5 = linkedHashMap4;
                Object obj8 = linkedHashMap5.get(strNormalizeManagedUserM3uName);
                if (obj8 == null) {
                    obj8 = (List) new ArrayList();
                    linkedHashMap5.put(strNormalizeManagedUserM3uName, obj8);
                }
                ((List) obj8).add(obj7);
            }
        }
        return new ManagedUserM3uSourceIndex(linkedHashMap, linkedHashMap2, linkedHashMap3, linkedHashMap4);
    }

    static /* synthetic */ Channel findManagedUserM3uSourceMatch$default(ManagedUserM3uEntry managedUserM3uEntry, String str, ManagedUserM3uSourceIndex managedUserM3uSourceIndex, boolean z, int i, Object obj) {
        if ((i & 8) != 0) {
            z = false;
        }
        return findManagedUserM3uSourceMatch(managedUserM3uEntry, str, managedUserM3uSourceIndex, z);
    }

    private static final Channel findManagedUserM3uSourceMatch(ManagedUserM3uEntry managedUserM3uEntry, String str, ManagedUserM3uSourceIndex managedUserM3uSourceIndex, boolean z) {
        String string;
        String strNormalizeManagedUserM3uName;
        Channel channelPickBestManagedUserM3uMatch;
        String sourceChannelName;
        String strNormalizeManagedUserM3uName2;
        Channel channelPickBestManagedUserM3uMatch2;
        String string2;
        Channel channelPickBestManagedUserM3uMatch3;
        String sourceTvgId;
        String string3;
        Channel channelPickBestManagedUserM3uMatch4;
        String string4;
        Channel channel;
        String sourceChannelId;
        String string5;
        Channel channel2;
        String sourceProviderStableId;
        ManagedUserM3uSyncInfo syncInfo = managedUserM3uEntry.getSyncInfo();
        if (syncInfo == null || (sourceProviderStableId = syncInfo.getSourceProviderStableId()) == null || (string = StringsKt.trim((CharSequence) sourceProviderStableId).toString()) == null || string.length() <= 0) {
            string = null;
        }
        if (string != null && !Intrinsics.areEqual(string, str) && !z) {
            return null;
        }
        if (syncInfo != null && (sourceChannelId = syncInfo.getSourceChannelId()) != null && (string5 = StringsKt.trim((CharSequence) sourceChannelId).toString()) != null) {
            Locale locale = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
            String lowerCase = string5.toLowerCase(locale);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase != null && (channel2 = managedUserM3uSourceIndex.getById().get(lowerCase)) != null) {
                return channel2;
            }
        }
        String channelId = managedUserM3uEntry.getChannelId();
        if (channelId != null && (string4 = StringsKt.trim((CharSequence) channelId).toString()) != null) {
            Locale locale2 = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale2, "getDefault(...)");
            String lowerCase2 = string4.toLowerCase(locale2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (lowerCase2 != null && (channel = managedUserM3uSourceIndex.getById().get(lowerCase2)) != null) {
                return channel;
            }
        }
        if (syncInfo != null && (sourceTvgId = syncInfo.getSourceTvgId()) != null && (string3 = StringsKt.trim((CharSequence) sourceTvgId).toString()) != null) {
            Locale locale3 = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale3, "getDefault(...)");
            String lowerCase3 = string3.toLowerCase(locale3);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            if (lowerCase3 != null && (channelPickBestManagedUserM3uMatch4 = pickBestManagedUserM3uMatch(managedUserM3uSourceIndex.getByTvgId().get(lowerCase3), managedUserM3uEntry)) != null) {
                return channelPickBestManagedUserM3uMatch4;
            }
        }
        String tvgId = managedUserM3uEntry.getTvgId();
        if (tvgId != null && (string2 = StringsKt.trim((CharSequence) tvgId).toString()) != null) {
            Locale locale4 = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale4, "getDefault(...)");
            String lowerCase4 = string2.toLowerCase(locale4);
            Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
            if (lowerCase4 != null && (channelPickBestManagedUserM3uMatch3 = pickBestManagedUserM3uMatch(managedUserM3uSourceIndex.getByTvgId().get(lowerCase4), managedUserM3uEntry)) != null) {
                return channelPickBestManagedUserM3uMatch3;
            }
        }
        Map<String, List<Channel>> byUrl = managedUserM3uSourceIndex.getByUrl();
        String string6 = StringsKt.trim((CharSequence) managedUserM3uEntry.getUrl()).toString();
        Locale locale5 = Locale.getDefault();
        Intrinsics.checkNotNullExpressionValue(locale5, "getDefault(...)");
        String lowerCase5 = string6.toLowerCase(locale5);
        Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
        Channel channelPickBestManagedUserM3uMatch5 = pickBestManagedUserM3uMatch(byUrl.get(lowerCase5), managedUserM3uEntry);
        if (channelPickBestManagedUserM3uMatch5 != null) {
            return channelPickBestManagedUserM3uMatch5;
        }
        if (syncInfo != null && (sourceChannelName = syncInfo.getSourceChannelName()) != null && (strNormalizeManagedUserM3uName2 = normalizeManagedUserM3uName(sourceChannelName)) != null && (channelPickBestManagedUserM3uMatch2 = pickBestManagedUserM3uMatch(managedUserM3uSourceIndex.getByNormalizedName().get(strNormalizeManagedUserM3uName2), managedUserM3uEntry)) != null) {
            return channelPickBestManagedUserM3uMatch2;
        }
        if ((string != null && !z) || (strNormalizeManagedUserM3uName = normalizeManagedUserM3uName(managedUserM3uEntry.getName())) == null || (channelPickBestManagedUserM3uMatch = pickBestManagedUserM3uMatch(managedUserM3uSourceIndex.getByNormalizedName().get(strNormalizeManagedUserM3uName), managedUserM3uEntry)) == null) {
            return null;
        }
        return channelPickBestManagedUserM3uMatch;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0090  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b8  */
    private static final ManagedUserM3uEntry syncedWithSourceChannel(ManagedUserM3uEntry managedUserM3uEntry, String str, Channel channel) {
        String string;
        String tvgId;
        String logo;
        String string2;
        String string3;
        String sourceChannelName;
        String string4 = StringsKt.trim((CharSequence) managedUserM3uEntry.getName()).toString();
        if (string4.length() <= 0) {
            string4 = null;
        }
        if (string4 == null) {
            string4 = channel.getName();
        }
        ManagedUserM3uSyncInfo syncInfo = managedUserM3uEntry.getSyncInfo();
        if (syncInfo == null || (sourceChannelName = syncInfo.getSourceChannelName()) == null || (string = StringsKt.trim((CharSequence) sourceChannelName).toString()) == null || string.length() <= 0) {
            string = null;
        }
        if (string == null || Intrinsics.areEqual(string4, string)) {
            string4 = channel.getName();
        }
        String str2 = string4;
        String string5 = StringsKt.trim((CharSequence) channel.getId()).toString();
        if (string5.length() <= 0) {
            string5 = null;
        }
        if (string5 == null) {
            string5 = managedUserM3uEntry.getChannelId();
        }
        String str3 = string5;
        String tvgId2 = channel.getTvgId();
        if (tvgId2 == null || (tvgId = StringsKt.trim((CharSequence) tvgId2).toString()) == null) {
            tvgId = managedUserM3uEntry.getTvgId();
        } else {
            if (tvgId.length() <= 0) {
                tvgId = null;
            }
            if (tvgId == null) {
                tvgId = managedUserM3uEntry.getTvgId();
            }
        }
        String str4 = tvgId;
        String url = channel.getUrl();
        String logo2 = channel.getLogo();
        if (logo2 == null || (logo = StringsKt.trim((CharSequence) logo2).toString()) == null) {
            logo = managedUserM3uEntry.getLogo();
        } else {
            if (logo.length() <= 0) {
                logo = null;
            }
            if (logo == null) {
                logo = managedUserM3uEntry.getLogo();
            }
        }
        String str5 = logo;
        String category = managedUserM3uEntry.getCategory();
        String strEffectiveManagedUserM3uUserAgent = effectiveManagedUserM3uUserAgent(channel);
        if (strEffectiveManagedUserM3uUserAgent == null) {
            strEffectiveManagedUserM3uUserAgent = managedUserM3uEntry.getUserAgent();
        }
        String str6 = strEffectiveManagedUserM3uUserAgent;
        String referrer = channel.getReferrer();
        String str7 = (referrer == null || (string3 = StringsKt.trim((CharSequence) referrer).toString()) == null || string3.length() <= 0) ? null : string3;
        String origin = channel.getOrigin();
        return managedUserM3uEntry.copy(str3, str4, str2, url, str5, category, str6, str7, (origin == null || (string2 = StringsKt.trim((CharSequence) origin).toString()) == null || string2.length() <= 0) ? null : string2, toManagedUserM3uSyncInfo$default(channel, str, null, 2, null));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:34:0x0060 A[RETURN] */
    private static final String effectiveManagedUserM3uUserAgent(Channel channel) {
        String string;
        String userAgent = channel.getUserAgent();
        if (userAgent != null && (string = StringsKt.trim((CharSequence) userAgent).toString()) != null) {
            if (string.length() <= 0) {
                string = null;
            }
            if (string != null) {
                return string;
            }
        }
        switch (channel.getCountry()) {
            case "Xtream Live":
                return "IPTVSmartersPlayer";
            case "Xtream Series":
                return "IPTVSmartersPlayer";
            case "Xtream VOD":
                return "IPTVSmartersPlayer";
            case "STB":
                return "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
            case "Xtream VOD/Series":
                return "IPTVSmartersPlayer";
            default:
                return null;
        }
    }

    static /* synthetic */ ManagedUserM3uSyncInfo toManagedUserM3uSyncInfo$default(Channel channel, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return toManagedUserM3uSyncInfo(channel, str, str2);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0075  */
    /* JADX WARN: Code duplicated, block: B:36:0x008c  */
    /* JADX WARN: Code duplicated, block: B:37:0x008e  */
    private static final ManagedUserM3uSyncInfo toManagedUserM3uSyncInfo(Channel channel, String str, String str2) {
        String string;
        String string2;
        String str3;
        String string3;
        String string4;
        if (str != null && (string = StringsKt.trim((CharSequence) str).toString()) != null) {
            String str4 = string.length() > 0 ? string : null;
            if (str4 != null) {
                String string5 = StringsKt.trim((CharSequence) channel.getId()).toString();
                String str5 = string5.length() > 0 ? string5 : null;
                String tvgId = channel.getTvgId();
                String str6 = (tvgId == null || (string4 = StringsKt.trim((CharSequence) tvgId).toString()) == null || string4.length() <= 0) ? null : string4;
                if (str2 == null || (string3 = StringsKt.trim((CharSequence) str2).toString()) == null) {
                    string2 = StringsKt.trim((CharSequence) channel.getName()).toString();
                    if (string2.length() > 0) {
                        str3 = string2;
                    } else {
                        str3 = null;
                    }
                } else {
                    if (string3.length() <= 0) {
                        string3 = null;
                    }
                    if (string3 == null) {
                        string2 = StringsKt.trim((CharSequence) channel.getName()).toString();
                        if (string2.length() > 0) {
                            str3 = string2;
                        } else {
                            str3 = null;
                        }
                    } else {
                        str3 = string3;
                    }
                }
                return new ManagedUserM3uSyncInfo(str4, str5, str6, str3, Long.valueOf(System.currentTimeMillis()));
            }
        }
        return null;
    }

    private static final String normalizeManagedUserM3uName(String str) {
        String string;
        if (str != null && (string = StringsKt.trim((CharSequence) str).toString()) != null) {
            Locale locale = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
            String lowerCase = string.toLowerCase(locale);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase != null) {
                String strReplace = new Regex("[^\\p{L}\\p{N}]").replace(lowerCase, "");
                if (strReplace != null && strReplace.length() > 0) {
                    return strReplace;
                }
            }
        }
        return null;
    }

    private static final Channel pickBestManagedUserM3uMatch(List<Channel> list, ManagedUserM3uEntry managedUserM3uEntry) {
        ArrayList arrayListEmptyList;
        if (list == null) {
            list = CollectionsKt.emptyList();
        }
        if (list.isEmpty()) {
            return null;
        }
        if (list.size() == 1) {
            return (Channel) CollectionsKt.first((List) list);
        }
        String strNormalizeManagedUserM3uName = normalizeManagedUserM3uName(managedUserM3uEntry.getCategory());
        if (strNormalizeManagedUserM3uName != null) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (Intrinsics.areEqual(normalizeManagedUserM3uName(((Channel) obj).getCategory()), strNormalizeManagedUserM3uName)) {
                    arrayList.add(obj);
                }
            }
            arrayListEmptyList = arrayList;
        } else {
            arrayListEmptyList = null;
        }
        if (arrayListEmptyList == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        if (arrayListEmptyList.size() == 1) {
            return (Channel) CollectionsKt.first(arrayListEmptyList);
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : list) {
            if (StringsKt.equals(((Channel) obj2).getName(), managedUserM3uEntry.getName(), true)) {
                arrayList2.add(obj2);
            }
        }
        ArrayList arrayList3 = arrayList2;
        if (arrayList3.size() == 1) {
            return (Channel) CollectionsKt.first((List) arrayList3);
        }
        return null;
    }

    private static final <T, K> Map<K, List<T>> groupByNotNull(Iterable<? extends T> iterable, Function1<? super T, ? extends K> function1) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (T t : iterable) {
            K kInvoke = function1.invoke(t);
            if (kInvoke != null) {
                LinkedHashMap linkedHashMap2 = linkedHashMap;
                Object obj = linkedHashMap2.get(kInvoke);
                if (obj == null) {
                    obj = (List) new ArrayList();
                    linkedHashMap2.put(kInvoke, obj);
                }
                ((List) obj).add(t);
            }
        }
        return linkedHashMap;
    }

    private static final String matches$normalizedKey(String str) {
        String string;
        if (str != null && (string = StringsKt.trim((CharSequence) str).toString()) != null) {
            Locale locale = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
            String lowerCase = string.toLowerCase(locale);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase != null && lowerCase.length() > 0) {
                return lowerCase;
            }
        }
        return null;
    }

    private static final boolean matches(ManagedUserM3uEntry managedUserM3uEntry, ManagedUserM3uEntry managedUserM3uEntry2) {
        String strMatches$normalizedKey = matches$normalizedKey(managedUserM3uEntry.getChannelId());
        String strMatches$normalizedKey2 = matches$normalizedKey(managedUserM3uEntry2.getChannelId());
        if (strMatches$normalizedKey != null && strMatches$normalizedKey2 != null) {
            return Intrinsics.areEqual(strMatches$normalizedKey, strMatches$normalizedKey2);
        }
        ManagedUserM3uSyncInfo syncInfo = managedUserM3uEntry.getSyncInfo();
        ManagedUserM3uSyncInfo syncInfo2 = managedUserM3uEntry2.getSyncInfo();
        if (syncInfo != null && syncInfo2 != null && matches$normalizedKey(syncInfo.getSourceProviderStableId()) != null && Intrinsics.areEqual(matches$normalizedKey(syncInfo.getSourceProviderStableId()), matches$normalizedKey(syncInfo2.getSourceProviderStableId()))) {
            String strMatches$normalizedKey3 = matches$normalizedKey(syncInfo.getSourceChannelId());
            String strMatches$normalizedKey4 = matches$normalizedKey(syncInfo2.getSourceChannelId());
            if (strMatches$normalizedKey3 != null && strMatches$normalizedKey4 != null) {
                return Intrinsics.areEqual(strMatches$normalizedKey3, strMatches$normalizedKey4);
            }
            if (matches$normalizedKey(syncInfo.getSourceTvgId()) != null && Intrinsics.areEqual(matches$normalizedKey(syncInfo.getSourceTvgId()), matches$normalizedKey(syncInfo2.getSourceTvgId()))) {
                return true;
            }
            if (normalizeManagedUserM3uName(syncInfo.getSourceChannelName()) != null && Intrinsics.areEqual(normalizeManagedUserM3uName(syncInfo.getSourceChannelName()), normalizeManagedUserM3uName(syncInfo2.getSourceChannelName()))) {
                return true;
            }
        }
        if (StringsKt.equals(managedUserM3uEntry.getUrl(), managedUserM3uEntry2.getUrl(), true)) {
            return true;
        }
        String strMatches$normalizedKey5 = matches$normalizedKey(managedUserM3uEntry.getTvgId());
        String strMatches$normalizedKey6 = matches$normalizedKey(managedUserM3uEntry2.getTvgId());
        if (strMatches$normalizedKey5 != null && strMatches$normalizedKey6 != null) {
            if (!Intrinsics.areEqual(strMatches$normalizedKey5, strMatches$normalizedKey6)) {
                return false;
            }
            String strNormalizeManagedUserM3uName = normalizeManagedUserM3uName(managedUserM3uEntry.getName());
            String strNormalizeManagedUserM3uName2 = normalizeManagedUserM3uName(managedUserM3uEntry2.getName());
            return strNormalizeManagedUserM3uName == null || strNormalizeManagedUserM3uName2 == null || Intrinsics.areEqual(strNormalizeManagedUserM3uName, strNormalizeManagedUserM3uName2);
        }
        return StringsKt.equals(managedUserM3uEntry.getName(), managedUserM3uEntry2.getName(), true);
    }

    private static final String extractManagedM3uValue(String str, String str2) {
        List<String> groupValues;
        String str3;
        String string;
        MatchResult matchResultFind$default = Regex.find$default(new Regex(Regex.INSTANCE.escape(str2) + "=\"([^\"]*)\""), str, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str3 = (String) CollectionsKt.getOrNull(groupValues, 1)) == null || (string = StringsKt.trim((CharSequence) str3).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    private static final String extractManagedM3uFirstValue(String str, String... strArr) {
        for (String str2 : strArr) {
            String strExtractManagedM3uValue = extractManagedM3uValue(str, str2);
            if (strExtractManagedM3uValue != null) {
                return strExtractManagedM3uValue;
            }
        }
        return null;
    }

    private static final String m3uEscapeAttr(String str) {
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.trim((CharSequence) str).toString(), "\"", "'", false, 4, (Object) null), "\n", " ", false, 4, (Object) null), "\r", " ", false, 4, (Object) null);
    }

    private static final String m3uEscapeText(String str) {
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.trim((CharSequence) str).toString(), "\n", " ", false, 4, (Object) null), "\r", " ", false, 4, (Object) null);
    }

    private static final String toManagedUserM3uShareFileName(String str) {
        String strTrimEnd = StringsKt.trimEnd(StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("[\\\\/:*?\"<>|]").replace(StringsKt.trim((CharSequence) str).toString(), "_"), " ")).toString(), '.');
        if (StringsKt.isBlank(strTrimEnd)) {
            strTrimEnd = "liste";
        }
        String str2 = strTrimEnd;
        if (StringsKt.endsWith(str2, USER_M3U_FILE_EXTENSION, true)) {
            return str2;
        }
        return str2 + USER_M3U_FILE_EXTENSION;
    }
}
