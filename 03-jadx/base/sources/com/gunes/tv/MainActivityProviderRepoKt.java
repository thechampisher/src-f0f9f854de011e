package com.gunes.tv;

import android.content.SharedPreferences;
import android.util.Log;
import androidx.autofill.HintConstants;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.gson.Gson;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivityProviderRepo.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000p\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004*\u0004\u0018\u00010\u0005H\u0002\u001a\u0018\u0010\u0006\u001a\u00020\u0007*\u0004\u0018\u00010\u00052\b\b\u0002\u0010\b\u001a\u00020\u0007H\u0002\u001a\u001e\u0010\t\u001a\u0004\u0018\u00010\u0004*\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\n2\u0006\u0010\u000b\u001a\u00020\u0004H\u0002\u001a\u001a\u0010\f\u001a\u0004\u0018\u00010\u00012\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u001a\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u001a\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u001a\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u001a\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u001a\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u000e\u0010\r\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\nH\u0002\u001a\u0081\u0001\u0010\u0018\u001a\b\u0012\u0004\u0012\u0002H\u001a0\u0019\"\u0004\b\u0000\u0010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001e\u001a\u00020\u00042\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020!0 2B\b\u0004\u0010\"\u001a<\u0012\u001b\u0012\u0019\u0012\u0002\b\u0003\u0012\u0002\b\u00030\n¢\u0006\f\b$\u0012\b\b%\u0012\u0004\b\b(\r\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b$\u0012\b\b%\u0012\u0004\b\b(&\u0012\u0006\u0012\u0004\u0018\u0001H\u001a0#H\u0082\b\u001a\f\u0010'\u001a\u00020!*\u00020(H\u0001\u001a\f\u0010)\u001a\u00020!*\u00020(H\u0001\u001a\u0014\u0010*\u001a\u00020!*\u00020(2\u0006\u0010+\u001a\u00020\u0004H\u0001\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006,"}, d2 = {"TR_ULUSAL_SERVICE", "Lcom/gunes/tv/ServiceProvider;", "TR_ULUSAL_RADIO_SERVICE", "asTrimmedStringOrNull", "", "", "asBooleanOrDefault", "", "default", "optionalString", "", "key", "serviceProviderFromMap", "providerMap", "m3u8ProviderFromMap", "Lcom/gunes/tv/M3u8Provider;", "htmlProviderFromMap", "Lcom/gunes/tv/HtmlProvider;", "xtreamProviderFromMap", "Lcom/gunes/tv/XtreamProvider;", "macProviderFromMap", "Lcom/gunes/tv/MacProvider;", "mediaHubProviderFromMap", "Lcom/gunes/tv/MediaHubProvider;", "parseStoredProviders", "", "T", "gson", "Lcom/google/gson/Gson;", "rawJson", "storageKey", "markDirty", "Lkotlin/Function0;", "", "buildProvider", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "source", "loadProviders", "Lcom/gunes/tv/MainActivity;", "saveProviders", "removeProvider", "providerId", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityProviderRepoKt {
    private static final ServiceProvider TR_ULUSAL_SERVICE = new ServiceProvider("Tr Ulusal", "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/channels_turkey2.json", null, null, null, null, "android.resource://com.gunes.tv/drawable/poster_kanallar_concept", null, 188, null);
    private static final ServiceProvider TR_ULUSAL_RADIO_SERVICE = new ServiceProvider("TR Ulusal Radyo", "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/radio_turkey.json", null, null, null, null, null, null, 252, null);

    private static final String asTrimmedStringOrNull(Object obj) {
        String string;
        String str = obj instanceof String ? (String) obj : null;
        if (str == null || (string = StringsKt.trim((CharSequence) str).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    static /* synthetic */ boolean asBooleanOrDefault$default(Object obj, boolean z, int i, Object obj2) {
        if ((i & 1) != 0) {
            z = false;
        }
        return asBooleanOrDefault(obj, z);
    }

    private static final boolean asBooleanOrDefault(Object obj, boolean z) {
        if (obj instanceof Boolean) {
            return ((Boolean) obj).booleanValue();
        }
        if (obj instanceof Number) {
            return ((Number) obj).intValue() != 0;
        }
        if (obj instanceof String) {
            return StringsKt.equals((String) obj, "true", true) || Intrinsics.areEqual(obj, "1");
        }
        return z;
    }

    private static final String optionalString(Map<?, ?> map, String str) {
        return asTrimmedStringOrNull(map.get(str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ServiceProvider serviceProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull2 == null || (strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get(ImagesContract.URL))) == null) {
            return null;
        }
        String strOptionalString = optionalString(map, "userAgent");
        String strOptionalString2 = optionalString(map, "referer");
        String strOptionalString3 = optionalString(map, "origin");
        String strOptionalString4 = optionalString(map, "stableId");
        if (strOptionalString4 == null) {
            strOptionalString4 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString4, "toString(...)");
        }
        String str = strOptionalString4;
        String strOptionalString5 = optionalString(map, "posterUrl");
        if (strOptionalString5 == null && (strOptionalString5 = optionalString(map, "poster")) == null) {
            strOptionalString5 = optionalString(map, "afis");
        }
        String str2 = strOptionalString5;
        String strOptionalString6 = optionalString(map, "epgSource");
        if (strOptionalString6 == null) {
            strOptionalString6 = optionalString(map, "epgUrl");
        }
        return new ServiceProvider(strAsTrimmedStringOrNull2, strAsTrimmedStringOrNull, strOptionalString, strOptionalString2, strOptionalString3, str, str2, strOptionalString6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final M3u8Provider m3u8ProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull2 == null || (strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"))) == null) {
            return null;
        }
        boolean zAsBooleanOrDefault = asBooleanOrDefault(map.get("isFile"), StringsKt.startsWith$default(strAsTrimmedStringOrNull, "content://", false, 2, (Object) null) || StringsKt.startsWith$default(strAsTrimmedStringOrNull, "file://", false, 2, (Object) null));
        String strOptionalString = optionalString(map, "userAgent");
        String strOptionalString2 = optionalString(map, "referer");
        String strOptionalString3 = optionalString(map, "origin");
        String strOptionalString4 = optionalString(map, "stableId");
        if (strOptionalString4 == null) {
            strOptionalString4 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString4, "toString(...)");
        }
        String str = strOptionalString4;
        String strOptionalString5 = optionalString(map, "posterUrl");
        if (strOptionalString5 == null && (strOptionalString5 = optionalString(map, "poster")) == null) {
            strOptionalString5 = optionalString(map, "afis");
        }
        String str2 = strOptionalString5;
        String strOptionalString6 = optionalString(map, "epgSource");
        if (strOptionalString6 == null) {
            strOptionalString6 = optionalString(map, "epgUrl");
        }
        return new M3u8Provider(strAsTrimmedStringOrNull2, strAsTrimmedStringOrNull, zAsBooleanOrDefault, strOptionalString, strOptionalString2, strOptionalString3, str, str2, strOptionalString6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final HtmlProvider htmlProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull2 == null || (strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"))) == null) {
            return null;
        }
        boolean zAsBooleanOrDefault = asBooleanOrDefault(map.get("isFile"), StringsKt.startsWith$default(strAsTrimmedStringOrNull, "content://", false, 2, (Object) null) || StringsKt.startsWith$default(strAsTrimmedStringOrNull, "file://", false, 2, (Object) null));
        String strOptionalString = optionalString(map, "userAgent");
        String strOptionalString2 = optionalString(map, "referer");
        String strOptionalString3 = optionalString(map, "origin");
        String strOptionalString4 = optionalString(map, "stableId");
        if (strOptionalString4 == null) {
            strOptionalString4 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString4, "toString(...)");
        }
        String str = strOptionalString4;
        String strOptionalString5 = optionalString(map, "posterUrl");
        if (strOptionalString5 == null && (strOptionalString5 = optionalString(map, "poster")) == null) {
            strOptionalString5 = optionalString(map, "afis");
        }
        String str2 = strOptionalString5;
        String strOptionalString6 = optionalString(map, "epgSource");
        if (strOptionalString6 == null) {
            strOptionalString6 = optionalString(map, "epgUrl");
        }
        return new HtmlProvider(strAsTrimmedStringOrNull2, strAsTrimmedStringOrNull, zAsBooleanOrDefault, strOptionalString, strOptionalString2, strOptionalString3, str, str2, strOptionalString6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final XtreamProvider xtreamProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2;
        String strAsTrimmedStringOrNull3;
        String strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull4 == null || (strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("serverUrl"))) == null || (strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get(HintConstants.AUTOFILL_HINT_USERNAME))) == null || (strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map.get(HintConstants.AUTOFILL_HINT_PASSWORD))) == null) {
            return null;
        }
        String strOptionalString = optionalString(map, "userAgent");
        String strOptionalString2 = optionalString(map, "referer");
        String strOptionalString3 = optionalString(map, "origin");
        String strOptionalString4 = optionalString(map, "stableId");
        if (strOptionalString4 == null) {
            strOptionalString4 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString4, "toString(...)");
        }
        String str = strOptionalString4;
        String strOptionalString5 = optionalString(map, "posterUrl");
        if (strOptionalString5 == null && (strOptionalString5 = optionalString(map, "poster")) == null) {
            strOptionalString5 = optionalString(map, "afis");
        }
        String str2 = strOptionalString5;
        String strOptionalString6 = optionalString(map, "epgSource");
        if (strOptionalString6 == null) {
            strOptionalString6 = optionalString(map, "epgUrl");
        }
        return new XtreamProvider(strAsTrimmedStringOrNull4, strAsTrimmedStringOrNull, strAsTrimmedStringOrNull2, strAsTrimmedStringOrNull3, strOptionalString, strOptionalString2, strOptionalString3, str, str2, strOptionalString6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MacProvider macProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2;
        String strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull3 == null || (strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("portalUrl"))) == null || (strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get("macAddress"))) == null) {
            return null;
        }
        String strOptionalString = optionalString(map, HintConstants.AUTOFILL_HINT_USERNAME);
        String strOptionalString2 = optionalString(map, HintConstants.AUTOFILL_HINT_PASSWORD);
        String strOptionalString3 = optionalString(map, "userAgent");
        String strOptionalString4 = optionalString(map, "referer");
        String strOptionalString5 = optionalString(map, "origin");
        String strOptionalString6 = optionalString(map, "stableId");
        if (strOptionalString6 == null) {
            strOptionalString6 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString6, "toString(...)");
        }
        String str = strOptionalString6;
        String strOptionalString7 = optionalString(map, "posterUrl");
        if (strOptionalString7 == null && (strOptionalString7 = optionalString(map, "poster")) == null) {
            strOptionalString7 = optionalString(map, "afis");
        }
        String str2 = strOptionalString7;
        String strOptionalString8 = optionalString(map, "epgSource");
        if (strOptionalString8 == null) {
            strOptionalString8 = optionalString(map, "epgUrl");
        }
        return new MacProvider(strAsTrimmedStringOrNull3, strAsTrimmedStringOrNull, strAsTrimmedStringOrNull2, strOptionalString, strOptionalString2, strOptionalString3, strOptionalString4, strOptionalString5, str, str2, strOptionalString8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MediaHubProvider mediaHubProviderFromMap(Map<?, ?> map) {
        String strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("name"));
        if (strAsTrimmedStringOrNull == null && (strAsTrimmedStringOrNull = optionalString(map, TvContractCompat.ProgramColumns.COLUMN_TITLE)) == null) {
            return null;
        }
        String str = strAsTrimmedStringOrNull;
        String strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map.get("serverUrl"));
        if (strAsTrimmedStringOrNull2 == null && (strAsTrimmedStringOrNull2 = optionalString(map, ImagesContract.URL)) == null && (strAsTrimmedStringOrNull2 = optionalString(map, "server")) == null) {
            return null;
        }
        String str2 = strAsTrimmedStringOrNull2;
        String strOptionalString = optionalString(map, "catalogId");
        if (strOptionalString == null) {
            strOptionalString = "iptv";
        }
        String str3 = strOptionalString;
        String strOptionalString2 = optionalString(map, "userAgent");
        String strOptionalString3 = optionalString(map, "referer");
        String strOptionalString4 = optionalString(map, "origin");
        String strOptionalString5 = optionalString(map, "stableId");
        if (strOptionalString5 == null) {
            strOptionalString5 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(strOptionalString5, "toString(...)");
        }
        String str4 = strOptionalString5;
        String strOptionalString6 = optionalString(map, "posterUrl");
        if (strOptionalString6 == null && (strOptionalString6 = optionalString(map, "poster")) == null) {
            strOptionalString6 = optionalString(map, "afis");
        }
        String str5 = strOptionalString6;
        String strOptionalString7 = optionalString(map, "epgSource");
        if (strOptionalString7 == null) {
            strOptionalString7 = optionalString(map, "epgUrl");
        }
        return new MediaHubProvider(str, str2, str3, strOptionalString2, strOptionalString3, strOptionalString4, str4, str5, strOptionalString7);
    }

    private static final <T> List<T> parseStoredProviders(Gson gson, String str, String str2, Function0<Unit> function0, Function2<? super Map<?, ?>, ? super String, ? extends T> function2) {
        if (str == null) {
            return CollectionsKt.emptyList();
        }
        try {
            List listEmptyList = (List) gson.fromJson(str, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            int i = 0;
            for (T t : listEmptyList) {
                int i2 = i + 1;
                if (i < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                Map map = (Map) t;
                Object obj = map.get("provider");
                T tInvoke = null;
                Map map2 = obj instanceof Map ? (Map) obj : null;
                if (map2 == null) {
                    function0.invoke();
                    Log.w("MainActivity", str2 + "[" + i + "] atlandi: provider nesnesi eksik veya bozuk.");
                } else {
                    if (optionalString(map2, "stableId") == null) {
                        function0.invoke();
                    }
                    String strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"));
                    if (strAsTrimmedStringOrNull == null) {
                        strAsTrimmedStringOrNull = "TV";
                    }
                    tInvoke = function2.invoke(map2, strAsTrimmedStringOrNull);
                    if (tInvoke == null) {
                        function0.invoke();
                        Log.w("MainActivity", str2 + "[" + i + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                }
                if (tInvoke != null) {
                    arrayList.add(tInvoke);
                }
                i = i2;
            }
            return arrayList;
        } catch (Exception e) {
            function0.invoke();
            Log.e("MainActivity", str2 + " ayrıştırılamadı: " + e.getMessage(), e);
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x025e A[Catch: Exception -> 0x02ea, TryCatch #0 {Exception -> 0x02ea, blocks: (B:96:0x0235, B:98:0x0246, B:99:0x024a, B:100:0x0258, B:102:0x025e, B:104:0x0266, B:105:0x0269), top: B:320:0x0235 }] */
    /* JADX WARN: Code duplicated, block: B:104:0x0266 A[Catch: Exception -> 0x02ea, TryCatch #0 {Exception -> 0x02ea, blocks: (B:96:0x0235, B:98:0x0246, B:99:0x024a, B:100:0x0258, B:102:0x025e, B:104:0x0266, B:105:0x0269), top: B:320:0x0235 }] */
    /* JADX WARN: Code duplicated, block: B:109:0x0277 A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:110:0x027a  */
    /* JADX WARN: Code duplicated, block: B:112:0x027d A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0299 A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:116:0x029f  */
    /* JADX WARN: Code duplicated, block: B:119:0x02ab  */
    /* JADX WARN: Code duplicated, block: B:122:0x02b3 A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:123:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:125:0x02bc A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:127:0x02d7 A[Catch: Exception -> 0x02e8, TryCatch #10 {Exception -> 0x02e8, blocks: (B:107:0x026d, B:109:0x0277, B:112:0x027d, B:127:0x02d7, B:114:0x0299, B:117:0x02a1, B:120:0x02ad, B:122:0x02b3, B:125:0x02bc, B:129:0x02e2), top: B:340:0x026d }] */
    /* JADX WARN: Code duplicated, block: B:138:0x031d  */
    /* JADX WARN: Code duplicated, block: B:141:0x0336 A[Catch: Exception -> 0x03da, TryCatch #8 {Exception -> 0x03da, blocks: (B:139:0x0325, B:141:0x0336, B:142:0x033a, B:143:0x0348, B:145:0x034e, B:147:0x0356, B:148:0x0359), top: B:336:0x0325 }] */
    /* JADX WARN: Code duplicated, block: B:145:0x034e A[Catch: Exception -> 0x03da, TryCatch #8 {Exception -> 0x03da, blocks: (B:139:0x0325, B:141:0x0336, B:142:0x033a, B:143:0x0348, B:145:0x034e, B:147:0x0356, B:148:0x0359), top: B:336:0x0325 }] */
    /* JADX WARN: Code duplicated, block: B:147:0x0356 A[Catch: Exception -> 0x03da, TryCatch #8 {Exception -> 0x03da, blocks: (B:139:0x0325, B:141:0x0336, B:142:0x033a, B:143:0x0348, B:145:0x034e, B:147:0x0356, B:148:0x0359), top: B:336:0x0325 }] */
    /* JADX WARN: Code duplicated, block: B:152:0x0367 A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:153:0x036a  */
    /* JADX WARN: Code duplicated, block: B:155:0x036d A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:157:0x0389 A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:159:0x038f  */
    /* JADX WARN: Code duplicated, block: B:162:0x039b  */
    /* JADX WARN: Code duplicated, block: B:165:0x03a3 A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:166:0x03a9  */
    /* JADX WARN: Code duplicated, block: B:168:0x03ac A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:170:0x03c7 A[Catch: Exception -> 0x03d8, TryCatch #3 {Exception -> 0x03d8, blocks: (B:150:0x035d, B:152:0x0367, B:155:0x036d, B:170:0x03c7, B:157:0x0389, B:160:0x0391, B:163:0x039d, B:165:0x03a3, B:168:0x03ac, B:172:0x03d2), top: B:326:0x035d }] */
    /* JADX WARN: Code duplicated, block: B:181:0x040d  */
    /* JADX WARN: Code duplicated, block: B:184:0x0426 A[Catch: Exception -> 0x04ca, TryCatch #1 {Exception -> 0x04ca, blocks: (B:182:0x0415, B:184:0x0426, B:185:0x042a, B:186:0x0438, B:188:0x043e, B:190:0x0446, B:191:0x0449), top: B:322:0x0415 }] */
    /* JADX WARN: Code duplicated, block: B:188:0x043e A[Catch: Exception -> 0x04ca, TryCatch #1 {Exception -> 0x04ca, blocks: (B:182:0x0415, B:184:0x0426, B:185:0x042a, B:186:0x0438, B:188:0x043e, B:190:0x0446, B:191:0x0449), top: B:322:0x0415 }] */
    /* JADX WARN: Code duplicated, block: B:190:0x0446 A[Catch: Exception -> 0x04ca, TryCatch #1 {Exception -> 0x04ca, blocks: (B:182:0x0415, B:184:0x0426, B:185:0x042a, B:186:0x0438, B:188:0x043e, B:190:0x0446, B:191:0x0449), top: B:322:0x0415 }] */
    /* JADX WARN: Code duplicated, block: B:195:0x0457 A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:196:0x045a  */
    /* JADX WARN: Code duplicated, block: B:198:0x045d A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:200:0x0479 A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:202:0x047f  */
    /* JADX WARN: Code duplicated, block: B:205:0x048b  */
    /* JADX WARN: Code duplicated, block: B:208:0x0493 A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:209:0x0499  */
    /* JADX WARN: Code duplicated, block: B:211:0x049c A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:213:0x04b7 A[Catch: Exception -> 0x04c8, TryCatch #11 {Exception -> 0x04c8, blocks: (B:193:0x044d, B:195:0x0457, B:198:0x045d, B:213:0x04b7, B:200:0x0479, B:203:0x0481, B:206:0x048d, B:208:0x0493, B:211:0x049c, B:215:0x04c2), top: B:342:0x044d }] */
    /* JADX WARN: Code duplicated, block: B:224:0x04fc  */
    /* JADX WARN: Code duplicated, block: B:227:0x0515 A[Catch: Exception -> 0x05b6, TryCatch #4 {Exception -> 0x05b6, blocks: (B:225:0x0504, B:227:0x0515, B:228:0x0519, B:229:0x0527, B:231:0x052d, B:233:0x0535, B:234:0x0538), top: B:328:0x0504 }] */
    /* JADX WARN: Code duplicated, block: B:231:0x052d A[Catch: Exception -> 0x05b6, TryCatch #4 {Exception -> 0x05b6, blocks: (B:225:0x0504, B:227:0x0515, B:228:0x0519, B:229:0x0527, B:231:0x052d, B:233:0x0535, B:234:0x0538), top: B:328:0x0504 }] */
    /* JADX WARN: Code duplicated, block: B:233:0x0535 A[Catch: Exception -> 0x05b6, TryCatch #4 {Exception -> 0x05b6, blocks: (B:225:0x0504, B:227:0x0515, B:228:0x0519, B:229:0x0527, B:231:0x052d, B:233:0x0535, B:234:0x0538), top: B:328:0x0504 }] */
    /* JADX WARN: Code duplicated, block: B:238:0x0544 A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:239:0x0547  */
    /* JADX WARN: Code duplicated, block: B:241:0x054a A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:243:0x0566 A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:245:0x056c  */
    /* JADX WARN: Code duplicated, block: B:248:0x0578  */
    /* JADX WARN: Code duplicated, block: B:251:0x0580 A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:252:0x0587  */
    /* JADX WARN: Code duplicated, block: B:254:0x058a A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:256:0x05a5 A[Catch: Exception -> 0x05b4, TryCatch #5 {Exception -> 0x05b4, blocks: (B:236:0x0540, B:238:0x0544, B:241:0x054a, B:256:0x05a5, B:243:0x0566, B:246:0x056e, B:249:0x057a, B:251:0x0580, B:254:0x058a, B:258:0x05ae), top: B:330:0x0540 }] */
    /* JADX WARN: Code duplicated, block: B:268:0x05ed  */
    /* JADX WARN: Code duplicated, block: B:270:0x05f7  */
    /* JADX WARN: Code duplicated, block: B:272:0x060c  */
    /* JADX WARN: Code duplicated, block: B:275:0x061c  */
    /* JADX WARN: Code duplicated, block: B:276:0x061f  */
    /* JADX WARN: Code duplicated, block: B:280:0x062d  */
    /* JADX WARN: Code duplicated, block: B:284:0x063b  */
    /* JADX WARN: Code duplicated, block: B:285:0x064c  */
    /* JADX WARN: Code duplicated, block: B:287:0x0667  */
    /* JADX WARN: Code duplicated, block: B:291:0x0671  */
    /* JADX WARN: Code duplicated, block: B:295:0x06ae  */
    /* JADX WARN: Code duplicated, block: B:298:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:301:0x06c2  */
    /* JADX WARN: Code duplicated, block: B:311:0x06fc  */
    /* JADX WARN: Code duplicated, block: B:312:0x0705  */
    /* JADX WARN: Code duplicated, block: B:313:0x0707 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:320:0x0235 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:322:0x0415 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:328:0x0504 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:334:0x0146 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:336:0x0325 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:346:0x0635 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:347:0x0639 A[EDGE_INSN: B:347:0x0639->B:283:0x0639 BREAK  A[LOOP:0: B:266:0x05e6->B:281:0x0630], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:350:0x0630 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:351:0x06ec A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:352:0x06cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:356:0x06bc A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:361:0x05a8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:364:0x04ba A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:367:0x03ca A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:370:0x02da A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:373:0x01eb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:376:0x00f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:378:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x00f0 A[Catch: Exception -> 0x0107, TryCatch #12 {Exception -> 0x0107, blocks: (B:18:0x008c, B:20:0x0090, B:23:0x0096, B:38:0x00f0, B:25:0x00b2, B:28:0x00ba, B:31:0x00c6, B:33:0x00cc, B:36:0x00d5, B:42:0x00ff), top: B:344:0x008c }] */
    /* JADX WARN: Code duplicated, block: B:52:0x013e  */
    /* JADX WARN: Code duplicated, block: B:55:0x0157 A[Catch: Exception -> 0x01fb, TryCatch #7 {Exception -> 0x01fb, blocks: (B:53:0x0146, B:55:0x0157, B:56:0x015b, B:57:0x0169, B:59:0x016f, B:61:0x0177, B:62:0x017a), top: B:334:0x0146 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x016f A[Catch: Exception -> 0x01fb, TryCatch #7 {Exception -> 0x01fb, blocks: (B:53:0x0146, B:55:0x0157, B:56:0x015b, B:57:0x0169, B:59:0x016f, B:61:0x0177, B:62:0x017a), top: B:334:0x0146 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x0177 A[Catch: Exception -> 0x01fb, TryCatch #7 {Exception -> 0x01fb, blocks: (B:53:0x0146, B:55:0x0157, B:56:0x015b, B:57:0x0169, B:59:0x016f, B:61:0x0177, B:62:0x017a), top: B:334:0x0146 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x0188 A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:67:0x018b  */
    /* JADX WARN: Code duplicated, block: B:69:0x018e A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:71:0x01aa A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:73:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:76:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:79:0x01c4 A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:80:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:82:0x01cd A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:84:0x01e8 A[Catch: Exception -> 0x01f9, TryCatch #9 {Exception -> 0x01f9, blocks: (B:64:0x017e, B:66:0x0188, B:69:0x018e, B:84:0x01e8, B:71:0x01aa, B:74:0x01b2, B:77:0x01be, B:79:0x01c4, B:82:0x01cd, B:86:0x01f3), top: B:338:0x017e }] */
    /* JADX WARN: Code duplicated, block: B:95:0x022d  */
    /* JADX WARN: Code duplicated, block: B:98:0x0246 A[Catch: Exception -> 0x02ea, TryCatch #0 {Exception -> 0x02ea, blocks: (B:96:0x0235, B:98:0x0246, B:99:0x024a, B:100:0x0258, B:102:0x025e, B:104:0x0266, B:105:0x0269), top: B:320:0x0235 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:112:0x027d, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:125:0x02bc, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:155:0x036d, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:168:0x03ac, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:198:0x045d, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:211:0x049c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:241:0x054a, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:254:0x058a, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:69:0x018e, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:82:0x01cd, please report this as an issue */
    public static final void loadProviders(MainActivity mainActivity) {
        String str;
        String str2;
        List listEmptyList;
        boolean z;
        Provider.Service service;
        String string;
        String str3;
        List listEmptyList2;
        List listEmptyList3;
        ArrayList arrayList;
        Iterator it;
        int i;
        Map map;
        Object obj;
        Map map2;
        String strAsTrimmedStringOrNull;
        M3u8Provider m3u8ProviderM3u8ProviderFromMap;
        Provider.M3u8 m3u8;
        String string2;
        String str4;
        List listEmptyList4;
        List listEmptyList5;
        ArrayList arrayList2;
        Iterator it2;
        int i2;
        Map map3;
        Object obj2;
        Map map4;
        String strAsTrimmedStringOrNull2;
        HtmlProvider htmlProviderHtmlProviderFromMap;
        Provider.Html html;
        String string3;
        String str5;
        List listEmptyList6;
        List listEmptyList7;
        ArrayList arrayList3;
        Iterator it3;
        int i3;
        Map map5;
        Object obj3;
        Map map6;
        String strAsTrimmedStringOrNull3;
        XtreamProvider xtreamProviderXtreamProviderFromMap;
        Provider.Xtream xtream;
        String string4;
        String str6;
        List listEmptyList8;
        List listEmptyList9;
        ArrayList arrayList4;
        Iterator it4;
        int i4;
        Map map7;
        Object obj4;
        Map map8;
        String strAsTrimmedStringOrNull4;
        MacProvider macProviderMacProviderFromMap;
        Provider.Mac mac;
        String string5;
        String str7;
        List listEmptyList10;
        List listEmptyList11;
        ArrayList arrayList5;
        int i5;
        Map map9;
        Object obj5;
        Map map10;
        String strAsTrimmedStringOrNull5;
        MediaHubProvider mediaHubProviderMediaHubProviderFromMap;
        Provider.MediaHub mediaHub;
        ServiceProvider serviceProvider;
        Iterator<Provider> it5;
        int i6;
        String str8;
        boolean z2;
        Provider.Service service2;
        String posterUrl;
        boolean z3;
        ServiceProvider serviceProvider2;
        List<Provider> providers;
        Iterator<T> it6;
        Provider provider;
        Provider next;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        SharedPreferences sharedPreferences = mainActivity.getSharedPreferences("ServicePrefs", 0);
        Gson gson = new Gson();
        mainActivity.getProviders().clear();
        String string6 = sharedPreferences.getString("serviceProviders", null);
        List<Provider> providers2 = mainActivity.getProviders();
        String str9 = "TV";
        if (string6 == null) {
            listEmptyList = CollectionsKt.emptyList();
            str = string6;
            str2 = "TV";
            z = false;
        } else {
            try {
                List listEmptyList12 = (List) gson.fromJson(string6, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                if (listEmptyList12 == null) {
                    listEmptyList12 = CollectionsKt.emptyList();
                }
                ArrayList arrayList6 = new ArrayList();
                Iterator it7 = listEmptyList12.iterator();
                int i7 = 0;
                z = false;
                while (it7.hasNext()) {
                    Object next2 = it7.next();
                    int i8 = i7 + 1;
                    if (i7 < 0) {
                        CollectionsKt.throwIndexOverflow();
                    }
                    Iterator it8 = it7;
                    Map map11 = (Map) next2;
                    str = string6;
                    try {
                        Object obj6 = map11.get("provider");
                        str2 = str9;
                        try {
                            Map map12 = obj6 instanceof Map ? (Map) obj6 : null;
                            if (map12 == null) {
                                Log.w("MainActivity", "serviceProviders[" + i7 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                service = null;
                            } else {
                                if (optionalString(map12, "stableId") == null) {
                                    z = true;
                                }
                                String strAsTrimmedStringOrNull6 = asTrimmedStringOrNull(map11.get("source"));
                                if (strAsTrimmedStringOrNull6 == null) {
                                    strAsTrimmedStringOrNull6 = str2;
                                }
                                ServiceProvider serviceProviderServiceProviderFromMap = serviceProviderFromMap(map12);
                                service = serviceProviderServiceProviderFromMap != null ? new Provider.Service(serviceProviderServiceProviderFromMap, strAsTrimmedStringOrNull6) : null;
                                if (service == null) {
                                    Log.w("MainActivity", "serviceProviders[" + i7 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                }
                                if (service != null) {
                                    arrayList6.add(service);
                                }
                                string6 = str;
                                i7 = i8;
                                it7 = it8;
                                str9 = str2;
                            }
                            z = true;
                            if (service != null) {
                                arrayList6.add(service);
                            }
                            string6 = str;
                            i7 = i8;
                            it7 = it8;
                            str9 = str2;
                        } catch (Exception e) {
                            e = e;
                            Log.e("MainActivity", "serviceProviders ayrıştırılamadı: " + e.getMessage(), e);
                            listEmptyList = CollectionsKt.emptyList();
                            z = true;
                            providers2.addAll(listEmptyList);
                            string = sharedPreferences.getString("m3u8Providers", null);
                            List<Provider> providers3 = mainActivity.getProviders();
                            if (string == null) {
                                listEmptyList2 = CollectionsKt.emptyList();
                                str3 = string;
                            } else {
                                try {
                                    listEmptyList3 = (List) gson.fromJson(string, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                    if (listEmptyList3 == null) {
                                        listEmptyList3 = CollectionsKt.emptyList();
                                    }
                                    arrayList = new ArrayList();
                                    it = listEmptyList3.iterator();
                                    i = 0;
                                    while (it.hasNext()) {
                                        Object next3 = it.next();
                                        int i9 = i + 1;
                                        if (i < 0) {
                                            CollectionsKt.throwIndexOverflow();
                                        }
                                        map = (Map) next3;
                                        str3 = string;
                                        try {
                                            obj = map.get("provider");
                                            Iterator it9 = it;
                                            if (obj instanceof Map) {
                                                map2 = (Map) obj;
                                            } else {
                                                map2 = null;
                                            }
                                            if (map2 == null) {
                                                Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                m3u8 = null;
                                            } else {
                                                if (optionalString(map2, "stableId") == null) {
                                                    z = true;
                                                }
                                                strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"));
                                                if (strAsTrimmedStringOrNull == null) {
                                                    strAsTrimmedStringOrNull = str2;
                                                }
                                                m3u8ProviderM3u8ProviderFromMap = m3u8ProviderFromMap(map2);
                                                if (m3u8ProviderM3u8ProviderFromMap != null) {
                                                    m3u8 = new Provider.M3u8(m3u8ProviderM3u8ProviderFromMap, strAsTrimmedStringOrNull);
                                                } else {
                                                    m3u8 = null;
                                                }
                                                if (m3u8 == null) {
                                                    Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                }
                                                if (m3u8 != null) {
                                                    arrayList.add(m3u8);
                                                }
                                                i = i9;
                                                string = str3;
                                                it = it9;
                                            }
                                            z = true;
                                            if (m3u8 != null) {
                                                arrayList.add(m3u8);
                                            }
                                            i = i9;
                                            string = str3;
                                            it = it9;
                                        } catch (Exception e2) {
                                            e = e2;
                                            Log.e("MainActivity", "m3u8Providers ayrıştırılamadı: " + e.getMessage(), e);
                                            listEmptyList2 = CollectionsKt.emptyList();
                                            z = true;
                                            providers3.addAll(listEmptyList2);
                                            string2 = sharedPreferences.getString("htmlProviders", null);
                                            List<Provider> providers4 = mainActivity.getProviders();
                                            if (string2 == null) {
                                                listEmptyList4 = CollectionsKt.emptyList();
                                                str4 = string2;
                                            } else {
                                                try {
                                                    listEmptyList5 = (List) gson.fromJson(string2, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                    if (listEmptyList5 == null) {
                                                        listEmptyList5 = CollectionsKt.emptyList();
                                                    }
                                                    arrayList2 = new ArrayList();
                                                    it2 = listEmptyList5.iterator();
                                                    i2 = 0;
                                                    while (it2.hasNext()) {
                                                        Object next4 = it2.next();
                                                        int i10 = i2 + 1;
                                                        if (i2 < 0) {
                                                            CollectionsKt.throwIndexOverflow();
                                                        }
                                                        map3 = (Map) next4;
                                                        str4 = string2;
                                                        try {
                                                            obj2 = map3.get("provider");
                                                            Iterator it10 = it2;
                                                            if (obj2 instanceof Map) {
                                                                map4 = (Map) obj2;
                                                            } else {
                                                                map4 = null;
                                                            }
                                                            if (map4 == null) {
                                                                Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                html = null;
                                                            } else {
                                                                if (optionalString(map4, "stableId") == null) {
                                                                    z = true;
                                                                }
                                                                strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map3.get("source"));
                                                                if (strAsTrimmedStringOrNull2 == null) {
                                                                    strAsTrimmedStringOrNull2 = str2;
                                                                }
                                                                htmlProviderHtmlProviderFromMap = htmlProviderFromMap(map4);
                                                                if (htmlProviderHtmlProviderFromMap != null) {
                                                                    html = new Provider.Html(htmlProviderHtmlProviderFromMap, strAsTrimmedStringOrNull2);
                                                                } else {
                                                                    html = null;
                                                                }
                                                                if (html == null) {
                                                                    Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                }
                                                                if (html != null) {
                                                                    arrayList2.add(html);
                                                                }
                                                                i2 = i10;
                                                                string2 = str4;
                                                                it2 = it10;
                                                            }
                                                            z = true;
                                                            if (html != null) {
                                                                arrayList2.add(html);
                                                            }
                                                            i2 = i10;
                                                            string2 = str4;
                                                            it2 = it10;
                                                        } catch (Exception e3) {
                                                            e = e3;
                                                            Log.e("MainActivity", "htmlProviders ayrıştırılamadı: " + e.getMessage(), e);
                                                            listEmptyList4 = CollectionsKt.emptyList();
                                                            z = true;
                                                            providers4.addAll(listEmptyList4);
                                                            string3 = sharedPreferences.getString("xtreamProviders", null);
                                                            List<Provider> providers5 = mainActivity.getProviders();
                                                            if (string3 == null) {
                                                                listEmptyList6 = CollectionsKt.emptyList();
                                                                str5 = string3;
                                                            } else {
                                                                try {
                                                                    listEmptyList7 = (List) gson.fromJson(string3, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                    if (listEmptyList7 == null) {
                                                                        listEmptyList7 = CollectionsKt.emptyList();
                                                                    }
                                                                    arrayList3 = new ArrayList();
                                                                    it3 = listEmptyList7.iterator();
                                                                    i3 = 0;
                                                                    while (it3.hasNext()) {
                                                                        Object next5 = it3.next();
                                                                        int i11 = i3 + 1;
                                                                        if (i3 < 0) {
                                                                            CollectionsKt.throwIndexOverflow();
                                                                        }
                                                                        map5 = (Map) next5;
                                                                        str5 = string3;
                                                                        try {
                                                                            obj3 = map5.get("provider");
                                                                            Iterator it11 = it3;
                                                                            if (obj3 instanceof Map) {
                                                                                map6 = (Map) obj3;
                                                                            } else {
                                                                                map6 = null;
                                                                            }
                                                                            if (map6 == null) {
                                                                                Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                                xtream = null;
                                                                            } else {
                                                                                if (optionalString(map6, "stableId") == null) {
                                                                                    z = true;
                                                                                }
                                                                                strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map5.get("source"));
                                                                                if (strAsTrimmedStringOrNull3 == null) {
                                                                                    strAsTrimmedStringOrNull3 = str2;
                                                                                }
                                                                                xtreamProviderXtreamProviderFromMap = xtreamProviderFromMap(map6);
                                                                                if (xtreamProviderXtreamProviderFromMap != null) {
                                                                                    xtream = new Provider.Xtream(xtreamProviderXtreamProviderFromMap, strAsTrimmedStringOrNull3);
                                                                                } else {
                                                                                    xtream = null;
                                                                                }
                                                                                if (xtream == null) {
                                                                                    Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                                }
                                                                                if (xtream != null) {
                                                                                    arrayList3.add(xtream);
                                                                                }
                                                                                i3 = i11;
                                                                                string3 = str5;
                                                                                it3 = it11;
                                                                            }
                                                                            z = true;
                                                                            if (xtream != null) {
                                                                                arrayList3.add(xtream);
                                                                            }
                                                                            i3 = i11;
                                                                            string3 = str5;
                                                                            it3 = it11;
                                                                        } catch (Exception e4) {
                                                                            e = e4;
                                                                            Log.e("MainActivity", "xtreamProviders ayrıştırılamadı: " + e.getMessage(), e);
                                                                            listEmptyList6 = CollectionsKt.emptyList();
                                                                            z = true;
                                                                            providers5.addAll(listEmptyList6);
                                                                            string4 = sharedPreferences.getString("macProviders", null);
                                                                            List<Provider> providers6 = mainActivity.getProviders();
                                                                            if (string4 == null) {
                                                                                listEmptyList8 = CollectionsKt.emptyList();
                                                                                str6 = string4;
                                                                            } else {
                                                                                try {
                                                                                    listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                                    if (listEmptyList9 == null) {
                                                                                        listEmptyList9 = CollectionsKt.emptyList();
                                                                                    }
                                                                                    arrayList4 = new ArrayList();
                                                                                    it4 = listEmptyList9.iterator();
                                                                                    i4 = 0;
                                                                                    while (it4.hasNext()) {
                                                                                        Object next6 = it4.next();
                                                                                        int i12 = i4 + 1;
                                                                                        if (i4 < 0) {
                                                                                            CollectionsKt.throwIndexOverflow();
                                                                                        }
                                                                                        map7 = (Map) next6;
                                                                                        str6 = string4;
                                                                                        try {
                                                                                            obj4 = map7.get("provider");
                                                                                            Iterator it12 = it4;
                                                                                            if (obj4 instanceof Map) {
                                                                                                map8 = (Map) obj4;
                                                                                            } else {
                                                                                                map8 = null;
                                                                                            }
                                                                                            if (map8 == null) {
                                                                                                Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                                                mac = null;
                                                                                            } else {
                                                                                                if (optionalString(map8, "stableId") == null) {
                                                                                                    z = true;
                                                                                                }
                                                                                                strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                                                                                                if (strAsTrimmedStringOrNull4 == null) {
                                                                                                    strAsTrimmedStringOrNull4 = str2;
                                                                                                }
                                                                                                macProviderMacProviderFromMap = macProviderFromMap(map8);
                                                                                                if (macProviderMacProviderFromMap != null) {
                                                                                                    mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                                                                                                } else {
                                                                                                    mac = null;
                                                                                                }
                                                                                                if (mac == null) {
                                                                                                    Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                                                }
                                                                                                if (mac != null) {
                                                                                                    arrayList4.add(mac);
                                                                                                }
                                                                                                i4 = i12;
                                                                                                string4 = str6;
                                                                                                it4 = it12;
                                                                                            }
                                                                                            z = true;
                                                                                            if (mac != null) {
                                                                                                arrayList4.add(mac);
                                                                                            }
                                                                                            i4 = i12;
                                                                                            string4 = str6;
                                                                                            it4 = it12;
                                                                                        } catch (Exception e5) {
                                                                                            e = e5;
                                                                                            Log.e("MainActivity", "macProviders ayrıştırılamadı: " + e.getMessage(), e);
                                                                                            listEmptyList8 = CollectionsKt.emptyList();
                                                                                            z = true;
                                                                                            providers6.addAll(listEmptyList8);
                                                                                            string5 = sharedPreferences.getString("mediaHubProviders", null);
                                                                                            List<Provider> providers7 = mainActivity.getProviders();
                                                                                            if (string5 == null) {
                                                                                                listEmptyList10 = CollectionsKt.emptyList();
                                                                                                str7 = string5;
                                                                                            } else {
                                                                                                try {
                                                                                                    listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                                                    if (listEmptyList11 == null) {
                                                                                                        listEmptyList11 = CollectionsKt.emptyList();
                                                                                                    }
                                                                                                    arrayList5 = new ArrayList();
                                                                                                    i5 = 0;
                                                                                                    for (Object obj7 : listEmptyList11) {
                                                                                                        int i13 = i5 + 1;
                                                                                                        if (i5 < 0) {
                                                                                                            CollectionsKt.throwIndexOverflow();
                                                                                                        }
                                                                                                        map9 = (Map) obj7;
                                                                                                        obj5 = map9.get("provider");
                                                                                                        str7 = string5;
                                                                                                        try {
                                                                                                            if (obj5 instanceof Map) {
                                                                                                                map10 = (Map) obj5;
                                                                                                            } else {
                                                                                                                map10 = null;
                                                                                                            }
                                                                                                            if (map10 == null) {
                                                                                                                Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                                                                mediaHub = null;
                                                                                                            } else {
                                                                                                                if (optionalString(map10, "stableId") == null) {
                                                                                                                    z = true;
                                                                                                                }
                                                                                                                strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                                                                                                if (strAsTrimmedStringOrNull5 == null) {
                                                                                                                    strAsTrimmedStringOrNull5 = str2;
                                                                                                                }
                                                                                                                mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                                                                                                if (mediaHubProviderMediaHubProviderFromMap != null) {
                                                                                                                    mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                                                                                                } else {
                                                                                                                    mediaHub = null;
                                                                                                                }
                                                                                                                if (mediaHub == null) {
                                                                                                                    Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                                                                }
                                                                                                                if (mediaHub != null) {
                                                                                                                    arrayList5.add(mediaHub);
                                                                                                                }
                                                                                                                i5 = i13;
                                                                                                                string5 = str7;
                                                                                                            }
                                                                                                            z = true;
                                                                                                            if (mediaHub != null) {
                                                                                                                arrayList5.add(mediaHub);
                                                                                                            }
                                                                                                            i5 = i13;
                                                                                                            string5 = str7;
                                                                                                        } catch (Exception e6) {
                                                                                                            e = e6;
                                                                                                            Log.e("MainActivity", "mediaHubProviders ayrıştırılamadı: " + e.getMessage(), e);
                                                                                                            listEmptyList10 = CollectionsKt.emptyList();
                                                                                                            z = true;
                                                                                                            providers7.addAll(listEmptyList10);
                                                                                                            serviceProvider = TR_ULUSAL_SERVICE;
                                                                                                            it5 = mainActivity.getProviders().iterator();
                                                                                                            i6 = 0;
                                                                                                            while (true) {
                                                                                                                if (it5.hasNext()) {
                                                                                                                    str8 = str2;
                                                                                                                    z2 = true;
                                                                                                                    i6 = -1;
                                                                                                                    break;
                                                                                                                }
                                                                                                                next = it5.next();
                                                                                                                if (next instanceof Provider.Service) {
                                                                                                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                                                                                                        z2 = true;
                                                                                                                    } else {
                                                                                                                        z2 = true;
                                                                                                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                                                                                                            str8 = str2;
                                                                                                                        }
                                                                                                                    }
                                                                                                                    str8 = str2;
                                                                                                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                                                                                                        break;
                                                                                                                    }
                                                                                                                } else {
                                                                                                                    str8 = str2;
                                                                                                                }
                                                                                                                i6++;
                                                                                                                str2 = str8;
                                                                                                            }
                                                                                                            if (i6 == -1) {
                                                                                                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                                                                                                            } else {
                                                                                                                Provider provider2 = mainActivity.getProviders().get(i6);
                                                                                                                Intrinsics.checkNotNull(provider2, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                                                                                                service2 = (Provider.Service) provider2;
                                                                                                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                                                                                                if (posterUrl != null) {
                                                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                                                    z3 = z2;
                                                                                                                } else {
                                                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                                                    z3 = z2;
                                                                                                                }
                                                                                                                Unit unit = Unit.INSTANCE;
                                                                                                                z = z3;
                                                                                                            }
                                                                                                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                                                                                                            providers = mainActivity.getProviders();
                                                                                                            if (!(providers instanceof Collection)) {
                                                                                                                it6 = providers.iterator();
                                                                                                                while (true) {
                                                                                                                    if (it6.hasNext()) {
                                                                                                                        provider = (Provider) it6.next();
                                                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                                                        }
                                                                                                                    } else {
                                                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                                                        break;
                                                                                                                    }
                                                                                                                }
                                                                                                            } else {
                                                                                                                it6 = providers.iterator();
                                                                                                                while (true) {
                                                                                                                    if (it6.hasNext()) {
                                                                                                                        provider = (Provider) it6.next();
                                                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                                                        }
                                                                                                                    } else {
                                                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                                                        break;
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                            Unit unit2 = Unit.INSTANCE;
                                                                                                            if (!z) {
                                                                                                                if (str != null) {
                                                                                                                    return;
                                                                                                                } else {
                                                                                                                    return;
                                                                                                                }
                                                                                                            } else {
                                                                                                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                                                                                                saveProviders(mainActivity);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                    str7 = string5;
                                                                                                    listEmptyList10 = arrayList5;
                                                                                                } catch (Exception e7) {
                                                                                                    e = e7;
                                                                                                    str7 = string5;
                                                                                                }
                                                                                            }
                                                                                            providers7.addAll(listEmptyList10);
                                                                                            serviceProvider = TR_ULUSAL_SERVICE;
                                                                                            it5 = mainActivity.getProviders().iterator();
                                                                                            i6 = 0;
                                                                                            while (true) {
                                                                                                if (it5.hasNext()) {
                                                                                                    str8 = str2;
                                                                                                    z2 = true;
                                                                                                    i6 = -1;
                                                                                                    break;
                                                                                                }
                                                                                                next = it5.next();
                                                                                                if (next instanceof Provider.Service) {
                                                                                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                                                                                        z2 = true;
                                                                                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                                                                                            str8 = str2;
                                                                                                        }
                                                                                                    } else {
                                                                                                        z2 = true;
                                                                                                    }
                                                                                                    str8 = str2;
                                                                                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                                                                                        break;
                                                                                                        break;
                                                                                                    }
                                                                                                } else {
                                                                                                    str8 = str2;
                                                                                                }
                                                                                                i6++;
                                                                                                str2 = str8;
                                                                                            }
                                                                                            if (i6 == -1) {
                                                                                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                                                                                            } else {
                                                                                                Provider provider3 = mainActivity.getProviders().get(i6);
                                                                                                Intrinsics.checkNotNull(provider3, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                                                                                service2 = (Provider.Service) provider3;
                                                                                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                                                                                if (posterUrl != null) {
                                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                                    z3 = z2;
                                                                                                } else {
                                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                                    z3 = z2;
                                                                                                }
                                                                                                Unit unit3 = Unit.INSTANCE;
                                                                                                z = z3;
                                                                                            }
                                                                                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                                                                                            providers = mainActivity.getProviders();
                                                                                            if (!(providers instanceof Collection)) {
                                                                                                it6 = providers.iterator();
                                                                                                while (true) {
                                                                                                    if (it6.hasNext()) {
                                                                                                        provider = (Provider) it6.next();
                                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                                        }
                                                                                                    } else {
                                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                                        break;
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                it6 = providers.iterator();
                                                                                                while (true) {
                                                                                                    if (it6.hasNext()) {
                                                                                                        provider = (Provider) it6.next();
                                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                                        }
                                                                                                    } else {
                                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                                        break;
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                            Unit unit4 = Unit.INSTANCE;
                                                                                            if (!z) {
                                                                                                if (str != null) {
                                                                                                    return;
                                                                                                } else {
                                                                                                    return;
                                                                                                }
                                                                                            } else {
                                                                                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                                                                                saveProviders(mainActivity);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                    str6 = string4;
                                                                                    listEmptyList8 = arrayList4;
                                                                                } catch (Exception e8) {
                                                                                    e = e8;
                                                                                    str6 = string4;
                                                                                }
                                                                            }
                                                                            providers6.addAll(listEmptyList8);
                                                                            string5 = sharedPreferences.getString("mediaHubProviders", null);
                                                                            List<Provider> providers8 = mainActivity.getProviders();
                                                                            if (string5 == null) {
                                                                                listEmptyList10 = CollectionsKt.emptyList();
                                                                                str7 = string5;
                                                                            } else {
                                                                                listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                                if (listEmptyList11 == null) {
                                                                                    listEmptyList11 = CollectionsKt.emptyList();
                                                                                }
                                                                                arrayList5 = new ArrayList();
                                                                                i5 = 0;
                                                                                while (r4.hasNext()) {
                                                                                    int i14 = i5 + 1;
                                                                                    if (i5 < 0) {
                                                                                        CollectionsKt.throwIndexOverflow();
                                                                                    }
                                                                                    map9 = (Map) obj7;
                                                                                    obj5 = map9.get("provider");
                                                                                    str7 = string5;
                                                                                    if (obj5 instanceof Map) {
                                                                                        map10 = (Map) obj5;
                                                                                    } else {
                                                                                        map10 = null;
                                                                                    }
                                                                                    if (map10 == null) {
                                                                                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                                        mediaHub = null;
                                                                                    } else {
                                                                                        if (optionalString(map10, "stableId") == null) {
                                                                                            z = true;
                                                                                        }
                                                                                        strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                                                                        if (strAsTrimmedStringOrNull5 == null) {
                                                                                            strAsTrimmedStringOrNull5 = str2;
                                                                                        }
                                                                                        mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                                                                        if (mediaHubProviderMediaHubProviderFromMap != null) {
                                                                                            mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                                                                        } else {
                                                                                            mediaHub = null;
                                                                                        }
                                                                                        if (mediaHub == null) {
                                                                                            Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                                        }
                                                                                        if (mediaHub != null) {
                                                                                            arrayList5.add(mediaHub);
                                                                                        }
                                                                                        i5 = i14;
                                                                                        string5 = str7;
                                                                                    }
                                                                                    z = true;
                                                                                    if (mediaHub != null) {
                                                                                        arrayList5.add(mediaHub);
                                                                                    }
                                                                                    i5 = i14;
                                                                                    string5 = str7;
                                                                                }
                                                                                str7 = string5;
                                                                                listEmptyList10 = arrayList5;
                                                                            }
                                                                            providers8.addAll(listEmptyList10);
                                                                            serviceProvider = TR_ULUSAL_SERVICE;
                                                                            it5 = mainActivity.getProviders().iterator();
                                                                            i6 = 0;
                                                                            while (true) {
                                                                                if (it5.hasNext()) {
                                                                                    str8 = str2;
                                                                                    z2 = true;
                                                                                    i6 = -1;
                                                                                    break;
                                                                                }
                                                                                next = it5.next();
                                                                                if (next instanceof Provider.Service) {
                                                                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                                                                        z2 = true;
                                                                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                                                                            str8 = str2;
                                                                                        }
                                                                                    } else {
                                                                                        z2 = true;
                                                                                    }
                                                                                    str8 = str2;
                                                                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                                                                        break;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    str8 = str2;
                                                                                }
                                                                                i6++;
                                                                                str2 = str8;
                                                                            }
                                                                            if (i6 == -1) {
                                                                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                                                                            } else {
                                                                                Provider provider4 = mainActivity.getProviders().get(i6);
                                                                                Intrinsics.checkNotNull(provider4, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                                                                service2 = (Provider.Service) provider4;
                                                                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                                                                if (posterUrl != null) {
                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                    z3 = z2;
                                                                                } else {
                                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                                    z3 = z2;
                                                                                }
                                                                                Unit unit5 = Unit.INSTANCE;
                                                                                z = z3;
                                                                            }
                                                                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                                                                            providers = mainActivity.getProviders();
                                                                            if (!(providers instanceof Collection)) {
                                                                                it6 = providers.iterator();
                                                                                while (true) {
                                                                                    if (it6.hasNext()) {
                                                                                        provider = (Provider) it6.next();
                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                        }
                                                                                    } else {
                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                        break;
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                it6 = providers.iterator();
                                                                                while (true) {
                                                                                    if (it6.hasNext()) {
                                                                                        provider = (Provider) it6.next();
                                                                                        if (!(provider instanceof Provider.Service)) {
                                                                                        }
                                                                                    } else {
                                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                                        break;
                                                                                    }
                                                                                }
                                                                            }
                                                                            Unit unit6 = Unit.INSTANCE;
                                                                            if (!z) {
                                                                                if (str != null) {
                                                                                    return;
                                                                                } else {
                                                                                    return;
                                                                                }
                                                                            } else {
                                                                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                                                                saveProviders(mainActivity);
                                                                            }
                                                                        }
                                                                    }
                                                                    str5 = string3;
                                                                    listEmptyList6 = arrayList3;
                                                                } catch (Exception e9) {
                                                                    e = e9;
                                                                    str5 = string3;
                                                                }
                                                            }
                                                            providers5.addAll(listEmptyList6);
                                                            string4 = sharedPreferences.getString("macProviders", null);
                                                            List<Provider> providers9 = mainActivity.getProviders();
                                                            if (string4 == null) {
                                                                listEmptyList8 = CollectionsKt.emptyList();
                                                                str6 = string4;
                                                            } else {
                                                                listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                if (listEmptyList9 == null) {
                                                                    listEmptyList9 = CollectionsKt.emptyList();
                                                                }
                                                                arrayList4 = new ArrayList();
                                                                it4 = listEmptyList9.iterator();
                                                                i4 = 0;
                                                                while (it4.hasNext()) {
                                                                    Object next7 = it4.next();
                                                                    int i15 = i4 + 1;
                                                                    if (i4 < 0) {
                                                                        CollectionsKt.throwIndexOverflow();
                                                                    }
                                                                    map7 = (Map) next7;
                                                                    str6 = string4;
                                                                    obj4 = map7.get("provider");
                                                                    Iterator it13 = it4;
                                                                    if (obj4 instanceof Map) {
                                                                        map8 = (Map) obj4;
                                                                    } else {
                                                                        map8 = null;
                                                                    }
                                                                    if (map8 == null) {
                                                                        Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                        mac = null;
                                                                    } else {
                                                                        if (optionalString(map8, "stableId") == null) {
                                                                            z = true;
                                                                        }
                                                                        strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                                                                        if (strAsTrimmedStringOrNull4 == null) {
                                                                            strAsTrimmedStringOrNull4 = str2;
                                                                        }
                                                                        macProviderMacProviderFromMap = macProviderFromMap(map8);
                                                                        if (macProviderMacProviderFromMap != null) {
                                                                            mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                                                                        } else {
                                                                            mac = null;
                                                                        }
                                                                        if (mac == null) {
                                                                            Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                        }
                                                                        if (mac != null) {
                                                                            arrayList4.add(mac);
                                                                        }
                                                                        i4 = i15;
                                                                        string4 = str6;
                                                                        it4 = it13;
                                                                    }
                                                                    z = true;
                                                                    if (mac != null) {
                                                                        arrayList4.add(mac);
                                                                    }
                                                                    i4 = i15;
                                                                    string4 = str6;
                                                                    it4 = it13;
                                                                }
                                                                str6 = string4;
                                                                listEmptyList8 = arrayList4;
                                                            }
                                                            providers9.addAll(listEmptyList8);
                                                            string5 = sharedPreferences.getString("mediaHubProviders", null);
                                                            List<Provider> providers10 = mainActivity.getProviders();
                                                            if (string5 == null) {
                                                                listEmptyList10 = CollectionsKt.emptyList();
                                                                str7 = string5;
                                                            } else {
                                                                listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                                if (listEmptyList11 == null) {
                                                                    listEmptyList11 = CollectionsKt.emptyList();
                                                                }
                                                                arrayList5 = new ArrayList();
                                                                i5 = 0;
                                                                while (r4.hasNext()) {
                                                                    int i16 = i5 + 1;
                                                                    if (i5 < 0) {
                                                                        CollectionsKt.throwIndexOverflow();
                                                                    }
                                                                    map9 = (Map) obj7;
                                                                    obj5 = map9.get("provider");
                                                                    str7 = string5;
                                                                    if (obj5 instanceof Map) {
                                                                        map10 = (Map) obj5;
                                                                    } else {
                                                                        map10 = null;
                                                                    }
                                                                    if (map10 == null) {
                                                                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                                        mediaHub = null;
                                                                    } else {
                                                                        if (optionalString(map10, "stableId") == null) {
                                                                            z = true;
                                                                        }
                                                                        strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                                                        if (strAsTrimmedStringOrNull5 == null) {
                                                                            strAsTrimmedStringOrNull5 = str2;
                                                                        }
                                                                        mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                                                        if (mediaHubProviderMediaHubProviderFromMap != null) {
                                                                            mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                                                        } else {
                                                                            mediaHub = null;
                                                                        }
                                                                        if (mediaHub == null) {
                                                                            Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                                        }
                                                                        if (mediaHub != null) {
                                                                            arrayList5.add(mediaHub);
                                                                        }
                                                                        i5 = i16;
                                                                        string5 = str7;
                                                                    }
                                                                    z = true;
                                                                    if (mediaHub != null) {
                                                                        arrayList5.add(mediaHub);
                                                                    }
                                                                    i5 = i16;
                                                                    string5 = str7;
                                                                }
                                                                str7 = string5;
                                                                listEmptyList10 = arrayList5;
                                                            }
                                                            providers10.addAll(listEmptyList10);
                                                            serviceProvider = TR_ULUSAL_SERVICE;
                                                            it5 = mainActivity.getProviders().iterator();
                                                            i6 = 0;
                                                            while (true) {
                                                                if (it5.hasNext()) {
                                                                    str8 = str2;
                                                                    z2 = true;
                                                                    i6 = -1;
                                                                    break;
                                                                }
                                                                next = it5.next();
                                                                if (next instanceof Provider.Service) {
                                                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                                                        z2 = true;
                                                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                                                            str8 = str2;
                                                                        }
                                                                    } else {
                                                                        z2 = true;
                                                                    }
                                                                    str8 = str2;
                                                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                                                        break;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    str8 = str2;
                                                                }
                                                                i6++;
                                                                str2 = str8;
                                                            }
                                                            if (i6 == -1) {
                                                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                                                            } else {
                                                                Provider provider5 = mainActivity.getProviders().get(i6);
                                                                Intrinsics.checkNotNull(provider5, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                                                service2 = (Provider.Service) provider5;
                                                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                                                if (posterUrl != null) {
                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                    z3 = z2;
                                                                } else {
                                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                                    z3 = z2;
                                                                }
                                                                Unit unit7 = Unit.INSTANCE;
                                                                z = z3;
                                                            }
                                                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                                                            providers = mainActivity.getProviders();
                                                            if (!(providers instanceof Collection)) {
                                                                it6 = providers.iterator();
                                                                while (true) {
                                                                    if (it6.hasNext()) {
                                                                        provider = (Provider) it6.next();
                                                                        if (!(provider instanceof Provider.Service)) {
                                                                        }
                                                                    } else {
                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                        break;
                                                                    }
                                                                }
                                                            } else {
                                                                it6 = providers.iterator();
                                                                while (true) {
                                                                    if (it6.hasNext()) {
                                                                        provider = (Provider) it6.next();
                                                                        if (!(provider instanceof Provider.Service)) {
                                                                        }
                                                                    } else {
                                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                                        break;
                                                                    }
                                                                }
                                                            }
                                                            Unit unit8 = Unit.INSTANCE;
                                                            if (!z) {
                                                                if (str != null) {
                                                                    return;
                                                                } else {
                                                                    return;
                                                                }
                                                            } else {
                                                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                                                saveProviders(mainActivity);
                                                            }
                                                        }
                                                    }
                                                    str4 = string2;
                                                    listEmptyList4 = arrayList2;
                                                } catch (Exception e10) {
                                                    e = e10;
                                                    str4 = string2;
                                                }
                                            }
                                            providers4.addAll(listEmptyList4);
                                            string3 = sharedPreferences.getString("xtreamProviders", null);
                                            List<Provider> providers11 = mainActivity.getProviders();
                                            if (string3 == null) {
                                                listEmptyList6 = CollectionsKt.emptyList();
                                                str5 = string3;
                                            } else {
                                                listEmptyList7 = (List) gson.fromJson(string3, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                if (listEmptyList7 == null) {
                                                    listEmptyList7 = CollectionsKt.emptyList();
                                                }
                                                arrayList3 = new ArrayList();
                                                it3 = listEmptyList7.iterator();
                                                i3 = 0;
                                                while (it3.hasNext()) {
                                                    Object next8 = it3.next();
                                                    int i17 = i3 + 1;
                                                    if (i3 < 0) {
                                                        CollectionsKt.throwIndexOverflow();
                                                    }
                                                    map5 = (Map) next8;
                                                    str5 = string3;
                                                    obj3 = map5.get("provider");
                                                    Iterator it14 = it3;
                                                    if (obj3 instanceof Map) {
                                                        map6 = (Map) obj3;
                                                    } else {
                                                        map6 = null;
                                                    }
                                                    if (map6 == null) {
                                                        Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                        xtream = null;
                                                    } else {
                                                        if (optionalString(map6, "stableId") == null) {
                                                            z = true;
                                                        }
                                                        strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map5.get("source"));
                                                        if (strAsTrimmedStringOrNull3 == null) {
                                                            strAsTrimmedStringOrNull3 = str2;
                                                        }
                                                        xtreamProviderXtreamProviderFromMap = xtreamProviderFromMap(map6);
                                                        if (xtreamProviderXtreamProviderFromMap != null) {
                                                            xtream = new Provider.Xtream(xtreamProviderXtreamProviderFromMap, strAsTrimmedStringOrNull3);
                                                        } else {
                                                            xtream = null;
                                                        }
                                                        if (xtream == null) {
                                                            Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                        }
                                                        if (xtream != null) {
                                                            arrayList3.add(xtream);
                                                        }
                                                        i3 = i17;
                                                        string3 = str5;
                                                        it3 = it14;
                                                    }
                                                    z = true;
                                                    if (xtream != null) {
                                                        arrayList3.add(xtream);
                                                    }
                                                    i3 = i17;
                                                    string3 = str5;
                                                    it3 = it14;
                                                }
                                                str5 = string3;
                                                listEmptyList6 = arrayList3;
                                            }
                                            providers11.addAll(listEmptyList6);
                                            string4 = sharedPreferences.getString("macProviders", null);
                                            List<Provider> providers12 = mainActivity.getProviders();
                                            if (string4 == null) {
                                                listEmptyList8 = CollectionsKt.emptyList();
                                                str6 = string4;
                                            } else {
                                                listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                if (listEmptyList9 == null) {
                                                    listEmptyList9 = CollectionsKt.emptyList();
                                                }
                                                arrayList4 = new ArrayList();
                                                it4 = listEmptyList9.iterator();
                                                i4 = 0;
                                                while (it4.hasNext()) {
                                                    Object next9 = it4.next();
                                                    int i18 = i4 + 1;
                                                    if (i4 < 0) {
                                                        CollectionsKt.throwIndexOverflow();
                                                    }
                                                    map7 = (Map) next9;
                                                    str6 = string4;
                                                    obj4 = map7.get("provider");
                                                    Iterator it15 = it4;
                                                    if (obj4 instanceof Map) {
                                                        map8 = (Map) obj4;
                                                    } else {
                                                        map8 = null;
                                                    }
                                                    if (map8 == null) {
                                                        Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                        mac = null;
                                                    } else {
                                                        if (optionalString(map8, "stableId") == null) {
                                                            z = true;
                                                        }
                                                        strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                                                        if (strAsTrimmedStringOrNull4 == null) {
                                                            strAsTrimmedStringOrNull4 = str2;
                                                        }
                                                        macProviderMacProviderFromMap = macProviderFromMap(map8);
                                                        if (macProviderMacProviderFromMap != null) {
                                                            mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                                                        } else {
                                                            mac = null;
                                                        }
                                                        if (mac == null) {
                                                            Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                        }
                                                        if (mac != null) {
                                                            arrayList4.add(mac);
                                                        }
                                                        i4 = i18;
                                                        string4 = str6;
                                                        it4 = it15;
                                                    }
                                                    z = true;
                                                    if (mac != null) {
                                                        arrayList4.add(mac);
                                                    }
                                                    i4 = i18;
                                                    string4 = str6;
                                                    it4 = it15;
                                                }
                                                str6 = string4;
                                                listEmptyList8 = arrayList4;
                                            }
                                            providers12.addAll(listEmptyList8);
                                            string5 = sharedPreferences.getString("mediaHubProviders", null);
                                            List<Provider> providers13 = mainActivity.getProviders();
                                            if (string5 == null) {
                                                listEmptyList10 = CollectionsKt.emptyList();
                                                str7 = string5;
                                            } else {
                                                listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                                if (listEmptyList11 == null) {
                                                    listEmptyList11 = CollectionsKt.emptyList();
                                                }
                                                arrayList5 = new ArrayList();
                                                i5 = 0;
                                                while (r4.hasNext()) {
                                                    int i19 = i5 + 1;
                                                    if (i5 < 0) {
                                                        CollectionsKt.throwIndexOverflow();
                                                    }
                                                    map9 = (Map) obj7;
                                                    obj5 = map9.get("provider");
                                                    str7 = string5;
                                                    if (obj5 instanceof Map) {
                                                        map10 = (Map) obj5;
                                                    } else {
                                                        map10 = null;
                                                    }
                                                    if (map10 == null) {
                                                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                                        mediaHub = null;
                                                    } else {
                                                        if (optionalString(map10, "stableId") == null) {
                                                            z = true;
                                                        }
                                                        strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                                        if (strAsTrimmedStringOrNull5 == null) {
                                                            strAsTrimmedStringOrNull5 = str2;
                                                        }
                                                        mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                                        if (mediaHubProviderMediaHubProviderFromMap != null) {
                                                            mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                                        } else {
                                                            mediaHub = null;
                                                        }
                                                        if (mediaHub == null) {
                                                            Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                                        }
                                                        if (mediaHub != null) {
                                                            arrayList5.add(mediaHub);
                                                        }
                                                        i5 = i19;
                                                        string5 = str7;
                                                    }
                                                    z = true;
                                                    if (mediaHub != null) {
                                                        arrayList5.add(mediaHub);
                                                    }
                                                    i5 = i19;
                                                    string5 = str7;
                                                }
                                                str7 = string5;
                                                listEmptyList10 = arrayList5;
                                            }
                                            providers13.addAll(listEmptyList10);
                                            serviceProvider = TR_ULUSAL_SERVICE;
                                            it5 = mainActivity.getProviders().iterator();
                                            i6 = 0;
                                            while (true) {
                                                if (it5.hasNext()) {
                                                    str8 = str2;
                                                    z2 = true;
                                                    i6 = -1;
                                                    break;
                                                }
                                                next = it5.next();
                                                if (next instanceof Provider.Service) {
                                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                                        z2 = true;
                                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                                            str8 = str2;
                                                        }
                                                    } else {
                                                        z2 = true;
                                                    }
                                                    str8 = str2;
                                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                                        break;
                                                        break;
                                                    }
                                                } else {
                                                    str8 = str2;
                                                }
                                                i6++;
                                                str2 = str8;
                                            }
                                            if (i6 == -1) {
                                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                                            } else {
                                                Provider provider6 = mainActivity.getProviders().get(i6);
                                                Intrinsics.checkNotNull(provider6, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                                service2 = (Provider.Service) provider6;
                                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                                if (posterUrl != null) {
                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                    z3 = z2;
                                                } else {
                                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                                    z3 = z2;
                                                }
                                                Unit unit9 = Unit.INSTANCE;
                                                z = z3;
                                            }
                                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                                            providers = mainActivity.getProviders();
                                            if (!(providers instanceof Collection)) {
                                                it6 = providers.iterator();
                                                while (true) {
                                                    if (it6.hasNext()) {
                                                        provider = (Provider) it6.next();
                                                        if (!(provider instanceof Provider.Service)) {
                                                        }
                                                    } else {
                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                        break;
                                                    }
                                                }
                                            } else {
                                                it6 = providers.iterator();
                                                while (true) {
                                                    if (it6.hasNext()) {
                                                        provider = (Provider) it6.next();
                                                        if (!(provider instanceof Provider.Service)) {
                                                        }
                                                    } else {
                                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                                        break;
                                                    }
                                                }
                                            }
                                            Unit unit10 = Unit.INSTANCE;
                                            if (!z) {
                                                if (str != null) {
                                                    return;
                                                } else {
                                                    return;
                                                }
                                            } else {
                                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                                saveProviders(mainActivity);
                                            }
                                        }
                                    }
                                    str3 = string;
                                    listEmptyList2 = arrayList;
                                } catch (Exception e11) {
                                    e = e11;
                                    str3 = string;
                                }
                            }
                            providers3.addAll(listEmptyList2);
                            string2 = sharedPreferences.getString("htmlProviders", null);
                            List<Provider> providers14 = mainActivity.getProviders();
                            if (string2 == null) {
                                listEmptyList4 = CollectionsKt.emptyList();
                                str4 = string2;
                            } else {
                                listEmptyList5 = (List) gson.fromJson(string2, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                if (listEmptyList5 == null) {
                                    listEmptyList5 = CollectionsKt.emptyList();
                                }
                                arrayList2 = new ArrayList();
                                it2 = listEmptyList5.iterator();
                                i2 = 0;
                                while (it2.hasNext()) {
                                    Object next10 = it2.next();
                                    int i110 = i2 + 1;
                                    if (i2 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    map3 = (Map) next10;
                                    str4 = string2;
                                    obj2 = map3.get("provider");
                                    Iterator it16 = it2;
                                    if (obj2 instanceof Map) {
                                        map4 = (Map) obj2;
                                    } else {
                                        map4 = null;
                                    }
                                    if (map4 == null) {
                                        Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                        html = null;
                                    } else {
                                        if (optionalString(map4, "stableId") == null) {
                                            z = true;
                                        }
                                        strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map3.get("source"));
                                        if (strAsTrimmedStringOrNull2 == null) {
                                            strAsTrimmedStringOrNull2 = str2;
                                        }
                                        htmlProviderHtmlProviderFromMap = htmlProviderFromMap(map4);
                                        if (htmlProviderHtmlProviderFromMap != null) {
                                            html = new Provider.Html(htmlProviderHtmlProviderFromMap, strAsTrimmedStringOrNull2);
                                        } else {
                                            html = null;
                                        }
                                        if (html == null) {
                                            Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                        }
                                        if (html != null) {
                                            arrayList2.add(html);
                                        }
                                        i2 = i110;
                                        string2 = str4;
                                        it2 = it16;
                                    }
                                    z = true;
                                    if (html != null) {
                                        arrayList2.add(html);
                                    }
                                    i2 = i110;
                                    string2 = str4;
                                    it2 = it16;
                                }
                                str4 = string2;
                                listEmptyList4 = arrayList2;
                            }
                            providers14.addAll(listEmptyList4);
                            string3 = sharedPreferences.getString("xtreamProviders", null);
                            List<Provider> providers15 = mainActivity.getProviders();
                            if (string3 == null) {
                                listEmptyList6 = CollectionsKt.emptyList();
                                str5 = string3;
                            } else {
                                listEmptyList7 = (List) gson.fromJson(string3, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                if (listEmptyList7 == null) {
                                    listEmptyList7 = CollectionsKt.emptyList();
                                }
                                arrayList3 = new ArrayList();
                                it3 = listEmptyList7.iterator();
                                i3 = 0;
                                while (it3.hasNext()) {
                                    Object next11 = it3.next();
                                    int i111 = i3 + 1;
                                    if (i3 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    map5 = (Map) next11;
                                    str5 = string3;
                                    obj3 = map5.get("provider");
                                    Iterator it17 = it3;
                                    if (obj3 instanceof Map) {
                                        map6 = (Map) obj3;
                                    } else {
                                        map6 = null;
                                    }
                                    if (map6 == null) {
                                        Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                        xtream = null;
                                    } else {
                                        if (optionalString(map6, "stableId") == null) {
                                            z = true;
                                        }
                                        strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map5.get("source"));
                                        if (strAsTrimmedStringOrNull3 == null) {
                                            strAsTrimmedStringOrNull3 = str2;
                                        }
                                        xtreamProviderXtreamProviderFromMap = xtreamProviderFromMap(map6);
                                        if (xtreamProviderXtreamProviderFromMap != null) {
                                            xtream = new Provider.Xtream(xtreamProviderXtreamProviderFromMap, strAsTrimmedStringOrNull3);
                                        } else {
                                            xtream = null;
                                        }
                                        if (xtream == null) {
                                            Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                        }
                                        if (xtream != null) {
                                            arrayList3.add(xtream);
                                        }
                                        i3 = i111;
                                        string3 = str5;
                                        it3 = it17;
                                    }
                                    z = true;
                                    if (xtream != null) {
                                        arrayList3.add(xtream);
                                    }
                                    i3 = i111;
                                    string3 = str5;
                                    it3 = it17;
                                }
                                str5 = string3;
                                listEmptyList6 = arrayList3;
                            }
                            providers15.addAll(listEmptyList6);
                            string4 = sharedPreferences.getString("macProviders", null);
                            List<Provider> providers16 = mainActivity.getProviders();
                            if (string4 == null) {
                                listEmptyList8 = CollectionsKt.emptyList();
                                str6 = string4;
                            } else {
                                listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                if (listEmptyList9 == null) {
                                    listEmptyList9 = CollectionsKt.emptyList();
                                }
                                arrayList4 = new ArrayList();
                                it4 = listEmptyList9.iterator();
                                i4 = 0;
                                while (it4.hasNext()) {
                                    Object next12 = it4.next();
                                    int i112 = i4 + 1;
                                    if (i4 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    map7 = (Map) next12;
                                    str6 = string4;
                                    obj4 = map7.get("provider");
                                    Iterator it18 = it4;
                                    if (obj4 instanceof Map) {
                                        map8 = (Map) obj4;
                                    } else {
                                        map8 = null;
                                    }
                                    if (map8 == null) {
                                        Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                        mac = null;
                                    } else {
                                        if (optionalString(map8, "stableId") == null) {
                                            z = true;
                                        }
                                        strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                                        if (strAsTrimmedStringOrNull4 == null) {
                                            strAsTrimmedStringOrNull4 = str2;
                                        }
                                        macProviderMacProviderFromMap = macProviderFromMap(map8);
                                        if (macProviderMacProviderFromMap != null) {
                                            mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                                        } else {
                                            mac = null;
                                        }
                                        if (mac == null) {
                                            Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                        }
                                        if (mac != null) {
                                            arrayList4.add(mac);
                                        }
                                        i4 = i112;
                                        string4 = str6;
                                        it4 = it18;
                                    }
                                    z = true;
                                    if (mac != null) {
                                        arrayList4.add(mac);
                                    }
                                    i4 = i112;
                                    string4 = str6;
                                    it4 = it18;
                                }
                                str6 = string4;
                                listEmptyList8 = arrayList4;
                            }
                            providers16.addAll(listEmptyList8);
                            string5 = sharedPreferences.getString("mediaHubProviders", null);
                            List<Provider> providers17 = mainActivity.getProviders();
                            if (string5 == null) {
                                listEmptyList10 = CollectionsKt.emptyList();
                                str7 = string5;
                            } else {
                                listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                                if (listEmptyList11 == null) {
                                    listEmptyList11 = CollectionsKt.emptyList();
                                }
                                arrayList5 = new ArrayList();
                                i5 = 0;
                                while (r4.hasNext()) {
                                    int i113 = i5 + 1;
                                    if (i5 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    map9 = (Map) obj7;
                                    obj5 = map9.get("provider");
                                    str7 = string5;
                                    if (obj5 instanceof Map) {
                                        map10 = (Map) obj5;
                                    } else {
                                        map10 = null;
                                    }
                                    if (map10 == null) {
                                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                        mediaHub = null;
                                    } else {
                                        if (optionalString(map10, "stableId") == null) {
                                            z = true;
                                        }
                                        strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                        if (strAsTrimmedStringOrNull5 == null) {
                                            strAsTrimmedStringOrNull5 = str2;
                                        }
                                        mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                        if (mediaHubProviderMediaHubProviderFromMap != null) {
                                            mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                        } else {
                                            mediaHub = null;
                                        }
                                        if (mediaHub == null) {
                                            Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                        }
                                        if (mediaHub != null) {
                                            arrayList5.add(mediaHub);
                                        }
                                        i5 = i113;
                                        string5 = str7;
                                    }
                                    z = true;
                                    if (mediaHub != null) {
                                        arrayList5.add(mediaHub);
                                    }
                                    i5 = i113;
                                    string5 = str7;
                                }
                                str7 = string5;
                                listEmptyList10 = arrayList5;
                            }
                            providers17.addAll(listEmptyList10);
                            serviceProvider = TR_ULUSAL_SERVICE;
                            it5 = mainActivity.getProviders().iterator();
                            i6 = 0;
                            while (true) {
                                if (it5.hasNext()) {
                                    str8 = str2;
                                    z2 = true;
                                    i6 = -1;
                                    break;
                                }
                                next = it5.next();
                                if (next instanceof Provider.Service) {
                                    if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                        z2 = true;
                                        if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                            str8 = str2;
                                        }
                                    } else {
                                        z2 = true;
                                    }
                                    str8 = str2;
                                    if (Intrinsics.areEqual(next.getSource(), str8)) {
                                        break;
                                        break;
                                    }
                                } else {
                                    str8 = str2;
                                }
                                i6++;
                                str2 = str8;
                            }
                            if (i6 == -1) {
                                Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                            } else {
                                Provider provider7 = mainActivity.getProviders().get(i6);
                                Intrinsics.checkNotNull(provider7, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                                service2 = (Provider.Service) provider7;
                                posterUrl = service2.getServiceProvider().getPosterUrl();
                                if (posterUrl != null) {
                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                    z3 = z2;
                                } else {
                                    mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                    z3 = z2;
                                }
                                Unit unit11 = Unit.INSTANCE;
                                z = z3;
                            }
                            serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                            providers = mainActivity.getProviders();
                            if (!(providers instanceof Collection)) {
                                it6 = providers.iterator();
                                while (true) {
                                    if (it6.hasNext()) {
                                        provider = (Provider) it6.next();
                                        if (!(provider instanceof Provider.Service)) {
                                        }
                                    } else {
                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                        break;
                                    }
                                }
                            } else {
                                it6 = providers.iterator();
                                while (true) {
                                    if (it6.hasNext()) {
                                        provider = (Provider) it6.next();
                                        if (!(provider instanceof Provider.Service)) {
                                        }
                                    } else {
                                        mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                        break;
                                    }
                                }
                            }
                            Unit unit12 = Unit.INSTANCE;
                            if (!z) {
                                if (str != null) {
                                    return;
                                } else {
                                    return;
                                }
                            } else {
                                Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                                saveProviders(mainActivity);
                            }
                        }
                    } catch (Exception e12) {
                        e = e12;
                        str2 = str9;
                        Log.e("MainActivity", "serviceProviders ayrıştırılamadı: " + e.getMessage(), e);
                        listEmptyList = CollectionsKt.emptyList();
                        z = true;
                        providers2.addAll(listEmptyList);
                        string = sharedPreferences.getString("m3u8Providers", null);
                        List<Provider> providers18 = mainActivity.getProviders();
                        if (string == null) {
                            listEmptyList2 = CollectionsKt.emptyList();
                            str3 = string;
                        } else {
                            listEmptyList3 = (List) gson.fromJson(string, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                            if (listEmptyList3 == null) {
                                listEmptyList3 = CollectionsKt.emptyList();
                            }
                            arrayList = new ArrayList();
                            it = listEmptyList3.iterator();
                            i = 0;
                            while (it.hasNext()) {
                                Object next13 = it.next();
                                int i20 = i + 1;
                                if (i < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                map = (Map) next13;
                                str3 = string;
                                obj = map.get("provider");
                                Iterator it19 = it;
                                if (obj instanceof Map) {
                                    map2 = (Map) obj;
                                } else {
                                    map2 = null;
                                }
                                if (map2 == null) {
                                    Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: provider nesnesi eksik veya bozuk.");
                                    m3u8 = null;
                                } else {
                                    if (optionalString(map2, "stableId") == null) {
                                        z = true;
                                    }
                                    strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"));
                                    if (strAsTrimmedStringOrNull == null) {
                                        strAsTrimmedStringOrNull = str2;
                                    }
                                    m3u8ProviderM3u8ProviderFromMap = m3u8ProviderFromMap(map2);
                                    if (m3u8ProviderM3u8ProviderFromMap != null) {
                                        m3u8 = new Provider.M3u8(m3u8ProviderM3u8ProviderFromMap, strAsTrimmedStringOrNull);
                                    } else {
                                        m3u8 = null;
                                    }
                                    if (m3u8 == null) {
                                        Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                    }
                                    if (m3u8 != null) {
                                        arrayList.add(m3u8);
                                    }
                                    i = i20;
                                    string = str3;
                                    it = it19;
                                }
                                z = true;
                                if (m3u8 != null) {
                                    arrayList.add(m3u8);
                                }
                                i = i20;
                                string = str3;
                                it = it19;
                            }
                            str3 = string;
                            listEmptyList2 = arrayList;
                        }
                        providers18.addAll(listEmptyList2);
                        string2 = sharedPreferences.getString("htmlProviders", null);
                        List<Provider> providers19 = mainActivity.getProviders();
                        if (string2 == null) {
                            listEmptyList4 = CollectionsKt.emptyList();
                            str4 = string2;
                        } else {
                            listEmptyList5 = (List) gson.fromJson(string2, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                            if (listEmptyList5 == null) {
                                listEmptyList5 = CollectionsKt.emptyList();
                            }
                            arrayList2 = new ArrayList();
                            it2 = listEmptyList5.iterator();
                            i2 = 0;
                            while (it2.hasNext()) {
                                Object next14 = it2.next();
                                int i114 = i2 + 1;
                                if (i2 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                map3 = (Map) next14;
                                str4 = string2;
                                obj2 = map3.get("provider");
                                Iterator it110 = it2;
                                if (obj2 instanceof Map) {
                                    map4 = (Map) obj2;
                                } else {
                                    map4 = null;
                                }
                                if (map4 == null) {
                                    Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                    html = null;
                                } else {
                                    if (optionalString(map4, "stableId") == null) {
                                        z = true;
                                    }
                                    strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map3.get("source"));
                                    if (strAsTrimmedStringOrNull2 == null) {
                                        strAsTrimmedStringOrNull2 = str2;
                                    }
                                    htmlProviderHtmlProviderFromMap = htmlProviderFromMap(map4);
                                    if (htmlProviderHtmlProviderFromMap != null) {
                                        html = new Provider.Html(htmlProviderHtmlProviderFromMap, strAsTrimmedStringOrNull2);
                                    } else {
                                        html = null;
                                    }
                                    if (html == null) {
                                        Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                    }
                                    if (html != null) {
                                        arrayList2.add(html);
                                    }
                                    i2 = i114;
                                    string2 = str4;
                                    it2 = it110;
                                }
                                z = true;
                                if (html != null) {
                                    arrayList2.add(html);
                                }
                                i2 = i114;
                                string2 = str4;
                                it2 = it110;
                            }
                            str4 = string2;
                            listEmptyList4 = arrayList2;
                        }
                        providers19.addAll(listEmptyList4);
                        string3 = sharedPreferences.getString("xtreamProviders", null);
                        List<Provider> providers110 = mainActivity.getProviders();
                        if (string3 == null) {
                            listEmptyList6 = CollectionsKt.emptyList();
                            str5 = string3;
                        } else {
                            listEmptyList7 = (List) gson.fromJson(string3, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                            if (listEmptyList7 == null) {
                                listEmptyList7 = CollectionsKt.emptyList();
                            }
                            arrayList3 = new ArrayList();
                            it3 = listEmptyList7.iterator();
                            i3 = 0;
                            while (it3.hasNext()) {
                                Object next15 = it3.next();
                                int i115 = i3 + 1;
                                if (i3 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                map5 = (Map) next15;
                                str5 = string3;
                                obj3 = map5.get("provider");
                                Iterator it111 = it3;
                                if (obj3 instanceof Map) {
                                    map6 = (Map) obj3;
                                } else {
                                    map6 = null;
                                }
                                if (map6 == null) {
                                    Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                    xtream = null;
                                } else {
                                    if (optionalString(map6, "stableId") == null) {
                                        z = true;
                                    }
                                    strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map5.get("source"));
                                    if (strAsTrimmedStringOrNull3 == null) {
                                        strAsTrimmedStringOrNull3 = str2;
                                    }
                                    xtreamProviderXtreamProviderFromMap = xtreamProviderFromMap(map6);
                                    if (xtreamProviderXtreamProviderFromMap != null) {
                                        xtream = new Provider.Xtream(xtreamProviderXtreamProviderFromMap, strAsTrimmedStringOrNull3);
                                    } else {
                                        xtream = null;
                                    }
                                    if (xtream == null) {
                                        Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                    }
                                    if (xtream != null) {
                                        arrayList3.add(xtream);
                                    }
                                    i3 = i115;
                                    string3 = str5;
                                    it3 = it111;
                                }
                                z = true;
                                if (xtream != null) {
                                    arrayList3.add(xtream);
                                }
                                i3 = i115;
                                string3 = str5;
                                it3 = it111;
                            }
                            str5 = string3;
                            listEmptyList6 = arrayList3;
                        }
                        providers110.addAll(listEmptyList6);
                        string4 = sharedPreferences.getString("macProviders", null);
                        List<Provider> providers111 = mainActivity.getProviders();
                        if (string4 == null) {
                            listEmptyList8 = CollectionsKt.emptyList();
                            str6 = string4;
                        } else {
                            listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                            if (listEmptyList9 == null) {
                                listEmptyList9 = CollectionsKt.emptyList();
                            }
                            arrayList4 = new ArrayList();
                            it4 = listEmptyList9.iterator();
                            i4 = 0;
                            while (it4.hasNext()) {
                                Object next16 = it4.next();
                                int i116 = i4 + 1;
                                if (i4 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                map7 = (Map) next16;
                                str6 = string4;
                                obj4 = map7.get("provider");
                                Iterator it112 = it4;
                                if (obj4 instanceof Map) {
                                    map8 = (Map) obj4;
                                } else {
                                    map8 = null;
                                }
                                if (map8 == null) {
                                    Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                    mac = null;
                                } else {
                                    if (optionalString(map8, "stableId") == null) {
                                        z = true;
                                    }
                                    strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                                    if (strAsTrimmedStringOrNull4 == null) {
                                        strAsTrimmedStringOrNull4 = str2;
                                    }
                                    macProviderMacProviderFromMap = macProviderFromMap(map8);
                                    if (macProviderMacProviderFromMap != null) {
                                        mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                                    } else {
                                        mac = null;
                                    }
                                    if (mac == null) {
                                        Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                    }
                                    if (mac != null) {
                                        arrayList4.add(mac);
                                    }
                                    i4 = i116;
                                    string4 = str6;
                                    it4 = it112;
                                }
                                z = true;
                                if (mac != null) {
                                    arrayList4.add(mac);
                                }
                                i4 = i116;
                                string4 = str6;
                                it4 = it112;
                            }
                            str6 = string4;
                            listEmptyList8 = arrayList4;
                        }
                        providers111.addAll(listEmptyList8);
                        string5 = sharedPreferences.getString("mediaHubProviders", null);
                        List<Provider> providers112 = mainActivity.getProviders();
                        if (string5 == null) {
                            listEmptyList10 = CollectionsKt.emptyList();
                            str7 = string5;
                        } else {
                            listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
                            if (listEmptyList11 == null) {
                                listEmptyList11 = CollectionsKt.emptyList();
                            }
                            arrayList5 = new ArrayList();
                            i5 = 0;
                            while (r4.hasNext()) {
                                int i117 = i5 + 1;
                                if (i5 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                map9 = (Map) obj7;
                                obj5 = map9.get("provider");
                                str7 = string5;
                                if (obj5 instanceof Map) {
                                    map10 = (Map) obj5;
                                } else {
                                    map10 = null;
                                }
                                if (map10 == null) {
                                    Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                                    mediaHub = null;
                                } else {
                                    if (optionalString(map10, "stableId") == null) {
                                        z = true;
                                    }
                                    strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                                    if (strAsTrimmedStringOrNull5 == null) {
                                        strAsTrimmedStringOrNull5 = str2;
                                    }
                                    mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                                    if (mediaHubProviderMediaHubProviderFromMap != null) {
                                        mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                                    } else {
                                        mediaHub = null;
                                    }
                                    if (mediaHub == null) {
                                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                                    }
                                    if (mediaHub != null) {
                                        arrayList5.add(mediaHub);
                                    }
                                    i5 = i117;
                                    string5 = str7;
                                }
                                z = true;
                                if (mediaHub != null) {
                                    arrayList5.add(mediaHub);
                                }
                                i5 = i117;
                                string5 = str7;
                            }
                            str7 = string5;
                            listEmptyList10 = arrayList5;
                        }
                        providers112.addAll(listEmptyList10);
                        serviceProvider = TR_ULUSAL_SERVICE;
                        it5 = mainActivity.getProviders().iterator();
                        i6 = 0;
                        while (true) {
                            if (it5.hasNext()) {
                                str8 = str2;
                                z2 = true;
                                i6 = -1;
                                break;
                            }
                            next = it5.next();
                            if (next instanceof Provider.Service) {
                                if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                                    z2 = true;
                                    if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                                        str8 = str2;
                                    }
                                } else {
                                    z2 = true;
                                }
                                str8 = str2;
                                if (Intrinsics.areEqual(next.getSource(), str8)) {
                                    break;
                                    break;
                                }
                            } else {
                                str8 = str2;
                            }
                            i6++;
                            str2 = str8;
                        }
                        if (i6 == -1) {
                            Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
                        } else {
                            Provider provider8 = mainActivity.getProviders().get(i6);
                            Intrinsics.checkNotNull(provider8, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
                            service2 = (Provider.Service) provider8;
                            posterUrl = service2.getServiceProvider().getPosterUrl();
                            if (posterUrl != null) {
                                mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                z3 = z2;
                            } else {
                                mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                                z3 = z2;
                            }
                            Unit unit13 = Unit.INSTANCE;
                            z = z3;
                        }
                        serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
                        providers = mainActivity.getProviders();
                        if (!(providers instanceof Collection)) {
                            it6 = providers.iterator();
                            while (true) {
                                if (it6.hasNext()) {
                                    provider = (Provider) it6.next();
                                    if (!(provider instanceof Provider.Service)) {
                                    }
                                } else {
                                    mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                    break;
                                }
                            }
                        } else {
                            it6 = providers.iterator();
                            while (true) {
                                if (it6.hasNext()) {
                                    provider = (Provider) it6.next();
                                    if (!(provider instanceof Provider.Service)) {
                                    }
                                } else {
                                    mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                                    break;
                                }
                            }
                        }
                        Unit unit14 = Unit.INSTANCE;
                        if (!z) {
                            if (str != null) {
                                return;
                            } else {
                                return;
                            }
                        } else {
                            Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
                            saveProviders(mainActivity);
                        }
                    }
                }
                str = string6;
                str2 = str9;
                listEmptyList = arrayList6;
            } catch (Exception e13) {
                e = e13;
                str = string6;
            }
        }
        providers2.addAll(listEmptyList);
        string = sharedPreferences.getString("m3u8Providers", null);
        List<Provider> providers113 = mainActivity.getProviders();
        if (string == null) {
            listEmptyList2 = CollectionsKt.emptyList();
            str3 = string;
        } else {
            listEmptyList3 = (List) gson.fromJson(string, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList3 == null) {
                listEmptyList3 = CollectionsKt.emptyList();
            }
            arrayList = new ArrayList();
            it = listEmptyList3.iterator();
            i = 0;
            while (it.hasNext()) {
                Object next17 = it.next();
                int i21 = i + 1;
                if (i < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                map = (Map) next17;
                str3 = string;
                obj = map.get("provider");
                Iterator it113 = it;
                if (obj instanceof Map) {
                    map2 = (Map) obj;
                } else {
                    map2 = null;
                }
                if (map2 == null) {
                    Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: provider nesnesi eksik veya bozuk.");
                    m3u8 = null;
                } else {
                    if (optionalString(map2, "stableId") == null) {
                        z = true;
                    }
                    strAsTrimmedStringOrNull = asTrimmedStringOrNull(map.get("source"));
                    if (strAsTrimmedStringOrNull == null) {
                        strAsTrimmedStringOrNull = str2;
                    }
                    m3u8ProviderM3u8ProviderFromMap = m3u8ProviderFromMap(map2);
                    if (m3u8ProviderM3u8ProviderFromMap != null) {
                        m3u8 = new Provider.M3u8(m3u8ProviderM3u8ProviderFromMap, strAsTrimmedStringOrNull);
                    } else {
                        m3u8 = null;
                    }
                    if (m3u8 == null) {
                        Log.w("MainActivity", "m3u8Providers[" + i + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                    if (m3u8 != null) {
                        arrayList.add(m3u8);
                    }
                    i = i21;
                    string = str3;
                    it = it113;
                }
                z = true;
                if (m3u8 != null) {
                    arrayList.add(m3u8);
                }
                i = i21;
                string = str3;
                it = it113;
            }
            str3 = string;
            listEmptyList2 = arrayList;
        }
        providers113.addAll(listEmptyList2);
        string2 = sharedPreferences.getString("htmlProviders", null);
        List<Provider> providers114 = mainActivity.getProviders();
        if (string2 == null) {
            listEmptyList4 = CollectionsKt.emptyList();
            str4 = string2;
        } else {
            listEmptyList5 = (List) gson.fromJson(string2, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList5 == null) {
                listEmptyList5 = CollectionsKt.emptyList();
            }
            arrayList2 = new ArrayList();
            it2 = listEmptyList5.iterator();
            i2 = 0;
            while (it2.hasNext()) {
                Object next18 = it2.next();
                int i118 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                map3 = (Map) next18;
                str4 = string2;
                obj2 = map3.get("provider");
                Iterator it114 = it2;
                if (obj2 instanceof Map) {
                    map4 = (Map) obj2;
                } else {
                    map4 = null;
                }
                if (map4 == null) {
                    Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: provider nesnesi eksik veya bozuk.");
                    html = null;
                } else {
                    if (optionalString(map4, "stableId") == null) {
                        z = true;
                    }
                    strAsTrimmedStringOrNull2 = asTrimmedStringOrNull(map3.get("source"));
                    if (strAsTrimmedStringOrNull2 == null) {
                        strAsTrimmedStringOrNull2 = str2;
                    }
                    htmlProviderHtmlProviderFromMap = htmlProviderFromMap(map4);
                    if (htmlProviderHtmlProviderFromMap != null) {
                        html = new Provider.Html(htmlProviderHtmlProviderFromMap, strAsTrimmedStringOrNull2);
                    } else {
                        html = null;
                    }
                    if (html == null) {
                        Log.w("MainActivity", "htmlProviders[" + i2 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                    if (html != null) {
                        arrayList2.add(html);
                    }
                    i2 = i118;
                    string2 = str4;
                    it2 = it114;
                }
                z = true;
                if (html != null) {
                    arrayList2.add(html);
                }
                i2 = i118;
                string2 = str4;
                it2 = it114;
            }
            str4 = string2;
            listEmptyList4 = arrayList2;
        }
        providers114.addAll(listEmptyList4);
        string3 = sharedPreferences.getString("xtreamProviders", null);
        List<Provider> providers115 = mainActivity.getProviders();
        if (string3 == null) {
            listEmptyList6 = CollectionsKt.emptyList();
            str5 = string3;
        } else {
            listEmptyList7 = (List) gson.fromJson(string3, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList7 == null) {
                listEmptyList7 = CollectionsKt.emptyList();
            }
            arrayList3 = new ArrayList();
            it3 = listEmptyList7.iterator();
            i3 = 0;
            while (it3.hasNext()) {
                Object next19 = it3.next();
                int i119 = i3 + 1;
                if (i3 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                map5 = (Map) next19;
                str5 = string3;
                obj3 = map5.get("provider");
                Iterator it115 = it3;
                if (obj3 instanceof Map) {
                    map6 = (Map) obj3;
                } else {
                    map6 = null;
                }
                if (map6 == null) {
                    Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: provider nesnesi eksik veya bozuk.");
                    xtream = null;
                } else {
                    if (optionalString(map6, "stableId") == null) {
                        z = true;
                    }
                    strAsTrimmedStringOrNull3 = asTrimmedStringOrNull(map5.get("source"));
                    if (strAsTrimmedStringOrNull3 == null) {
                        strAsTrimmedStringOrNull3 = str2;
                    }
                    xtreamProviderXtreamProviderFromMap = xtreamProviderFromMap(map6);
                    if (xtreamProviderXtreamProviderFromMap != null) {
                        xtream = new Provider.Xtream(xtreamProviderXtreamProviderFromMap, strAsTrimmedStringOrNull3);
                    } else {
                        xtream = null;
                    }
                    if (xtream == null) {
                        Log.w("MainActivity", "xtreamProviders[" + i3 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                    if (xtream != null) {
                        arrayList3.add(xtream);
                    }
                    i3 = i119;
                    string3 = str5;
                    it3 = it115;
                }
                z = true;
                if (xtream != null) {
                    arrayList3.add(xtream);
                }
                i3 = i119;
                string3 = str5;
                it3 = it115;
            }
            str5 = string3;
            listEmptyList6 = arrayList3;
        }
        providers115.addAll(listEmptyList6);
        string4 = sharedPreferences.getString("macProviders", null);
        List<Provider> providers116 = mainActivity.getProviders();
        if (string4 == null) {
            listEmptyList8 = CollectionsKt.emptyList();
            str6 = string4;
        } else {
            listEmptyList9 = (List) gson.fromJson(string4, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList9 == null) {
                listEmptyList9 = CollectionsKt.emptyList();
            }
            arrayList4 = new ArrayList();
            it4 = listEmptyList9.iterator();
            i4 = 0;
            while (it4.hasNext()) {
                Object next110 = it4.next();
                int i1110 = i4 + 1;
                if (i4 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                map7 = (Map) next110;
                str6 = string4;
                obj4 = map7.get("provider");
                Iterator it116 = it4;
                if (obj4 instanceof Map) {
                    map8 = (Map) obj4;
                } else {
                    map8 = null;
                }
                if (map8 == null) {
                    Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: provider nesnesi eksik veya bozuk.");
                    mac = null;
                } else {
                    if (optionalString(map8, "stableId") == null) {
                        z = true;
                    }
                    strAsTrimmedStringOrNull4 = asTrimmedStringOrNull(map7.get("source"));
                    if (strAsTrimmedStringOrNull4 == null) {
                        strAsTrimmedStringOrNull4 = str2;
                    }
                    macProviderMacProviderFromMap = macProviderFromMap(map8);
                    if (macProviderMacProviderFromMap != null) {
                        mac = new Provider.Mac(macProviderMacProviderFromMap, strAsTrimmedStringOrNull4);
                    } else {
                        mac = null;
                    }
                    if (mac == null) {
                        Log.w("MainActivity", "macProviders[" + i4 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                    if (mac != null) {
                        arrayList4.add(mac);
                    }
                    i4 = i1110;
                    string4 = str6;
                    it4 = it116;
                }
                z = true;
                if (mac != null) {
                    arrayList4.add(mac);
                }
                i4 = i1110;
                string4 = str6;
                it4 = it116;
            }
            str6 = string4;
            listEmptyList8 = arrayList4;
        }
        providers116.addAll(listEmptyList8);
        string5 = sharedPreferences.getString("mediaHubProviders", null);
        List<Provider> providers117 = mainActivity.getProviders();
        if (string5 == null) {
            listEmptyList10 = CollectionsKt.emptyList();
            str7 = string5;
        } else {
            listEmptyList11 = (List) gson.fromJson(string5, new MainActivityProviderRepoKt$parseStoredProviders$type$1().getType());
            if (listEmptyList11 == null) {
                listEmptyList11 = CollectionsKt.emptyList();
            }
            arrayList5 = new ArrayList();
            i5 = 0;
            while (r4.hasNext()) {
                int i1111 = i5 + 1;
                if (i5 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                map9 = (Map) obj7;
                obj5 = map9.get("provider");
                str7 = string5;
                if (obj5 instanceof Map) {
                    map10 = (Map) obj5;
                } else {
                    map10 = null;
                }
                if (map10 == null) {
                    Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: provider nesnesi eksik veya bozuk.");
                    mediaHub = null;
                } else {
                    if (optionalString(map10, "stableId") == null) {
                        z = true;
                    }
                    strAsTrimmedStringOrNull5 = asTrimmedStringOrNull(map9.get("source"));
                    if (strAsTrimmedStringOrNull5 == null) {
                        strAsTrimmedStringOrNull5 = str2;
                    }
                    mediaHubProviderMediaHubProviderFromMap = mediaHubProviderFromMap(map10);
                    if (mediaHubProviderMediaHubProviderFromMap != null) {
                        mediaHub = new Provider.MediaHub(mediaHubProviderMediaHubProviderFromMap, strAsTrimmedStringOrNull5);
                    } else {
                        mediaHub = null;
                    }
                    if (mediaHub == null) {
                        Log.w("MainActivity", "mediaHubProviders[" + i5 + "] atlandi: zorunlu alanlardan biri bos veya gecersiz.");
                    }
                    if (mediaHub != null) {
                        arrayList5.add(mediaHub);
                    }
                    i5 = i1111;
                    string5 = str7;
                }
                z = true;
                if (mediaHub != null) {
                    arrayList5.add(mediaHub);
                }
                i5 = i1111;
                string5 = str7;
            }
            str7 = string5;
            listEmptyList10 = arrayList5;
        }
        providers117.addAll(listEmptyList10);
        serviceProvider = TR_ULUSAL_SERVICE;
        it5 = mainActivity.getProviders().iterator();
        i6 = 0;
        while (true) {
            if (it5.hasNext()) {
                str8 = str2;
                z2 = true;
                i6 = -1;
                break;
            }
            next = it5.next();
            if (next instanceof Provider.Service) {
                if (Intrinsics.areEqual(((Provider.Service) next).getServiceProvider().getUrl(), serviceProvider.getUrl())) {
                    z2 = true;
                    if (StringsKt.equals(next.getName(), serviceProvider.getName(), true)) {
                        str8 = str2;
                    }
                } else {
                    z2 = true;
                }
                str8 = str2;
                if (Intrinsics.areEqual(next.getSource(), str8)) {
                    break;
                    break;
                }
            } else {
                str8 = str2;
            }
            i6++;
            str2 = str8;
        }
        if (i6 == -1) {
            Boolean.valueOf(mainActivity.getProviders().add(new Provider.Service(serviceProvider, str8)));
        } else {
            Provider provider9 = mainActivity.getProviders().get(i6);
            Intrinsics.checkNotNull(provider9, "null cannot be cast to non-null type com.gunes.tv.Provider.Service");
            service2 = (Provider.Service) provider9;
            posterUrl = service2.getServiceProvider().getPosterUrl();
            if (posterUrl != null || StringsKt.isBlank(posterUrl)) {
                mainActivity.getProviders().set(i6, new Provider.Service(ServiceProvider.copy$default(service2.getServiceProvider(), null, null, null, null, null, null, serviceProvider.getPosterUrl(), null, 191, null), str8));
                z3 = z2;
            } else {
                z3 = z;
            }
            Unit unit15 = Unit.INSTANCE;
            z = z3;
        }
        serviceProvider2 = TR_ULUSAL_RADIO_SERVICE;
        providers = mainActivity.getProviders();
        if (!(providers instanceof Collection) && providers.isEmpty()) {
            mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
            break;
        }
        it6 = providers.iterator();
        while (true) {
            if (it6.hasNext()) {
                provider = (Provider) it6.next();
                if (!(provider instanceof Provider.Service) && Intrinsics.areEqual(((Provider.Service) provider).getServiceProvider().getUrl(), serviceProvider2.getUrl()) && Intrinsics.areEqual(provider.getSource(), "Radio")) {
                    break;
                }
            } else {
                mainActivity.getProviders().add(new Provider.Service(serviceProvider2, "Radio"));
                break;
            }
        }
        Unit unit16 = Unit.INSTANCE;
        if (!z) {
            Log.w("MainActivity", "Gecersiz provider kayitlari temizlenip yeniden kaydedildi.");
            saveProviders(mainActivity);
        } else if (str != null && str3 == null && str4 == null && str5 == null && str6 == null && str7 == null) {
            saveProviders(mainActivity);
        }
    }

    public static final void saveProviders(MainActivity mainActivity) {
        char c;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        char c2 = 0;
        SharedPreferences sharedPreferences = mainActivity.getSharedPreferences("ServicePrefs", 0);
        Gson gson = new Gson();
        List<Provider> providers = mainActivity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.Service) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
        Iterator it = arrayList2.iterator();
        while (true) {
            c = 1;
            if (!it.hasNext()) {
                break;
            }
            Provider.Service service = (Provider.Service) it.next();
            arrayList3.add(MapsKt.mapOf(TuplesKt.to("provider", service.getServiceProvider()), TuplesKt.to("source", service.getSource())));
        }
        ArrayList arrayList4 = arrayList3;
        List<Provider> providers2 = mainActivity.getProviders();
        ArrayList arrayList5 = new ArrayList();
        for (Object obj2 : providers2) {
            if (obj2 instanceof Provider.M3u8) {
                arrayList5.add(obj2);
            }
        }
        ArrayList<Provider.M3u8> arrayList6 = arrayList5;
        ArrayList arrayList7 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList6, 10));
        for (Provider.M3u8 m3u8 : arrayList6) {
            arrayList7.add(MapsKt.mapOf(TuplesKt.to("provider", m3u8.getM3u8Provider()), TuplesKt.to("source", m3u8.getSource())));
        }
        ArrayList arrayList8 = arrayList7;
        List<Provider> providers3 = mainActivity.getProviders();
        ArrayList arrayList9 = new ArrayList();
        for (Object obj3 : providers3) {
            if (obj3 instanceof Provider.Html) {
                arrayList9.add(obj3);
            }
        }
        ArrayList<Provider.Html> arrayList10 = arrayList9;
        ArrayList arrayList11 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList10, 10));
        for (Provider.Html html : arrayList10) {
            arrayList11.add(MapsKt.mapOf(TuplesKt.to("provider", html.getHtmlProvider()), TuplesKt.to("source", html.getSource())));
        }
        ArrayList arrayList12 = arrayList11;
        List<Provider> providers4 = mainActivity.getProviders();
        ArrayList arrayList13 = new ArrayList();
        for (Object obj4 : providers4) {
            if (obj4 instanceof Provider.Xtream) {
                arrayList13.add(obj4);
            }
        }
        ArrayList<Provider.Xtream> arrayList14 = arrayList13;
        ArrayList arrayList15 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList14, 10));
        for (Provider.Xtream xtream : arrayList14) {
            Pair[] pairArr = new Pair[2];
            char c3 = c2;
            pairArr[c3] = TuplesKt.to("provider", xtream.getXtreamProvider());
            pairArr[1] = TuplesKt.to("source", xtream.getSource());
            arrayList15.add(MapsKt.mapOf(pairArr));
            c2 = c3;
        }
        char c4 = c2;
        ArrayList arrayList16 = arrayList15;
        List<Provider> providers5 = mainActivity.getProviders();
        ArrayList arrayList17 = new ArrayList();
        for (Object obj5 : providers5) {
            if (obj5 instanceof Provider.Mac) {
                arrayList17.add(obj5);
            }
        }
        ArrayList<Provider.Mac> arrayList18 = arrayList17;
        ArrayList arrayList19 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList18, 10));
        for (Provider.Mac mac : arrayList18) {
            Pair[] pairArr2 = new Pair[2];
            char c5 = c;
            pairArr2[c4] = TuplesKt.to("provider", mac.getMacProvider());
            pairArr2[c5] = TuplesKt.to("source", mac.getSource());
            arrayList19.add(MapsKt.mapOf(pairArr2));
            c = c5;
        }
        char c6 = c;
        ArrayList arrayList20 = arrayList19;
        List<Provider> providers6 = mainActivity.getProviders();
        ArrayList arrayList21 = new ArrayList();
        for (Object obj6 : providers6) {
            if (obj6 instanceof Provider.MediaHub) {
                arrayList21.add(obj6);
            }
        }
        ArrayList<Provider.MediaHub> arrayList22 = arrayList21;
        ArrayList arrayList23 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList22, 10));
        for (Provider.MediaHub mediaHub : arrayList22) {
            Pair[] pairArr3 = new Pair[2];
            pairArr3[c4] = TuplesKt.to("provider", mediaHub.getMediaHubProvider());
            pairArr3[c6] = TuplesKt.to("source", mediaHub.getSource());
            arrayList23.add(MapsKt.mapOf(pairArr3));
        }
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.putString("serviceProviders", gson.toJson(arrayList4));
        editorEdit.putString("m3u8Providers", gson.toJson(arrayList8));
        editorEdit.putString("htmlProviders", gson.toJson(arrayList12));
        editorEdit.putString("xtreamProviders", gson.toJson(arrayList16));
        editorEdit.putString("macProviders", gson.toJson(arrayList20));
        editorEdit.putString("mediaHubProviders", gson.toJson(arrayList23));
        editorEdit.commit();
    }

    public static final void removeProvider(MainActivity mainActivity, final String providerId) {
        Object next;
        M3u8Provider m3u8Provider;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        List<Provider> providers = mainActivity.getProviders();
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
            if (Intrinsics.areEqual(m3u8.getId(), providerId) && UserM3uListManagerKt.isManagedUserM3uProvider(mainActivity, m3u8)) {
                break;
            }
        }
        Provider.M3u8 m3u9 = (Provider.M3u8) next;
        String source = (m3u9 == null || (m3u8Provider = m3u9.getM3u8Provider()) == null) ? null : m3u8Provider.getSource();
        if (source != null) {
            UserM3uListManagerKt.deleteManagedUserM3uFile(source);
        }
        CollectionsKt.removeAll((List) mainActivity.getProviders(), new Function1() { // from class: com.gunes.tv.MainActivityProviderRepoKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return Boolean.valueOf(MainActivityProviderRepoKt.removeProvider$lambda$2(providerId, (Provider) obj2));
            }
        });
        saveProviders(mainActivity);
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass3(mainActivity, providerId, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeProvider$lambda$2(String str, Provider it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), str);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityProviderRepoKt$removeProvider$3, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityProviderRepo.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityProviderRepoKt$removeProvider$3", f = "MainActivityProviderRepo.kt", i = {}, l = {297}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $providerId;
        final /* synthetic */ MainActivity $this_removeProvider;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(MainActivity mainActivity, String str, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$this_removeProvider = mainActivity;
            this.$providerId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$this_removeProvider, this.$providerId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (LiveChannelCacheStoreKt.deletePersistedLiveChannelCache(this.$this_removeProvider, this.$providerId, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }
}
