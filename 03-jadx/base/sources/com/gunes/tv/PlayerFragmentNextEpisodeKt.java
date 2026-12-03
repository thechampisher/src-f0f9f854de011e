package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.container.MdtaMetadataEntry;
import androidx.media3.ui.PlayerView;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: PlayerFragmentNextEpisode.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000H\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u000e\n\u0002\u0010\u000e\n\u0002\b\t\u001a\u001c\u0010\u0005\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0000\u001a2\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\r*\u00020\u00072\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0082@¢\u0006\u0002\u0010\u0011\u001a\u0014\u0010\u0012\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u0014H\u0000\u001a\f\u0010\u0015\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\f\u0010\u0016\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\f\u0010\u0017\u001a\u00020\u0014*\u00020\u0007H\u0000\u001a\f\u0010\u0018\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\f\u0010\u0019\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\f\u0010\u001a\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\f\u0010\u001b\u001a\u00020\u0006*\u00020\u0007H\u0002\u001a\u000e\u0010\u001c\u001a\u0004\u0018\u00010\u000e*\u00020\u0007H\u0002\u001a\u0014\u0010\u001d\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u000eH\u0002\u001a\u0014\u0010\u001f\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u000eH\u0002\u001a\f\u0010 \u001a\u00020\u0006*\u00020\u0007H\u0002\u001a\"\u0010!\u001a\u00020\u00142\b\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u00012\u0006\u0010%\u001a\u00020\u0001H\u0002\u001a\u0014\u0010&\u001a\u00020#*\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u000eH\u0002\u001a\u0014\u0010'\u001a\u00020\u0001*\u00020\u00072\u0006\u0010(\u001a\u00020#H\u0002\u001a\u0014\u0010)\u001a\u00020\u0006*\u00020\u00072\u0006\u0010*\u001a\u00020\u0014H\u0002\u001a\f\u0010+\u001a\u00020\u0006*\u00020\u0007H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000¨\u0006,"}, d2 = {"NEXT_EPISODE_COUNTDOWN_SECONDS", "", "NEXT_EPISODE_PREVIEW_THRESHOLD_MS", "", "NEXT_EPISODE_PREVIEW_REFRESH_MS", "preloadEpisodeNavigationIfNeeded", "", "Lcom/gunes/tv/PlayerFragment;", "vodItem", "Lcom/gunes/tv/VodItem;", "vodSource", "Lcom/gunes/tv/VodSource;", "loadEpisodeNavigation", "", "Lcom/gunes/tv/EpisodeNavItem;", "hostActivity", "Lcom/gunes/tv/MainActivity;", "(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "maybeHandleEpisodeCompletion", "forceEndedState", "", "playPendingNextEpisode", "cancelNextEpisodeCountdown", "isNextEpisodeOverlayVisible", "startNextEpisodePreviewMonitor", "stopNextEpisodePreviewMonitor", "hideNextEpisodePreviewOverlay", "refreshNextEpisodePreview", "findUpcomingEpisodeForCurrentPlayback", "showNextEpisodePreviewOverlay", "nextEpisode", "showNextEpisodeCountdownOverlay", "updateNextEpisodeCountdownText", "isRedundantEpisodeTitle", "rawTitle", "", "seasonNumber", "episodeNumber", "buildNextEpisodeLabel", "findCurrentEpisodeIndex", "currentEpisodeId", "focusNextEpisodePrimaryAction", "force", "restorePlaybackFocusAfterNextEpisodeOverlay", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentNextEpisodeKt {
    private static final int NEXT_EPISODE_COUNTDOWN_SECONDS = 5;
    private static final long NEXT_EPISODE_PREVIEW_REFRESH_MS = 1000;
    private static final long NEXT_EPISODE_PREVIEW_THRESHOLD_MS = 300000;

    /* JADX INFO: compiled from: PlayerFragmentNextEpisode.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[VodSource.SourceType.values().length];
            try {
                iArr[VodSource.SourceType.DIZIPAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[VodSource.SourceType.MAC.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[VodSource.SourceType.M3U8.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentNextEpisodeKt$loadEpisodeNavigation$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentNextEpisode.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentNextEpisodeKt", f = "PlayerFragmentNextEpisode.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3}, l = {71, 74, 76, MdtaMetadataEntry.TYPE_INDICATOR_UNSIGNED_INT64}, m = "loadEpisodeNavigation", n = {"$this$loadEpisodeNavigation", "hostActivity", "vodItem", "vodSource", "$this$loadEpisodeNavigation", "hostActivity", "vodItem", "vodSource", "macOriginalId", "$this$loadEpisodeNavigation", "hostActivity", "vodItem", "vodSource", "$this$loadEpisodeNavigation", "hostActivity", "vodItem", "vodSource"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PlayerFragmentNextEpisodeKt.loadEpisodeNavigation(null, null, null, null, this);
        }
    }

    public static final void preloadEpisodeNavigationIfNeeded(PlayerFragment playerFragment, VodItem vodItem, VodSource vodSource) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        Intrinsics.checkNotNullParameter(vodSource, "vodSource");
        if (!playerFragment.hasVodPlaybackContext$app_release()) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode preload skipped: VOD context missing");
            return;
        }
        String vodStreamId = playerFragment.getVodStreamId();
        if (vodStreamId == null) {
            vodStreamId = "";
        }
        if (VodStreamIdsKt.extractEpisodeId(vodStreamId) == null) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode preload skipped: playback is not an episode");
            return;
        }
        if (!Intrinsics.areEqual(vodItem.getType(), "series")) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode preload skipped: item is not a series");
            return;
        }
        if (!playerFragment.getEpisodeNavigation$app_release().isEmpty() || playerFragment.getEpisodeNavigationLoadStarted()) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode preload skipped: navSize=" + playerFragment.getEpisodeNavigation$app_release().size() + ", loading=" + playerFragment.getEpisodeNavigationLoadStarted());
            return;
        }
        FragmentActivity activity = playerFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        playerFragment.setEpisodeNavigationLoadStarted$app_release(true);
        Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode preload started for " + vodItem.getName());
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), Dispatchers.getIO(), null, new C06481(playerFragment, mainActivity, vodItem, vodSource, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentNextEpisode.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1", f = "PlayerFragmentNextEpisode.kt", i = {1}, l = {47, 48}, m = "invokeSuspend", n = {"loadedNavigation"}, s = {"L$0"}, v = 1)
    static final class C06481 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $hostActivity;
        final /* synthetic */ PlayerFragment $this_preloadEpisodeNavigationIfNeeded;
        final /* synthetic */ VodItem $vodItem;
        final /* synthetic */ VodSource $vodSource;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06481(PlayerFragment playerFragment, MainActivity mainActivity, VodItem vodItem, VodSource vodSource, Continuation<? super C06481> continuation) {
            super(2, continuation);
            this.$this_preloadEpisodeNavigationIfNeeded = playerFragment;
            this.$hostActivity = mainActivity;
            this.$vodItem = vodItem;
            this.$vodSource = vodSource;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06481(this.$this_preloadEpisodeNavigationIfNeeded, this.$hostActivity, this.$vodItem, this.$vodSource, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06481) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x005a, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentNextEpisodeKt.C06481.C01521(r7.$this_preloadEpisodeNavigationIfNeeded, r8, null), r7) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r7.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L22
                if (r1 == r3) goto L1e
                if (r1 != r2) goto L16
                java.lang.Object r0 = r7.L$0
                java.util.List r0 = (java.util.List) r0
                kotlin.ResultKt.throwOnFailure(r8)
                goto L5d
            L16:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L1e:
                kotlin.ResultKt.throwOnFailure(r8)
                goto L39
            L22:
                kotlin.ResultKt.throwOnFailure(r8)
                com.gunes.tv.PlayerFragment r8 = r7.$this_preloadEpisodeNavigationIfNeeded
                com.gunes.tv.MainActivity r1 = r7.$hostActivity
                com.gunes.tv.VodItem r4 = r7.$vodItem
                com.gunes.tv.VodSource r5 = r7.$vodSource
                r6 = r7
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r7.label = r3
                java.lang.Object r8 = com.gunes.tv.PlayerFragmentNextEpisodeKt.access$loadEpisodeNavigation(r8, r1, r4, r5, r6)
                if (r8 != r0) goto L39
                goto L5c
            L39:
                java.util.List r8 = (java.util.List) r8
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1 r3 = new com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1
                com.gunes.tv.PlayerFragment r4 = r7.$this_preloadEpisodeNavigationIfNeeded
                r5 = 0
                r3.<init>(r4, r8, r5)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r4 = r7
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r8)
                r7.L$0 = r8
                r7.label = r2
                java.lang.Object r8 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
                if (r8 != r0) goto L5d
            L5c:
                return r0
            L5d:
                kotlin.Unit r8 = kotlin.Unit.INSTANCE
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentNextEpisodeKt.C06481.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentNextEpisode.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentNextEpisodeKt$preloadEpisodeNavigationIfNeeded$1$1", f = "PlayerFragmentNextEpisode.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01521 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<EpisodeNavItem> $loadedNavigation;
            final /* synthetic */ PlayerFragment $this_preloadEpisodeNavigationIfNeeded;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01521(PlayerFragment playerFragment, List<EpisodeNavItem> list, Continuation<? super C01521> continuation) {
                super(2, continuation);
                this.$this_preloadEpisodeNavigationIfNeeded = playerFragment;
                this.$loadedNavigation = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01521(this.$this_preloadEpisodeNavigationIfNeeded, this.$loadedNavigation, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01521) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$this_preloadEpisodeNavigationIfNeeded.setEpisodeNavigationLoadStarted$app_release(false);
                if (!this.$this_preloadEpisodeNavigationIfNeeded.isAdded() || this.$this_preloadEpisodeNavigationIfNeeded.getView() == null) {
                    return Unit.INSTANCE;
                }
                List<EpisodeNavItem> list = this.$loadedNavigation;
                if (list == null || list.isEmpty()) {
                    Log.w(this.$this_preloadEpisodeNavigationIfNeeded.getTAG_PLAYER(), "NextEpisode preload finished empty");
                    return Unit.INSTANCE;
                }
                this.$this_preloadEpisodeNavigationIfNeeded.setEpisodeNavigation$app_release(this.$loadedNavigation);
                Log.d(this.$this_preloadEpisodeNavigationIfNeeded.getTAG_PLAYER(), "NextEpisode preload finished with " + this.$loadedNavigation.size() + " items");
                if (this.$this_preloadEpisodeNavigationIfNeeded.getPlayer$app_release().getPlaybackState() == 4) {
                    PlayerFragmentNextEpisodeKt.maybeHandleEpisodeCompletion(this.$this_preloadEpisodeNavigationIfNeeded, true);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00cf, code lost:
    
        if (r13 == r0) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0102, code lost:
    
        if (r13 == r0) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x013d, code lost:
    
        if (r13 == r0) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0167, code lost:
    
        if (r13 == r0) goto L40;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object loadEpisodeNavigation(com.gunes.tv.PlayerFragment r9, com.gunes.tv.MainActivity r10, com.gunes.tv.VodItem r11, com.gunes.tv.VodSource r12, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.EpisodeNavItem>> r13) {
        /*
            Method dump skipped, instruction units count: 488
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentNextEpisodeKt.loadEpisodeNavigation(com.gunes.tv.PlayerFragment, com.gunes.tv.MainActivity, com.gunes.tv.VodItem, com.gunes.tv.VodSource, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static final void maybeHandleEpisodeCompletion(PlayerFragment playerFragment, boolean z) {
        String strExtractEpisodeId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.hasVodPlaybackContext$app_release()) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode skipped: no VOD context");
            return;
        }
        String vodStreamId = playerFragment.getVodStreamId();
        if (vodStreamId == null || (strExtractEpisodeId = VodStreamIdsKt.extractEpisodeId(vodStreamId)) == null) {
            return;
        }
        if (Intrinsics.areEqual(playerFragment.getHandledEpisodeCompletionStreamId(), vodStreamId)) {
            Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode skipped: completion already handled for " + vodStreamId);
            return;
        }
        if (!z) {
            if (!playerFragment.isPlayerInitialized$app_release()) {
                return;
            }
            long duration = playerFragment.getPlayer$app_release().getDuration();
            if (duration <= 0 || duration == -9223372036854775807L) {
                Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode skipped: unknown duration");
                return;
            }
            long currentPosition = playerFragment.getPlayer$app_release().getCurrentPosition();
            long jMax = Math.max(1500L, duration / ((long) 100));
            if (currentPosition < duration - jMax) {
                Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode skipped: not near end yet pos=" + currentPosition + " duration=" + duration + " threshold=" + jMax);
                return;
            }
        }
        Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode completion check: mode=" + playerFragment.getPlaybackMode() + " stream=" + vodStreamId + " episodeId=" + strExtractEpisodeId + " navSize=" + playerFragment.getEpisodeNavigation$app_release().size() + " force=" + z);
        if (playerFragment.getEpisodeNavigation$app_release().isEmpty()) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            VodSource currentVodSource = playerFragment.getCurrentVodSource();
            if (currentVodItem != null && currentVodSource != null) {
                Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode nav empty, retrying preload");
                preloadEpisodeNavigationIfNeeded(playerFragment, currentVodItem, currentVodSource);
                return;
            } else {
                Log.w(playerFragment.getTAG_PLAYER(), "NextEpisode nav empty and VOD item/source unavailable");
                return;
            }
        }
        int iFindCurrentEpisodeIndex = findCurrentEpisodeIndex(playerFragment, strExtractEpisodeId);
        if (iFindCurrentEpisodeIndex == -1) {
            Log.w(playerFragment.getTAG_PLAYER(), "NextEpisode could not match current episode. currentId=" + strExtractEpisodeId + " episodeNo=" + playerFragment.getVodEpisodeNumber() + " title=" + playerFragment.getVodEpisodeTitle());
            return;
        }
        EpisodeNavItem episodeNavItem = (EpisodeNavItem) CollectionsKt.getOrNull(playerFragment.getEpisodeNavigation$app_release(), iFindCurrentEpisodeIndex + 1);
        if (episodeNavItem == null) {
            return;
        }
        EpisodeNavItem pendingNextEpisode = playerFragment.getPendingNextEpisode();
        if (Intrinsics.areEqual(pendingNextEpisode != null ? pendingNextEpisode.getId() : null, episodeNavItem.getId()) && playerFragment.getNextEpisodeCountdownRunnable() != null && isNextEpisodeOverlayVisible(playerFragment)) {
            return;
        }
        playerFragment.setHandledEpisodeCompletionStreamId$app_release(vodStreamId);
        Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode matched index=" + iFindCurrentEpisodeIndex + " -> next=" + episodeNavItem.getId());
        PlayerFragmentPlaybackStateKt.flushPlaybackStateAndRefreshWatchNext(playerFragment);
        showNextEpisodeCountdownOverlay(playerFragment, episodeNavItem);
    }

    public static final void playPendingNextEpisode(PlayerFragment playerFragment) {
        String vodStreamId;
        String strExtractScopedVodItemStreamId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        EpisodeNavItem pendingNextEpisode = playerFragment.getPendingNextEpisode();
        if (pendingNextEpisode == null || (vodStreamId = playerFragment.getVodStreamId()) == null || (strExtractScopedVodItemStreamId = VodStreamIdsKt.extractScopedVodItemStreamId(vodStreamId)) == null) {
            return;
        }
        cancelNextEpisodeCountdown(playerFragment);
        if (playerFragment.isPlayerInitialized$app_release()) {
            playerFragment.getPlayer$app_release().stop();
            playerFragment.getPlayer$app_release().clearMediaItems();
        }
        playerFragment.setVodStreamId$app_release(VodStreamIdsKt.buildEpisodePlaybackStreamId(strExtractScopedVodItemStreamId, pendingNextEpisode.getId()));
        playerFragment.setVodStartPositionMs$app_release(0L);
        playerFragment.setVodEpisodeNumber$app_release(Integer.valueOf(pendingNextEpisode.getEpisodeNumber()));
        playerFragment.setVodEpisodeTitle$app_release(pendingNextEpisode.getTitle());
        playerFragment.setPlayUrl$app_release(null);
        playerFragment.setIframeUrl$app_release(null);
        playerFragment.setIframeTitle$app_release(null);
        playerFragment.setIframeHeaders$app_release(null);
        PlayerFragmentVodPlaybackKt.setupVodPlayback(playerFragment);
    }

    public static final void cancelNextEpisodeCountdown(PlayerFragment playerFragment) {
        Button nextEpisodeCancelButton;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Button nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton();
        boolean z = true;
        if ((nextEpisodePlayNowButton == null || !nextEpisodePlayNowButton.hasFocus()) && ((nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton()) == null || !nextEpisodeCancelButton.hasFocus())) {
            z = false;
        }
        Runnable nextEpisodeCountdownRunnable = playerFragment.getNextEpisodeCountdownRunnable();
        if (nextEpisodeCountdownRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(nextEpisodeCountdownRunnable);
        }
        playerFragment.setNextEpisodeCountdownRunnable$app_release(null);
        playerFragment.setNextEpisodeCountdownSecondsRemaining$app_release(0);
        playerFragment.setPendingNextEpisode$app_release(null);
        playerFragment.setNextEpisodePreviewVisible$app_release(false);
        View nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay();
        if (nextEpisodeOverlay != null) {
            nextEpisodeOverlay.setVisibility(8);
        }
        if (z) {
            restorePlaybackFocusAfterNextEpisodeOverlay(playerFragment);
        }
    }

    public static final boolean isNextEpisodeOverlayVisible(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay();
        return nextEpisodeOverlay != null && nextEpisodeOverlay.getVisibility() == 0;
    }

    public static final void startNextEpisodePreviewMonitor(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.hasVodPlaybackContext$app_release()) {
            String vodStreamId = playerFragment.getVodStreamId();
            if (vodStreamId == null) {
                vodStreamId = "";
            }
            if (VodStreamIdsKt.extractEpisodeId(vodStreamId) != null && playerFragment.getNextEpisodeCountdownRunnable() == null) {
                refreshNextEpisodePreview(playerFragment);
                if (playerFragment.getNextEpisodePreviewMonitorRunnable() != null) {
                    return;
                }
                Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentNextEpisodeKt$startNextEpisodePreviewMonitor$monitor$1
                    @Override // java.lang.Runnable
                    public void run() {
                        PlayerFragmentNextEpisodeKt$startNextEpisodePreviewMonitor$monitor$1 playerFragmentNextEpisodeKt$startNextEpisodePreviewMonitor$monitor$1 = this;
                        playerFragment.setNextEpisodePreviewMonitorRunnable$app_release(playerFragmentNextEpisodeKt$startNextEpisodePreviewMonitor$monitor$1);
                        if (playerFragment.getIsControllerVisible() && playerFragment.getNextEpisodeCountdownRunnable() == null) {
                            PlayerFragmentNextEpisodeKt.refreshNextEpisodePreview(playerFragment);
                            playerFragment.getPlaybackUpdateHandler().postDelayed(playerFragmentNextEpisodeKt$startNextEpisodePreviewMonitor$monitor$1, 1000L);
                        } else {
                            PlayerFragmentNextEpisodeKt.stopNextEpisodePreviewMonitor(playerFragment);
                            PlayerFragmentNextEpisodeKt.hideNextEpisodePreviewOverlay(playerFragment);
                        }
                    }
                };
                playerFragment.setNextEpisodePreviewMonitorRunnable$app_release(runnable);
                playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 1000L);
            }
        }
    }

    public static final void stopNextEpisodePreviewMonitor(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable nextEpisodePreviewMonitorRunnable = playerFragment.getNextEpisodePreviewMonitorRunnable();
        if (nextEpisodePreviewMonitorRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(nextEpisodePreviewMonitorRunnable);
        }
        playerFragment.setNextEpisodePreviewMonitorRunnable$app_release(null);
    }

    public static final void hideNextEpisodePreviewOverlay(PlayerFragment playerFragment) {
        Button nextEpisodeCancelButton;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getNextEpisodeCountdownRunnable() == null && playerFragment.getIsNextEpisodePreviewVisible()) {
            Button nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton();
            boolean z = true;
            if ((nextEpisodePlayNowButton == null || !nextEpisodePlayNowButton.hasFocus()) && ((nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton()) == null || !nextEpisodeCancelButton.hasFocus())) {
                z = false;
            }
            playerFragment.setPendingNextEpisode$app_release(null);
            playerFragment.setNextEpisodePreviewVisible$app_release(false);
            View nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay();
            if (nextEpisodeOverlay != null) {
                nextEpisodeOverlay.setVisibility(8);
            }
            if (z) {
                restorePlaybackFocusAfterNextEpisodeOverlay(playerFragment);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void refreshNextEpisodePreview(PlayerFragment playerFragment) {
        if (!playerFragment.getIsControllerVisible()) {
            hideNextEpisodePreviewOverlay(playerFragment);
            return;
        }
        if (playerFragment.getNextEpisodeCountdownRunnable() != null) {
            return;
        }
        if (!playerFragment.hasVodPlaybackContext$app_release()) {
            hideNextEpisodePreviewOverlay(playerFragment);
            return;
        }
        if (!playerFragment.isPlayerInitialized$app_release()) {
            hideNextEpisodePreviewOverlay(playerFragment);
            return;
        }
        long duration = playerFragment.getPlayer$app_release().getDuration();
        if (duration <= 0 || duration == -9223372036854775807L) {
            hideNextEpisodePreviewOverlay(playerFragment);
            return;
        }
        long currentPosition = duration - playerFragment.getPlayer$app_release().getCurrentPosition();
        if (currentPosition <= 0 || currentPosition > 300000) {
            hideNextEpisodePreviewOverlay(playerFragment);
            return;
        }
        EpisodeNavItem episodeNavItemFindUpcomingEpisodeForCurrentPlayback = findUpcomingEpisodeForCurrentPlayback(playerFragment);
        if (episodeNavItemFindUpcomingEpisodeForCurrentPlayback == null) {
            hideNextEpisodePreviewOverlay(playerFragment);
        } else {
            showNextEpisodePreviewOverlay(playerFragment, episodeNavItemFindUpcomingEpisodeForCurrentPlayback);
        }
    }

    private static final EpisodeNavItem findUpcomingEpisodeForCurrentPlayback(PlayerFragment playerFragment) {
        String vodStreamId = playerFragment.getVodStreamId();
        if (vodStreamId == null) {
            vodStreamId = "";
        }
        String strExtractEpisodeId = VodStreamIdsKt.extractEpisodeId(vodStreamId);
        if (strExtractEpisodeId == null) {
            return null;
        }
        if (playerFragment.getEpisodeNavigation$app_release().isEmpty()) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            VodSource currentVodSource = playerFragment.getCurrentVodSource();
            if (currentVodItem != null && currentVodSource != null) {
                preloadEpisodeNavigationIfNeeded(playerFragment, currentVodItem, currentVodSource);
            }
            return null;
        }
        int iFindCurrentEpisodeIndex = findCurrentEpisodeIndex(playerFragment, strExtractEpisodeId);
        if (iFindCurrentEpisodeIndex == -1) {
            return null;
        }
        return (EpisodeNavItem) CollectionsKt.getOrNull(playerFragment.getEpisodeNavigation$app_release(), iFindCurrentEpisodeIndex + 1);
    }

    private static final void showNextEpisodePreviewOverlay(PlayerFragment playerFragment, EpisodeNavItem episodeNavItem) {
        View nextEpisodeOverlay;
        boolean z = (playerFragment.getIsNextEpisodePreviewVisible() && (nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay()) != null && nextEpisodeOverlay.getVisibility() == 0) ? false : true;
        playerFragment.setPendingNextEpisode$app_release(episodeNavItem);
        playerFragment.setNextEpisodePreviewVisible$app_release(true);
        TextView nextEpisodeTitleView = playerFragment.getNextEpisodeTitleView();
        if (nextEpisodeTitleView != null) {
            nextEpisodeTitleView.setText(playerFragment.getString(R.string.player_next_episode_preview_title));
        }
        TextView nextEpisodeMetaView = playerFragment.getNextEpisodeMetaView();
        if (nextEpisodeMetaView != null) {
            nextEpisodeMetaView.setText(buildNextEpisodeLabel(playerFragment, episodeNavItem));
        }
        TextView nextEpisodeCountdownView = playerFragment.getNextEpisodeCountdownView();
        if (nextEpisodeCountdownView != null) {
            nextEpisodeCountdownView.setVisibility(8);
        }
        Button nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton();
        if (nextEpisodeCancelButton != null) {
            nextEpisodeCancelButton.setVisibility(8);
        }
        Button nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton();
        if (nextEpisodePlayNowButton != null) {
            nextEpisodePlayNowButton.setVisibility(0);
        }
        View nextEpisodeOverlay2 = playerFragment.getNextEpisodeOverlay();
        if (nextEpisodeOverlay2 != null) {
            nextEpisodeOverlay2.setVisibility(0);
        }
        if (z) {
            focusNextEpisodePrimaryAction(playerFragment, false);
        }
    }

    private static final void showNextEpisodeCountdownOverlay(final PlayerFragment playerFragment, EpisodeNavItem episodeNavItem) {
        Runnable nextEpisodeCountdownRunnable = playerFragment.getNextEpisodeCountdownRunnable();
        if (nextEpisodeCountdownRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(nextEpisodeCountdownRunnable);
        }
        playerFragment.setPendingNextEpisode$app_release(episodeNavItem);
        playerFragment.setNextEpisodePreviewVisible$app_release(false);
        playerFragment.setNextEpisodeCountdownSecondsRemaining$app_release(5);
        Log.d(playerFragment.getTAG_PLAYER(), "NextEpisode overlay shown for " + episodeNavItem.getId());
        TextView nextEpisodeTitleView = playerFragment.getNextEpisodeTitleView();
        if (nextEpisodeTitleView != null) {
            nextEpisodeTitleView.setText(playerFragment.getString(R.string.player_next_episode_title));
        }
        TextView nextEpisodeMetaView = playerFragment.getNextEpisodeMetaView();
        if (nextEpisodeMetaView != null) {
            nextEpisodeMetaView.setText(buildNextEpisodeLabel(playerFragment, episodeNavItem));
        }
        TextView nextEpisodeCountdownView = playerFragment.getNextEpisodeCountdownView();
        if (nextEpisodeCountdownView != null) {
            nextEpisodeCountdownView.setVisibility(0);
        }
        Button nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton();
        if (nextEpisodeCancelButton != null) {
            nextEpisodeCancelButton.setVisibility(0);
        }
        Button nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton();
        if (nextEpisodePlayNowButton != null) {
            nextEpisodePlayNowButton.setVisibility(0);
        }
        View nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay();
        if (nextEpisodeOverlay != null) {
            nextEpisodeOverlay.setVisibility(0);
        }
        focusNextEpisodePrimaryAction(playerFragment, true);
        updateNextEpisodeCountdownText(playerFragment);
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentNextEpisodeKt$showNextEpisodeCountdownOverlay$countdownRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                PlayerFragment playerFragment2 = playerFragment;
                playerFragment2.setNextEpisodeCountdownSecondsRemaining$app_release(playerFragment2.getNextEpisodeCountdownSecondsRemaining() - 1);
                if (playerFragment.getNextEpisodeCountdownSecondsRemaining() > 0) {
                    PlayerFragmentNextEpisodeKt.updateNextEpisodeCountdownText(playerFragment);
                    playerFragment.getPlaybackUpdateHandler().postDelayed(this, 1000L);
                } else {
                    PlayerFragmentNextEpisodeKt.playPendingNextEpisode(playerFragment);
                }
            }
        };
        playerFragment.setNextEpisodeCountdownRunnable$app_release(runnable);
        playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateNextEpisodeCountdownText(PlayerFragment playerFragment) {
        TextView nextEpisodeCountdownView = playerFragment.getNextEpisodeCountdownView();
        if (nextEpisodeCountdownView != null) {
            nextEpisodeCountdownView.setText(playerFragment.getString(R.string.player_next_episode_countdown_format, Integer.valueOf(playerFragment.getNextEpisodeCountdownSecondsRemaining())));
        }
    }

    private static final boolean isRedundantEpisodeTitle(String str, int i, int i2) {
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            String string = StringsKt.trim((CharSequence) str2).toString();
            if (!Intrinsics.areEqual(string, String.valueOf(i2))) {
                if (!Intrinsics.areEqual(string, "#" + i2)) {
                    String lowerCase = string.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!Intrinsics.areEqual(lowerCase, i2 + ". bölüm")) {
                        if (!Intrinsics.areEqual(lowerCase, i2 + ".bölüm")) {
                            if (!Intrinsics.areEqual(lowerCase, i2 + ". bolum")) {
                                if (!Intrinsics.areEqual(lowerCase, i2 + ".bolum")) {
                                    if (!Intrinsics.areEqual(lowerCase, "bölüm " + i2)) {
                                        if (!Intrinsics.areEqual(lowerCase, "bolum " + i2)) {
                                            if (!Intrinsics.areEqual(lowerCase, "bölüm: " + i2)) {
                                                if (!Intrinsics.areEqual(lowerCase, "bolum: " + i2)) {
                                                    if (!Intrinsics.areEqual(lowerCase, "episode " + i2)) {
                                                        if (!Intrinsics.areEqual(lowerCase, "ep " + i2)) {
                                                            if (!Intrinsics.areEqual(lowerCase, "ep. " + i2)) {
                                                                if (!Intrinsics.areEqual(lowerCase, "e" + i2)) {
                                                                    if (!Intrinsics.areEqual(lowerCase, "e0" + i2)) {
                                                                        if (!Intrinsics.areEqual(lowerCase, "ep." + i2)) {
                                                                            if (!Intrinsics.areEqual(lowerCase, i + ". sezon " + i2 + ". bölüm")) {
                                                                                if (!Intrinsics.areEqual(lowerCase, i + ". sezon " + i2 + ".bölüm")) {
                                                                                    if (!Intrinsics.areEqual(lowerCase, "sezon " + i + " bölüm " + i2)) {
                                                                                        if (!Intrinsics.areEqual(lowerCase, "season " + i + " episode " + i2) && !Intrinsics.areEqual(lowerCase, "bölüm") && !Intrinsics.areEqual(lowerCase, "bolum") && !Intrinsics.areEqual(lowerCase, "episode")) {
                                                                                            String str3 = lowerCase;
                                                                                            return new Regex("^(?:bölüm|bolum|episode|ep\\.?|e|folge|épisode|episodio|aflevering|avsnitt)\\s*[:#-]?\\s*\\d+$", RegexOption.IGNORE_CASE).matches(str3) || new Regex("^\\d+\\s*[\\.\\-]?\\s*(?:bölüm|bolum|episode|ep\\.?|folge|épisode|episodio|aflevering|avsnitt)$", RegexOption.IGNORE_CASE).matches(str3) || new Regex("^(?:s\\d+\\s*[-_x\\s]?\\s*e\\d+|\\d+\\s*x\\s*\\d+)$", RegexOption.IGNORE_CASE).matches(str3) || new Regex("^(?:sezon|season|s)?\\s*\\d+\\s*(?:sezon|season)?\\s*[\\.\\-]?\\s*(?:bölüm|bolum|episode|ep\\.?|e)?\\s*\\d+\\s*(?:bölüm|bolum|episode|ep)?$", RegexOption.IGNORE_CASE).matches(str3);
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return true;
    }

    private static final String buildNextEpisodeLabel(PlayerFragment playerFragment, EpisodeNavItem episodeNavItem) {
        int iIntValue;
        List<String> groupValues;
        String str;
        Integer intOrNull;
        int iIntValue2;
        List<String> groupValues2;
        String str2;
        Integer intOrNull2;
        if (episodeNavItem.getSeasonNumber() > 0) {
            iIntValue = episodeNavItem.getSeasonNumber();
        } else {
            MatchResult matchResultFind$default = Regex.find$default(new Regex("(?i)(?:sezon|season|s)\\s*(\\d+)"), episodeNavItem.getTitle(), 0, 2, null);
            if (matchResultFind$default == null) {
                matchResultFind$default = Regex.find$default(new Regex("(\\d+)\\s*[\\.\\-]?\\s*(?:sezon|season)"), episodeNavItem.getTitle(), 0, 2, null);
            }
            iIntValue = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = groupValues.get(1)) == null || (intOrNull = StringsKt.toIntOrNull(str)) == null) ? 0 : intOrNull.intValue();
        }
        if (episodeNavItem.getEpisodeNumber() > 0) {
            iIntValue2 = episodeNavItem.getEpisodeNumber();
        } else {
            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("(?i)(?:bölüm|bolum|episode|ep\\.?|e)\\s*(\\d+)"), episodeNavItem.getTitle(), 0, 2, null);
            if (matchResultFind$default2 == null) {
                matchResultFind$default2 = Regex.find$default(new Regex("(\\d+)\\s*[\\.\\-]?\\s*(?:bölüm|bolum|episode)"), episodeNavItem.getTitle(), 0, 2, null);
            }
            iIntValue2 = (matchResultFind$default2 == null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null || (str2 = groupValues2.get(1)) == null || (intOrNull2 = StringsKt.toIntOrNull(str2)) == null) ? 0 : intOrNull2.intValue();
        }
        boolean z = iIntValue > 0;
        boolean zIsRedundantEpisodeTitle = isRedundantEpisodeTitle(episodeNavItem.getTitle(), iIntValue, iIntValue2);
        if (z) {
            if (zIsRedundantEpisodeTitle) {
                String string = playerFragment.getString(R.string.player_next_episode_season_episode_format, Integer.valueOf(iIntValue), Integer.valueOf(iIntValue2));
                Intrinsics.checkNotNull(string);
                return string;
            }
            String string2 = playerFragment.getString(R.string.player_next_episode_season_episode_title_format, Integer.valueOf(iIntValue), Integer.valueOf(iIntValue2), StringsKt.trim((CharSequence) episodeNavItem.getTitle()).toString());
            Intrinsics.checkNotNull(string2);
            return string2;
        }
        if (zIsRedundantEpisodeTitle) {
            String string3 = playerFragment.getString(R.string.player_next_episode_label_without_title_format, Integer.valueOf(iIntValue2));
            Intrinsics.checkNotNull(string3);
            return string3;
        }
        String string4 = playerFragment.getString(R.string.player_next_episode_label_format, Integer.valueOf(iIntValue2), StringsKt.trim((CharSequence) episodeNavItem.getTitle()).toString());
        Intrinsics.checkNotNull(string4);
        return string4;
    }

    private static final int findCurrentEpisodeIndex(PlayerFragment playerFragment, String str) {
        String lowerCase;
        String string;
        Iterator<EpisodeNavItem> it = playerFragment.getEpisodeNavigation$app_release().iterator();
        int i = 0;
        int i2 = 0;
        while (true) {
            if (!it.hasNext()) {
                i2 = -1;
                break;
            }
            if (Intrinsics.areEqual(it.next().getId(), str)) {
                break;
            }
            i2++;
        }
        if (i2 != -1) {
            return i2;
        }
        Integer vodEpisodeNumber = playerFragment.getVodEpisodeNumber();
        String vodEpisodeTitle = playerFragment.getVodEpisodeTitle();
        if (vodEpisodeTitle == null || (string = StringsKt.trim((CharSequence) vodEpisodeTitle).toString()) == null) {
            lowerCase = null;
        } else {
            lowerCase = string.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        }
        if (vodEpisodeNumber == null) {
            return -1;
        }
        for (EpisodeNavItem episodeNavItem : playerFragment.getEpisodeNavigation$app_release()) {
            int episodeNumber = episodeNavItem.getEpisodeNumber();
            if (vodEpisodeNumber != null && episodeNumber == vodEpisodeNumber.intValue()) {
                String str2 = lowerCase;
                if (str2 != null && !StringsKt.isBlank(str2)) {
                    String lowerCase2 = StringsKt.trim((CharSequence) episodeNavItem.getTitle()).toString().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    if (Intrinsics.areEqual(lowerCase2, lowerCase)) {
                    }
                }
                return i;
            }
            i++;
        }
        return -1;
    }

    private static final void focusNextEpisodePrimaryAction(final PlayerFragment playerFragment, final boolean z) {
        final View nextEpisodeOverlay;
        final Button nextEpisodePlayNowButton;
        Context context = playerFragment.getContext();
        if (context == null || !VpnHelperKt.isTvDevice(context) || (nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay()) == null || (nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton()) == null) {
            return;
        }
        nextEpisodeOverlay.bringToFront();
        nextEpisodePlayNowButton.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentNextEpisodeKt$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentNextEpisodeKt.focusNextEpisodePrimaryAction$lambda$0(playerFragment, nextEpisodeOverlay, nextEpisodePlayNowButton, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusNextEpisodePrimaryAction$lambda$0(PlayerFragment playerFragment, View view, Button button, boolean z) {
        Button nextEpisodeCancelButton;
        if (playerFragment.isAdded() && playerFragment.getView() != null && view.getVisibility() == 0) {
            boolean z2 = true;
            if (!button.hasFocus() && ((nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton()) == null || !nextEpisodeCancelButton.hasFocus())) {
                z2 = false;
            }
            if (z || !z2) {
                if (button.getVisibility() == 0 && button.isFocusable()) {
                    button.requestFocus();
                } else if (view.isFocusable()) {
                    view.requestFocus();
                }
            }
        }
    }

    private static final void restorePlaybackFocusAfterNextEpisodeOverlay(final PlayerFragment playerFragment) {
        final View view;
        Context context = playerFragment.getContext();
        if (context == null || !VpnHelperKt.isTvDevice(context) || (view = playerFragment.getView()) == null) {
            return;
        }
        view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentNextEpisodeKt$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentNextEpisodeKt.restorePlaybackFocusAfterNextEpisodeOverlay$lambda$0(playerFragment, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restorePlaybackFocusAfterNextEpisodeOverlay$lambda$0(PlayerFragment playerFragment, View view) {
        PlayerView playerView$app_release;
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        View nextEpisodeOverlay = playerFragment.getNextEpisodeOverlay();
        if (nextEpisodeOverlay == null || nextEpisodeOverlay.getVisibility() != 0) {
            if (playerFragment.getIsControllerVisible()) {
                if (playerFragment.getIsRadioMode() && playerFragment.getAnimationPlayerView$app_release().getVisibility() == 0) {
                    playerView$app_release = playerFragment.getAnimationPlayerView$app_release();
                } else {
                    playerView$app_release = playerFragment.getPlayerView$app_release();
                }
                View viewFindViewById = playerView$app_release.findViewById(androidx.media3.ui.R.id.exo_progress);
                if (viewFindViewById != null && viewFindViewById.getVisibility() == 0 && viewFindViewById.isFocusable()) {
                    viewFindViewById.requestFocus();
                    return;
                } else {
                    playerView$app_release.requestFocus();
                    return;
                }
            }
            view.requestFocus();
        }
    }
}
