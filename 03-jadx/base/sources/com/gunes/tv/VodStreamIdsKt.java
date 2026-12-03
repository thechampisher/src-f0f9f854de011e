package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import j$.util.Base64;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: VodStreamIds.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\t\u001a\u0014\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\u001a\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\u001a\u0010\u0007\u001a\u00020\u00032\u0006\u0010\b\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\"\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\"\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\u001a\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0003H\u0000\u001a\u0010\u0010\u0014\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0003H\u0000\u001a\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0013\u001a\u00020\u0003H\u0000\u001a\u0018\u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u00032\u0006\u0010\u0018\u001a\u00020\u0003H\u0000\u001a\u0010\u0010\u0019\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u0003H\u0000\u001a\u0016\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00030\u001b2\u0006\u0010\u0013\u001a\u00020\u0003H\u0000\u001a\u0016\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00030\u001b2\u0006\u0010\u001d\u001a\u00020\u0003H\u0000\u001a\u0018\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u00032\u0006\u0010!\u001a\u00020\u0003H\u0000\u001a\u001a\u0010\"\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0013\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u0003H\u0000\u001a\"\u0010#\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010$\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u0000\u001a\u0012\u0010%\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0013\u001a\u00020\u0003H\u0000\u001a\u0010\u0010&\u001a\u00020\u00032\u0006\u0010'\u001a\u00020\u0003H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006("}, d2 = {"LEGACY_HASHED_VOD_STREAM_REGEX", "Lkotlin/text/Regex;", "normalizeVodCategory", "", "category", "buildScopedVodStreamId", "baseStreamId", "buildM3u8VodStreamId", ImagesContract.URL, "buildXtreamVodStreamId", "type", "streamIdInternal", "", "buildMacVodStreamId", "vodType", "originalId", "buildDizipalVodStreamId", "hashSource", "stripVodScope", "streamId", "extractScopedVodItemStreamId", "extractEpisodeId", "buildEpisodePlaybackStreamId", "seriesStreamId", "episodeId", "buildEpisodeStreamPrefix", "buildVodStreamLookupPrefixes", "", "buildPlaybackStateLookupCandidates", "playbackStreamId", "isSameVodStreamFamily", "", "firstStreamId", "secondStreamId", "parseMacOriginalId", "buildMediaHubVodStreamId", "tmdbId", "parseMediaHubTmdbId", "stableVodScopeKey", "raw", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class VodStreamIdsKt {
    private static final Regex LEGACY_HASHED_VOD_STREAM_REGEX = new Regex("^(m3u8|dz)_(-?\\d+)_");

    public static final String normalizeVodCategory(String str) {
        String string;
        if (str == null || (string = StringsKt.trim((CharSequence) str).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    public static final String buildScopedVodStreamId(String baseStreamId, String str) throws NoSuchAlgorithmException {
        Intrinsics.checkNotNullParameter(baseStreamId, "baseStreamId");
        String string = StringsKt.trim((CharSequence) baseStreamId).toString();
        String strNormalizeVodCategory = normalizeVodCategory(str);
        if (strNormalizeVodCategory == null) {
            return string;
        }
        return string + "|" + stableVodScopeKey(strNormalizeVodCategory);
    }

    public static final String buildM3u8VodStreamId(String url, String str) throws NoSuchAlgorithmException {
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        return buildScopedVodStreamId(("m3u8_" + string.hashCode()) + "_" + stableVodScopeKey(string), str);
    }

    public static final String buildXtreamVodStreamId(String type, int i, String str) {
        Intrinsics.checkNotNullParameter(type, "type");
        StringBuilder sb = Intrinsics.areEqual(type, "series") ? new StringBuilder("s_") : new StringBuilder("v_");
        sb.append(i);
        return buildScopedVodStreamId(sb.toString(), str);
    }

    public static final String buildMacVodStreamId(String vodType, String originalId, String str) {
        Intrinsics.checkNotNullParameter(vodType, "vodType");
        Intrinsics.checkNotNullParameter(originalId, "originalId");
        StringBuilder sb = Intrinsics.areEqual(vodType, "series") ? new StringBuilder("macs_") : new StringBuilder("macv_");
        sb.append(originalId);
        return buildScopedVodStreamId(sb.toString(), str);
    }

    public static final String buildDizipalVodStreamId(String hashSource, String str) throws NoSuchAlgorithmException {
        Intrinsics.checkNotNullParameter(hashSource, "hashSource");
        String string = StringsKt.trim((CharSequence) hashSource).toString();
        return buildScopedVodStreamId(("dz_" + string.hashCode()) + "_" + stableVodScopeKey(string), str);
    }

    public static final String stripVodScope(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        return StringsKt.substringBefore$default(streamId, "|", (String) null, 2, (Object) null);
    }

    public static final String extractScopedVodItemStreamId(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        if (!StringsKt.contains$default((CharSequence) streamId, (CharSequence) "_e_", false, 2, (Object) null)) {
            return streamId;
        }
        String strSubstringBefore$default = StringsKt.substringBefore$default(streamId, "_e_", (String) null, 2, (Object) null);
        String strSubstringAfter = StringsKt.substringAfter(streamId, "|", "");
        if (StringsKt.isBlank(strSubstringAfter)) {
            return strSubstringBefore$default;
        }
        return strSubstringBefore$default + "|" + strSubstringAfter;
    }

    public static final String extractEpisodeId(String streamId) {
        String strSubstringAfterLast$default;
        String strSubstringBefore$default;
        String string;
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        if (!StringsKt.contains$default((CharSequence) streamId, (CharSequence) "_e_", false, 2, (Object) null)) {
            streamId = null;
        }
        if (streamId == null || (strSubstringAfterLast$default = StringsKt.substringAfterLast$default(streamId, "_e_", (String) null, 2, (Object) null)) == null || (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfterLast$default, "|", (String) null, 2, (Object) null)) == null || (string = StringsKt.trim((CharSequence) strSubstringBefore$default).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    public static final String buildEpisodePlaybackStreamId(String seriesStreamId, String episodeId) {
        Intrinsics.checkNotNullParameter(seriesStreamId, "seriesStreamId");
        Intrinsics.checkNotNullParameter(episodeId, "episodeId");
        String strExtractScopedVodItemStreamId = extractScopedVodItemStreamId(seriesStreamId);
        String strStripVodScope = stripVodScope(strExtractScopedVodItemStreamId);
        String strSubstringAfter = StringsKt.substringAfter(strExtractScopedVodItemStreamId, "|", "");
        String string = StringsKt.trim((CharSequence) StringsKt.substringBefore$default(episodeId, "|", (String) null, 2, (Object) null)).toString();
        if (StringsKt.isBlank(strSubstringAfter)) {
            return strStripVodScope + "_e_" + string;
        }
        return strStripVodScope + "_e_" + string + "|" + strSubstringAfter;
    }

    public static final String buildEpisodeStreamPrefix(String seriesStreamId) {
        Intrinsics.checkNotNullParameter(seriesStreamId, "seriesStreamId");
        return stripVodScope(extractScopedVodItemStreamId(seriesStreamId)) + "_e_";
    }

    public static final List<String> buildVodStreamLookupPrefixes(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        String string = StringsKt.trim((CharSequence) extractScopedVodItemStreamId(streamId)).toString();
        if (string.length() == 0) {
            return CollectionsKt.emptyList();
        }
        String strStripVodScope = stripVodScope(string);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        buildVodStreamLookupPrefixes$addCandidate(linkedHashSet, string);
        buildVodStreamLookupPrefixes$addCandidate(linkedHashSet, strStripVodScope);
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{":", "?", "&", "/"}).iterator();
        while (it.hasNext()) {
            buildVodStreamLookupPrefixes$addCandidate(linkedHashSet, StringsKt.substringBefore$default(strStripVodScope, (String) it.next(), (String) null, 2, (Object) null));
        }
        MatchResult matchResultFind$default = Regex.find$default(LEGACY_HASHED_VOD_STREAM_REGEX, strStripVodScope, 0, 2, null);
        if (matchResultFind$default != null) {
            buildVodStreamLookupPrefixes$addCandidate(linkedHashSet, ((Object) matchResultFind$default.getGroupValues().get(1)) + "_" + ((Object) matchResultFind$default.getGroupValues().get(2)));
        }
        return CollectionsKt.toList(linkedHashSet);
    }

    private static final void buildVodStreamLookupPrefixes$addCandidate(LinkedHashSet<String> linkedHashSet, String str) {
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return;
        }
        linkedHashSet.add(str);
    }

    public static final List<String> buildPlaybackStateLookupCandidates(String playbackStreamId) {
        Intrinsics.checkNotNullParameter(playbackStreamId, "playbackStreamId");
        String string = StringsKt.trim((CharSequence) playbackStreamId).toString();
        if (string.length() == 0) {
            return CollectionsKt.emptyList();
        }
        String strExtractEpisodeId = extractEpisodeId(string);
        if (strExtractEpisodeId == null) {
            return buildVodStreamLookupPrefixes(string);
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LinkedHashSet linkedHashSet2 = linkedHashSet;
        linkedHashSet2.add(string);
        Iterator<T> it = buildVodStreamLookupPrefixes(extractScopedVodItemStreamId(string)).iterator();
        while (it.hasNext()) {
            linkedHashSet2.add(buildEpisodePlaybackStreamId((String) it.next(), strExtractEpisodeId));
        }
        return CollectionsKt.toList(linkedHashSet);
    }

    public static final boolean isSameVodStreamFamily(String firstStreamId, String secondStreamId) {
        Intrinsics.checkNotNullParameter(firstStreamId, "firstStreamId");
        Intrinsics.checkNotNullParameter(secondStreamId, "secondStreamId");
        HashSet hashSet = CollectionsKt.toHashSet(buildVodStreamLookupPrefixes(firstStreamId));
        List<String> listBuildVodStreamLookupPrefixes = buildVodStreamLookupPrefixes(secondStreamId);
        if ((listBuildVodStreamLookupPrefixes instanceof Collection) && listBuildVodStreamLookupPrefixes.isEmpty()) {
            return false;
        }
        Iterator<T> it = listBuildVodStreamLookupPrefixes.iterator();
        while (it.hasNext()) {
            if (hashSet.contains((String) it.next())) {
                return true;
            }
        }
        return false;
    }

    public static final String parseMacOriginalId(String streamId, String type) {
        String strRemovePrefix;
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(type, "type");
        String str = Intrinsics.areEqual(type, "series") ? "macs_" : "macv_";
        String strStripVodScope = stripVodScope(extractScopedVodItemStreamId(streamId));
        if (!StringsKt.startsWith$default(strStripVodScope, str, false, 2, (Object) null)) {
            strStripVodScope = null;
        }
        if (strStripVodScope == null || (strRemovePrefix = StringsKt.removePrefix(strStripVodScope, (CharSequence) str)) == null || StringsKt.isBlank(strRemovePrefix)) {
            return null;
        }
        return strRemovePrefix;
    }

    public static final String buildMediaHubVodStreamId(String type, String tmdbId, String str) {
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(tmdbId, "tmdbId");
        StringBuilder sb = Intrinsics.areEqual(type, "series") ? new StringBuilder("mh_s_") : new StringBuilder("mh_m_");
        sb.append(tmdbId);
        return buildScopedVodStreamId(sb.toString(), str);
    }

    public static final String parseMediaHubTmdbId(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        String strStripVodScope = stripVodScope(extractScopedVodItemStreamId(streamId));
        if (StringsKt.startsWith$default(strStripVodScope, "mh_s_", false, 2, (Object) null)) {
            String strRemovePrefix = StringsKt.removePrefix(strStripVodScope, (CharSequence) "mh_s_");
            if (StringsKt.isBlank(strRemovePrefix)) {
                return null;
            }
            return strRemovePrefix;
        }
        if (StringsKt.startsWith$default(strStripVodScope, "mh_m_", false, 2, (Object) null)) {
            String strRemovePrefix2 = StringsKt.removePrefix(strStripVodScope, (CharSequence) "mh_m_");
            if (!StringsKt.isBlank(strRemovePrefix2)) {
                return strRemovePrefix2;
            }
        }
        return null;
    }

    private static final String stableVodScopeKey(String str) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        byte[] bytes = str.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] bArrDigest = messageDigest.digest(bytes);
        Intrinsics.checkNotNull(bArrDigest);
        String strEncodeToString = Base64.getUrlEncoder().withoutPadding().encodeToString(ArraysKt.copyOfRange(bArrDigest, 0, 12));
        Intrinsics.checkNotNullExpressionValue(strEncodeToString, "encodeToString(...)");
        return strEncodeToString;
    }
}
