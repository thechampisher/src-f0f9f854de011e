package com.gunes.tv;

import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.media.tv.TvContract;
import android.os.Build;
import android.util.Log;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;

/* JADX INFO: compiled from: MainActivityTvHome.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\u001a\f\u0010\u0012\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\u0014\u0010\u0014\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0001H\u0001\u001a\f\u0010\u0016\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\f\u0010\u0017\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\f\u0010\u0018\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\f\u0010\u0019\u001a\u00020\u0013*\u00020\u000fH\u0001\u001a\"\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u001c0\u001b*\u00020\u000f2\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0002\u001a\u0014\u0010\u001f\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010 \u001a\u00020!H\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000\"\u000e\u0010\f\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000\"\u0018\u0010\r\u001a\u00020\u000e*\u00020\u000f8AX\u0080\u0004¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011¨\u0006\""}, d2 = {"TAG_TV_HOME", "", "PREFS_TV_HOME", "KEY_CHANNEL_VERSION", "CURRENT_CHANNEL_VERSION", "", "PREF_RECENT_TV_FILE", "PREF_RECENT_TV_KEY", "PREF_RECENT_RADIO_FILE", "PREF_RECENT_RADIO_KEY", "isRefreshingWatchNext", "", "isRefreshingPreviewChannels", "tvHomeScreenManager", "Lcom/gunes/tv/TvHomeScreenManager;", "Lcom/gunes/tv/MainActivity;", "getTvHomeScreenManager", "(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;", "refreshWatchNext", "", "removeFromWatchNext", "streamId", "refreshFavoritesChannel", "refreshWatchlistChannel", "refreshRecentLiveChannels", "requestPreviewChannelApprovalIfNeeded", "loadRecentChannels", "", "Lcom/gunes/tv/Channel;", "prefFile", "key", "requestChannelBrowsable", "channelId", "", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityTvHomeKt {
    private static final int CURRENT_CHANNEL_VERSION = 9;
    private static final String KEY_CHANNEL_VERSION = "channel_setup_version";
    private static final String PREFS_TV_HOME = "tv_home_screen";
    private static final String PREF_RECENT_RADIO_FILE = "recently_watched_radios";
    private static final String PREF_RECENT_RADIO_KEY = "recently_watched_radios";
    private static final String PREF_RECENT_TV_FILE = "recently_watched";
    private static final String PREF_RECENT_TV_KEY = "recently_watched_channels";
    private static final String TAG_TV_HOME = "TvHome";
    private static volatile boolean isRefreshingPreviewChannels;
    private static volatile boolean isRefreshingWatchNext;

    public static final TvHomeScreenManager getTvHomeScreenManager(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Context applicationContext = mainActivity.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        return new TvHomeScreenManager(applicationContext);
    }

    public static final void refreshWatchNext(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (VpnHelperKt.isTvDevice(mainActivity) && !isRefreshingWatchNext) {
            isRefreshingWatchNext = true;
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06291(mainActivity, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$refreshWatchNext$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$refreshWatchNext$1", f = "MainActivityTvHome.kt", i = {0, 1, 1}, l = {46, 47}, m = "invokeSuspend", n = {"vodDao", "vodDao", FirebaseAnalytics.Param.ITEMS}, s = {"L$0", "L$0", "L$1"}, v = 1)
    static final class C06291 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_refreshWatchNext;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06291(MainActivity mainActivity, Continuation<? super C06291> continuation) {
            super(2, continuation);
            this.$this_refreshWatchNext = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06291(this.$this_refreshWatchNext, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06291) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            VodDao vodDao;
            List<VodItemWithProgress> list;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i != 0) {
                    if (i == 1) {
                        vodDao = (VodDao) this.L$0;
                        ResultKt.throwOnFailure(obj);
                    } else {
                        if (i != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        list = (List) this.L$1;
                        ResultKt.throwOnFailure(obj);
                    }
                    List<WatchlistPreviewItem> list2 = (List) obj;
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchNext).updateWatchNextRow(list, list2);
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchNext).updateContinueWatchingChannel(list, list2);
                    return Unit.INSTANCE;
                }
                ResultKt.throwOnFailure(obj);
                vodDao = this.$this_refreshWatchNext.getVodDatabase$app_release().vodDao();
                this.L$0 = vodDao;
                this.label = 1;
                obj = TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(this.$this_refreshWatchNext, vodDao, this);
                if (obj == coroutine_suspended) {
                }
                return coroutine_suspended;
                List<VodItemWithProgress> list3 = (List) obj;
                this.L$0 = SpillingKt.nullOutSpilledVariable(vodDao);
                this.L$1 = list3;
                this.label = 2;
                Object objBuildVisibleWatchlistPreviewItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(this.$this_refreshWatchNext, vodDao, this);
                if (objBuildVisibleWatchlistPreviewItemsForTvHome != coroutine_suspended) {
                    list = list3;
                    obj = objBuildVisibleWatchlistPreviewItemsForTvHome;
                    List<WatchlistPreviewItem> list4 = (List) obj;
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchNext).updateWatchNextRow(list, list4);
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchNext).updateContinueWatchingChannel(list, list4);
                    return Unit.INSTANCE;
                }
                return coroutine_suspended;
            } catch (Exception e) {
                Log.e(MainActivityTvHomeKt.TAG_TV_HOME, "Watch Next guncellenemedi", e);
            } finally {
                MainActivityTvHomeKt.isRefreshingWatchNext = false;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$removeFromWatchNext$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$removeFromWatchNext$1", f = "MainActivityTvHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06311 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $streamId;
        final /* synthetic */ MainActivity $this_removeFromWatchNext;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06311(MainActivity mainActivity, String str, Continuation<? super C06311> continuation) {
            super(2, continuation);
            this.$this_removeFromWatchNext = mainActivity;
            this.$streamId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06311(this.$this_removeFromWatchNext, this.$streamId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06311) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_removeFromWatchNext).removeFromWatchNext(this.$streamId);
            return Unit.INSTANCE;
        }
    }

    public static final void removeFromWatchNext(MainActivity mainActivity, String streamId) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        if (VpnHelperKt.isTvDevice(mainActivity)) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06311(mainActivity, streamId, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$refreshFavoritesChannel$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$refreshFavoritesChannel$1", f = "MainActivityTvHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_refreshFavoritesChannel;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_refreshFavoritesChannel = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_refreshFavoritesChannel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            List<Channel> listEmptyList;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                try {
                    String string = this.$this_refreshFavoritesChannel.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                    Type type = new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityTvHomeKt$refreshFavoritesChannel$1$channels$type$1
                    }.getType();
                    if (string == null || (listEmptyList = (List) this.$this_refreshFavoritesChannel.getGson().fromJson(string, type)) == null) {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                } catch (Exception unused) {
                    listEmptyList = CollectionsKt.emptyList();
                }
                MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshFavoritesChannel).updateFavoritesChannel(listEmptyList);
            } catch (Exception e) {
                Log.e(MainActivityTvHomeKt.TAG_TV_HOME, "Favori Kanallar channel guncellenemedi", e);
            }
            return Unit.INSTANCE;
        }
    }

    public static final void refreshFavoritesChannel(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (VpnHelperKt.isTvDevice(mainActivity)) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass1(mainActivity, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$refreshWatchlistChannel$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$refreshWatchlistChannel$1", f = "MainActivityTvHome.kt", i = {0, 1, 1}, l = {95, 100}, m = "invokeSuspend", n = {"dao", "dao", "previewItems"}, s = {"L$0", "L$0", "L$1"}, v = 1)
    static final class C06301 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_refreshWatchlistChannel;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06301(MainActivity mainActivity, Continuation<? super C06301> continuation) {
            super(2, continuation);
            this.$this_refreshWatchlistChannel = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06301(this.$this_refreshWatchlistChannel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06301) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            VodDao vodDao;
            List<WatchlistPreviewItem> list;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i != 0) {
                    if (i == 1) {
                        vodDao = (VodDao) this.L$0;
                        ResultKt.throwOnFailure(obj);
                    } else {
                        if (i != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        list = (List) this.L$1;
                        ResultKt.throwOnFailure(obj);
                    }
                    List<VodItemWithProgress> list2 = (List) obj;
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchlistChannel).updateWatchNextRow(list2, list);
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchlistChannel).updateContinueWatchingChannel(list2, list);
                    return Unit.INSTANCE;
                }
                ResultKt.throwOnFailure(obj);
                vodDao = this.$this_refreshWatchlistChannel.getVodDatabase$app_release().vodDao();
                this.L$0 = vodDao;
                this.label = 1;
                obj = TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(this.$this_refreshWatchlistChannel, vodDao, this);
                if (obj == coroutine_suspended) {
                }
                return coroutine_suspended;
                List<WatchlistPreviewItem> list3 = (List) obj;
                MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchlistChannel).updateWatchlistChannel(list3);
                this.L$0 = SpillingKt.nullOutSpilledVariable(vodDao);
                this.L$1 = list3;
                this.label = 2;
                Object objBuildVisibleWatchNextItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(this.$this_refreshWatchlistChannel, vodDao, this);
                if (objBuildVisibleWatchNextItemsForTvHome != coroutine_suspended) {
                    list = list3;
                    obj = objBuildVisibleWatchNextItemsForTvHome;
                    List<VodItemWithProgress> list4 = (List) obj;
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchlistChannel).updateWatchNextRow(list4, list);
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshWatchlistChannel).updateContinueWatchingChannel(list4, list);
                    return Unit.INSTANCE;
                }
                return coroutine_suspended;
            } catch (Exception e) {
                Log.e(MainActivityTvHomeKt.TAG_TV_HOME, "Sonra Izle channel guncellenemedi", e);
            }
        }
    }

    public static final void refreshWatchlistChannel(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (VpnHelperKt.isTvDevice(mainActivity)) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06301(mainActivity, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$refreshRecentLiveChannels$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$refreshRecentLiveChannels$1", f = "MainActivityTvHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06281 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_refreshRecentLiveChannels;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06281(MainActivity mainActivity, Continuation<? super C06281> continuation) {
            super(2, continuation);
            this.$this_refreshRecentLiveChannels = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06281(this.$this_refreshRecentLiveChannels, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06281) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                try {
                    List<Channel> listLoadRecentChannels = MainActivityTvHomeKt.loadRecentChannels(this.$this_refreshRecentLiveChannels, MainActivityTvHomeKt.PREF_RECENT_TV_FILE, MainActivityTvHomeKt.PREF_RECENT_TV_KEY);
                    List<Channel> listLoadRecentChannels2 = MainActivityTvHomeKt.loadRecentChannels(this.$this_refreshRecentLiveChannels, "recently_watched_radios", "recently_watched_radios");
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshRecentLiveChannels).updateRecentTvChannel(listLoadRecentChannels);
                    MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_refreshRecentLiveChannels).updateRecentRadioChannel(listLoadRecentChannels2);
                } catch (Exception e) {
                    Log.e(MainActivityTvHomeKt.TAG_TV_HOME, "Recent TV/radyo channel guncellenemedi", e);
                }
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    public static final void refreshRecentLiveChannels(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (VpnHelperKt.isTvDevice(mainActivity)) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06281(mainActivity, null), 2, null);
        }
    }

    public static final void requestPreviewChannelApprovalIfNeeded(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (VpnHelperKt.isTvDevice(mainActivity) && !isRefreshingPreviewChannels) {
            isRefreshingPreviewChannels = true;
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06321(mainActivity, null), 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityTvHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1", f = "MainActivityTvHome.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {146, 150, 182}, m = "invokeSuspend", n = {"$this$launch", "mgr", "prefs", "vodDao", "needsReset", "$this$launch", "mgr", "prefs", "vodDao", "continueItems", "needsReset", "$this$launch", "mgr", "prefs", "vodDao", "continueItems", "watchPreviewItems", "sharedPrefs", "favJson", "channels", "recentTv", "recentRadio", "needsReset", "continueChannelId", "favChannelId", "watchChannelId", "recentTvChannelId", "recentRadioChannelId"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "I$0", "J$0", "J$1", "J$2", "J$3", "J$4"}, v = 1)
    static final class C06321 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_requestPreviewChannelApprovalIfNeeded;
        int I$0;
        long J$0;
        long J$1;
        long J$2;
        long J$3;
        long J$4;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$10;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06321(MainActivity mainActivity, Continuation<? super C06321> continuation) {
            super(2, continuation);
            this.$this_requestPreviewChannelApprovalIfNeeded = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06321 c06321 = new C06321(this.$this_requestPreviewChannelApprovalIfNeeded, continuation);
            c06321.L$0 = obj;
            return c06321;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06321) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:42:0x0153 A[Catch: Exception -> 0x015a, all -> 0x027b, TRY_LEAVE, TryCatch #3 {Exception -> 0x015a, blocks: (B:40:0x0145, B:42:0x0153), top: B:86:0x0145 }] */
        /* JADX WARN: Code duplicated, block: B:46:0x015f A[Catch: all -> 0x027b, Exception -> 0x027f, TryCatch #0 {Exception -> 0x027f, blocks: (B:8:0x0058, B:13:0x0080, B:36:0x0122, B:47:0x0165, B:45:0x015a, B:46:0x015f, B:16:0x0099, B:32:0x00fb, B:21:0x00ac, B:27:0x00c8, B:28:0x00d0), top: B:83:0x0019 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x0218  */
        /* JADX WARN: Code duplicated, block: B:55:0x0225 A[Catch: Exception -> 0x0277, all -> 0x027b, TryCatch #5 {Exception -> 0x0277, blocks: (B:53:0x0220, B:55:0x0225, B:56:0x0234, B:49:0x01ba), top: B:90:0x01ba }] */
        /* JADX WARN: Code duplicated, block: B:75:0x02b4 A[Catch: all -> 0x027b, TryCatch #7 {all -> 0x027b, blocks: (B:53:0x0220, B:55:0x0225, B:56:0x0234, B:58:0x0268, B:68:0x0281, B:73:0x02ae, B:75:0x02b4, B:76:0x02b9, B:72:0x02a4, B:36:0x0122, B:38:0x013a, B:40:0x0145, B:42:0x0153, B:47:0x0165, B:49:0x01ba, B:45:0x015a, B:46:0x015f, B:32:0x00fb, B:21:0x00ac, B:28:0x00d0, B:69:0x028a), top: B:94:0x00ac, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:88:0x013a A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            boolean z;
            String str;
            Object objM11376constructorimpl;
            Throwable thM11379exceptionOrNullimpl;
            boolean z2;
            String str2;
            int i;
            Object objBuildVisibleWatchNextItemsForTvHome;
            TvHomeScreenManager tvHomeScreenManager;
            SharedPreferences sharedPreferences;
            VodDao vodDao;
            Object objBuildVisibleWatchlistPreviewItemsForTvHome;
            VodDao vodDao2;
            SharedPreferences sharedPreferences2;
            List<VodItemWithProgress> list;
            int i2;
            long jUpdateContinueWatchingChannel;
            String string;
            VodDao vodDao3;
            List<Channel> listEmptyList;
            long jUpdateWatchlistChannel;
            long jUpdateRecentTvChannel;
            long jUpdateRecentRadioChannel;
            MainCoroutineDispatcher main;
            C01491 c01491;
            String str3;
            String str4;
            long j;
            int i3;
            int i4;
            long j2;
            long j3;
            long j4;
            TvHomeScreenManager tvHomeScreenManager2;
            long j5;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i5 = this.label;
            try {
                try {
                    if (i5 == 0) {
                        str2 = MainActivityTvHomeKt.KEY_CHANNEL_VERSION;
                        ResultKt.throwOnFailure(obj);
                        try {
                            TvHomeScreenManager tvHomeScreenManager3 = MainActivityTvHomeKt.getTvHomeScreenManager(this.$this_requestPreviewChannelApprovalIfNeeded);
                            SharedPreferences sharedPreferences3 = this.$this_requestPreviewChannelApprovalIfNeeded.getSharedPreferences(MainActivityTvHomeKt.PREFS_TV_HOME, 0);
                            i = sharedPreferences3.getInt(str2, 0) < 9 ? 1 : 0;
                            if (i != 0) {
                                Log.d(MainActivityTvHomeKt.TAG_TV_HOME, "Kanal versiyonu guncellendi, eski kanallar temizleniyor");
                                tvHomeScreenManager3.resetAllChannels();
                            }
                            tvHomeScreenManager3.setupPreviewChannels();
                            VodDao vodDao4 = this.$this_requestPreviewChannelApprovalIfNeeded.getVodDatabase$app_release().vodDao();
                            this.L$0 = coroutineScope;
                            this.L$1 = tvHomeScreenManager3;
                            this.L$2 = sharedPreferences3;
                            this.L$3 = vodDao4;
                            this.I$0 = i;
                            this.label = 1;
                            objBuildVisibleWatchNextItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(this.$this_requestPreviewChannelApprovalIfNeeded, vodDao4, this);
                            if (objBuildVisibleWatchNextItemsForTvHome != coroutine_suspended) {
                                tvHomeScreenManager = tvHomeScreenManager3;
                                sharedPreferences = sharedPreferences3;
                                vodDao = vodDao4;
                            }
                            return coroutine_suspended;
                        } catch (Throwable th) {
                            th = th;
                            z = false;
                            MainActivityTvHomeKt.isRefreshingPreviewChannels = z;
                            throw th;
                        }
                    }
                    if (i5 == 1) {
                        str2 = MainActivityTvHomeKt.KEY_CHANNEL_VERSION;
                        int i6 = this.I$0;
                        VodDao vodDao5 = (VodDao) this.L$3;
                        SharedPreferences sharedPreferences4 = (SharedPreferences) this.L$2;
                        tvHomeScreenManager = (TvHomeScreenManager) this.L$1;
                        ResultKt.throwOnFailure(obj);
                        vodDao = vodDao5;
                        sharedPreferences = sharedPreferences4;
                        i = i6;
                        objBuildVisibleWatchNextItemsForTvHome = obj;
                    } else {
                        if (i5 == 2) {
                            str2 = MainActivityTvHomeKt.KEY_CHANNEL_VERSION;
                            i2 = this.I$0;
                            list = (List) this.L$4;
                            VodDao vodDao6 = (VodDao) this.L$3;
                            SharedPreferences sharedPreferences5 = (SharedPreferences) this.L$2;
                            tvHomeScreenManager = (TvHomeScreenManager) this.L$1;
                            ResultKt.throwOnFailure(obj);
                            vodDao2 = vodDao6;
                            sharedPreferences2 = sharedPreferences5;
                            objBuildVisibleWatchlistPreviewItemsForTvHome = obj;
                            List<WatchlistPreviewItem> list2 = (List) objBuildVisibleWatchlistPreviewItemsForTvHome;
                            jUpdateContinueWatchingChannel = tvHomeScreenManager.updateContinueWatchingChannel(list, list2);
                            SharedPreferences sharedPreferences6 = this.$this_requestPreviewChannelApprovalIfNeeded.getSharedPreferences("favorites", 0);
                            string = sharedPreferences6.getString("global_tv_favorites", null);
                            if (string != null) {
                                try {
                                    vodDao3 = vodDao2;
                                    try {
                                        listEmptyList = (List) this.$this_requestPreviewChannelApprovalIfNeeded.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$channels$type$1
                                        }.getType());
                                        if (listEmptyList == null) {
                                            listEmptyList = CollectionsKt.emptyList();
                                        }
                                    } catch (Exception unused) {
                                        listEmptyList = CollectionsKt.emptyList();
                                    }
                                } catch (Exception unused2) {
                                    vodDao3 = vodDao2;
                                }
                            } else {
                                vodDao3 = vodDao2;
                                listEmptyList = CollectionsKt.emptyList();
                            }
                            long jUpdateFavoritesChannel = tvHomeScreenManager.updateFavoritesChannel(listEmptyList);
                            jUpdateWatchlistChannel = tvHomeScreenManager.updateWatchlistChannel(list2);
                            tvHomeScreenManager.updateWatchNextRow(list, list2);
                            MainActivityTvHomeKt.isRefreshingWatchNext = false;
                            List<VodItemWithProgress> list3 = list;
                            List<Channel> listLoadRecentChannels = MainActivityTvHomeKt.loadRecentChannels(this.$this_requestPreviewChannelApprovalIfNeeded, MainActivityTvHomeKt.PREF_RECENT_TV_FILE, MainActivityTvHomeKt.PREF_RECENT_TV_KEY);
                            List<Channel> listLoadRecentChannels2 = MainActivityTvHomeKt.loadRecentChannels(this.$this_requestPreviewChannelApprovalIfNeeded, "recently_watched_radios", "recently_watched_radios");
                            jUpdateRecentTvChannel = tvHomeScreenManager.updateRecentTvChannel(listLoadRecentChannels);
                            jUpdateRecentRadioChannel = tvHomeScreenManager.updateRecentRadioChannel(listLoadRecentChannels2);
                            main = Dispatchers.getMain();
                            c01491 = new C01491(jUpdateContinueWatchingChannel, this.$this_requestPreviewChannelApprovalIfNeeded, jUpdateFavoritesChannel, jUpdateWatchlistChannel, jUpdateRecentTvChannel, jUpdateRecentRadioChannel, null);
                            str3 = str2;
                            List<Channel> list4 = listEmptyList;
                            str4 = MainActivityTvHomeKt.TAG_TV_HOME;
                            j = jUpdateFavoritesChannel;
                            try {
                                this.L$0 = coroutineScope;
                                this.L$1 = tvHomeScreenManager;
                                this.L$2 = sharedPreferences2;
                                this.L$3 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                this.L$4 = SpillingKt.nullOutSpilledVariable(list3);
                                this.L$5 = SpillingKt.nullOutSpilledVariable(list2);
                                this.L$6 = SpillingKt.nullOutSpilledVariable(sharedPreferences6);
                                this.L$7 = SpillingKt.nullOutSpilledVariable(string);
                                this.L$8 = SpillingKt.nullOutSpilledVariable(list4);
                                this.L$9 = SpillingKt.nullOutSpilledVariable(listLoadRecentChannels);
                                this.L$10 = SpillingKt.nullOutSpilledVariable(listLoadRecentChannels2);
                                this.I$0 = i2;
                                this.J$0 = jUpdateContinueWatchingChannel;
                                this.J$1 = j;
                                this.J$2 = jUpdateWatchlistChannel;
                                i3 = i2;
                                this.J$3 = jUpdateRecentTvChannel;
                                this.J$4 = jUpdateRecentRadioChannel;
                                this.label = 3;
                                if (BuildersKt.withContext(main, c01491, this) != coroutine_suspended) {
                                    i4 = i3;
                                    j2 = jUpdateRecentRadioChannel;
                                    j3 = jUpdateContinueWatchingChannel;
                                    j4 = jUpdateWatchlistChannel;
                                    tvHomeScreenManager2 = tvHomeScreenManager;
                                    j5 = jUpdateRecentTvChannel;
                                }
                                return coroutine_suspended;
                            } catch (Exception e) {
                                e = e;
                                str = str4;
                                Log.e(str, "Preview channel kurulumu yapilamadi", e);
                                MainActivity mainActivity = this.$this_requestPreviewChannelApprovalIfNeeded;
                                try {
                                    Result.Companion companion = Result.INSTANCE;
                                    TvHomeScreenManager tvHomeScreenManager4 = MainActivityTvHomeKt.getTvHomeScreenManager(mainActivity);
                                    tvHomeScreenManager4.setupPreviewChannels();
                                    tvHomeScreenManager4.ensureOwnChannelsBrowsable();
                                    tvHomeScreenManager4.dumpOwnChannelsState("requestPreviewChannelApprovalIfNeeded_recovery");
                                    objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                                } catch (Throwable th2) {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                }
                                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                if (thM11379exceptionOrNullimpl != null) {
                                    Log.e(str, "Preview channel recovery basarisiz", thM11379exceptionOrNullimpl);
                                }
                                Result.m11375boximpl(objM11376constructorimpl);
                                z2 = false;
                                MainActivityTvHomeKt.isRefreshingPreviewChannels = z2;
                                return Unit.INSTANCE;
                            }
                        }
                        if (i5 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        j2 = this.J$4;
                        long j6 = this.J$3;
                        j4 = this.J$2;
                        long j7 = this.J$1;
                        j3 = this.J$0;
                        i4 = this.I$0;
                        sharedPreferences2 = (SharedPreferences) this.L$2;
                        TvHomeScreenManager tvHomeScreenManager5 = (TvHomeScreenManager) this.L$1;
                        ResultKt.throwOnFailure(obj);
                        tvHomeScreenManager2 = tvHomeScreenManager5;
                        str4 = MainActivityTvHomeKt.TAG_TV_HOME;
                        str3 = MainActivityTvHomeKt.KEY_CHANNEL_VERSION;
                        j5 = j6;
                        j = j7;
                    }
                    tvHomeScreenManager2.ensureOwnChannelsBrowsable();
                    if (i4 != 0) {
                        sharedPreferences2.edit().putInt(str3, 9).apply();
                    }
                    tvHomeScreenManager2.dumpOwnChannelsState("requestPreviewChannelApprovalIfNeeded");
                    str = str4;
                    try {
                        Boxing.boxInt(Log.d(str, "Preview channels guncellendi: continue=" + j3 + ", fav=" + j + ", watch=" + j4 + ", recentTv=" + j5 + ", recentRadio=" + j2));
                        z2 = false;
                    } catch (Exception e2) {
                        e = e2;
                        Log.e(str, "Preview channel kurulumu yapilamadi", e);
                        MainActivity mainActivity2 = this.$this_requestPreviewChannelApprovalIfNeeded;
                        Result.Companion companion3 = Result.INSTANCE;
                        TvHomeScreenManager tvHomeScreenManager6 = MainActivityTvHomeKt.getTvHomeScreenManager(mainActivity2);
                        tvHomeScreenManager6.setupPreviewChannels();
                        tvHomeScreenManager6.ensureOwnChannelsBrowsable();
                        tvHomeScreenManager6.dumpOwnChannelsState("requestPreviewChannelApprovalIfNeeded_recovery");
                        objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                        if (thM11379exceptionOrNullimpl != null) {
                            Log.e(str, "Preview channel recovery basarisiz", thM11379exceptionOrNullimpl);
                        }
                        Result.m11375boximpl(objM11376constructorimpl);
                        z2 = false;
                    }
                    MainActivityTvHomeKt.isRefreshingPreviewChannels = z2;
                    return Unit.INSTANCE;
                    List<VodItemWithProgress> list5 = (List) objBuildVisibleWatchNextItemsForTvHome;
                    this.L$0 = coroutineScope;
                    this.L$1 = tvHomeScreenManager;
                    this.L$2 = sharedPreferences;
                    this.L$3 = SpillingKt.nullOutSpilledVariable(vodDao);
                    this.L$4 = list5;
                    this.I$0 = i;
                    this.label = 2;
                    objBuildVisibleWatchlistPreviewItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(this.$this_requestPreviewChannelApprovalIfNeeded, vodDao, this);
                    if (objBuildVisibleWatchlistPreviewItemsForTvHome != coroutine_suspended) {
                        vodDao2 = vodDao;
                        sharedPreferences2 = sharedPreferences;
                        list = list5;
                        i2 = i;
                        List<WatchlistPreviewItem> list6 = (List) objBuildVisibleWatchlistPreviewItemsForTvHome;
                        jUpdateContinueWatchingChannel = tvHomeScreenManager.updateContinueWatchingChannel(list, list6);
                        SharedPreferences sharedPreferences7 = this.$this_requestPreviewChannelApprovalIfNeeded.getSharedPreferences("favorites", 0);
                        string = sharedPreferences7.getString("global_tv_favorites", null);
                        if (string != null) {
                            vodDao3 = vodDao2;
                            listEmptyList = (List) this.$this_requestPreviewChannelApprovalIfNeeded.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$channels$type$1
                            }.getType());
                            if (listEmptyList == null) {
                                listEmptyList = CollectionsKt.emptyList();
                            }
                        } else {
                            vodDao3 = vodDao2;
                            listEmptyList = CollectionsKt.emptyList();
                        }
                        long jUpdateFavoritesChannel2 = tvHomeScreenManager.updateFavoritesChannel(listEmptyList);
                        jUpdateWatchlistChannel = tvHomeScreenManager.updateWatchlistChannel(list6);
                        tvHomeScreenManager.updateWatchNextRow(list, list6);
                        MainActivityTvHomeKt.isRefreshingWatchNext = false;
                        List<VodItemWithProgress> list7 = list;
                        List<Channel> listLoadRecentChannels3 = MainActivityTvHomeKt.loadRecentChannels(this.$this_requestPreviewChannelApprovalIfNeeded, MainActivityTvHomeKt.PREF_RECENT_TV_FILE, MainActivityTvHomeKt.PREF_RECENT_TV_KEY);
                        List<Channel> listLoadRecentChannels4 = MainActivityTvHomeKt.loadRecentChannels(this.$this_requestPreviewChannelApprovalIfNeeded, "recently_watched_radios", "recently_watched_radios");
                        jUpdateRecentTvChannel = tvHomeScreenManager.updateRecentTvChannel(listLoadRecentChannels3);
                        jUpdateRecentRadioChannel = tvHomeScreenManager.updateRecentRadioChannel(listLoadRecentChannels4);
                        main = Dispatchers.getMain();
                        c01491 = new C01491(jUpdateContinueWatchingChannel, this.$this_requestPreviewChannelApprovalIfNeeded, jUpdateFavoritesChannel2, jUpdateWatchlistChannel, jUpdateRecentTvChannel, jUpdateRecentRadioChannel, null);
                        str3 = str2;
                        List<Channel> list8 = listEmptyList;
                        str4 = MainActivityTvHomeKt.TAG_TV_HOME;
                        j = jUpdateFavoritesChannel2;
                        this.L$0 = coroutineScope;
                        this.L$1 = tvHomeScreenManager;
                        this.L$2 = sharedPreferences2;
                        this.L$3 = SpillingKt.nullOutSpilledVariable(vodDao3);
                        this.L$4 = SpillingKt.nullOutSpilledVariable(list7);
                        this.L$5 = SpillingKt.nullOutSpilledVariable(list6);
                        this.L$6 = SpillingKt.nullOutSpilledVariable(sharedPreferences7);
                        this.L$7 = SpillingKt.nullOutSpilledVariable(string);
                        this.L$8 = SpillingKt.nullOutSpilledVariable(list8);
                        this.L$9 = SpillingKt.nullOutSpilledVariable(listLoadRecentChannels3);
                        this.L$10 = SpillingKt.nullOutSpilledVariable(listLoadRecentChannels4);
                        this.I$0 = i2;
                        this.J$0 = jUpdateContinueWatchingChannel;
                        this.J$1 = j;
                        this.J$2 = jUpdateWatchlistChannel;
                        i3 = i2;
                        this.J$3 = jUpdateRecentTvChannel;
                        this.J$4 = jUpdateRecentRadioChannel;
                        this.label = 3;
                        if (BuildersKt.withContext(main, c01491, this) != coroutine_suspended) {
                            i4 = i3;
                            j2 = jUpdateRecentRadioChannel;
                            j3 = jUpdateContinueWatchingChannel;
                            j4 = jUpdateWatchlistChannel;
                            tvHomeScreenManager2 = tvHomeScreenManager;
                            j5 = jUpdateRecentTvChannel;
                            tvHomeScreenManager2.ensureOwnChannelsBrowsable();
                            if (i4 != 0) {
                                sharedPreferences2.edit().putInt(str3, 9).apply();
                            }
                            tvHomeScreenManager2.dumpOwnChannelsState("requestPreviewChannelApprovalIfNeeded");
                            str = str4;
                            Boxing.boxInt(Log.d(str, "Preview channels guncellendi: continue=" + j3 + ", fav=" + j + ", watch=" + j4 + ", recentTv=" + j5 + ", recentRadio=" + j2));
                            z2 = false;
                            MainActivityTvHomeKt.isRefreshingPreviewChannels = z2;
                            return Unit.INSTANCE;
                        }
                    }
                    return coroutine_suspended;
                } catch (Exception e3) {
                    e = e3;
                    str = MainActivityTvHomeKt.TAG_TV_HOME;
                }
            } catch (Throwable th3) {
                th = th3;
                z = false;
                MainActivityTvHomeKt.isRefreshingPreviewChannels = z;
                throw th;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityTvHome.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityTvHomeKt$requestPreviewChannelApprovalIfNeeded$1$1", f = "MainActivityTvHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01491 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ long $continueChannelId;
            final /* synthetic */ long $favChannelId;
            final /* synthetic */ long $recentRadioChannelId;
            final /* synthetic */ long $recentTvChannelId;
            final /* synthetic */ MainActivity $this_requestPreviewChannelApprovalIfNeeded;
            final /* synthetic */ long $watchChannelId;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01491(long j, MainActivity mainActivity, long j2, long j3, long j4, long j5, Continuation<? super C01491> continuation) {
                super(2, continuation);
                this.$continueChannelId = j;
                this.$this_requestPreviewChannelApprovalIfNeeded = mainActivity;
                this.$favChannelId = j2;
                this.$watchChannelId = j3;
                this.$recentTvChannelId = j4;
                this.$recentRadioChannelId = j5;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01491(this.$continueChannelId, this.$this_requestPreviewChannelApprovalIfNeeded, this.$favChannelId, this.$watchChannelId, this.$recentTvChannelId, this.$recentRadioChannelId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01491) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                long j = this.$continueChannelId;
                if (j != -1) {
                    MainActivityTvHomeKt.requestChannelBrowsable(this.$this_requestPreviewChannelApprovalIfNeeded, j);
                }
                long j2 = this.$favChannelId;
                if (j2 != -1) {
                    MainActivityTvHomeKt.requestChannelBrowsable(this.$this_requestPreviewChannelApprovalIfNeeded, j2);
                }
                long j3 = this.$watchChannelId;
                if (j3 != -1) {
                    MainActivityTvHomeKt.requestChannelBrowsable(this.$this_requestPreviewChannelApprovalIfNeeded, j3);
                }
                long j4 = this.$recentTvChannelId;
                if (j4 != -1) {
                    MainActivityTvHomeKt.requestChannelBrowsable(this.$this_requestPreviewChannelApprovalIfNeeded, j4);
                }
                long j5 = this.$recentRadioChannelId;
                if (j5 != -1) {
                    MainActivityTvHomeKt.requestChannelBrowsable(this.$this_requestPreviewChannelApprovalIfNeeded, j5);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<Channel> loadRecentChannels(MainActivity mainActivity, String str, String str2) {
        List<Channel> listTake;
        String string = mainActivity.getSharedPreferences(str, 0).getString(str2, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            List list = (List) mainActivity.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityTvHomeKt$loadRecentChannels$type$1
            }.getType());
            if (list != null && (listTake = CollectionsKt.take(list, 30)) != null) {
                return listTake;
            }
            return CollectionsKt.emptyList();
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestChannelBrowsable(MainActivity mainActivity, long j) {
        boolean z;
        Exception e;
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        try {
            TvContract.requestChannelBrowsable(mainActivity, j);
        } catch (Exception unused) {
            try {
                mainActivity.startActivity(new Intent(TvContractCompat.ACTION_REQUEST_CHANNEL_BROWSABLE).putExtra(TvContractCompat.EXTRA_CHANNEL_ID, j));
                try {
                    Unit unit = Unit.INSTANCE;
                } catch (Exception e2) {
                    e = e2;
                    z = true;
                    Integer.valueOf(Log.w(TAG_TV_HOME, "requestChannelBrowsable desteklenmiyor: " + e));
                }
            } catch (Exception e3) {
                z = false;
                e = e3;
            }
        }
        z = true;
        if (Build.VERSION.SDK_INT >= 33) {
            return;
        }
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put("browsable", (Integer) 1);
            mainActivity.getContentResolver().update(TvContractCompat.buildChannelUri(j), contentValues, null, null);
        } catch (Exception e4) {
            if (z) {
                return;
            }
            Log.w(TAG_TV_HOME, "Kanal browsable zorlanamadi: " + j, e4);
        }
    }
}
