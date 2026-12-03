package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import androidx.media3.container.MdtaMetadataEntry;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: TvHomeRefreshPersistence.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000T\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u001a\u0010\t\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001H\u0000\u001a \u0010\r\u001a\u00020\u000e2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0000\u001a$\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u00142\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0016\u001a\u00020\u0017H\u0080@¢\u0006\u0002\u0010\u0018\u001a$\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u001a0\u00142\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0016\u001a\u00020\u0017H\u0080@¢\u0006\u0002\u0010\u0018\u001a\u0016\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\n\u001a\u00020\u000bH\u0080@¢\u0006\u0002\u0010\u001d\u001a\u0016\u0010\u001e\u001a\u00020\u001c2\u0006\u0010\n\u001a\u00020\u000bH\u0080@¢\u0006\u0002\u0010\u001d\u001a&\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020 0\u00142\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"TAG_TV_HOME_REFRESH", "", "PREF_RECENT_TV_FILE", "PREF_RECENT_TV_KEY", "PREF_RECENT_RADIO_FILE", "PREF_RECENT_RADIO_KEY", "MAX_TV_HOME_ITEMS", "", "MAX_TV_HOME_CHANNELS", "resolveVodCategoryNameForVisibility", "context", "Landroid/content/Context;", "categoryName", "isVodItemHiddenForVisibility", "", "prefManager", "Lcom/gunes/tv/CategoryPreferenceManager;", "vodItem", "Lcom/gunes/tv/VodItem;", "buildVisibleWatchNextItemsForTvHome", "", "Lcom/gunes/tv/VodItemWithProgress;", "vodDao", "Lcom/gunes/tv/VodDao;", "(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "buildVisibleWatchlistPreviewItemsForTvHome", "Lcom/gunes/tv/WatchlistPreviewItem;", "refreshWatchNextFromStorage", "", "(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "refreshRecentLiveChannelsFromStorage", "loadRecentChannelsForTvHome", "Lcom/gunes/tv/Channel;", "prefFile", "key", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class TvHomeRefreshPersistenceKt {
    private static final int MAX_TV_HOME_CHANNELS = 30;
    private static final int MAX_TV_HOME_ITEMS = 20;
    private static final String PREF_RECENT_RADIO_FILE = "recently_watched_radios";
    private static final String PREF_RECENT_RADIO_KEY = "recently_watched_radios";
    private static final String PREF_RECENT_TV_FILE = "recently_watched";
    private static final String PREF_RECENT_TV_KEY = "recently_watched_channels";
    private static final String TAG_TV_HOME_REFRESH = "TvHomeRefresh";

    /* JADX INFO: renamed from: com.gunes.tv.TvHomeRefreshPersistenceKt$buildVisibleWatchNextItemsForTvHome$1, reason: invalid class name */
    /* JADX INFO: compiled from: TvHomeRefreshPersistence.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TvHomeRefreshPersistenceKt", f = "TvHomeRefreshPersistence.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1}, l = {43, 50}, m = "buildVisibleWatchNextItemsForTvHome", n = {"context", "vodDao", "prefManager", "context", "vodDao", "prefManager", "playbackStates", FirebaseAnalytics.Param.ITEMS, RemoteConfigConstants.ResponseFieldKey.STATE, "progress"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "L$7"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TvHomeRefreshPersistence.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TvHomeRefreshPersistenceKt", f = "TvHomeRefreshPersistence.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {74, MdtaMetadataEntry.TYPE_INDICATOR_8_BIT_UNSIGNED_INT}, m = "buildVisibleWatchlistPreviewItemsForTvHome", n = {"context", "vodDao", "prefManager", "context", "vodDao", "prefManager", "$this$mapNotNull$iv", "$this$mapNotNullTo$iv$iv", "destination$iv$iv", "$this$forEach$iv$iv$iv", "element$iv$iv$iv", "element$iv$iv", "item", "$i$f$mapNotNull", "$i$f$mapNotNullTo", "$i$f$forEach", "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv", "$i$a$-mapNotNull-TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$2"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$8", "L$9", "L$10", "I$0", "I$1", "I$2", "I$3", "I$4"}, v = 1)
    static final class C06871 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        int I$4;
        Object L$0;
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
        /* synthetic */ Object result;

        C06871(Continuation<? super C06871> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.TvHomeRefreshPersistenceKt$refreshWatchNextFromStorage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TvHomeRefreshPersistence.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TvHomeRefreshPersistenceKt", f = "TvHomeRefreshPersistence.kt", i = {0, 0, 0, 1, 1, 1, 1}, l = {92, 93}, m = "refreshWatchNextFromStorage", n = {"context", "appContext", "vodDao", "context", "appContext", "vodDao", FirebaseAnalytics.Param.ITEMS}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class C06881 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C06881(Continuation<? super C06881> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TvHomeRefreshPersistenceKt.refreshWatchNextFromStorage(null, this);
        }
    }

    public static final String resolveVodCategoryNameForVisibility(Context context, String str) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        String string2 = context.getString(R.string.vod_category_other);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        String str2 = string;
        return (str2 == null || str2.length() == 0 || Intrinsics.areEqual(string, "Diğer") || Intrinsics.areEqual(string, "DiÄŸer")) ? string2 : string;
    }

    public static final boolean isVodItemHiddenForVisibility(Context context, CategoryPreferenceManager prefManager, VodItem vodItem) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(prefManager, "prefManager");
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        String strResolveVodCategoryNameForVisibility = resolveVodCategoryNameForVisibility(context, vodItem.getCategory());
        Set<String> hiddenCategories = prefManager.getHiddenCategories(vodItem.getSourceId(), vodItem.getType());
        if ((hiddenCategories instanceof Collection) && hiddenCategories.isEmpty()) {
            return false;
        }
        Iterator<T> it = hiddenCategories.iterator();
        while (it.hasNext()) {
            if (Intrinsics.areEqual(resolveVodCategoryNameForVisibility(context, (String) it.next()), strResolveVodCategoryNameForVisibility)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:39:0x00bf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x009f A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:? A[PHI: r1 r5 r7 r8 r9 r10
      PHI (r1v3 java.util.Iterator) = (r1v2 java.util.Iterator), (r1v4 java.util.Iterator), (r1v4 java.util.Iterator), (r1v4 java.util.Iterator) binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE]
      PHI (r5v6 java.util.List) = (r5v5 java.util.List), (r5v8 java.util.List), (r5v8 java.util.List), (r5v8 java.util.List) binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE]
      PHI (r7v4 java.util.List) = (r7v3 java.util.List), (r7v5 java.util.List), (r7v5 java.util.List), (r7v5 java.util.List) binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE]
      PHI (r8v2 com.gunes.tv.CategoryPreferenceManager) = 
      (r8v1 com.gunes.tv.CategoryPreferenceManager)
      (r8v3 com.gunes.tv.CategoryPreferenceManager)
      (r8v3 com.gunes.tv.CategoryPreferenceManager)
      (r8v3 com.gunes.tv.CategoryPreferenceManager)
     binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE]
      PHI (r9v2 com.gunes.tv.VodDao) = (r9v1 com.gunes.tv.VodDao), (r9v3 com.gunes.tv.VodDao), (r9v3 com.gunes.tv.VodDao), (r9v3 com.gunes.tv.VodDao) binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE]
      PHI (r10v1 android.content.Context) = 
      (r10v0 android.content.Context)
      (r10v2 android.content.Context)
      (r10v2 android.content.Context)
      (r10v2 android.content.Context)
     binds: [B:19:0x008b, B:31:0x00f0, B:34:0x00f7, B:36:0x011b] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0088, code lost:
    
        if (r5 == r4) goto L29;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x00ea, code lost:
    
        if (r2 == r4) goto L29;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x00ec, code lost:
    
        return r4;
     */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00ea -> B:30:0x00ed). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object buildVisibleWatchNextItemsForTvHome(android.content.Context r21, com.gunes.tv.VodDao r22, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.VodItemWithProgress>> r23) {
        /*
            Method dump skipped, instruction units count: 286
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(android.content.Context, com.gunes.tv.VodDao, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:25:0x0111  */
    /* JADX WARN: Code duplicated, block: B:28:0x0118  */
    /* JADX WARN: Code duplicated, block: B:31:0x0120  */
    /* JADX WARN: Code duplicated, block: B:33:0x0124  */
    /* JADX WARN: Code duplicated, block: B:35:0x012a  */
    /* JADX WARN: Code duplicated, block: B:38:0x0134  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:25:0x0111 -> B:26:0x0114). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object buildVisibleWatchlistPreviewItemsForTvHome(android.content.Context r18, com.gunes.tv.VodDao r19, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.WatchlistPreviewItem>> r20) {
        /*
            Method dump skipped, instruction units count: 316
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(android.content.Context, com.gunes.tv.VodDao, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object refreshWatchNextFromStorage(Context context, Continuation<? super Unit> continuation) {
        C06881 c06881;
        Context context2;
        VodDao vodDao;
        Context context3;
        List<VodItemWithProgress> list;
        Context context4;
        if (continuation instanceof C06881) {
            c06881 = (C06881) continuation;
            if ((c06881.label & Integer.MIN_VALUE) != 0) {
                c06881.label -= Integer.MIN_VALUE;
            } else {
                c06881 = new C06881(continuation);
            }
        } else {
            c06881 = new C06881(continuation);
        }
        Object obj = c06881.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06881.label;
        try {
            if (i != 0) {
                if (i == 1) {
                    vodDao = (VodDao) c06881.L$2;
                    context3 = (Context) c06881.L$1;
                    context2 = (Context) c06881.L$0;
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    list = (List) c06881.L$3;
                    context4 = (Context) c06881.L$1;
                    ResultKt.throwOnFailure(obj);
                }
                List<WatchlistPreviewItem> list2 = (List) obj;
                Intrinsics.checkNotNull(context4);
                TvHomeScreenManager tvHomeScreenManager = new TvHomeScreenManager(context4);
                tvHomeScreenManager.updateWatchNextRow(list, list2);
                tvHomeScreenManager.updateContinueWatchingChannel(list, list2);
                return Unit.INSTANCE;
            }
            ResultKt.throwOnFailure(obj);
            Context applicationContext = context.getApplicationContext();
            MainActivity.Companion companion = MainActivity.INSTANCE;
            Intrinsics.checkNotNull(applicationContext);
            if (!companion.isTvDevice(applicationContext)) {
                return Unit.INSTANCE;
            }
            VodDao vodDao2 = VodDatabase.INSTANCE.getDatabase(applicationContext).vodDao();
            c06881.L$0 = SpillingKt.nullOutSpilledVariable(context);
            c06881.L$1 = applicationContext;
            c06881.L$2 = vodDao2;
            c06881.label = 1;
            Object objBuildVisibleWatchNextItemsForTvHome = buildVisibleWatchNextItemsForTvHome(applicationContext, vodDao2, c06881);
            if (objBuildVisibleWatchNextItemsForTvHome != coroutine_suspended) {
                context2 = context;
                vodDao = vodDao2;
                context3 = applicationContext;
                obj = objBuildVisibleWatchNextItemsForTvHome;
            }
            return coroutine_suspended;
            List<VodItemWithProgress> list3 = (List) obj;
            Intrinsics.checkNotNull(context3);
            c06881.L$0 = SpillingKt.nullOutSpilledVariable(context2);
            c06881.L$1 = context3;
            c06881.L$2 = SpillingKt.nullOutSpilledVariable(vodDao);
            c06881.L$3 = list3;
            c06881.label = 2;
            Object objBuildVisibleWatchlistPreviewItemsForTvHome = buildVisibleWatchlistPreviewItemsForTvHome(context3, vodDao, c06881);
            if (objBuildVisibleWatchlistPreviewItemsForTvHome != coroutine_suspended) {
                obj = objBuildVisibleWatchlistPreviewItemsForTvHome;
                list = list3;
                context4 = context3;
                List<WatchlistPreviewItem> list4 = (List) obj;
                Intrinsics.checkNotNull(context4);
                TvHomeScreenManager tvHomeScreenManager2 = new TvHomeScreenManager(context4);
                tvHomeScreenManager2.updateWatchNextRow(list, list4);
                tvHomeScreenManager2.updateContinueWatchingChannel(list, list4);
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        } catch (Exception e) {
            Log.e(TAG_TV_HOME_REFRESH, "Watch Next storage refresh failed", e);
        }
    }

    public static final Object refreshRecentLiveChannelsFromStorage(Context context, Continuation<? super Unit> continuation) {
        Context applicationContext = context.getApplicationContext();
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Intrinsics.checkNotNull(applicationContext);
        if (!companion.isTvDevice(applicationContext)) {
            return Unit.INSTANCE;
        }
        try {
            TvHomeScreenManager tvHomeScreenManager = new TvHomeScreenManager(applicationContext);
            List<Channel> listLoadRecentChannelsForTvHome = loadRecentChannelsForTvHome(applicationContext, PREF_RECENT_TV_FILE, PREF_RECENT_TV_KEY);
            List<Channel> listLoadRecentChannelsForTvHome2 = loadRecentChannelsForTvHome(applicationContext, "recently_watched_radios", "recently_watched_radios");
            tvHomeScreenManager.updateRecentTvChannel(listLoadRecentChannelsForTvHome);
            tvHomeScreenManager.updateRecentRadioChannel(listLoadRecentChannelsForTvHome2);
        } catch (Exception e) {
            Log.e(TAG_TV_HOME_REFRESH, "Recent live storage refresh failed", e);
        }
        return Unit.INSTANCE;
    }

    private static final List<Channel> loadRecentChannelsForTvHome(Context context, String str, String str2) {
        List<Channel> listTake;
        String string = context.getSharedPreferences(str, 0).getString(str2, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            List list = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvHomeRefreshPersistenceKt$loadRecentChannelsForTvHome$type$1
            }.getType());
            if (list != null && (listTake = CollectionsKt.take(list, 30)) != null) {
                return listTake;
            }
            return CollectionsKt.emptyList();
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }
}
