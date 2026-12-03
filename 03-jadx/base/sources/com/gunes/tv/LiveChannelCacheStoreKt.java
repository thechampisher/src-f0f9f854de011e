package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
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

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Z\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\u001a\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0000\u001a$\u0010\t\u001a\u00020\n*\u00020\b2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002\u001a\u0016\u0010\u0011\u001a\u0004\u0018\u00010\b*\u00020\n2\u0006\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0013*\u00020\u00142\u0006\u0010\u000b\u001a\u00020\fH\u0080@¢\u0006\u0002\u0010\u0015\u001aZ\u0010\u0016\u001a\u00020\u0017*\u00020\u00142\u0006\u0010\u000b\u001a\u00020\f2\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\b0\u00192&\u0010\u001a\u001a\"\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f\u0018\u00010\u001bj\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f\u0018\u0001`\u001c2\b\b\u0002\u0010\u001d\u001a\u00020\u001eH\u0080@¢\u0006\u0002\u0010\u001f\u001a\u001a\u0010 \u001a\u00020\u0017*\u00020\u00142\u0006\u0010\u000b\u001a\u00020\fH\u0080@¢\u0006\u0002\u0010\u0015\"\u0016\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0016\u0010\u0003\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0016\u0010\u0004\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"LIVE_CHANNEL_HEADERS_TYPE", "Ljava/lang/reflect/Type;", "kotlin.jvm.PlatformType", "LIVE_CHANNEL_DRM_PROPS_TYPE", "LIVE_CHANNEL_BACKUP_SOURCES_TYPE", "isValidCachedChannel", "", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "toCacheEntity", "Lcom/gunes/tv/LiveChannelCacheItemEntity;", "providerId", "", "position", "", "gson", "Lcom/google/gson/Gson;", "toChannel", "readPersistedLiveChannelCache", "Lcom/gunes/tv/PersistedLiveChannelCache;", "Lcom/gunes/tv/MainActivity;", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "writePersistedLiveChannelCache", "", "channels", "", "headers", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "updatedAt", "", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deletePersistedLiveChannelCache", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class LiveChannelCacheStoreKt {
    private static final Type LIVE_CHANNEL_HEADERS_TYPE = new TypeToken<HashMap<String, String>>() { // from class: com.gunes.tv.LiveChannelCacheStoreKt$LIVE_CHANNEL_HEADERS_TYPE$1
    }.getType();
    private static final Type LIVE_CHANNEL_DRM_PROPS_TYPE = new TypeToken<Map<String, ? extends String>>() { // from class: com.gunes.tv.LiveChannelCacheStoreKt$LIVE_CHANNEL_DRM_PROPS_TYPE$1
    }.getType();
    private static final Type LIVE_CHANNEL_BACKUP_SOURCES_TYPE = new TypeToken<List<? extends ChannelStreamSource>>() { // from class: com.gunes.tv.LiveChannelCacheStoreKt$LIVE_CHANNEL_BACKUP_SOURCES_TYPE$1
    }.getType();

    /* JADX INFO: renamed from: com.gunes.tv.LiveChannelCacheStoreKt$readPersistedLiveChannelCache$1, reason: invalid class name */
    /* JADX INFO: compiled from: LiveChannelCacheStore.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveChannelCacheStoreKt", f = "LiveChannelCacheStore.kt", i = {0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3}, l = {245, 246, 248, 254}, m = "readPersistedLiveChannelCache", n = {"$this$readPersistedLiveChannelCache", "providerId", "dao", "$this$readPersistedLiveChannelCache", "providerId", "dao", "meta", "$this$readPersistedLiveChannelCache", "providerId", "dao", "meta", FirebaseAnalytics.Param.ITEMS, "$this$readPersistedLiveChannelCache", "providerId", "dao", "meta", FirebaseAnalytics.Param.ITEMS, "channels"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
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
            return LiveChannelCacheStoreKt.readPersistedLiveChannelCache(null, null, this);
        }
    }

    public static final boolean isValidCachedChannel(Channel channel) {
        Object objM11376constructorimpl;
        String youtube_channel_id;
        Intrinsics.checkNotNullParameter(channel, "channel");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf((StringsKt.isBlank(channel.getId()) || StringsKt.isBlank(channel.getName()) || (StringsKt.isBlank(channel.getUrl()) && MainActivityKt.safeBackupSources(channel).isEmpty() && (!Intrinsics.areEqual(channel.getStream_type(), "youtube") || (youtube_channel_id = channel.getYoutube_channel_id()) == null || StringsKt.isBlank(youtube_channel_id)))) ? false : true));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001a  */
    private static final LiveChannelCacheItemEntity toCacheEntity(Channel channel, String str, int i, Gson gson) {
        String json;
        Map<String, String> drmKeyRequestProperties = channel.getDrmKeyRequestProperties();
        if (drmKeyRequestProperties == null) {
            json = null;
        } else {
            if (drmKeyRequestProperties.isEmpty()) {
                drmKeyRequestProperties = null;
            }
            if (drmKeyRequestProperties != null) {
                json = gson.toJson(drmKeyRequestProperties);
            } else {
                json = null;
            }
        }
        List<ChannelStreamSource> listSafeBackupSources = MainActivityKt.safeBackupSources(channel);
        if (listSafeBackupSources.isEmpty()) {
            listSafeBackupSources = null;
        }
        return new LiveChannelCacheItemEntity(str, i, channel.getId(), channel.getName(), channel.getUrl(), channel.getCountry(), channel.getP(), channel.getLogo(), channel.getCategory(), channel.getUserAgent(), channel.getReferrer(), channel.getOrigin(), channel.getStream_type(), channel.getYoutube_channel_id(), channel.getTvgId(), channel.getGroup(), channel.getCookie(), channel.getDrmLicenseType(), channel.getDrmLicenseUrl(), json, channel.isFavorite(), channel.getMacPortalUrl(), listSafeBackupSources != null ? gson.toJson(listSafeBackupSources) : null);
    }

    public static final Channel toChannel(LiveChannelCacheItemEntity liveChannelCacheItemEntity, Gson gson) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        List listEmptyList;
        Intrinsics.checkNotNullParameter(liveChannelCacheItemEntity, "<this>");
        Intrinsics.checkNotNullParameter(gson, "gson");
        try {
            Result.Companion companion = Result.INSTANCE;
            String drmKeyRequestPropertiesJson = liveChannelCacheItemEntity.getDrmKeyRequestPropertiesJson();
            Map map = drmKeyRequestPropertiesJson != null ? (Map) gson.fromJson(drmKeyRequestPropertiesJson, LIVE_CHANNEL_DRM_PROPS_TYPE) : null;
            String backupSourcesJson = liveChannelCacheItemEntity.getBackupSourcesJson();
            if (backupSourcesJson != null) {
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl((List) gson.fromJson(backupSourcesJson, LIVE_CHANNEL_BACKUP_SOURCES_TYPE));
                } catch (Throwable th) {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                listEmptyList = (List) objM11376constructorimpl2;
            } else {
                listEmptyList = null;
            }
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(new Channel(liveChannelCacheItemEntity.getChannelId(), liveChannelCacheItemEntity.getName(), liveChannelCacheItemEntity.getUrl(), liveChannelCacheItemEntity.getCountry(), liveChannelCacheItemEntity.getP(), liveChannelCacheItemEntity.getLogo(), liveChannelCacheItemEntity.getCategory(), liveChannelCacheItemEntity.getUserAgent(), liveChannelCacheItemEntity.getReferrer(), liveChannelCacheItemEntity.getOrigin(), liveChannelCacheItemEntity.getStreamType(), liveChannelCacheItemEntity.getYoutubeChannelId(), liveChannelCacheItemEntity.getTvgId(), liveChannelCacheItemEntity.getGroupName(), liveChannelCacheItemEntity.getCookie(), liveChannelCacheItemEntity.getDrmLicenseType(), liveChannelCacheItemEntity.getDrmLicenseUrl(), map, liveChannelCacheItemEntity.isFavorite(), null, null, liveChannelCacheItemEntity.getMacPortalUrl(), listEmptyList, 1572864, null));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        return (Channel) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:36:0x0101 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:37:0x0102  */
    /* JADX WARN: Code duplicated, block: B:40:0x0116  */
    /* JADX WARN: Code duplicated, block: B:45:0x0136  */
    /* JADX WARN: Code duplicated, block: B:50:0x0147  */
    /* JADX WARN: Code duplicated, block: B:53:0x0151  */
    /* JADX WARN: Code duplicated, block: B:65:0x0189  */
    /* JADX WARN: Code duplicated, block: B:72:0x01c8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:73:0x0164 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0126 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x0110 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code duplicated, block: B:80:0x015e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x019b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:? A[LOOP:1: B:51:0x014b->B:82:?, LOOP_END, SYNTHETIC] */
    public static final Object readPersistedLiveChannelCache(MainActivity mainActivity, String str, Continuation<? super PersistedLiveChannelCache> continuation) {
        AnonymousClass1 anonymousClass1;
        Object meta;
        String str2;
        LiveChannelCacheDao liveChannelCacheDao;
        MainActivity mainActivity2;
        LiveChannelCacheMetaEntity liveChannelCacheMetaEntity;
        String str3;
        List list;
        ArrayList arrayList;
        Iterator it;
        ArrayList arrayList2;
        ArrayList arrayList3;
        Iterator it2;
        String headersJson;
        Object objM11376constructorimpl;
        Channel channel;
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
        int i = anonymousClass1.label;
        HashMap map = null;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            LiveChannelCacheDao liveChannelCacheDao2 = mainActivity.getLiveChannelCacheDatabase$app_release().liveChannelCacheDao();
            anonymousClass1.L$0 = mainActivity;
            anonymousClass1.L$1 = str;
            anonymousClass1.L$2 = liveChannelCacheDao2;
            anonymousClass1.label = 1;
            meta = liveChannelCacheDao2.getMeta(str, anonymousClass1);
            if (meta != coroutine_suspended) {
                str2 = str;
                liveChannelCacheDao = liveChannelCacheDao2;
            }
            return coroutine_suspended;
        }
        if (i != 1) {
            if (i != 2) {
                if (i == 3) {
                    ResultKt.throwOnFailure(obj);
                    return null;
                }
                if (i != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return null;
            }
            liveChannelCacheMetaEntity = (LiveChannelCacheMetaEntity) anonymousClass1.L$3;
            liveChannelCacheDao = (LiveChannelCacheDao) anonymousClass1.L$2;
            str3 = (String) anonymousClass1.L$1;
            mainActivity2 = (MainActivity) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
            list = (List) obj;
            if (list.isEmpty()) {
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str3);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(liveChannelCacheDao);
                anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(liveChannelCacheMetaEntity);
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(list);
                anonymousClass1.label = 3;
                if (liveChannelCacheDao.deleteCache(str3, anonymousClass1) == coroutine_suspended) {
                    return null;
                }
            } else {
                arrayList = new ArrayList();
                it = list.iterator();
                while (it.hasNext()) {
                    channel = toChannel((LiveChannelCacheItemEntity) it.next(), mainActivity2.getGson());
                    if (channel != null) {
                        arrayList.add(channel);
                    }
                }
                arrayList2 = arrayList;
                if (arrayList2.size() == list.size()) {
                    arrayList3 = arrayList2;
                    if ((arrayList3 instanceof Collection) || !arrayList3.isEmpty()) {
                        it2 = arrayList3.iterator();
                        while (true) {
                            if (it2.hasNext()) {
                                if (!isValidCachedChannel((Channel) it2.next())) {
                                }
                            }
                        }
                    }
                    headersJson = liveChannelCacheMetaEntity.getHeadersJson();
                    if (headersJson != null) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl((HashMap) mainActivity2.getGson().fromJson(headersJson, LIVE_CHANNEL_HEADERS_TYPE));
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        map = (HashMap) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                    }
                    return new PersistedLiveChannelCache(new LiveChannelCachePayload(arrayList2, map), liveChannelCacheMetaEntity.getUpdatedAt());
                }
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str3);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(liveChannelCacheDao);
                anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(liveChannelCacheMetaEntity);
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(list);
                anonymousClass1.L$5 = SpillingKt.nullOutSpilledVariable(arrayList2);
                anonymousClass1.label = 4;
                if (liveChannelCacheDao.deleteCache(str3, anonymousClass1) == coroutine_suspended) {
                    return null;
                }
            }
            return coroutine_suspended;
        }
        LiveChannelCacheDao liveChannelCacheDao3 = (LiveChannelCacheDao) anonymousClass1.L$2;
        String str4 = (String) anonymousClass1.L$1;
        MainActivity mainActivity3 = (MainActivity) anonymousClass1.L$0;
        ResultKt.throwOnFailure(obj);
        liveChannelCacheDao = liveChannelCacheDao3;
        mainActivity = mainActivity3;
        meta = obj;
        str2 = str4;
        LiveChannelCacheMetaEntity liveChannelCacheMetaEntity2 = (LiveChannelCacheMetaEntity) meta;
        if (liveChannelCacheMetaEntity2 == null) {
            return null;
        }
        anonymousClass1.L$0 = mainActivity;
        anonymousClass1.L$1 = str2;
        anonymousClass1.L$2 = liveChannelCacheDao;
        anonymousClass1.L$3 = liveChannelCacheMetaEntity2;
        anonymousClass1.label = 2;
        Object items = liveChannelCacheDao.getItems(str2, anonymousClass1);
        if (items != coroutine_suspended) {
            mainActivity2 = mainActivity;
            liveChannelCacheMetaEntity = liveChannelCacheMetaEntity2;
            str3 = str2;
            obj = items;
            list = (List) obj;
            if (list.isEmpty()) {
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str3);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(liveChannelCacheDao);
                anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(liveChannelCacheMetaEntity);
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(list);
                anonymousClass1.label = 3;
                if (liveChannelCacheDao.deleteCache(str3, anonymousClass1) == coroutine_suspended) {
                    return null;
                }
            } else {
                arrayList = new ArrayList();
                it = list.iterator();
                while (it.hasNext()) {
                    channel = toChannel((LiveChannelCacheItemEntity) it.next(), mainActivity2.getGson());
                    if (channel != null) {
                        arrayList.add(channel);
                    }
                }
                arrayList2 = arrayList;
                if (arrayList2.size() == list.size()) {
                    arrayList3 = arrayList2;
                    if (arrayList3 instanceof Collection) {
                        it2 = arrayList3.iterator();
                        while (true) {
                            if (it2.hasNext()) {
                                if (!isValidCachedChannel((Channel) it2.next())) {
                                }
                            }
                        }
                    } else {
                        it2 = arrayList3.iterator();
                        while (true) {
                            if (it2.hasNext()) {
                                if (!isValidCachedChannel((Channel) it2.next())) {
                                }
                            }
                        }
                    }
                    headersJson = liveChannelCacheMetaEntity.getHeadersJson();
                    if (headersJson != null) {
                        Result.Companion companion3 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl((HashMap) mainActivity2.getGson().fromJson(headersJson, LIVE_CHANNEL_HEADERS_TYPE));
                        map = (HashMap) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                    }
                    return new PersistedLiveChannelCache(new LiveChannelCachePayload(arrayList2, map), liveChannelCacheMetaEntity.getUpdatedAt());
                }
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str3);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(liveChannelCacheDao);
                anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(liveChannelCacheMetaEntity);
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(list);
                anonymousClass1.L$5 = SpillingKt.nullOutSpilledVariable(arrayList2);
                anonymousClass1.label = 4;
                if (liveChannelCacheDao.deleteCache(str3, anonymousClass1) == coroutine_suspended) {
                    return null;
                }
            }
        }
        return coroutine_suspended;
    }

    public static /* synthetic */ Object writePersistedLiveChannelCache$default(MainActivity mainActivity, String str, List list, HashMap map, long j, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            j = System.currentTimeMillis();
        }
        return writePersistedLiveChannelCache(mainActivity, str, list, map, j, continuation);
    }

    public static final Object writePersistedLiveChannelCache(MainActivity mainActivity, String str, List<Channel> list, HashMap<String, String> map, long j, Continuation<? super Unit> continuation) {
        LiveChannelCacheDao liveChannelCacheDao = mainActivity.getLiveChannelCacheDatabase$app_release().liveChannelCacheDao();
        String json = null;
        if (map != null) {
            if (map.isEmpty()) {
                map = null;
            }
            if (map != null) {
                json = mainActivity.getGson().toJson(map);
            }
        }
        List<Channel> list2 = list;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        int i = 0;
        for (Object obj : list2) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            arrayList.add(toCacheEntity((Channel) obj, str, i, mainActivity.getGson()));
            i = i2;
        }
        Object objReplaceCache = liveChannelCacheDao.replaceCache(str, j, json, arrayList, continuation);
        return objReplaceCache == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objReplaceCache : Unit.INSTANCE;
    }

    public static final Object deletePersistedLiveChannelCache(MainActivity mainActivity, String str, Continuation<? super Unit> continuation) {
        Object objDeleteCache = mainActivity.getLiveChannelCacheDatabase$app_release().liveChannelCacheDao().deleteCache(str, continuation);
        return objDeleteCache == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDeleteCache : Unit.INSTANCE;
    }
}
