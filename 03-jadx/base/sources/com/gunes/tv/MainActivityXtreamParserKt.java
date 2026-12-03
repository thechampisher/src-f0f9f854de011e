package com.gunes.tv;

import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.NonCancellable;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivityXtreamParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u001a2\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00012\b\u0010\u0003\u001a\u0004\u0018\u00010\u00022\b\u0010\u0004\u001a\u0004\u0018\u00010\u00022\b\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0000\u001a`\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\b\u0010\t\u001a\u0004\u0018\u00010\u00022\b\u0010\n\u001a\u0004\u0018\u00010\u00022\b\u0010\u000b\u001a\u0004\u0018\u00010\u00022\u0006\u0010\f\u001a\u00020\r2\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00012\u0016\b\u0002\u0010\u000f\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001H\u0000\u001a$\u0010\u0010\u001a\u00020\u0011*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\b\b\u0002\u0010\u0015\u001a\u00020\u0011H\u0081@¢\u0006\u0002\u0010\u0016¨\u0006\u0017"}, d2 = {"parseXtreamCategories", "", "", "liveCategoriesJson", "vodCategoriesJson", "seriesCategoriesJson", "parseXtreamAllStreams", "", "Lcom/gunes/tv/Channel;", "liveJson", "vodJson", "seriesJson", "providerInfo", "Lcom/gunes/tv/XtreamProvider;", "categoryMap", "defaultHeaders", "fetchVodContent", "", "Lcom/gunes/tv/MainActivity;", "sourceId", "", "forceRefresh", "(Lcom/gunes/tv/MainActivity;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityXtreamParserKt {

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamParser.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamParserKt", f = "MainActivityXtreamParser.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {142, 210}, m = "fetchVodContent", n = {"$this$fetchVodContent", "vodDao", "hadCachedItemsBeforeFetch", "sourceId", "forceRefresh", "startTime", "$this$fetchVodContent", "vodDao", "hadCachedItemsBeforeFetch", "sourceId", "forceRefresh", "startTime", FirebaseAnalytics.Param.SUCCESS, "elapsedTime", "minLoadingTime"}, s = {"L$0", "L$1", "L$2", "I$0", "Z$0", "J$0", "L$0", "L$1", "L$2", "I$0", "Z$0", "J$0", "Z$1", "J$1", "J$2"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        long J$0;
        long J$1;
        long J$2;
        Object L$0;
        Object L$1;
        Object L$2;
        boolean Z$0;
        boolean Z$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityXtreamParserKt.fetchVodContent(null, 0, false, this);
        }
    }

    public static final Map<String, String> parseXtreamCategories(String str, String str2, String str3) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (str != null && StringsKt.startsWith$default(StringsKt.trim((CharSequence) str).toString(), "[", false, 2, (Object) null)) {
            try {
                JSONArray jSONArray = new JSONArray(str);
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    String strOptString = jSONObject.optString("category_id", null);
                    String strOptString2 = jSONObject.optString("category_name", null);
                    String string = strOptString2 != null ? StringsKt.trim((CharSequence) strOptString2).toString() : null;
                    if (strOptString != null && string != null && string.length() > 0) {
                        linkedHashMap.put(strOptString, string);
                    }
                }
            } catch (Exception e) {
                Log.e("MainActivity", "Xtream Canlı Kategori JSON ayrıştırma hatası: " + e.getMessage(), e);
            }
        }
        if (str2 != null && StringsKt.startsWith$default(StringsKt.trim((CharSequence) str2).toString(), "[", false, 2, (Object) null)) {
            try {
                JSONArray jSONArray2 = new JSONArray(str2);
                int length2 = jSONArray2.length();
                for (int i2 = 0; i2 < length2; i2++) {
                    JSONObject jSONObject2 = jSONArray2.getJSONObject(i2);
                    String strOptString3 = jSONObject2.optString("category_id", null);
                    String strOptString4 = jSONObject2.optString("category_name", null);
                    String string2 = strOptString4 != null ? StringsKt.trim((CharSequence) strOptString4).toString() : null;
                    if (strOptString3 != null && string2 != null && string2.length() > 0) {
                        linkedHashMap.put("vod_" + strOptString3, string2 + " (Film)");
                    }
                }
            } catch (Exception e2) {
                Log.e("MainActivity", "Xtream VOD Kategori JSON ayrıştırma hatası: " + e2.getMessage(), e2);
            }
        }
        if (str3 != null && StringsKt.startsWith$default(StringsKt.trim((CharSequence) str3).toString(), "[", false, 2, (Object) null)) {
            try {
                JSONArray jSONArray3 = new JSONArray(str3);
                int length3 = jSONArray3.length();
                for (int i3 = 0; i3 < length3; i3++) {
                    JSONObject jSONObject3 = jSONArray3.getJSONObject(i3);
                    String strOptString5 = jSONObject3.optString("category_id", null);
                    String strOptString6 = jSONObject3.optString("category_name", null);
                    String string3 = strOptString6 != null ? StringsKt.trim((CharSequence) strOptString6).toString() : null;
                    if (strOptString5 != null && string3 != null && string3.length() > 0) {
                        linkedHashMap.put("series_" + strOptString5, string3 + " (Dizi)");
                    }
                }
            } catch (Exception e3) {
                Log.e("MainActivity", "Xtream Dizi Kategori JSON ayrıştırma hatası: " + e3.getMessage(), e3);
            }
        }
        return linkedHashMap;
    }

    public static /* synthetic */ List parseXtreamAllStreams$default(String str, String str2, String str3, XtreamProvider xtreamProvider, Map map, Map map2, int i, Object obj) {
        if ((i & 32) != 0) {
            map2 = null;
        }
        return parseXtreamAllStreams(str, str2, str3, xtreamProvider, map, map2);
    }

    /* JADX WARN: Code duplicated, block: B:41:0x012c  */
    /* JADX WARN: Code duplicated, block: B:44:0x0147 A[Catch: Exception -> 0x0198, TryCatch #0 {Exception -> 0x0198, blocks: (B:6:0x0037, B:8:0x0043, B:14:0x00a1, B:16:0x00a7, B:18:0x00b2, B:20:0x00e5, B:25:0x00f3, B:31:0x0108, B:33:0x0112, B:35:0x011e, B:42:0x012e, B:44:0x0147, B:47:0x0156, B:49:0x0163), top: B:57:0x0037 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x0152  */
    /* JADX WARN: Code duplicated, block: B:47:0x0156 A[Catch: Exception -> 0x0198, TryCatch #0 {Exception -> 0x0198, blocks: (B:6:0x0037, B:8:0x0043, B:14:0x00a1, B:16:0x00a7, B:18:0x00b2, B:20:0x00e5, B:25:0x00f3, B:31:0x0108, B:33:0x0112, B:35:0x011e, B:42:0x012e, B:44:0x0147, B:47:0x0156, B:49:0x0163), top: B:57:0x0037 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x0161  */
    /* JADX WARN: Code duplicated, block: B:51:0x0189  */
    public static final List<Channel> parseXtreamAllStreams(String str, String str2, String str3, XtreamProvider providerInfo, Map<String, String> categoryMap, Map<String, String> map) {
        int i;
        char c;
        boolean z;
        String str4;
        String str5;
        String string;
        String str6;
        String str7;
        String str8;
        Intrinsics.checkNotNullParameter(providerInfo, "providerInfo");
        Intrinsics.checkNotNullParameter(categoryMap, "categoryMap");
        ArrayList arrayList = new ArrayList();
        if (str != null) {
            String str9 = null;
            if (StringsKt.startsWith$default(StringsKt.trim((CharSequence) str).toString(), "[", false, 2, (Object) null)) {
                try {
                    JSONArray jSONArray = new JSONArray(str);
                    int length = jSONArray.length();
                    int i2 = 0;
                    while (i2 < length) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i2);
                        String strOptString = jSONObject.optString("name", "İsimsiz Kanal");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        String string2 = StringsKt.trim((CharSequence) strOptString).toString();
                        int iOptInt = jSONObject.optInt("stream_id", -1);
                        String strOptString2 = jSONObject.optString("category_id", str9);
                        String strOptString3 = jSONObject.optString("stream_icon", str9);
                        String strOptString4 = jSONObject.optString("stream_type", "live");
                        int i3 = length;
                        String strOptString5 = jSONObject.optString("epg_channel_id", "");
                        Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                        String string3 = StringsKt.trim((CharSequence) strOptString5).toString();
                        String str10 = string3.length() > 0 ? string3 : null;
                        if (iOptInt == -1) {
                            i = i2;
                            c = 2;
                            z = false;
                            str9 = null;
                        } else {
                            if (!Intrinsics.areEqual(strOptString4, "live")) {
                                Intrinsics.checkNotNull(strOptString4);
                                if (strOptString4.length() != 0) {
                                    i = i2;
                                    c = 2;
                                    z = false;
                                    str9 = null;
                                }
                            }
                            String str11 = providerInfo.getServerUrl() + "/live/" + providerInfo.getUsername() + "/" + providerInfo.getPassword() + "/" + iOptInt + ".m3u8";
                            if (strOptString2 == null || (str4 = categoryMap.get(strOptString2)) == null) {
                                str4 = "Diğer";
                            }
                            String str12 = str4;
                            if (strOptString3 != null) {
                                c = 2;
                                z = false;
                                str9 = null;
                                if (StringsKt.startsWith$default(strOptString3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    str5 = strOptString3;
                                }
                                if (map == null && (str8 = map.get("User-Agent")) != null && (string = StringsKt.trim((CharSequence) str8).toString()) != null) {
                                    if (string.length() <= 0) {
                                        string = str9;
                                    }
                                    if (string == null) {
                                        string = "IPTVSmartersPlayer";
                                    }
                                } else {
                                    string = "IPTVSmartersPlayer";
                                }
                                String str13 = string;
                                String str14 = "L_" + iOptInt;
                                if (map != null) {
                                    str6 = map.get(HttpHeaders.REFERER);
                                } else {
                                    str6 = str9;
                                }
                                if (map != null) {
                                    str7 = map.get(HttpHeaders.ORIGIN);
                                } else {
                                    str7 = str9;
                                }
                                i = i2;
                                arrayList.add(new Channel(str14, string2, str11, "Xtream Live", i, str5, str12, str13, str6, str7, "live", null, str10, null, null, null, null, null, false, null, null, null, null, 8382464, null));
                            } else {
                                c = 2;
                                z = false;
                                str9 = null;
                            }
                            str5 = str9;
                            if (map == null) {
                                string = "IPTVSmartersPlayer";
                            } else {
                                string = "IPTVSmartersPlayer";
                            }
                            String str15 = string;
                            String str16 = "L_" + iOptInt;
                            if (map != null) {
                                str6 = map.get(HttpHeaders.REFERER);
                            } else {
                                str6 = str9;
                            }
                            if (map != null) {
                                str7 = map.get(HttpHeaders.ORIGIN);
                            } else {
                                str7 = str9;
                            }
                            i = i2;
                            arrayList.add(new Channel(str16, string2, str11, "Xtream Live", i, str5, str12, str15, str6, str7, "live", null, str10, null, null, null, null, null, false, null, null, null, null, 8382464, null));
                        }
                        i2 = i + 1;
                        length = i3;
                    }
                } catch (Exception e) {
                    Log.e("MainActivity", "Xtream Canlı Yayın JSON ayrıştırma hatası: " + e.getMessage(), e);
                }
            }
        }
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.MainActivityXtreamParserKt$parseXtreamAllStreams$$inlined$compareBy$1
            /* JADX WARN: Code duplicated, block: B:17:0x0050  */
            /* JADX WARN: Code duplicated, block: B:34:0x0083  */
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                Integer num;
                Integer num2;
                String country = ((Channel) t).getCountry();
                int iHashCode = country.hashCode();
                if (iHashCode != -1453810863) {
                    if (iHashCode != -1051270244) {
                        if (iHashCode == -185435706 && country.equals("Xtream VOD")) {
                            num = (Comparable) 1;
                        } else {
                            num = (Comparable) 3;
                        }
                    } else if (country.equals("Xtream Series")) {
                        num = (Comparable) 2;
                    } else {
                        num = (Comparable) 3;
                    }
                } else if (country.equals("Xtream Live")) {
                    num = (Comparable) 0;
                } else {
                    num = (Comparable) 3;
                }
                String country2 = ((Channel) t2).getCountry();
                int iHashCode2 = country2.hashCode();
                if (iHashCode2 != -1453810863) {
                    if (iHashCode2 != -1051270244) {
                        if (iHashCode2 == -185435706 && country2.equals("Xtream VOD")) {
                            num2 = (Comparable) 1;
                        } else {
                            num2 = (Comparable) 3;
                        }
                    } else if (country2.equals("Xtream Series")) {
                        num2 = (Comparable) 2;
                    } else {
                        num2 = (Comparable) 3;
                    }
                } else if (country2.equals("Xtream Live")) {
                    num2 = (Comparable) 0;
                } else {
                    num2 = (Comparable) 3;
                }
                return ComparisonsKt.compareValues(num, num2);
            }
        };
        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.MainActivityXtreamParserKt$parseXtreamAllStreams$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getCategory(), ((Channel) t2).getCategory());
            }
        };
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.MainActivityXtreamParserKt$parseXtreamAllStreams$$inlined$thenBy$2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator2.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getName(), ((Channel) t2).getName());
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object fetchVodContent(MainActivity mainActivity, int i, boolean z, Continuation<? super Boolean> continuation) {
        AnonymousClass1 anonymousClass1;
        VodDao vodDao;
        boolean z2;
        long j;
        int i2;
        Ref.BooleanRef booleanRef;
        MainActivity mainActivity2;
        boolean zBooleanValue;
        boolean z3;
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
        int i3 = anonymousClass1.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(objWithContext);
            long jCurrentTimeMillis = System.currentTimeMillis();
            vodDao = mainActivity.getVodDatabase$app_release().vodDao();
            Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
            CoroutineContext coroutineContextPlus = Dispatchers.getIO().plus(NonCancellable.INSTANCE);
            z2 = z;
            MainActivityXtreamParserKt$fetchVodContent$success$1 mainActivityXtreamParserKt$fetchVodContent$success$1 = new MainActivityXtreamParserKt$fetchVodContent$success$1(vodDao, i, booleanRef2, mainActivity, z2, null);
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity);
            anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(vodDao);
            anonymousClass1.L$2 = booleanRef2;
            anonymousClass1.I$0 = i;
            anonymousClass1.Z$0 = z2;
            anonymousClass1.J$0 = jCurrentTimeMillis;
            anonymousClass1.label = 1;
            objWithContext = BuildersKt.withContext(coroutineContextPlus, mainActivityXtreamParserKt$fetchVodContent$success$1, anonymousClass1);
            if (objWithContext != coroutine_suspended) {
                j = jCurrentTimeMillis;
                i2 = i;
                booleanRef = booleanRef2;
                mainActivity2 = mainActivity;
            }
            return coroutine_suspended;
        }
        if (i3 == 1) {
            j = anonymousClass1.J$0;
            boolean z4 = anonymousClass1.Z$0;
            i2 = anonymousClass1.I$0;
            booleanRef = (Ref.BooleanRef) anonymousClass1.L$2;
            vodDao = (VodDao) anonymousClass1.L$1;
            mainActivity2 = (MainActivity) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objWithContext);
            z2 = z4;
        } else {
            if (i3 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = anonymousClass1.J$2;
            long j3 = anonymousClass1.J$1;
            z3 = anonymousClass1.Z$1;
            long j4 = anonymousClass1.J$0;
            boolean z5 = anonymousClass1.Z$0;
            int i4 = anonymousClass1.I$0;
            ResultKt.throwOnFailure(objWithContext);
        }
        zBooleanValue = z3;
        return Boxing.boxBoolean(zBooleanValue);
        zBooleanValue = ((Boolean) objWithContext).booleanValue();
        long jCurrentTimeMillis2 = System.currentTimeMillis() - j;
        long j5 = booleanRef.element ? 500L : 0L;
        if (jCurrentTimeMillis2 < j5) {
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
            anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(vodDao);
            anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(booleanRef);
            anonymousClass1.I$0 = i2;
            anonymousClass1.Z$0 = z2;
            anonymousClass1.J$0 = j;
            anonymousClass1.Z$1 = zBooleanValue;
            anonymousClass1.J$1 = jCurrentTimeMillis2;
            anonymousClass1.J$2 = j5;
            anonymousClass1.label = 2;
            if (DelayKt.delay(j5 - jCurrentTimeMillis2, anonymousClass1) != coroutine_suspended) {
                z3 = zBooleanValue;
                zBooleanValue = z3;
            }
            return coroutine_suspended;
        }
        return Boxing.boxBoolean(zBooleanValue);
    }

    public static /* synthetic */ Object fetchVodContent$default(MainActivity mainActivity, int i, boolean z, Continuation continuation, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return fetchVodContent(mainActivity, i, z, continuation);
    }
}
