package com.gunes.tv;

import android.util.Log;
import androidx.autofill.HintConstants;
import androidx.core.os.EnvironmentCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: IptvnatorParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u001a\u000e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u0016\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0007¨\u0006\u0007"}, d2 = {"isIptvnatorBackup", "", "json", "", "parseIptvnatorBackup", "", "Lcom/gunes/tv/IptvnatorPlaylistEntry;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IptvnatorParserKt {
    public static final boolean isIptvnatorBackup(String json) {
        Intrinsics.checkNotNullParameter(json, "json");
        String str = json;
        if (!StringsKt.startsWith$default(StringsKt.trimStart((CharSequence) str).toString(), "{", false, 2, (Object) null)) {
            return false;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "\"iptvnator-playlist-backup\"", false, 2, (Object) null)) {
            return true;
        }
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "\"playlists\"", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "\"portalType\"", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "\"isFullStalkerPortal\"", false, 2, (Object) null));
    }

    /* JADX WARN: Code duplicated, block: B:45:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:53:0x0112  */
    public static final List<IptvnatorPlaylistEntry> parseIptvnatorBackup(String json) {
        String strReplace$default;
        String string;
        String strOptString;
        String string2;
        String str;
        String str2;
        String strOptString2;
        String string3;
        String strOptString3;
        String string4;
        String strOptString4;
        String strOptString5;
        String strOptString6;
        String strOptString7;
        String string5;
        Intrinsics.checkNotNullParameter(json, "json");
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray jSONArrayOptJSONArray = new JSONObject(json).optJSONArray("playlists");
            if (jSONArrayOptJSONArray == null) {
                return CollectionsKt.emptyList();
            }
            int length = jSONArrayOptJSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString8 = jSONObjectOptJSONObject.optString("portalType", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                    String lowerCase = StringsKt.trim((CharSequence) strOptString8).toString().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String strOptString9 = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                    String string6 = StringsKt.trim((CharSequence) strOptString9).toString();
                    if (StringsKt.isBlank(string6)) {
                        string6 = "IPTVnator Playlist #" + (i + 1);
                    }
                    String str3 = string6;
                    JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("connection");
                    String str4 = (jSONObjectOptJSONObject2 == null || (strOptString7 = jSONObjectOptJSONObject2.optString("portalUrl", "")) == null || (string5 = StringsKt.trim((CharSequence) strOptString7).toString()) == null || string5.length() <= 0) ? null : string5;
                    if (jSONObjectOptJSONObject2 == null || (strOptString6 = jSONObjectOptJSONObject2.optString("macAddress", "")) == null || (strReplace$default = StringsKt.trim((CharSequence) strOptString6).toString()) == null || strReplace$default.length() <= 0) {
                        strReplace$default = null;
                    }
                    if (jSONObjectOptJSONObject2 != null && (strOptString5 = jSONObjectOptJSONObject2.optString("serverUrl", "")) != null && (string = StringsKt.trim((CharSequence) strOptString5).toString()) != null) {
                        if (string.length() <= 0) {
                            string = null;
                        }
                        if (string == null) {
                            if (jSONObjectOptJSONObject2 != null) {
                                string = null;
                            } else {
                                string = null;
                            }
                        }
                    } else if (jSONObjectOptJSONObject2 != null || (strOptString = jSONObjectOptJSONObject2.optString(ImagesContract.URL, "")) == null || (string = StringsKt.trim((CharSequence) strOptString).toString()) == null || string.length() <= 0) {
                        string = null;
                    }
                    if (jSONObjectOptJSONObject2 == null || (strOptString4 = jSONObjectOptJSONObject2.optString(HintConstants.AUTOFILL_HINT_USERNAME, "")) == null || (string2 = StringsKt.trim((CharSequence) strOptString4).toString()) == null || string2.length() <= 0) {
                        string2 = null;
                    }
                    String str5 = (jSONObjectOptJSONObject2 == null || (strOptString3 = jSONObjectOptJSONObject2.optString(HintConstants.AUTOFILL_HINT_PASSWORD, "")) == null || (string4 = StringsKt.trim((CharSequence) strOptString3).toString()) == null || string4.length() <= 0) ? null : string4;
                    String strOptString10 = jSONObjectOptJSONObject.optString(ImagesContract.URL, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
                    String string7 = StringsKt.trim((CharSequence) strOptString10).toString();
                    if (string7.length() <= 0) {
                        string7 = null;
                    }
                    String str6 = string7 == null ? (jSONObjectOptJSONObject2 == null || (strOptString2 = jSONObjectOptJSONObject2.optString(ImagesContract.URL, "")) == null || (string3 = StringsKt.trim((CharSequence) strOptString2).toString()) == null || string3.length() <= 0) ? null : string3 : string7;
                    if (StringsKt.isBlank(lowerCase)) {
                        String str7 = strReplace$default;
                        if ((str7 == null || StringsKt.isBlank(str7)) && ((str = str4) == null || StringsKt.isBlank(str))) {
                            String str8 = string2;
                            if (str8 == null || StringsKt.isBlank(str8) || (str2 = str5) == null || StringsKt.isBlank(str2)) {
                                String str9 = str6;
                                lowerCase = (str9 == null || StringsKt.isBlank(str9)) ? EnvironmentCompat.MEDIA_UNKNOWN : "m3u";
                            } else {
                                lowerCase = "xtream";
                            }
                        } else {
                            lowerCase = "stalker";
                        }
                    }
                    String str10 = strReplace$default;
                    if (str10 != null && !StringsKt.isBlank(str10)) {
                        String upperCase = strReplace$default.toUpperCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                        strReplace$default = StringsKt.replace$default(upperCase, "-", ":", false, 4, (Object) null);
                    }
                    String str11 = strReplace$default;
                    ArrayList arrayList2 = new ArrayList();
                    JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject.optJSONObject("userState");
                    if (jSONObjectOptJSONObject3 != null) {
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("recentlyViewed");
                        JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject3.optJSONArray("favorites");
                        parseIptvnatorBackup$extractChannelsFromArray(arrayList2, jSONArrayOptJSONArray2);
                        parseIptvnatorBackup$extractChannelsFromArray(arrayList2, jSONArrayOptJSONArray3);
                    }
                    arrayList.add(new IptvnatorPlaylistEntry(lowerCase, str3, str4, str11, string, string2, str5, str6, arrayList2));
                }
            }
            return arrayList;
        } catch (Exception e) {
            Log.e("IptvnatorParser", "IPTVnator JSON parse hatası: " + e.getMessage(), e);
            return arrayList;
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00b3 A[PHI: r5
      0x00b3: PHI (r5v23 java.lang.String) = (r5v22 java.lang.String), (r5v35 java.lang.String) binds: [B:22:0x0095, B:24:0x00ae] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:9:0x0014  */
    private static final void parseIptvnatorBackup$extractChannelsFromArray(List<Channel> list, JSONArray jSONArray) {
        String str;
        if (jSONArray == null) {
            return;
        }
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("name", "");
                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                String string = StringsKt.trim((CharSequence) strOptString).toString();
                if (StringsKt.isBlank(string)) {
                    String strOptString2 = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                    string = StringsKt.trim((CharSequence) strOptString2).toString();
                }
                String str2 = string;
                if (!StringsKt.isBlank(str2)) {
                    String strOptString3 = jSONObjectOptJSONObject.optString("id", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                    String string2 = StringsKt.trim((CharSequence) strOptString3).toString();
                    if (StringsKt.isBlank(string2)) {
                        string2 = str2;
                    }
                    String str3 = string2;
                    String strOptString4 = jSONObjectOptJSONObject.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "");
                    Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                    String string3 = StringsKt.trim((CharSequence) strOptString4).toString();
                    if (!StringsKt.startsWith$default(string3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                        string3 = null;
                    }
                    if (string3 == null) {
                        String strOptString5 = jSONObjectOptJSONObject.optString("cover", "");
                        Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                        string3 = StringsKt.trim((CharSequence) strOptString5).toString();
                        if (StringsKt.startsWith$default(string3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                            str = string3;
                        } else {
                            str = null;
                        }
                    } else {
                        str = string3;
                    }
                    String strOptString6 = jSONObjectOptJSONObject.optString("cmd", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                    String string4 = StringsKt.trim((CharSequence) strOptString6).toString();
                    String strOptString7 = jSONObjectOptJSONObject.optString("xmltv_id", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                    String string5 = StringsKt.trim((CharSequence) strOptString7).toString();
                    String str4 = string5.length() > 0 ? string5 : null;
                    String strOptString8 = jSONObjectOptJSONObject.optString("category_id", "");
                    Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                    String string6 = StringsKt.trim((CharSequence) strOptString8).toString();
                    if (StringsKt.isBlank(string6)) {
                        string6 = "Diğer";
                    }
                    String str5 = string6;
                    if (StringsKt.startsWith(string4, "ffmpeg ", true)) {
                        string4 = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, "ffmpeg ", (String) null, 2, (Object) null)).toString();
                    }
                    list.add(new Channel(str3, str2, string4, "TR", i + 1, str, str5, null, null, null, null, null, str4, null, null, null, null, null, false, null, null, null, null, 8384384, null));
                }
            }
        }
    }
}
