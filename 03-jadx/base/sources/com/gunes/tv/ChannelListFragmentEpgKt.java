package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.common.net.HttpHeaders;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import com.gunes.tv.databinding.ItemCategoryBinding;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Z\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0005\n\u0002\u0010\"\n\u0000\u001a\u001c\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u001b\u0010\u0007\u001a\u00020\u0001*\u00020\u00022\b\u0010\b\u001a\u0004\u0018\u00010\tH\u0000¢\u0006\u0002\u0010\n\u001a\u0014\u0010\u000b\u001a\u0004\u0018\u00010\u0006*\u00020\u0002H\u0080@¢\u0006\u0002\u0010\f\u001a\u001c\u0010\r\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u0006\u0010\u000e\u001a\u00020\u000fH\u0080@¢\u0006\u0002\u0010\u0010\u001a\u0014\u0010\u0011\u001a\u00020\u0012*\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u0014H\u0000\u001a\u0014\u0010\u0015\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0016\u001a\u00020\u0012H\u0000\u001a\u0016\u0010\u0017\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0019H\u0000\u001a&\u0010\u001a\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u000e\u0010\u001b\u001a\n\u0012\u0004\u0012\u00020\u001d\u0018\u00010\u001c2\u0006\u0010\u001e\u001a\u00020\tH\u0000\u001a\u0016\u0010\u001f\u001a\u00020\u0006*\u00020\u00022\b\u0010 \u001a\u0004\u0018\u00010\u0006H\u0000\u001a\u001c\u0010!\u001a\u00020\"*\u00020\u00022\u0006\u0010#\u001a\u00020\u00062\u0006\u0010$\u001a\u00020\u0006H\u0000\u001a\f\u0010%\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u001a\u0010&\u001a\u00020\u0001*\u00020\u00022\f\u0010'\u001a\b\u0012\u0004\u0012\u00020\u00060(H\u0000¨\u0006)"}, d2 = {"startEpgFlow", "", "Lcom/gunes/tv/ChannelListFragment;", "forceNetwork", "", "reason", "", "scheduleNextEpgRefresh", "earliestNowEndMillis", "", "(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/Long;)V", "ensureEpgUrlResolved", "(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveEpgUrlFromM3u", "provider", "Lcom/gunes/tv/Provider$M3u8;", "(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "calculateEpgUpdates", "Lcom/gunes/tv/EpgUpdateResult;", "result", "Lcom/gunes/tv/EpgParser$EpgResult;", "applyEpgUpdates", "epgUpdateResult", "formatNowNextOptimized", "nn", "Lcom/gunes/tv/EpgParser$NowNext;", "formatFullScheduleOptimized", "slots", "", "Lcom/gunes/tv/EpgParser$ProgramSlot;", "nowMillis", "normalizeForMatch", TvContractCompat.PARAM_INPUT, "similarityDice", "", CmcdData.OBJECT_TYPE_AUDIO_ONLY, "b", "forceRefreshAllChannelAdapters", "refreshVisibleChannelAdaptersOptimized", "changedChannelIds", "", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragmentEpgKt {
    public static final void startEpgFlow(ChannelListFragment channelListFragment, boolean z, String reason) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (channelListFragment.get_binding() == null || !channelListFragment.isAdded() || channelListFragment.getIsEpgLoading()) {
            return;
        }
        Job epgRefreshJob$app_release = channelListFragment.getEpgRefreshJob();
        if (epgRefreshJob$app_release != null) {
            Job.DefaultImpls.cancel$default(epgRefreshJob$app_release, (CancellationException) null, 1, (Object) null);
        }
        channelListFragment.setEpgLoading$app_release(true);
        Log.d("EPG", "startEpgFlow: reason=" + reason + " providerId=" + channelListFragment.getProviderId() + " allChannels=" + channelListFragment.getAllChannels$app_release().size() + " isGridMode=" + channelListFragment.getIsGridMode());
        LifecycleOwner viewLifecycleOwner = channelListFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05641(channelListFragment, z, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1", f = "ChannelListFragmentEpg.kt", i = {1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4}, l = {38, 52, 67, 76, 80}, m = "invokeSuspend", n = {"resolvedUrl", "now", "cacheValid", "resolvedUrl", "xmlText", "now", "cacheValid", "resolvedUrl", "xmlText", "result", "now", "cacheValid", "firstEpgPaint", "resolvedUrl", "xmlText", "result", "epgUpdates", "now", "cacheValid", "firstEpgPaint"}, s = {"L$0", "J$0", "I$0", "L$0", "L$1", "J$0", "I$0", "L$0", "L$1", "L$2", "J$0", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "J$0", "I$0", "I$1"}, v = 1)
    static final class C05641 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $forceNetwork;
        final /* synthetic */ ChannelListFragment $this_startEpgFlow;
        int I$0;
        int I$1;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05641(ChannelListFragment channelListFragment, boolean z, Continuation<? super C05641> continuation) {
            super(2, continuation);
            this.$this_startEpgFlow = channelListFragment;
            this.$forceNetwork = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05641(this.$this_startEpgFlow, this.$forceNetwork, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05641) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:101:0x026c A[Catch: all -> 0x008a, Exception -> 0x008d, TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:104:0x027a  */
        /* JADX WARN: Code duplicated, block: B:107:0x02ab  */
        /* JADX WARN: Code duplicated, block: B:108:0x02ac  */
        /* JADX WARN: Code duplicated, block: B:111:0x02c0  */
        /* JADX WARN: Code duplicated, block: B:115:0x02f0  */
        /* JADX WARN: Code duplicated, block: B:46:0x00fa  */
        /* JADX WARN: Code duplicated, block: B:66:0x0189 A[Catch: all -> 0x008a, Exception -> 0x008d, TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:68:0x0193 A[Catch: all -> 0x008a, Exception -> 0x008d, TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:70:0x0199  */
        /* JADX WARN: Code duplicated, block: B:74:0x01a6 A[Catch: all -> 0x008a, Exception -> 0x008d, TRY_LEAVE, TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:96:0x0201 A[Catch: all -> 0x008a, Exception -> 0x008d, TRY_ENTER, TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:98:0x022b  */
        /* JADX WARN: Code duplicated, block: B:99:0x022d A[Catch: all -> 0x008a, Exception -> 0x008d, PHI: r2 r5 r6 r9 r14
          0x022d: PHI (r2v47 int) = (r2v42 int), (r2v67 int) binds: [B:97:0x0229, B:19:0x006b] A[DONT_GENERATE, DONT_INLINE]
          0x022d: PHI (r5v11 java.lang.String) = (r5v8 java.lang.String), (r5v19 java.lang.String) binds: [B:97:0x0229, B:19:0x006b] A[DONT_GENERATE, DONT_INLINE]
          0x022d: PHI (r6v18 java.lang.Object) = (r6v9 java.lang.Object), (r6v26 java.lang.Object) binds: [B:97:0x0229, B:19:0x006b] A[DONT_GENERATE, DONT_INLINE]
          0x022d: PHI (r9v13 java.lang.String) = (r9v7 java.lang.String), (r9v16 java.lang.String) binds: [B:97:0x0229, B:19:0x006b] A[DONT_GENERATE, DONT_INLINE]
          0x022d: PHI (r14v9 long) = (r14v6 long), (r14v14 long) binds: [B:97:0x0229, B:19:0x006b] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {Exception -> 0x008d, blocks: (B:10:0x0034, B:116:0x02f1, B:15:0x0053, B:109:0x02b1, B:112:0x02c1, B:18:0x0068, B:99:0x022d, B:101:0x026c, B:105:0x027b, B:21:0x007d, B:60:0x0160, B:62:0x0168, B:65:0x016f, B:72:0x019d, B:74:0x01a6, B:96:0x0201, B:66:0x0189, B:68:0x0193, B:22:0x0084, B:32:0x00a2, B:34:0x00b8, B:37:0x00c0, B:39:0x00dd, B:41:0x00e5, B:43:0x00ec, B:47:0x00fb, B:50:0x0101, B:52:0x0112, B:54:0x0124, B:56:0x012c, B:57:0x013a, B:137:0x0357, B:29:0x0093), top: B:198:0x0018, outer: #1 }] */
        /* JADX WARN: Instruction removed from duplicated block: B:99:0x022d, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String epgUrl$app_release;
            FragmentChannelListBinding fragmentChannelListBinding;
            RecyclerView recyclerView;
            String epgUrl$app_release2;
            FragmentChannelListBinding fragmentChannelListBinding2;
            RecyclerView recyclerView2;
            Runnable runnable;
            Object objEnsureEpgUrlResolved;
            String str;
            Unit unit;
            String epgUrl$app_release3;
            FragmentChannelListBinding fragmentChannelListBinding3;
            RecyclerView recyclerView3;
            Runnable runnable2;
            long jCurrentTimeMillis;
            int i;
            Object objWithContext;
            String xmlText;
            Object objWithContext2;
            final String pendingEpgRefreshReason$app_release;
            String str2;
            String epgUrl$app_release4;
            FragmentChannelListBinding fragmentChannelListBinding4;
            String str3;
            long j;
            EpgCache epgCache$app_release;
            EpgParser.EpgResult epgResult;
            int i2;
            Object objWithContext3;
            String str4;
            EpgParser.EpgResult epgResult2;
            EpgUpdateResult epgUpdateResult;
            MainCoroutineDispatcher main;
            ChannelListFragment channelListFragment;
            boolean z;
            EpgParser.EpgResult epgResult3;
            final String pendingEpgRefreshReason$app_release2;
            String str5;
            String epgUrl$app_release5;
            FragmentChannelListBinding fragmentChannelListBinding5;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i3 = this.label;
            try {
                try {
                    if (i3 == 0) {
                        ResultKt.throwOnFailure(obj);
                        this.label = 1;
                        objEnsureEpgUrlResolved = ChannelListFragmentEpgKt.ensureEpgUrlResolved(this.$this_startEpgFlow, this);
                        if (objEnsureEpgUrlResolved == coroutine_suspended) {
                        }
                        return coroutine_suspended;
                    }
                    if (i3 == 1) {
                        ResultKt.throwOnFailure(obj);
                        objEnsureEpgUrlResolved = obj;
                    } else {
                        if (i3 == 2) {
                            i = this.I$0;
                            jCurrentTimeMillis = this.J$0;
                            str = (String) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            objWithContext = obj;
                            xmlText = (String) objWithContext;
                            str3 = xmlText;
                            if (str3 != null || StringsKt.isBlank(str3)) {
                                j = jCurrentTimeMillis;
                                epgCache$app_release = this.$this_startEpgFlow.getEpgCache();
                                if (epgCache$app_release != null || (xmlText = epgCache$app_release.getXmlText()) == null) {
                                    xmlText = "";
                                }
                            } else {
                                this.$this_startEpgFlow.setLastEpgNetworkFetchAt$app_release(System.currentTimeMillis());
                                j = jCurrentTimeMillis;
                                this.$this_startEpgFlow.setEpgCache$app_release(new EpgCache(xmlText, System.currentTimeMillis()));
                            }
                            jCurrentTimeMillis = j;
                            if (StringsKt.isBlank(xmlText)) {
                                unit = Unit.INSTANCE;
                                this.$this_startEpgFlow.setEpgLoading$app_release(false);
                                pendingEpgRefreshReason$app_release = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                                this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                                str2 = pendingEpgRefreshReason$app_release;
                                if (str2 != null && !StringsKt.isBlank(str2) && (epgUrl$app_release4 = this.$this_startEpgFlow.getEpgUrl()) != null && !StringsKt.isBlank(epgUrl$app_release4) && this.$this_startEpgFlow.get_binding() != null && this.$this_startEpgFlow.isAdded() && (fragmentChannelListBinding4 = this.$this_startEpgFlow.get_binding()) != null && (recyclerView3 = fragmentChannelListBinding4.categoryRecyclerView) != null) {
                                    final ChannelListFragment channelListFragment2 = this.$this_startEpgFlow;
                                    runnable2 = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment2, pendingEpgRefreshReason$app_release);
                                        }
                                    };
                                    Boxing.boxBoolean(recyclerView3.post(runnable2));
                                }
                                return unit;
                            }
                            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                            this.J$0 = jCurrentTimeMillis;
                            this.I$0 = i;
                            this.label = 3;
                            objWithContext2 = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$result$1(xmlText, null), this);
                            if (objWithContext2 == coroutine_suspended) {
                                epgResult = (EpgParser.EpgResult) objWithContext2;
                                this.$this_startEpgFlow.setLastEpgResult$app_release(epgResult);
                                EpgDataStore.INSTANCE.putXmltvResult(epgResult);
                                Log.d("EPG", "epgNowNext size=" + epgResult.getNowNextByChannelId().size() + " displayNames=" + epgResult.getDisplayNameToChannelIdNormalized().size());
                                if (this.$this_startEpgFlow.getChannelEpgCache$app_release().isEmpty()) {
                                    i2 = 0;
                                } else {
                                    i2 = 0;
                                }
                                this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                                this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                                this.L$2 = epgResult;
                                this.J$0 = jCurrentTimeMillis;
                                this.I$0 = i;
                                this.I$1 = i2;
                                this.label = 4;
                                objWithContext3 = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1(this.$this_startEpgFlow, epgResult, null), this);
                                if (objWithContext3 != coroutine_suspended) {
                                    str4 = str;
                                    epgResult2 = epgResult;
                                    epgUpdateResult = (EpgUpdateResult) objWithContext3;
                                    main = Dispatchers.getMain();
                                    channelListFragment = this.$this_startEpgFlow;
                                    if (i2 != 0) {
                                    }
                                    this.L$0 = SpillingKt.nullOutSpilledVariable(str4);
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                                    this.L$2 = epgResult2;
                                    this.L$3 = SpillingKt.nullOutSpilledVariable(epgUpdateResult);
                                    this.J$0 = jCurrentTimeMillis;
                                    this.I$0 = i;
                                    this.I$1 = i2;
                                    this.label = 5;
                                    if (BuildersKt.withContext(main, new C01391(channelListFragment, epgUpdateResult, z, null), this) != coroutine_suspended) {
                                        epgResult3 = epgResult2;
                                    }
                                }
                            }
                            return coroutine_suspended;
                        }
                        if (i3 == 3) {
                            i = this.I$0;
                            long j2 = this.J$0;
                            String str6 = (String) this.L$1;
                            String str7 = (String) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            xmlText = str6;
                            str = str7;
                            jCurrentTimeMillis = j2;
                            objWithContext2 = obj;
                            epgResult = (EpgParser.EpgResult) objWithContext2;
                            this.$this_startEpgFlow.setLastEpgResult$app_release(epgResult);
                            EpgDataStore.INSTANCE.putXmltvResult(epgResult);
                            Log.d("EPG", "epgNowNext size=" + epgResult.getNowNextByChannelId().size() + " displayNames=" + epgResult.getDisplayNameToChannelIdNormalized().size());
                            if (this.$this_startEpgFlow.getChannelEpgCache$app_release().isEmpty() || !this.$this_startEpgFlow.getChannelEpgFullCache$app_release().isEmpty()) {
                                i2 = 0;
                            } else {
                                i2 = 1;
                            }
                            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                            this.L$2 = epgResult;
                            this.J$0 = jCurrentTimeMillis;
                            this.I$0 = i;
                            this.I$1 = i2;
                            this.label = 4;
                            objWithContext3 = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1(this.$this_startEpgFlow, epgResult, null), this);
                            if (objWithContext3 != coroutine_suspended) {
                                str4 = str;
                                epgResult2 = epgResult;
                                epgUpdateResult = (EpgUpdateResult) objWithContext3;
                                main = Dispatchers.getMain();
                                channelListFragment = this.$this_startEpgFlow;
                                if (i2 != 0) {
                                }
                                this.L$0 = SpillingKt.nullOutSpilledVariable(str4);
                                this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                                this.L$2 = epgResult2;
                                this.L$3 = SpillingKt.nullOutSpilledVariable(epgUpdateResult);
                                this.J$0 = jCurrentTimeMillis;
                                this.I$0 = i;
                                this.I$1 = i2;
                                this.label = 5;
                                if (BuildersKt.withContext(main, new C01391(channelListFragment, epgUpdateResult, z, null), this) != coroutine_suspended) {
                                    epgResult3 = epgResult2;
                                }
                            }
                            return coroutine_suspended;
                        }
                        if (i3 == 4) {
                            i2 = this.I$1;
                            i = this.I$0;
                            long j3 = this.J$0;
                            epgResult2 = (EpgParser.EpgResult) this.L$2;
                            xmlText = (String) this.L$1;
                            String str8 = (String) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            str4 = str8;
                            jCurrentTimeMillis = j3;
                            objWithContext3 = obj;
                            epgUpdateResult = (EpgUpdateResult) objWithContext3;
                            main = Dispatchers.getMain();
                            channelListFragment = this.$this_startEpgFlow;
                            z = i2 != 0;
                            this.L$0 = SpillingKt.nullOutSpilledVariable(str4);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                            this.L$2 = epgResult2;
                            this.L$3 = SpillingKt.nullOutSpilledVariable(epgUpdateResult);
                            this.J$0 = jCurrentTimeMillis;
                            this.I$0 = i;
                            this.I$1 = i2;
                            this.label = 5;
                            if (BuildersKt.withContext(main, new C01391(channelListFragment, epgUpdateResult, z, null), this) != coroutine_suspended) {
                                epgResult3 = epgResult2;
                            }
                            return coroutine_suspended;
                        }
                        if (i3 != 5) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        epgResult3 = (EpgParser.EpgResult) this.L$2;
                        ResultKt.throwOnFailure(obj);
                    }
                    ChannelListFragmentEpgKt.scheduleNextEpgRefresh(this.$this_startEpgFlow, epgResult3.getEarliestNowEndMillis());
                    this.$this_startEpgFlow.setEpgLoading$app_release(false);
                    pendingEpgRefreshReason$app_release2 = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                    this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                    str5 = pendingEpgRefreshReason$app_release2;
                    if (str5 != null && !StringsKt.isBlank(str5) && (epgUrl$app_release5 = this.$this_startEpgFlow.getEpgUrl()) != null && !StringsKt.isBlank(epgUrl$app_release5) && this.$this_startEpgFlow.get_binding() != null && this.$this_startEpgFlow.isAdded() && (fragmentChannelListBinding5 = this.$this_startEpgFlow.get_binding()) != null && (recyclerView2 = fragmentChannelListBinding5.categoryRecyclerView) != null) {
                        final ChannelListFragment channelListFragment3 = this.$this_startEpgFlow;
                        runnable = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment3, pendingEpgRefreshReason$app_release2);
                            }
                        };
                        Boxing.boxBoolean(recyclerView2.post(runnable));
                    }
                    return Unit.INSTANCE;
                    str = (String) objEnsureEpgUrlResolved;
                    Log.d("EPG", "resolved epgUrl=" + str);
                    String str9 = str;
                    if (str9 != null && !StringsKt.isBlank(str9)) {
                        EpgDataStore.INSTANCE.rememberProviderEpgUrl(this.$this_startEpgFlow.getContext(), this.$this_startEpgFlow.getProviderId(), str);
                        jCurrentTimeMillis = System.currentTimeMillis();
                        if (this.$this_startEpgFlow.getEpgCache() == null) {
                            i = 0;
                        } else {
                            EpgCache epgCache$app_release2 = this.$this_startEpgFlow.getEpgCache();
                            if (jCurrentTimeMillis - (epgCache$app_release2 != null ? epgCache$app_release2.getFetchedAt() : 0L) <= this.$this_startEpgFlow.getEpgCacheTtlMs()) {
                                i = 1;
                            } else {
                                i = 0;
                            }
                        }
                        boolean z2 = this.$forceNetwork;
                        if (z2 || i == 0) {
                            if (z2 || jCurrentTimeMillis - this.$this_startEpgFlow.getLastEpgNetworkFetchAt() >= this.$this_startEpgFlow.getEpgMinNetworkIntervalMs() || this.$this_startEpgFlow.getEpgCache() == null) {
                                this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                                this.J$0 = jCurrentTimeMillis;
                                this.I$0 = i;
                                this.label = 2;
                                objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1(str, this.$this_startEpgFlow, null), this);
                                if (objWithContext != coroutine_suspended) {
                                    xmlText = (String) objWithContext;
                                    str3 = xmlText;
                                    if (str3 != null) {
                                        j = jCurrentTimeMillis;
                                        epgCache$app_release = this.$this_startEpgFlow.getEpgCache();
                                        if (epgCache$app_release != null) {
                                            xmlText = "";
                                        } else {
                                            xmlText = "";
                                        }
                                    } else {
                                        j = jCurrentTimeMillis;
                                        epgCache$app_release = this.$this_startEpgFlow.getEpgCache();
                                        if (epgCache$app_release != null) {
                                            xmlText = "";
                                        } else {
                                            xmlText = "";
                                        }
                                    }
                                    jCurrentTimeMillis = j;
                                }
                            } else {
                                EpgCache epgCache$app_release3 = this.$this_startEpgFlow.getEpgCache();
                                Intrinsics.checkNotNull(epgCache$app_release3);
                                xmlText = epgCache$app_release3.getXmlText();
                            }
                            return coroutine_suspended;
                        }
                        EpgCache epgCache$app_release4 = this.$this_startEpgFlow.getEpgCache();
                        Intrinsics.checkNotNull(epgCache$app_release4);
                        xmlText = epgCache$app_release4.getXmlText();
                        if (StringsKt.isBlank(xmlText)) {
                            unit = Unit.INSTANCE;
                            this.$this_startEpgFlow.setEpgLoading$app_release(false);
                            pendingEpgRefreshReason$app_release = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                            this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                            str2 = pendingEpgRefreshReason$app_release;
                            if (str2 != null) {
                                final ChannelListFragment channelListFragment4 = this.$this_startEpgFlow;
                                runnable2 = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment4, pendingEpgRefreshReason$app_release);
                                    }
                                };
                            }
                            return unit;
                        }
                        this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                        this.J$0 = jCurrentTimeMillis;
                        this.I$0 = i;
                        this.label = 3;
                        objWithContext2 = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$result$1(xmlText, null), this);
                        if (objWithContext2 == coroutine_suspended) {
                            epgResult = (EpgParser.EpgResult) objWithContext2;
                            this.$this_startEpgFlow.setLastEpgResult$app_release(epgResult);
                            EpgDataStore.INSTANCE.putXmltvResult(epgResult);
                            Log.d("EPG", "epgNowNext size=" + epgResult.getNowNextByChannelId().size() + " displayNames=" + epgResult.getDisplayNameToChannelIdNormalized().size());
                            if (this.$this_startEpgFlow.getChannelEpgCache$app_release().isEmpty()) {
                                i2 = 0;
                            } else {
                                i2 = 0;
                            }
                            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                            this.L$2 = epgResult;
                            this.J$0 = jCurrentTimeMillis;
                            this.I$0 = i;
                            this.I$1 = i2;
                            this.label = 4;
                            objWithContext3 = BuildersKt.withContext(Dispatchers.getIO(), new ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1(this.$this_startEpgFlow, epgResult, null), this);
                            if (objWithContext3 != coroutine_suspended) {
                                str4 = str;
                                epgResult2 = epgResult;
                                epgUpdateResult = (EpgUpdateResult) objWithContext3;
                                main = Dispatchers.getMain();
                                channelListFragment = this.$this_startEpgFlow;
                                if (i2 != 0) {
                                }
                                this.L$0 = SpillingKt.nullOutSpilledVariable(str4);
                                this.L$1 = SpillingKt.nullOutSpilledVariable(xmlText);
                                this.L$2 = epgResult2;
                                this.L$3 = SpillingKt.nullOutSpilledVariable(epgUpdateResult);
                                this.J$0 = jCurrentTimeMillis;
                                this.I$0 = i;
                                this.I$1 = i2;
                                this.label = 5;
                                if (BuildersKt.withContext(main, new C01391(channelListFragment, epgUpdateResult, z, null), this) != coroutine_suspended) {
                                    epgResult3 = epgResult2;
                                    ChannelListFragmentEpgKt.scheduleNextEpgRefresh(this.$this_startEpgFlow, epgResult3.getEarliestNowEndMillis());
                                    this.$this_startEpgFlow.setEpgLoading$app_release(false);
                                    pendingEpgRefreshReason$app_release2 = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                                    this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                                    str5 = pendingEpgRefreshReason$app_release2;
                                    if (str5 != null) {
                                        final ChannelListFragment channelListFragment5 = this.$this_startEpgFlow;
                                        runnable = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                                            @Override // java.lang.Runnable
                                            public final void run() {
                                                ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment5, pendingEpgRefreshReason$app_release2);
                                            }
                                        };
                                        Boxing.boxBoolean(recyclerView2.post(runnable));
                                    }
                                    return Unit.INSTANCE;
                                }
                            }
                        }
                        return coroutine_suspended;
                    }
                    unit = Unit.INSTANCE;
                    this.$this_startEpgFlow.setEpgLoading$app_release(false);
                    final String pendingEpgRefreshReason$app_release3 = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                    this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                    String str10 = pendingEpgRefreshReason$app_release3;
                    if (str10 == null || StringsKt.isBlank(str10) || (epgUrl$app_release3 = this.$this_startEpgFlow.getEpgUrl()) == null || StringsKt.isBlank(epgUrl$app_release3) || this.$this_startEpgFlow.get_binding() == null || !this.$this_startEpgFlow.isAdded() || (fragmentChannelListBinding3 = this.$this_startEpgFlow.get_binding()) == null || (recyclerView3 = fragmentChannelListBinding3.categoryRecyclerView) == null) {
                        return unit;
                    }
                    final ChannelListFragment channelListFragment6 = this.$this_startEpgFlow;
                    runnable2 = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment6, pendingEpgRefreshReason$app_release3);
                        }
                    };
                    Boxing.boxBoolean(recyclerView3.post(runnable2));
                    return unit;
                } catch (Exception e) {
                    Log.e("EPG", "EPG akışı hatası: " + e.getMessage(), e);
                    this.$this_startEpgFlow.setEpgLoading$app_release(false);
                    final String pendingEpgRefreshReason$app_release4 = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                    this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                    String str11 = pendingEpgRefreshReason$app_release4;
                    if (str11 != null && !StringsKt.isBlank(str11) && (epgUrl$app_release2 = this.$this_startEpgFlow.getEpgUrl()) != null && !StringsKt.isBlank(epgUrl$app_release2) && this.$this_startEpgFlow.get_binding() != null && this.$this_startEpgFlow.isAdded() && (fragmentChannelListBinding2 = this.$this_startEpgFlow.get_binding()) != null && (recyclerView2 = fragmentChannelListBinding2.categoryRecyclerView) != null) {
                        final ChannelListFragment channelListFragment7 = this.$this_startEpgFlow;
                        runnable = new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment7, pendingEpgRefreshReason$app_release4);
                            }
                        };
                    }
                }
            } catch (Throwable th) {
                this.$this_startEpgFlow.setEpgLoading$app_release(false);
                final String pendingEpgRefreshReason$app_release5 = this.$this_startEpgFlow.getPendingEpgRefreshReason();
                this.$this_startEpgFlow.setPendingEpgRefreshReason$app_release(null);
                String str12 = pendingEpgRefreshReason$app_release5;
                if (str12 != null && !StringsKt.isBlank(str12) && (epgUrl$app_release = this.$this_startEpgFlow.getEpgUrl()) != null && !StringsKt.isBlank(epgUrl$app_release) && this.$this_startEpgFlow.get_binding() != null && this.$this_startEpgFlow.isAdded() && (fragmentChannelListBinding = this.$this_startEpgFlow.get_binding()) != null && (recyclerView = fragmentChannelListBinding.categoryRecyclerView) != null) {
                    final ChannelListFragment channelListFragment8 = this.$this_startEpgFlow;
                    Boxing.boxBoolean(recyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            ChannelListFragmentEpgKt.C05641.invokeSuspend$lambda$0(channelListFragment8, pendingEpgRefreshReason$app_release5);
                        }
                    }));
                }
                throw th;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$1", f = "ChannelListFragmentEpg.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01391 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
            final /* synthetic */ EpgUpdateResult $epgUpdates;
            final /* synthetic */ boolean $firstEpgPaint;
            final /* synthetic */ ChannelListFragment $this_startEpgFlow;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01391(ChannelListFragment channelListFragment, EpgUpdateResult epgUpdateResult, boolean z, Continuation<? super C01391> continuation) {
                super(2, continuation);
                this.$this_startEpgFlow = channelListFragment;
                this.$epgUpdates = epgUpdateResult;
                this.$firstEpgPaint = z;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01391(this.$this_startEpgFlow, this.$epgUpdates, this.$firstEpgPaint, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((C01391) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                RecyclerView recyclerView;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                ChannelListFragmentEpgKt.applyEpgUpdates(this.$this_startEpgFlow, this.$epgUpdates);
                FragmentChannelListBinding fragmentChannelListBinding = this.$this_startEpgFlow.get_binding();
                if (fragmentChannelListBinding == null || (recyclerView = fragmentChannelListBinding.categoryRecyclerView) == null) {
                    return null;
                }
                final boolean z = this.$firstEpgPaint;
                final EpgUpdateResult epgUpdateResult = this.$epgUpdates;
                final ChannelListFragment channelListFragment = this.$this_startEpgFlow;
                return Boxing.boxBoolean(recyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        ChannelListFragmentEpgKt.C05641.C01391.invokeSuspend$lambda$0(z, epgUpdateResult, channelListFragment);
                    }
                }));
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$0(boolean z, final EpgUpdateResult epgUpdateResult, final ChannelListFragment channelListFragment) {
                RecyclerView recyclerView;
                if (z && !epgUpdateResult.getChangedChannelIds().isEmpty()) {
                    ChannelListFragmentEpgKt.forceRefreshAllChannelAdapters(channelListFragment);
                    FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
                    if (fragmentChannelListBinding == null || (recyclerView = fragmentChannelListBinding.categoryRecyclerView) == null) {
                        return;
                    }
                    recyclerView.postDelayed(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            ChannelListFragmentEpgKt.C05641.C01391.invokeSuspend$lambda$0$0(channelListFragment, epgUpdateResult);
                        }
                    }, 180L);
                    return;
                }
                ChannelListFragmentEpgKt.refreshVisibleChannelAdaptersOptimized(channelListFragment, epgUpdateResult.getChangedChannelIds());
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$0$0(ChannelListFragment channelListFragment, EpgUpdateResult epgUpdateResult) {
                if (channelListFragment.get_binding() == null || !channelListFragment.isAdded()) {
                    return;
                }
                ChannelListFragmentEpgKt.refreshVisibleChannelAdaptersOptimized(channelListFragment, epgUpdateResult.getChangedChannelIds());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0(ChannelListFragment channelListFragment, String str) {
            if (channelListFragment.get_binding() == null || !channelListFragment.isAdded()) {
                return;
            }
            ChannelListFragmentEpgKt.startEpgFlow(channelListFragment, false, "queued_" + str);
        }
    }

    public static final void scheduleNextEpgRefresh(ChannelListFragment channelListFragment, Long l) {
        long jLongValue;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (!channelListFragment.isAdded() || channelListFragment.get_binding() == null) {
            return;
        }
        Job epgRefreshJob$app_release = channelListFragment.getEpgRefreshJob();
        if (epgRefreshJob$app_release != null) {
            Job.DefaultImpls.cancel$default(epgRefreshJob$app_release, (CancellationException) null, 1, (Object) null);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (l == null) {
            jLongValue = LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS;
        } else {
            jLongValue = l.longValue() <= jCurrentTimeMillis ? 30000L : 2000 + (l.longValue() - jCurrentTimeMillis);
        }
        long jCoerceAtMost = RangesKt.coerceAtMost(RangesKt.coerceAtLeast(jLongValue, 30000L), 300000L);
        Log.d("EPG", "Next refresh in " + (jCoerceAtMost / ((long) 1000)) + " seconds");
        LifecycleOwner viewLifecycleOwner = channelListFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        channelListFragment.setEpgRefreshJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(jCoerceAtMost, channelListFragment, null), 3, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentEpgKt$scheduleNextEpgRefresh$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$scheduleNextEpgRefresh$1", f = "ChannelListFragmentEpg.kt", i = {}, l = {130}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $delayMs;
        final /* synthetic */ ChannelListFragment $this_scheduleNextEpgRefresh;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(long j, ChannelListFragment channelListFragment, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$delayMs = j;
            this.$this_scheduleNextEpgRefresh = channelListFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$delayMs, this.$this_scheduleNextEpgRefresh, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (DelayKt.delay(this.$delayMs, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelListFragmentEpgKt.startEpgFlow(this.$this_scheduleNextEpgRefresh, false, "auto_refresh");
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentEpgKt$ensureEpgUrlResolved$2, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$ensureEpgUrlResolved$2", f = "ChannelListFragmentEpg.kt", i = {0, 0, 0, 1, 1, 1, 1}, l = {152, 162}, m = "invokeSuspend", n = {"mainActivity", "provider", "manualEpg", "mainActivity", "provider", "manualEpg", "headers"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ ChannelListFragment $this_ensureEpgUrlResolved;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(ChannelListFragment channelListFragment, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_ensureEpgUrlResolved = channelListFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$this_ensureEpgUrlResolved, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:56:0x00fd, code lost:
        
            if (r11 == r0) goto L73;
         */
        /* JADX WARN: Code restructure failed: missing block: B:72:0x0171, code lost:
        
            if (r11 == r0) goto L73;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                Method dump skipped, instruction units count: 522
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelListFragmentEpgKt.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final Object ensureEpgUrlResolved(ChannelListFragment channelListFragment, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(channelListFragment, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2", f = "ChannelListFragmentEpg.kt", i = {0, 0, 0, 0}, l = {203}, m = "invokeSuspend", n = {"source", "mainActivity", "headers", "isFile"}, s = {"L$0", "L$1", "L$2", "Z$0"}, v = 1)
    static final class C05632 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Provider.M3u8 $provider;
        final /* synthetic */ ChannelListFragment $this_resolveEpgUrlFromM3u;
        Object L$0;
        Object L$1;
        Object L$2;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05632(Provider.M3u8 m3u8, ChannelListFragment channelListFragment, Continuation<? super C05632> continuation) {
            super(2, continuation);
            this.$provider = m3u8;
            this.$this_resolveEpgUrlFromM3u = channelListFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05632(this.$provider, this.$this_resolveEpgUrlFromM3u, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((C05632) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:105:0x01fb A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x0217 A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:113:0x021e A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:116:0x022a A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:122:0x0246 A[Catch: Exception -> 0x024e, TRY_LEAVE, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:133:0x0140 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:137:0x01b3 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:139:0x0177 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:141:0x01df A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:144:0x0212 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:147:0x0241 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:59:0x0130 A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:71:0x017d A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:73:0x0183 A[Catch: Exception -> 0x024e, TRY_LEAVE, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:75:0x018e  */
        /* JADX WARN: Code duplicated, block: B:78:0x0193  */
        /* JADX WARN: Code duplicated, block: B:81:0x019a A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:82:0x01a5  */
        /* JADX WARN: Code duplicated, block: B:84:0x01a8  */
        /* JADX WARN: Code duplicated, block: B:85:0x01a9  */
        /* JADX WARN: Code duplicated, block: B:92:0x01c8 A[Catch: Exception -> 0x024e, TryCatch #0 {Exception -> 0x024e, blocks: (B:6:0x001b, B:50:0x0108, B:51:0x010a, B:53:0x010f, B:56:0x0117, B:57:0x012a, B:59:0x0130, B:63:0x0141, B:65:0x015c, B:68:0x0164, B:69:0x0177, B:71:0x017d, B:73:0x0183, B:79:0x0194, B:81:0x019a, B:86:0x01aa, B:88:0x01b3, B:89:0x01bb, B:90:0x01c2, B:92:0x01c8, B:96:0x01e0, B:98:0x01e4, B:102:0x01ee, B:103:0x01f5, B:105:0x01fb, B:109:0x0213, B:111:0x0217, B:113:0x021e, B:114:0x0224, B:116:0x022a, B:120:0x0242, B:122:0x0246, B:11:0x002b, B:13:0x0041, B:15:0x004a, B:17:0x005e, B:19:0x006b, B:21:0x0076, B:23:0x0081, B:28:0x0089, B:29:0x008c, B:20:0x006e, B:31:0x0090, B:32:0x009a, B:34:0x00a4, B:38:0x00ab, B:40:0x00be, B:41:0x00c3, B:43:0x00cf, B:44:0x00d4, B:46:0x00e0, B:47:0x00e5, B:22:0x0078, B:26:0x0087), top: B:128:0x000b, inners: #1, #2 }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String text$default;
            String str;
            Iterator it;
            Object next;
            String str2;
            String str3;
            Matcher matcher;
            ArrayList arrayList;
            Iterator it2;
            Object next2;
            Pair pair;
            Iterator it3;
            Object next3;
            Pair pair2;
            Iterator it4;
            Object next4;
            Pair pair3;
            String str4;
            String strGroup;
            String string;
            String str5;
            String strGroup2;
            String string2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    String source = this.$provider.getM3u8Provider().getSource();
                    boolean zIsFile = this.$provider.getM3u8Provider().isFile();
                    if (zIsFile) {
                        if (StringsKt.startsWith$default(source, "content://", false, 2, (Object) null)) {
                            InputStream inputStreamOpenInputStream = this.$this_resolveEpgUrlFromM3u.requireContext().getContentResolver().openInputStream(Uri.parse(source));
                            if (inputStreamOpenInputStream != null) {
                                Reader inputStreamReader = new InputStreamReader(inputStreamOpenInputStream, Charsets.UTF_8);
                                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                                try {
                                    text$default = TextStreamsKt.readText(bufferedReader);
                                    CloseableKt.closeFinally(bufferedReader, null);
                                } catch (Throwable th) {
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        CloseableKt.closeFinally(bufferedReader, th);
                                        throw th2;
                                    }
                                }
                            } else {
                                text$default = null;
                            }
                        } else {
                            text$default = FilesKt.readText$default(new File(source), null, 1, null);
                        }
                    } else {
                        FragmentActivity activity = this.$this_resolveEpgUrlFromM3u.getActivity();
                        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                        if (mainActivity == null) {
                            return null;
                        }
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        String userAgent = this.$provider.getM3u8Provider().getUserAgent();
                        if (userAgent != null) {
                            linkedHashMap.put("User-Agent", userAgent);
                        }
                        String referer = this.$provider.getM3u8Provider().getReferer();
                        if (referer != null) {
                            linkedHashMap.put(HttpHeaders.REFERER, referer);
                        }
                        String origin = this.$provider.getM3u8Provider().getOrigin();
                        if (origin != null) {
                            linkedHashMap.put(HttpHeaders.ORIGIN, origin);
                        }
                        this.L$0 = SpillingKt.nullOutSpilledVariable(source);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(mainActivity);
                        this.L$2 = SpillingKt.nullOutSpilledVariable(linkedHashMap);
                        this.Z$0 = zIsFile;
                        this.label = 1;
                        obj = MainActivityChannelFetchKt.executeCronetRequest(mainActivity, source, linkedHashMap, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    str = text$default;
                    if (str != null && !StringsKt.isBlank(str)) {
                        it = SequencesKt.map(StringsKt.lineSequence(text$default), new Function1() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2$$ExternalSyntheticLambda0
                            @Override // kotlin.jvm.functions.Function1
                            public final Object invoke(Object obj2) {
                                return ChannelListFragmentEpgKt.C05632.invokeSuspend$lambda$4((String) obj2);
                            }
                        }).iterator();
                        do {
                            if (it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!StringsKt.startsWith((String) next, "#EXTM3U", true));
                        str2 = (String) next;
                        Log.d("EPG", "m3u firstLine=" + str2);
                        str3 = str2;
                        if (str3 != null && !StringsKt.isBlank(str3)) {
                            matcher = Pattern.compile("(x-tvg-url|url-tvg|tvg-url)\\s*=\\s*\"([^\"]+)\"", 2).matcher(str2);
                            arrayList = new ArrayList();
                            while (matcher.find()) {
                                strGroup = matcher.group(1);
                                if (strGroup != null) {
                                    string = StringsKt.trim((CharSequence) strGroup).toString();
                                } else {
                                    string = null;
                                }
                                str5 = "";
                                if (string == null) {
                                    string = "";
                                }
                                strGroup2 = matcher.group(2);
                                if (strGroup2 != null) {
                                    string2 = StringsKt.trim((CharSequence) strGroup2).toString();
                                } else {
                                    string2 = null;
                                }
                                if (string2 == null) {
                                    str5 = string2;
                                }
                                if (!StringsKt.isBlank(str5)) {
                                    arrayList.add(TuplesKt.to(string, str5));
                                }
                            }
                            it2 = arrayList.iterator();
                            do {
                                if (it2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = it2.next();
                            } while (!StringsKt.equals((String) ((Pair) next2).getFirst(), "x-tvg-url", true));
                            pair = (Pair) next2;
                            if (pair != null && (str4 = (String) pair.getSecond()) != null) {
                                return str4;
                            }
                            it3 = arrayList.iterator();
                            do {
                                if (it3.hasNext()) {
                                    next3 = null;
                                    break;
                                }
                                next3 = it3.next();
                            } while (!StringsKt.equals((String) ((Pair) next3).getFirst(), "tvg-url", true));
                            pair2 = (Pair) next3;
                            if (pair2 != null) {
                                return (String) pair2.getSecond();
                            }
                            it4 = arrayList.iterator();
                            do {
                                if (it4.hasNext()) {
                                    next4 = null;
                                    break;
                                }
                                next4 = it4.next();
                            } while (!StringsKt.equals((String) ((Pair) next4).getFirst(), "url-tvg", true));
                            pair3 = (Pair) next4;
                            if (pair3 != null) {
                                return (String) pair3.getSecond();
                            }
                        }
                    }
                    return null;
                }
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                text$default = (String) obj;
                str = text$default;
                if (str != null) {
                    it = SequencesKt.map(StringsKt.lineSequence(text$default), new Function1() { // from class: com.gunes.tv.ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2$$ExternalSyntheticLambda0
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj2) {
                            return ChannelListFragmentEpgKt.C05632.invokeSuspend$lambda$4((String) obj2);
                        }
                    }).iterator();
                    do {
                        if (it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!StringsKt.startsWith((String) next, "#EXTM3U", true));
                    str2 = (String) next;
                    Log.d("EPG", "m3u firstLine=" + str2);
                    str3 = str2;
                    if (str3 != null) {
                        matcher = Pattern.compile("(x-tvg-url|url-tvg|tvg-url)\\s*=\\s*\"([^\"]+)\"", 2).matcher(str2);
                        arrayList = new ArrayList();
                        while (matcher.find()) {
                            strGroup = matcher.group(1);
                            if (strGroup != null) {
                                string = StringsKt.trim((CharSequence) strGroup).toString();
                            } else {
                                string = null;
                            }
                            str5 = "";
                            if (string == null) {
                                string = "";
                            }
                            strGroup2 = matcher.group(2);
                            if (strGroup2 != null) {
                                string2 = StringsKt.trim((CharSequence) strGroup2).toString();
                            } else {
                                string2 = null;
                            }
                            if (string2 == null) {
                                str5 = string2;
                            }
                            if (!StringsKt.isBlank(str5)) {
                                arrayList.add(TuplesKt.to(string, str5));
                            }
                        }
                        it2 = arrayList.iterator();
                        do {
                            if (it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                        } while (!StringsKt.equals((String) ((Pair) next2).getFirst(), "x-tvg-url", true));
                        pair = (Pair) next2;
                        if (pair != null) {
                            return str4;
                        }
                        it3 = arrayList.iterator();
                        do {
                            if (it3.hasNext()) {
                                next3 = null;
                                break;
                            }
                            next3 = it3.next();
                        } while (!StringsKt.equals((String) ((Pair) next3).getFirst(), "tvg-url", true));
                        pair2 = (Pair) next3;
                        if (pair2 != null) {
                            return (String) pair2.getSecond();
                        }
                        it4 = arrayList.iterator();
                        do {
                            if (it4.hasNext()) {
                                next4 = null;
                                break;
                            }
                            next4 = it4.next();
                        } while (!StringsKt.equals((String) ((Pair) next4).getFirst(), "url-tvg", true));
                        pair3 = (Pair) next4;
                        if (pair3 != null) {
                            return (String) pair3.getSecond();
                        }
                    }
                }
                return null;
            } catch (Exception e) {
                Log.e("EPG", "EPG URL çözme hatası: " + e.getMessage(), e);
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final String invokeSuspend$lambda$4(String str) {
            return StringsKt.trim((CharSequence) str).toString();
        }
    }

    public static final Object resolveEpgUrlFromM3u(ChannelListFragment channelListFragment, Provider.M3u8 m3u8, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05632(m3u8, channelListFragment, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0058  */
    /* JADX WARN: Code duplicated, block: B:42:0x0100  */
    public static final EpgUpdateResult calculateEpgUpdates(ChannelListFragment channelListFragment, EpgParser.EpgResult result) {
        Object next;
        String str;
        Sequence<String> sequenceLineSequence;
        CharSequence charSequence;
        String str2;
        String nowNextOptimized;
        List<EpgParser.ProgramSlot> list;
        List<EpgParser.ProgramSlot> list2;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(result, "result");
        Map<String, String> displayNameToChannelIdNormalized = result.getDisplayNameToChannelIdNormalized();
        List<Map.Entry> list3 = CollectionsKt.toList(displayNameToChannelIdNormalized.entrySet());
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        HashSet hashSet = new HashSet();
        int i = 0;
        for (Channel channel : channelListFragment.getAllChannels$app_release()) {
            String tvgId = channel.getTvgId();
            if (tvgId == null) {
                tvgId = channel.getId();
            } else {
                if (StringsKt.isBlank(tvgId)) {
                    tvgId = null;
                }
                if (tvgId == null) {
                    tvgId = channel.getId();
                }
            }
            EpgParser.NowNext nowNext = result.getNowNextByChannelId().get(tvgId);
            if (nowNext != null) {
                nowNextOptimized = formatNowNextOptimized(channelListFragment, nowNext);
                i++;
                str2 = tvgId;
            } else {
                String strNormalizeForMatch = channelListFragment.getNormalizedChannelNames$app_release().get(channel.getId());
                if (strNormalizeForMatch == null) {
                    strNormalizeForMatch = normalizeForMatch(channelListFragment, channel.getName());
                }
                str2 = displayNameToChannelIdNormalized.get(strNormalizeForMatch);
                String str3 = str2;
                if (str3 != null && !StringsKt.isBlank(str3)) {
                    EpgParser.NowNext nowNext2 = result.getNowNextByChannelId().get(str2);
                    if (nowNext2 != null) {
                        nowNextOptimized = formatNowNextOptimized(channelListFragment, nowNext2);
                        i++;
                    } else {
                        nowNextOptimized = null;
                        str2 = null;
                    }
                } else {
                    double d = 0.0d;
                    String str4 = null;
                    for (Map.Entry entry : list3) {
                        double dSimilarityDice = similarityDice(channelListFragment, strNormalizeForMatch, (String) entry.getKey());
                        if (dSimilarityDice > d) {
                            str4 = (String) entry.getValue();
                            d = dSimilarityDice;
                        }
                    }
                    if (str4 == null || d < 0.72d) {
                        nowNextOptimized = null;
                    } else {
                        EpgParser.NowNext nowNext3 = result.getNowNextByChannelId().get(str4);
                        nowNextOptimized = nowNext3 != null ? formatNowNextOptimized(channelListFragment, nowNext3) : null;
                        if (nowNextOptimized != null) {
                            i++;
                            str2 = str4;
                        }
                    }
                    str2 = null;
                }
            }
            if (str2 != null || (list2 = result.getScheduleByChannelId().get(tvgId)) == null || !(!list2.isEmpty())) {
                tvgId = str2;
            }
            if (tvgId == null) {
                String strNormalizeForMatch2 = channelListFragment.getNormalizedChannelNames$app_release().get(channel.getId());
                if (strNormalizeForMatch2 == null) {
                    strNormalizeForMatch2 = normalizeForMatch(channelListFragment, channel.getName());
                }
                String str5 = displayNameToChannelIdNormalized.get(strNormalizeForMatch2);
                String str6 = str5;
                if (str6 != null && !StringsKt.isBlank(str6) && (list = result.getScheduleByChannelId().get(str5)) != null && (!list.isEmpty())) {
                    tvgId = str5;
                }
            }
            List<EpgParser.ProgramSlot> list4 = tvgId != null ? result.getScheduleByChannelId().get(tvgId) : null;
            List<EpgParser.ProgramSlot> list5 = list4;
            if (list5 != null && !list5.isEmpty()) {
                EpgDataStore.INSTANCE.putChannelEpg(channel, list4);
            }
            String fullScheduleOptimized = formatFullScheduleOptimized(channelListFragment, list4, System.currentTimeMillis());
            String str7 = channelListFragment.getChannelEpgCache$app_release().get(channel.getId());
            String str8 = channelListFragment.getChannelEpgFullCache$app_release().get(channel.getId());
            boolean zAreEqual = Intrinsics.areEqual(nowNextOptimized, str7);
            boolean zAreEqual2 = Intrinsics.areEqual(fullScheduleOptimized, str8);
            if (!zAreEqual) {
                linkedHashMap.put(channel.getId(), nowNextOptimized);
                channelListFragment.getChannelEpgCache$app_release().put(channel.getId(), nowNextOptimized);
            }
            if (!zAreEqual2) {
                linkedHashMap2.put(channel.getId(), fullScheduleOptimized);
                channelListFragment.getChannelEpgFullCache$app_release().put(channel.getId(), fullScheduleOptimized);
            }
            if (!zAreEqual || !zAreEqual2) {
                hashSet.add(channel.getId());
            }
        }
        Iterator<T> it = channelListFragment.getAllChannels$app_release().iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            Channel channel2 = (Channel) next;
            CharSequence charSequence2 = (CharSequence) linkedHashMap.get(channel2.getId());
            if ((charSequence2 != null && !StringsKt.isBlank(charSequence2)) || ((charSequence = (CharSequence) linkedHashMap2.get(channel2.getId())) != null && !StringsKt.isBlank(charSequence))) {
                break;
            }
        }
        Channel channel3 = (Channel) next;
        if (channel3 != null) {
            String str9 = (String) linkedHashMap.get(channel3.getId());
            String str10 = (String) linkedHashMap2.get(channel3.getId());
            str = channel3.getName() + " -> summary=" + str9 + " full=" + ((str10 == null || (sequenceLineSequence = StringsKt.lineSequence(str10)) == null) ? null : (String) SequencesKt.firstOrNull(sequenceLineSequence));
        } else {
            str = null;
        }
        Log.d("EPG", "matched channels=" + i + " / " + channelListFragment.getAllChannels$app_release().size() + " changed=" + hashSet.size() + " sample=" + str);
        return new EpgUpdateResult(linkedHashMap, linkedHashMap2, hashSet, i);
    }

    public static final void applyEpgUpdates(ChannelListFragment channelListFragment, EpgUpdateResult epgUpdateResult) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(epgUpdateResult, "epgUpdateResult");
        for (Map.Entry<String, String> entry : epgUpdateResult.getSummaryUpdates().entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            for (Channel channel : channelListFragment.getAllChannels$app_release()) {
                if (Intrinsics.areEqual(channel.getId(), key)) {
                    channel.setCurrentEpg(value);
                }
            }
        }
        for (Map.Entry<String, String> entry2 : epgUpdateResult.getFullUpdates().entrySet()) {
            String key2 = entry2.getKey();
            String value2 = entry2.getValue();
            for (Channel channel2 : channelListFragment.getAllChannels$app_release()) {
                if (Intrinsics.areEqual(channel2.getId(), key2)) {
                    channel2.setCurrentEpgFull(value2);
                }
            }
        }
    }

    public static final String formatNowNextOptimized(ChannelListFragment channelListFragment, EpgParser.NowNext nn) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(nn, "nn");
        String nowTitle = nn.getNowTitle();
        String string = nowTitle != null ? StringsKt.trim((CharSequence) nowTitle).toString() : null;
        if (string == null) {
            string = "";
        }
        String nextTitle = nn.getNextTitle();
        String string2 = nextTitle != null ? StringsKt.trim((CharSequence) nextTitle).toString() : null;
        String str = string2 != null ? string2 : "";
        String str2 = string;
        if (str2.length() > 0 && str.length() > 0) {
            String str3 = string + "|" + str;
            HashMap<String, String> epgStringPool$app_release = channelListFragment.getEpgStringPool$app_release();
            String string3 = epgStringPool$app_release.get(str3);
            if (string3 == null) {
                StringBuilder sb = new StringBuilder(string.length() + str.length() + 10);
                sb.append("▶ ");
                sb.append(string);
                sb.append("\n⏭ ");
                sb.append(str);
                string3 = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
                epgStringPool$app_release.put(str3, string3);
            }
            return string3;
        }
        if (str2.length() <= 0) {
            if (str.length() <= 0) {
                return null;
            }
            HashMap<String, String> epgStringPool$app_release2 = channelListFragment.getEpgStringPool$app_release();
            String str4 = "next:" + str;
            String str5 = epgStringPool$app_release2.get(str4);
            if (str5 == null) {
                str5 = "⏭ " + str;
                epgStringPool$app_release2.put(str4, str5);
            }
            return str5;
        }
        HashMap<String, String> epgStringPool$app_release3 = channelListFragment.getEpgStringPool$app_release();
        String str6 = "now:" + string;
        String str7 = epgStringPool$app_release3.get(str6);
        if (str7 == null) {
            str7 = "▶ " + string;
            epgStringPool$app_release3.put(str6, str7);
        }
        return str7;
    }

    public static final String formatFullScheduleOptimized(ChannelListFragment channelListFragment, List<EpgParser.ProgramSlot> list, long j) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        return EpgDataStore.INSTANCE.formatFullScheduleFromSlots(list, j);
    }

    public static final String normalizeForMatch(ChannelListFragment channelListFragment, String str) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return "";
        }
        String lowerCase = str.toLowerCase(new Locale("tr", "TR"));
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return new Regex("[^a-z0-9]+").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, (char) 305, 'i', false, 4, (Object) null), (char) 304, 'i', false, 4, (Object) null), (char) 351, 's', false, 4, (Object) null), (char) 350, 's', false, 4, (Object) null), (char) 287, 'g', false, 4, (Object) null), (char) 286, 'g', false, 4, (Object) null), (char) 252, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 220, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 246, 'o', false, 4, (Object) null), (char) 214, 'o', false, 4, (Object) null), (char) 231, 'c', false, 4, (Object) null), (char) 199, 'c', false, 4, (Object) null), "");
    }

    public static final double similarityDice(ChannelListFragment channelListFragment, String a, String b) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(a, "a");
        Intrinsics.checkNotNullParameter(b, "b");
        if (!StringsKt.isBlank(a) && !StringsKt.isBlank(b)) {
            if (Intrinsics.areEqual(a, b)) {
                return 1.0d;
            }
            if (a.length() < 2 || b.length() < 2) {
                if (Intrinsics.areEqual(a, b)) {
                    return 1.0d;
                }
            } else {
                Map<String, Integer> mapSimilarityDice$bigrams = similarityDice$bigrams(a);
                Map<String, Integer> mapSimilarityDice$bigrams2 = similarityDice$bigrams(b);
                int iMin = 0;
                for (Map.Entry<String, Integer> entry : mapSimilarityDice$bigrams.entrySet()) {
                    String key = entry.getKey();
                    int iIntValue = entry.getValue().intValue();
                    Integer num = mapSimilarityDice$bigrams2.get(key);
                    iMin += Math.min(iIntValue, num != null ? num.intValue() : 0);
                }
                return (((double) iMin) * 2.0d) / ((double) ((a.length() - 1) + (b.length() - 1)));
            }
        }
        return FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
    }

    private static final Map<String, Integer> similarityDice$bigrams(String str) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int length = str.length() - 1;
        for (int i = 0; i < length; i++) {
            String strSubstring = str.substring(i, i + 2);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            Integer num = (Integer) linkedHashMap.get(strSubstring);
            linkedHashMap.put(strSubstring, Integer.valueOf((num != null ? num.intValue() : 0) + 1));
        }
        return linkedHashMap;
    }

    public static final void forceRefreshAllChannelAdapters(ChannelListFragment channelListFragment) {
        ItemCategoryBinding binding;
        RecyclerView recyclerView;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (channelListFragment.get_binding() == null) {
            return;
        }
        if (channelListFragment.getIsGridMode()) {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            if (gridChannelAdapter$app_release != null) {
                gridChannelAdapter$app_release.notifyDataSetChanged();
                return;
            }
            return;
        }
        RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null) {
            if (channelListFragment.isCategoryAdapterInitialized$app_release()) {
                channelListFragment.getCategoryAdapter$app_release().notifyDataSetChanged();
                return;
            }
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1) {
            if (channelListFragment.isCategoryAdapterInitialized$app_release()) {
                channelListFragment.getCategoryAdapter$app_release().notifyDataSetChanged();
            }
        } else {
            if (iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
                return;
            }
            while (true) {
                RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
                CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
                RecyclerView.Adapter adapter = (categoryViewHolder == null || (binding = categoryViewHolder.getBinding()) == null || (recyclerView = binding.channelRecyclerView) == null) ? null : recyclerView.getAdapter();
                ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
                if (channelAdapter != null) {
                    channelAdapter.notifyDataSetChanged();
                }
                if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                    return;
                } else {
                    iFindFirstVisibleItemPosition++;
                }
            }
        }
    }

    public static final void refreshVisibleChannelAdaptersOptimized(ChannelListFragment channelListFragment, Set<String> changedChannelIds) {
        ItemCategoryBinding binding;
        RecyclerView recyclerView;
        RecyclerView.Adapter adapter;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(changedChannelIds, "changedChannelIds");
        if (channelListFragment.get_binding() == null || changedChannelIds.isEmpty()) {
            return;
        }
        if (channelListFragment.getIsGridMode()) {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            if (gridChannelAdapter$app_release != null) {
                int itemCount = gridChannelAdapter$app_release.getItemCount();
                for (int i = 0; i < itemCount; i++) {
                    Channel channel = (Channel) CollectionsKt.getOrNull(gridChannelAdapter$app_release.getChannels$app_release(), i);
                    if (channel != null && changedChannelIds.contains(channel.getId())) {
                        gridChannelAdapter$app_release.notifyItemChanged(i, "PAYLOAD_EPG_UPDATE");
                    }
                }
                return;
            }
            return;
        }
        RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null) {
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1) {
            forceRefreshAllChannelAdapters(channelListFragment);
            return;
        }
        if (iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
            return;
        }
        while (true) {
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
            CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (categoryViewHolder != null && (binding = categoryViewHolder.getBinding()) != null && (recyclerView = binding.channelRecyclerView) != null && (adapter = recyclerView.getAdapter()) != null && (adapter instanceof ChannelAdapter)) {
                ChannelAdapter channelAdapter = (ChannelAdapter) adapter;
                int itemCount2 = channelAdapter.getItemCount();
                for (int i2 = 0; i2 < itemCount2; i2++) {
                    Channel channel2 = (Channel) CollectionsKt.getOrNull(channelAdapter.getChannels$app_release(), i2);
                    if (channel2 != null && changedChannelIds.contains(channel2.getId())) {
                        channelAdapter.notifyItemChanged(i2, "PAYLOAD_EPG_UPDATE");
                    }
                }
            }
            if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                return;
            } else {
                iFindFirstVisibleItemPosition++;
            }
        }
    }
}
