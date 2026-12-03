package androidx.media3.exoplayer.hls.playlist;

import android.net.Uri;
import androidx.media3.common.Format;
import androidx.media3.common.ParserException;
import com.google.common.base.Preconditions;
import com.google.common.base.Strings;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableSet;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes6.dex */
public final class HlsRedundantGroup {
    public static final int AUDIO_RENDITION = 2;
    public static final int SUBTITLE_RENDITION = 3;
    public static final int VARIANT = 0;
    public static final int VIDEO_RENDITION = 1;
    private String currentPathwayId;
    public final GroupKey groupKey;
    private final List<Integer> indicesInMultivariantPlaylist;
    private final HashMap<String, Uri> pathwayIdToPlaylistUrl;

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface Type {
    }

    public static class Factory {
        private final Map<String, String> audioGroupIdToPathwayId;
        private ImmutableList<HlsRedundantGroup> audioRenditionRedundantGroupList;
        private final boolean contentSteeringEnabled;
        private final HlsMultivariantPlaylist multivariantPlaylist;
        private final Map<String, String> subtitleGroupIdToPathwayId;
        private ImmutableList<HlsRedundantGroup> subtitleRenditionRedundantGroupList;
        private ImmutableList<HlsRedundantGroup> variantRedundantGroupList;
        private final Map<String, String> videoGroupIdToPathwayId;
        private ImmutableList<HlsRedundantGroup> videoRenditionRedundantGroupList;

        public Factory(HlsMultivariantPlaylist hlsMultivariantPlaylist) {
            this.multivariantPlaylist = hlsMultivariantPlaylist;
            this.contentSteeringEnabled = hlsMultivariantPlaylist.contentSteeringInfo != null;
            this.videoGroupIdToPathwayId = new HashMap();
            this.audioGroupIdToPathwayId = new HashMap();
            this.subtitleGroupIdToPathwayId = new HashMap();
        }

        public ImmutableList<HlsRedundantGroup> createVariantRedundantGroupList() throws ParserException {
            ensureVariantRedundantGroupListCreated();
            return this.variantRedundantGroupList;
        }

        public ImmutableList<HlsRedundantGroup> createRenditionRedundantGroupList(int i) throws ParserException {
            ensureVariantRedundantGroupListCreated();
            if (i == 1) {
                if (this.videoRenditionRedundantGroupList == null) {
                    this.videoRenditionRedundantGroupList = createAndValidateRenditionRedundantGroupList(this.multivariantPlaylist.videos, this.videoGroupIdToPathwayId);
                }
                return this.videoRenditionRedundantGroupList;
            }
            if (i == 2) {
                if (this.audioRenditionRedundantGroupList == null) {
                    this.audioRenditionRedundantGroupList = createAndValidateRenditionRedundantGroupList(this.multivariantPlaylist.audios, this.audioGroupIdToPathwayId);
                }
                return this.audioRenditionRedundantGroupList;
            }
            if (i == 3) {
                if (this.subtitleRenditionRedundantGroupList == null) {
                    this.subtitleRenditionRedundantGroupList = createAndValidateRenditionRedundantGroupList(this.multivariantPlaylist.subtitles, this.subtitleGroupIdToPathwayId);
                }
                return this.subtitleRenditionRedundantGroupList;
            }
            throw new IllegalArgumentException("Invalid type for creating rendition redundant group list");
        }

        @EnsuresNonNull({"variantRedundantGroupList"})
        private void ensureVariantRedundantGroupListCreated() throws ParserException {
            if (this.variantRedundantGroupList == null) {
                ArrayList arrayList = new ArrayList();
                HashMap map = new HashMap();
                HashMap map2 = new HashMap();
                for (int i = 0; i < this.multivariantPlaylist.variants.size(); i++) {
                    HlsMultivariantPlaylist.Variant variant = this.multivariantPlaylist.variants.get(i);
                    String strPropagateRedundantGroupList = propagateRedundantGroupList(variant.url, variant.pathwayId, i, arrayList, new GroupKey(variant.format, variant.stableVariantId), map, map2);
                    if (this.contentSteeringEnabled) {
                        if (variant.videoGroupId != null) {
                            updateGroupIdToPathwayIdMapping(this.videoGroupIdToPathwayId, variant.videoGroupId, strPropagateRedundantGroupList);
                        }
                        if (variant.audioGroupId != null) {
                            updateGroupIdToPathwayIdMapping(this.audioGroupIdToPathwayId, variant.audioGroupId, strPropagateRedundantGroupList);
                        }
                        if (variant.subtitleGroupId != null) {
                            updateGroupIdToPathwayIdMapping(this.subtitleGroupIdToPathwayId, variant.subtitleGroupId, strPropagateRedundantGroupList);
                        }
                    }
                }
                this.variantRedundantGroupList = ImmutableList.copyOf((Collection) arrayList);
                validateVariantRedundantGroupList();
            }
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0021  */
        @RequiresNonNull({"variantRedundantGroupList"})
        private ImmutableList<HlsRedundantGroup> createAndValidateRenditionRedundantGroupList(List<HlsMultivariantPlaylist.Rendition> list, Map<String, String> map) throws ParserException {
            String str;
            ArrayList arrayList = new ArrayList();
            HashMap map2 = new HashMap();
            HashMap map3 = new HashMap();
            for (int i = 0; i < list.size(); i++) {
                HlsMultivariantPlaylist.Rendition rendition = list.get(i);
                if (rendition.url != null) {
                    GroupKey groupKey = new GroupKey(rendition.format, rendition.stableRenditionId, rendition.name);
                    if (this.contentSteeringEnabled) {
                        str = map.get(rendition.groupId);
                        if (str == null) {
                        }
                    } else {
                        str = null;
                    }
                    propagateRedundantGroupList(rendition.url, str, i, arrayList, groupKey, map2, map3);
                }
            }
            validateRenditionRedundantGroupList(arrayList);
            return ImmutableList.copyOf((Collection) arrayList);
        }

        private static void updateGroupIdToPathwayIdMapping(Map<String, String> map, String str, String str2) throws ParserException {
            if (map.containsKey(str) && !str2.equals(map.get(str))) {
                throw ParserException.createForMalformedManifest(String.format("The group ID %s is associated with more than one pathway from variants", str), null);
            }
            map.put(str, str2);
        }

        private String propagateRedundantGroupList(Uri uri, String str, int i, List<HlsRedundantGroup> list, GroupKey groupKey, Map<GroupKey, Integer> map, Map<GroupKey, Integer> map2) throws ParserException {
            Integer num = map.get(groupKey);
            if (num == null) {
                if (str == null) {
                    map2.put(groupKey, 1);
                    str = ".";
                } else {
                    map2.put(groupKey, 0);
                }
                HlsRedundantGroup hlsRedundantGroup = new HlsRedundantGroup(groupKey, str, uri, i);
                map.put(groupKey, Integer.valueOf(list.size()));
                list.add(hlsRedundantGroup);
                return str;
            }
            if (str == null) {
                int iIntValue = ((Integer) Preconditions.checkNotNull(map2.get(groupKey))).intValue();
                if (this.contentSteeringEnabled && iIntValue >= 1) {
                    throw ParserException.createForMalformedManifest("At most one playlist URL within an HlsRedundantGroup can have an undefined pathway when Content Steering is enabled", null);
                }
                int i2 = iIntValue + 1;
                String strRepeat = Strings.repeat(".", i2);
                map2.put(groupKey, Integer.valueOf(i2));
                str = strRepeat;
            }
            HlsRedundantGroup hlsRedundantGroup2 = list.get(num.intValue());
            Uri playlistUrl = hlsRedundantGroup2.getPlaylistUrl(str);
            if (playlistUrl != null && !uri.equals(playlistUrl)) {
                throw ParserException.createForMalformedManifest(String.format("Different playlist URLs are found for pathway ID %s within the HlsRedundantGroup", str), null);
            }
            hlsRedundantGroup2.put(str, uri, i);
            return str;
        }

        @RequiresNonNull({"variantRedundantGroupList"})
        private void validateVariantRedundantGroupList() throws ParserException {
            if (this.contentSteeringEnabled) {
                ImmutableSet<String> allPathwayIds = ((HlsRedundantGroup) Preconditions.checkNotNull(this.variantRedundantGroupList.get(0))).getAllPathwayIds();
                for (int i = 1; i < this.variantRedundantGroupList.size(); i++) {
                    if (!this.variantRedundantGroupList.get(i).getAllPathwayIds().equals(allPathwayIds)) {
                        throw ParserException.createForMalformedManifest("The set of available pathway IDs is inconsistent among variant redundant groups", null);
                    }
                }
            }
        }

        @RequiresNonNull({"variantRedundantGroupList"})
        private void validateRenditionRedundantGroupList(List<HlsRedundantGroup> list) throws ParserException {
            if (this.contentSteeringEnabled) {
                ImmutableSet<String> allPathwayIds = ((HlsRedundantGroup) Preconditions.checkNotNull(this.variantRedundantGroupList.get(0))).getAllPathwayIds();
                for (int i = 0; i < list.size(); i++) {
                    if (!list.get(i).getAllPathwayIds().equals(allPathwayIds)) {
                        throw ParserException.createForMalformedManifest("The set of available pathway IDs of a rendition redundant group is inconsistent with variant redundant groups", null);
                    }
                }
            }
        }
    }

    public static class GroupKey {
        public final Format format;
        public final String name;
        public final String stableId;

        public GroupKey(Format format, String str) {
            this(format, str, null);
        }

        public GroupKey(Format format, String str, String str2) {
            this.format = format.buildUpon().setId((String) null).setMetadata(null).build();
            this.stableId = str;
            this.name = str2;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof GroupKey)) {
                return false;
            }
            GroupKey groupKey = (GroupKey) obj;
            return Objects.equals(this.format, groupKey.format) && Objects.equals(this.stableId, groupKey.stableId) && Objects.equals(this.name, groupKey.name);
        }

        public int hashCode() {
            return Objects.hash(this.format, this.stableId, this.name);
        }
    }

    public HlsRedundantGroup(GroupKey groupKey, String str, Uri uri) {
        this(groupKey, str, uri, -1);
    }

    public HlsRedundantGroup(GroupKey groupKey, String str, Uri uri, int i) {
        this.groupKey = groupKey;
        HashMap<String, Uri> map = new HashMap<>();
        this.pathwayIdToPlaylistUrl = map;
        map.put(str, uri);
        this.currentPathwayId = str;
        ArrayList arrayList = new ArrayList();
        this.indicesInMultivariantPlaylist = arrayList;
        if (i != -1) {
            arrayList.add(Integer.valueOf(i));
        }
    }

    public void put(String str, Uri uri) {
        put(str, uri, -1);
    }

    public void put(String str, Uri uri, int i) {
        this.pathwayIdToPlaylistUrl.put(str, uri);
        if (i != -1) {
            this.indicesInMultivariantPlaylist.add(Integer.valueOf(i));
        }
    }

    public int size() {
        return this.pathwayIdToPlaylistUrl.size();
    }

    public void setCurrentPathwayId(String str) {
        Preconditions.checkState(this.pathwayIdToPlaylistUrl.containsKey(str));
        this.currentPathwayId = str;
    }

    public String getCurrentPathwayId() {
        return this.currentPathwayId;
    }

    public ImmutableSet<String> getAllPathwayIds() {
        return ImmutableSet.copyOf((Collection) this.pathwayIdToPlaylistUrl.keySet());
    }

    public Uri getCurrentPlaylistUrl() {
        return (Uri) Preconditions.checkNotNull(this.pathwayIdToPlaylistUrl.get(this.currentPathwayId));
    }

    public Uri getPlaylistUrl(String str) {
        return this.pathwayIdToPlaylistUrl.get(str);
    }

    public ImmutableSet<Uri> getAllPlaylistUrls() {
        return ImmutableSet.copyOf((Collection) this.pathwayIdToPlaylistUrl.values());
    }

    public ImmutableList<Integer> getIndicesInMultivariantPlaylist() {
        return ImmutableList.copyOf((Collection) this.indicesInMultivariantPlaylist);
    }
}
