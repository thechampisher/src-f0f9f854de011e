package com.gunes.tv;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.List;
import kotlin.Metadata;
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
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: TvChannelInitializerReceiver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\b\u0007\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0017J&\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eH\u0002¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/TvChannelInitializerReceiver;", "Landroid/content/BroadcastReceiver;", "<init>", "()V", "onReceive", "", "context", "Landroid/content/Context;", "intent", "Landroid/content/Intent;", "loadRecentChannels", "", "Lcom/gunes/tv/Channel;", "fileName", "", "key", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class TvChannelInitializerReceiver extends BroadcastReceiver {
    private static final String PREF_RECENT_RADIO_FILE = "recently_watched_radios";
    private static final String PREF_RECENT_RADIO_KEY = "recently_watched_radios";
    private static final String PREF_RECENT_TV_FILE = "recently_watched";
    private static final String PREF_RECENT_TV_KEY = "recently_watched_channels";
    private static final String TAG = "TvChannelInit";
    public static final int $stable = 8;

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(intent, "intent");
        if (Intrinsics.areEqual(intent.getAction(), TvContractCompat.ACTION_INITIALIZE_PROGRAMS)) {
            Log.d(TAG, "Launcher kanal baslatma istegi gonderdi");
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new AnonymousClass1(context, this, goAsync(), null), 3, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1, reason: invalid class name */
    /* JADX INFO: compiled from: TvChannelInitializerReceiver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.TvChannelInitializerReceiver$onReceive$1", f = "TvChannelInitializerReceiver.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1}, l = {30, 31}, m = "invokeSuspend", n = {"appContext", "mgr", "db", "vodDao", "appContext", "mgr", "db", "vodDao", "continueItems"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ BroadcastReceiver.PendingResult $pendingResult;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        final /* synthetic */ TvChannelInitializerReceiver this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, TvChannelInitializerReceiver tvChannelInitializerReceiver, BroadcastReceiver.PendingResult pendingResult, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$context = context;
            this.this$0 = tvChannelInitializerReceiver;
            this.$pendingResult = pendingResult;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$context, this.this$0, this.$pendingResult, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:31:0x00cf  */
        /* JADX WARN: Code duplicated, block: B:34:0x00de A[Catch: Exception -> 0x0175, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:38:0x0107 A[Catch: Exception -> 0x0175, all -> 0x02d3, TRY_LEAVE, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:43:0x0139 A[Catch: Exception -> 0x0173, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:44:0x0153 A[Catch: Exception -> 0x0173, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:67:0x01b3 A[Catch: Exception -> 0x0222, all -> 0x02d3, TRY_ENTER, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:69:0x01c9 A[Catch: Exception -> 0x0222, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:72:0x01d6 A[Catch: Exception -> 0x0222, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:73:0x01f0 A[Catch: Exception -> 0x0222, all -> 0x02d3, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:74:0x0209 A[Catch: Exception -> 0x0222, all -> 0x02d3, TRY_LEAVE, TryCatch #3 {all -> 0x02d3, Exception -> 0x02d5, blocks: (B:7:0x0037, B:32:0x00d3, B:34:0x00de, B:37:0x00e8, B:41:0x0130, B:43:0x0139, B:45:0x016f, B:64:0x019f, B:67:0x01b3, B:69:0x01c9, B:70:0x01cd, B:72:0x01d6, B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:89:0x02ca, B:85:0x02a6, B:81:0x0260, B:88:0x02bf, B:73:0x01f0, B:74:0x0209, B:77:0x0223, B:44:0x0153, B:38:0x0107, B:40:0x0114, B:62:0x0193, B:14:0x005d, B:26:0x00a7, B:28:0x00b7, B:19:0x006f, B:20:0x007d, B:22:0x0090, B:94:0x02d6), top: B:104:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:80:0x0242 A[Catch: Exception -> 0x02be, all -> 0x02d3, TryCatch #2 {Exception -> 0x02be, blocks: (B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:85:0x02a6, B:81:0x0260), top: B:103:0x022a }] */
        /* JADX WARN: Code duplicated, block: B:81:0x0260 A[Catch: Exception -> 0x02be, all -> 0x02d3, TryCatch #2 {Exception -> 0x02be, blocks: (B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:85:0x02a6, B:81:0x0260), top: B:103:0x022a }] */
        /* JADX WARN: Code duplicated, block: B:84:0x0286 A[Catch: Exception -> 0x02be, all -> 0x02d3, TryCatch #2 {Exception -> 0x02be, blocks: (B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:85:0x02a6, B:81:0x0260), top: B:103:0x022a }] */
        /* JADX WARN: Code duplicated, block: B:85:0x02a6 A[Catch: Exception -> 0x02be, all -> 0x02d3, TRY_LEAVE, TryCatch #2 {Exception -> 0x02be, blocks: (B:78:0x022a, B:80:0x0242, B:82:0x0277, B:84:0x0286, B:85:0x02a6, B:81:0x0260), top: B:103:0x022a }] */
        /* JADX WARN: Instruction removed from duplicated block: B:43:0x0139, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:72:0x01d6, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:80:0x0242, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:84:0x0286, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            TvHomeScreenManager tvHomeScreenManager;
            Context context;
            TvHomeScreenManager tvHomeScreenManager2;
            VodDatabase database;
            Object objBuildVisibleWatchNextItemsForTvHome;
            VodDao vodDao;
            TvHomeScreenManager tvHomeScreenManager3;
            TvHomeScreenManager tvHomeScreenManager4;
            List<VodItemWithProgress> list;
            Object objBuildVisibleWatchlistPreviewItemsForTvHome;
            List<VodItemWithProgress> list2;
            Context context2;
            TvHomeScreenManager tvHomeScreenManager5;
            List<Channel> listLoadRecentChannels;
            List<Channel> listLoadRecentChannels2;
            String string;
            List<Channel> listEmptyList;
            List<WatchlistPreviewItem> list3;
            String str = "Son Dinlenen Radyo: ";
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    Context applicationContext = this.$context.getApplicationContext();
                    Intrinsics.checkNotNull(applicationContext);
                    TvHomeScreenManager tvHomeScreenManager6 = new TvHomeScreenManager(applicationContext);
                    try {
                        database = VodDatabase.INSTANCE.getDatabase(applicationContext);
                        VodDao vodDao2 = database.vodDao();
                        AnonymousClass1 anonymousClass1 = this;
                        this.L$0 = applicationContext;
                        this.L$1 = tvHomeScreenManager6;
                        tvHomeScreenManager = tvHomeScreenManager6;
                        try {
                            this.L$2 = SpillingKt.nullOutSpilledVariable(database);
                            this.L$3 = vodDao2;
                            this.label = 1;
                            objBuildVisibleWatchNextItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchNextItemsForTvHome(applicationContext, vodDao2, anonymousClass1);
                            if (objBuildVisibleWatchNextItemsForTvHome != coroutine_suspended) {
                                context = applicationContext;
                                vodDao = vodDao2;
                                tvHomeScreenManager3 = tvHomeScreenManager;
                                list = (List) objBuildVisibleWatchNextItemsForTvHome;
                                Intrinsics.checkNotNull(context);
                                VodDatabase vodDatabase = database;
                                AnonymousClass1 anonymousClass2 = this;
                                this.L$0 = context;
                                this.L$1 = tvHomeScreenManager3;
                                tvHomeScreenManager4 = tvHomeScreenManager3;
                                this.L$2 = SpillingKt.nullOutSpilledVariable(vodDatabase);
                                this.L$3 = SpillingKt.nullOutSpilledVariable(vodDao);
                                this.L$4 = list;
                                this.label = 2;
                                objBuildVisibleWatchlistPreviewItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(context, vodDao, anonymousClass2);
                                if (objBuildVisibleWatchlistPreviewItemsForTvHome != coroutine_suspended) {
                                    list2 = list;
                                    context2 = context;
                                    tvHomeScreenManager5 = tvHomeScreenManager4;
                                    list3 = (List) objBuildVisibleWatchlistPreviewItemsForTvHome;
                                    if (list2.isEmpty()) {
                                        tvHomeScreenManager5.updateContinueWatchingChannel(list2, list3);
                                        str = "Son Dinlenen Radyo: ";
                                        Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: " + list2.size() + " devam, " + list3.size() + " sonra izle program eklendi");
                                        if (!list3.isEmpty()) {
                                            tvHomeScreenManager5.updateWatchlistChannel(list3);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: " + list3.size() + " program eklendi");
                                        } else {
                                            String string2 = context2.getString(R.string.tv_preview_channel_watchlist_title);
                                            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                                            String string3 = context2.getString(R.string.tv_preview_channel_watchlist_desc);
                                            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_watchlist", string2, string3);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: bos kanal olusturuldu");
                                        }
                                        tvHomeScreenManager5.updateWatchNextRow(list2, list3);
                                        string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                                        if (string != null) {
                                            listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                            }.getType());
                                            if (listEmptyList == null) {
                                                listEmptyList = CollectionsKt.emptyList();
                                            }
                                            if (!listEmptyList.isEmpty()) {
                                                tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                                Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                            } else {
                                                String string4 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                                                String string5 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
                                                tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string4, string5);
                                                Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                            }
                                        } else {
                                            String string6 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                            Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
                                            String string7 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                            Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string6, string7);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                        }
                                        TvChannelInitializerReceiver tvChannelInitializerReceiver = this.this$0;
                                        Intrinsics.checkNotNull(context2);
                                        listLoadRecentChannels = tvChannelInitializerReceiver.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                                        if (!listLoadRecentChannels.isEmpty()) {
                                            tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                                        } else {
                                            String string8 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                                            Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
                                            String string9 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                                            Intrinsics.checkNotNullExpressionValue(string9, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string8, string9);
                                        }
                                        listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                                        if (!listLoadRecentChannels2.isEmpty()) {
                                            tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                                        } else {
                                            String string10 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                                            Intrinsics.checkNotNullExpressionValue(string10, "getString(...)");
                                            String string11 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                                            Intrinsics.checkNotNullExpressionValue(string11, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string10, string11);
                                        }
                                        tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                                        tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                                    } else {
                                        tvHomeScreenManager5.updateContinueWatchingChannel(list2, list3);
                                        str = "Son Dinlenen Radyo: ";
                                        Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: " + list2.size() + " devam, " + list3.size() + " sonra izle program eklendi");
                                        if (!list3.isEmpty()) {
                                            tvHomeScreenManager5.updateWatchlistChannel(list3);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: " + list3.size() + " program eklendi");
                                        } else {
                                            String string12 = context2.getString(R.string.tv_preview_channel_watchlist_title);
                                            Intrinsics.checkNotNullExpressionValue(string12, "getString(...)");
                                            String string13 = context2.getString(R.string.tv_preview_channel_watchlist_desc);
                                            Intrinsics.checkNotNullExpressionValue(string13, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_watchlist", string12, string13);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: bos kanal olusturuldu");
                                        }
                                        tvHomeScreenManager5.updateWatchNextRow(list2, list3);
                                        string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                                        if (string != null) {
                                            listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                            }.getType());
                                            if (listEmptyList == null) {
                                                listEmptyList = CollectionsKt.emptyList();
                                            }
                                            if (!listEmptyList.isEmpty()) {
                                                tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                                Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                            } else {
                                                String string14 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                Intrinsics.checkNotNullExpressionValue(string14, "getString(...)");
                                                String string15 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                Intrinsics.checkNotNullExpressionValue(string15, "getString(...)");
                                                tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string14, string15);
                                                Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                            }
                                        } else {
                                            String string16 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                            Intrinsics.checkNotNullExpressionValue(string16, "getString(...)");
                                            String string17 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                            Intrinsics.checkNotNullExpressionValue(string17, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string16, string17);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                        }
                                        TvChannelInitializerReceiver tvChannelInitializerReceiver2 = this.this$0;
                                        Intrinsics.checkNotNull(context2);
                                        listLoadRecentChannels = tvChannelInitializerReceiver2.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                                        if (!listLoadRecentChannels.isEmpty()) {
                                            tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                                        } else {
                                            String string18 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                                            Intrinsics.checkNotNullExpressionValue(string18, "getString(...)");
                                            String string19 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                                            Intrinsics.checkNotNullExpressionValue(string19, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string18, string19);
                                        }
                                        listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                                        if (!listLoadRecentChannels2.isEmpty()) {
                                            tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                                        } else {
                                            String string110 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                                            Intrinsics.checkNotNullExpressionValue(string110, "getString(...)");
                                            String string111 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                                            Intrinsics.checkNotNullExpressionValue(string111, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string110, string111);
                                        }
                                        tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                                        tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                                    }
                                }
                            }
                            return coroutine_suspended;
                        } catch (Exception e) {
                            e = e;
                            context = applicationContext;
                            tvHomeScreenManager2 = tvHomeScreenManager;
                        }
                    } catch (Exception e2) {
                        e = e2;
                        tvHomeScreenManager = tvHomeScreenManager6;
                    }
                } else {
                    try {
                        try {
                            if (i == 1) {
                                vodDao = (VodDao) this.L$3;
                                VodDatabase vodDatabase2 = (VodDatabase) this.L$2;
                                tvHomeScreenManager3 = (TvHomeScreenManager) this.L$1;
                                Context context3 = (Context) this.L$0;
                                try {
                                    ResultKt.throwOnFailure(obj);
                                    context = context3;
                                    database = vodDatabase2;
                                    objBuildVisibleWatchNextItemsForTvHome = obj;
                                    try {
                                        list = (List) objBuildVisibleWatchNextItemsForTvHome;
                                        Intrinsics.checkNotNull(context);
                                        VodDatabase vodDatabase3 = database;
                                        AnonymousClass1 anonymousClass3 = this;
                                        this.L$0 = context;
                                        this.L$1 = tvHomeScreenManager3;
                                        tvHomeScreenManager4 = tvHomeScreenManager3;
                                        try {
                                            this.L$2 = SpillingKt.nullOutSpilledVariable(vodDatabase3);
                                            this.L$3 = SpillingKt.nullOutSpilledVariable(vodDao);
                                            this.L$4 = list;
                                            this.label = 2;
                                            objBuildVisibleWatchlistPreviewItemsForTvHome = TvHomeRefreshPersistenceKt.buildVisibleWatchlistPreviewItemsForTvHome(context, vodDao, anonymousClass3);
                                            if (objBuildVisibleWatchlistPreviewItemsForTvHome != coroutine_suspended) {
                                                list2 = list;
                                                context2 = context;
                                                tvHomeScreenManager5 = tvHomeScreenManager4;
                                                list3 = (List) objBuildVisibleWatchlistPreviewItemsForTvHome;
                                                if (list2.isEmpty()) {
                                                    tvHomeScreenManager5.updateContinueWatchingChannel(list2, list3);
                                                    str = "Son Dinlenen Radyo: ";
                                                    Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: " + list2.size() + " devam, " + list3.size() + " sonra izle program eklendi");
                                                    if (!list3.isEmpty()) {
                                                        tvHomeScreenManager5.updateWatchlistChannel(list3);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: " + list3.size() + " program eklendi");
                                                    } else {
                                                        String string112 = context2.getString(R.string.tv_preview_channel_watchlist_title);
                                                        Intrinsics.checkNotNullExpressionValue(string112, "getString(...)");
                                                        String string113 = context2.getString(R.string.tv_preview_channel_watchlist_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string113, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_watchlist", string112, string113);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: bos kanal olusturuldu");
                                                    }
                                                    tvHomeScreenManager5.updateWatchNextRow(list2, list3);
                                                    string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                                                    if (string != null) {
                                                        listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                                        }.getType());
                                                        if (listEmptyList == null) {
                                                            listEmptyList = CollectionsKt.emptyList();
                                                        }
                                                        if (!listEmptyList.isEmpty()) {
                                                            tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                                        } else {
                                                            String string114 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                            Intrinsics.checkNotNullExpressionValue(string114, "getString(...)");
                                                            String string115 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                            Intrinsics.checkNotNullExpressionValue(string115, "getString(...)");
                                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string114, string115);
                                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                                        }
                                                    } else {
                                                        String string116 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                        Intrinsics.checkNotNullExpressionValue(string116, "getString(...)");
                                                        String string117 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string117, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string116, string117);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                                    }
                                                    TvChannelInitializerReceiver tvChannelInitializerReceiver3 = this.this$0;
                                                    Intrinsics.checkNotNull(context2);
                                                    listLoadRecentChannels = tvChannelInitializerReceiver3.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                                                    if (!listLoadRecentChannels.isEmpty()) {
                                                        tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                                                        Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                                                    } else {
                                                        String string118 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                                                        Intrinsics.checkNotNullExpressionValue(string118, "getString(...)");
                                                        String string119 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string119, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string118, string119);
                                                    }
                                                    listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                                                    if (!listLoadRecentChannels2.isEmpty()) {
                                                        tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                                                        Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                                                    } else {
                                                        String string1110 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                                                        Intrinsics.checkNotNullExpressionValue(string1110, "getString(...)");
                                                        String string1111 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string1111, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string1110, string1111);
                                                    }
                                                    tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                                                    tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                                                } else {
                                                    tvHomeScreenManager5.updateContinueWatchingChannel(list2, list3);
                                                    str = "Son Dinlenen Radyo: ";
                                                    Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: " + list2.size() + " devam, " + list3.size() + " sonra izle program eklendi");
                                                    if (!list3.isEmpty()) {
                                                        tvHomeScreenManager5.updateWatchlistChannel(list3);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: " + list3.size() + " program eklendi");
                                                    } else {
                                                        String string1112 = context2.getString(R.string.tv_preview_channel_watchlist_title);
                                                        Intrinsics.checkNotNullExpressionValue(string1112, "getString(...)");
                                                        String string1113 = context2.getString(R.string.tv_preview_channel_watchlist_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string1113, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_watchlist", string1112, string1113);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: bos kanal olusturuldu");
                                                    }
                                                    tvHomeScreenManager5.updateWatchNextRow(list2, list3);
                                                    string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                                                    if (string != null) {
                                                        listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                                        }.getType());
                                                        if (listEmptyList == null) {
                                                            listEmptyList = CollectionsKt.emptyList();
                                                        }
                                                        if (!listEmptyList.isEmpty()) {
                                                            tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                                        } else {
                                                            String string1114 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                            Intrinsics.checkNotNullExpressionValue(string1114, "getString(...)");
                                                            String string1115 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                            Intrinsics.checkNotNullExpressionValue(string1115, "getString(...)");
                                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string1114, string1115);
                                                            Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                                        }
                                                    } else {
                                                        String string1116 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                                        Intrinsics.checkNotNullExpressionValue(string1116, "getString(...)");
                                                        String string1117 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string1117, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string1116, string1117);
                                                        Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                                    }
                                                    TvChannelInitializerReceiver tvChannelInitializerReceiver4 = this.this$0;
                                                    Intrinsics.checkNotNull(context2);
                                                    listLoadRecentChannels = tvChannelInitializerReceiver4.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                                                    if (!listLoadRecentChannels.isEmpty()) {
                                                        tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                                                        Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                                                    } else {
                                                        String string1118 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                                                        Intrinsics.checkNotNullExpressionValue(string1118, "getString(...)");
                                                        String string1119 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string1119, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string1118, string1119);
                                                    }
                                                    listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                                                    if (!listLoadRecentChannels2.isEmpty()) {
                                                        tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                                                        Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                                                    } else {
                                                        String string11110 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                                                        Intrinsics.checkNotNullExpressionValue(string11110, "getString(...)");
                                                        String string11111 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                                                        Intrinsics.checkNotNullExpressionValue(string11111, "getString(...)");
                                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string11110, string11111);
                                                    }
                                                    tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                                                    tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                                                }
                                            }
                                            return coroutine_suspended;
                                        } catch (Exception e3) {
                                            e = e3;
                                            tvHomeScreenManager2 = tvHomeScreenManager4;
                                        }
                                    } catch (Exception e4) {
                                        e = e4;
                                        tvHomeScreenManager4 = tvHomeScreenManager3;
                                    }
                                } catch (Exception e5) {
                                    e = e5;
                                    str = "Son Dinlenen Radyo: ";
                                    tvHomeScreenManager2 = tvHomeScreenManager3;
                                    context = context3;
                                }
                            } else {
                                if (i != 2) {
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                }
                                list2 = (List) this.L$4;
                                tvHomeScreenManager2 = (TvHomeScreenManager) this.L$1;
                                context = (Context) this.L$0;
                                try {
                                    ResultKt.throwOnFailure(obj);
                                    context2 = context;
                                    tvHomeScreenManager5 = tvHomeScreenManager2;
                                    objBuildVisibleWatchlistPreviewItemsForTvHome = obj;
                                    try {
                                        list3 = (List) objBuildVisibleWatchlistPreviewItemsForTvHome;
                                        if (list2.isEmpty() || !list3.isEmpty()) {
                                            tvHomeScreenManager5.updateContinueWatchingChannel(list2, list3);
                                            str = "Son Dinlenen Radyo: ";
                                            try {
                                                Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: " + list2.size() + " devam, " + list3.size() + " sonra izle program eklendi");
                                            } catch (Exception e6) {
                                                e = e6;
                                                tvHomeScreenManager2 = tvHomeScreenManager5;
                                                context = context2;
                                                Log.w(TvChannelInitializerReceiver.TAG, "Database okunamadi, bos kanallar olusturuluyor", e);
                                                tvHomeScreenManager2.setupPreviewChannels();
                                                context2 = context;
                                                tvHomeScreenManager5 = tvHomeScreenManager2;
                                            }
                                        } else {
                                            String string20 = context2.getString(R.string.tv_preview_channel_continue_title);
                                            Intrinsics.checkNotNullExpressionValue(string20, "getString(...)");
                                            String string21 = context2.getString(R.string.tv_preview_channel_continue_desc);
                                            Intrinsics.checkNotNullExpressionValue(string21, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_continue", string20, string21);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Izlemeye Devam Et: bos kanal olusturuldu");
                                            str = "Son Dinlenen Radyo: ";
                                        }
                                        if (!list3.isEmpty()) {
                                            tvHomeScreenManager5.updateWatchlistChannel(list3);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: " + list3.size() + " program eklendi");
                                        } else {
                                            String string11112 = context2.getString(R.string.tv_preview_channel_watchlist_title);
                                            Intrinsics.checkNotNullExpressionValue(string11112, "getString(...)");
                                            String string11113 = context2.getString(R.string.tv_preview_channel_watchlist_desc);
                                            Intrinsics.checkNotNullExpressionValue(string11113, "getString(...)");
                                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_watchlist", string11112, string11113);
                                            Log.d(TvChannelInitializerReceiver.TAG, "Sonra Izle: bos kanal olusturuldu");
                                        }
                                        tvHomeScreenManager5.updateWatchNextRow(list2, list3);
                                    } catch (Exception e7) {
                                        e = e7;
                                        str = "Son Dinlenen Radyo: ";
                                    }
                                } catch (Exception e8) {
                                    e = e8;
                                    str = "Son Dinlenen Radyo: ";
                                }
                                string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                                if (string != null) {
                                    listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                    }.getType());
                                    if (listEmptyList == null) {
                                        listEmptyList = CollectionsKt.emptyList();
                                    }
                                    if (!listEmptyList.isEmpty()) {
                                        tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                        Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                    } else {
                                        String string11114 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                        Intrinsics.checkNotNullExpressionValue(string11114, "getString(...)");
                                        String string11115 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                        Intrinsics.checkNotNullExpressionValue(string11115, "getString(...)");
                                        tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string11114, string11115);
                                        Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                    }
                                } else {
                                    String string11116 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                    Intrinsics.checkNotNullExpressionValue(string11116, "getString(...)");
                                    String string11117 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                    Intrinsics.checkNotNullExpressionValue(string11117, "getString(...)");
                                    tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string11116, string11117);
                                    Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                }
                                TvChannelInitializerReceiver tvChannelInitializerReceiver5 = this.this$0;
                                Intrinsics.checkNotNull(context2);
                                listLoadRecentChannels = tvChannelInitializerReceiver5.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                                if (!listLoadRecentChannels.isEmpty()) {
                                    tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                                    Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                                } else {
                                    String string11118 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                                    Intrinsics.checkNotNullExpressionValue(string11118, "getString(...)");
                                    String string11119 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                                    Intrinsics.checkNotNullExpressionValue(string11119, "getString(...)");
                                    tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string11118, string11119);
                                }
                                listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                                if (!listLoadRecentChannels2.isEmpty()) {
                                    tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                                    Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                                } else {
                                    String string111110 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                                    Intrinsics.checkNotNullExpressionValue(string111110, "getString(...)");
                                    String string111111 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                                    Intrinsics.checkNotNullExpressionValue(string111111, "getString(...)");
                                    tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string111110, string111111);
                                }
                                tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                                tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                            }
                            string = context2.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
                            if (string != null) {
                                listEmptyList = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$onReceive$1$type$1
                                }.getType());
                                if (listEmptyList == null) {
                                    listEmptyList = CollectionsKt.emptyList();
                                }
                                if (!listEmptyList.isEmpty()) {
                                    tvHomeScreenManager5.updateFavoritesChannel(listEmptyList);
                                    Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: " + listEmptyList.size() + " program eklendi");
                                } else {
                                    String string111112 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                    Intrinsics.checkNotNullExpressionValue(string111112, "getString(...)");
                                    String string111113 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                    Intrinsics.checkNotNullExpressionValue(string111113, "getString(...)");
                                    tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string111112, string111113);
                                    Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                                }
                            } else {
                                String string111114 = context2.getString(R.string.tv_preview_channel_favorites_title);
                                Intrinsics.checkNotNullExpressionValue(string111114, "getString(...)");
                                String string111115 = context2.getString(R.string.tv_preview_channel_favorites_desc);
                                Intrinsics.checkNotNullExpressionValue(string111115, "getString(...)");
                                tvHomeScreenManager5.setupSingleChannel("preview_channel_id_favorites", string111114, string111115);
                                Log.d(TvChannelInitializerReceiver.TAG, "Favori Kanallar: bos kanal olusturuldu");
                            }
                        } catch (Exception e9) {
                            Log.w(TvChannelInitializerReceiver.TAG, "Favori kanallar okunamadi", e9);
                        }
                        TvChannelInitializerReceiver tvChannelInitializerReceiver6 = this.this$0;
                        Intrinsics.checkNotNull(context2);
                        listLoadRecentChannels = tvChannelInitializerReceiver6.loadRecentChannels(context2, TvChannelInitializerReceiver.PREF_RECENT_TV_FILE, TvChannelInitializerReceiver.PREF_RECENT_TV_KEY);
                        if (!listLoadRecentChannels.isEmpty()) {
                            tvHomeScreenManager5.updateRecentTvChannel(listLoadRecentChannels);
                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, "En Son Izlenen TV: " + listLoadRecentChannels.size() + " program eklendi"));
                        } else {
                            String string111116 = context2.getString(R.string.tv_preview_channel_recent_tv_title);
                            Intrinsics.checkNotNullExpressionValue(string111116, "getString(...)");
                            String string111117 = context2.getString(R.string.tv_preview_channel_recent_tv_desc);
                            Intrinsics.checkNotNullExpressionValue(string111117, "getString(...)");
                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_tv", string111116, string111117);
                        }
                        listLoadRecentChannels2 = this.this$0.loadRecentChannels(context2, "recently_watched_radios", "recently_watched_radios");
                        if (!listLoadRecentChannels2.isEmpty()) {
                            tvHomeScreenManager5.updateRecentRadioChannel(listLoadRecentChannels2);
                            Boxing.boxInt(Log.d(TvChannelInitializerReceiver.TAG, str + listLoadRecentChannels2.size() + " program eklendi"));
                        } else {
                            String string111118 = context2.getString(R.string.tv_preview_channel_recent_radio_title);
                            Intrinsics.checkNotNullExpressionValue(string111118, "getString(...)");
                            String string111119 = context2.getString(R.string.tv_preview_channel_recent_radio_desc);
                            Intrinsics.checkNotNullExpressionValue(string111119, "getString(...)");
                            tvHomeScreenManager5.setupSingleChannel("preview_channel_id_recent_radio", string111118, string111119);
                        }
                    } catch (Exception e10) {
                        Boxing.boxInt(Log.w(TvChannelInitializerReceiver.TAG, "Recent TV/radyo kanallari okunamadi", e10));
                    }
                    Log.w(TvChannelInitializerReceiver.TAG, "Database okunamadi, bos kanallar olusturuluyor", e);
                    tvHomeScreenManager2.setupPreviewChannels();
                    context2 = context;
                    tvHomeScreenManager5 = tvHomeScreenManager2;
                    tvHomeScreenManager5.ensureOwnChannelsBrowsable();
                    tvHomeScreenManager5.dumpOwnChannelsState("INITIALIZE_PROGRAMS");
                }
            } catch (Exception e11) {
                Log.e(TvChannelInitializerReceiver.TAG, "Kanallar olusturulamadi", e11);
            } finally {
                this.$pendingResult.finish();
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<Channel> loadRecentChannels(Context context, String fileName, String key) {
        List<Channel> listTake;
        try {
            String string = context.getSharedPreferences(fileName, 0).getString(key, null);
            if (string == null) {
                return CollectionsKt.emptyList();
            }
            List list = (List) new Gson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.TvChannelInitializerReceiver$loadRecentChannels$type$1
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
