package androidx.media3.cast;

import android.net.Uri;
import androidx.media3.common.C;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MediaMetadata;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.util.Log;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.common.images.WebImage;
import com.google.common.base.Preconditions;
import java.util.HashMap;
import java.util.Iterator;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes6.dex */
public final class DefaultMediaItemConverter implements MediaItemConverter {
    private static final String KEY_DRM_CONFIGURATION = "drmConfiguration";
    private static final String KEY_LICENSE_URI = "licenseUri";
    private static final String KEY_LIVE_CONFIGURATION = "m3-liveConfiguration";
    private static final String KEY_MAX_OFFSET_MS = "m3-maxOffsetMs";
    private static final String KEY_MAX_PLAYBACK_SPEED = "m3-maxPlaybackSpeed";
    private static final String KEY_MEDIA_ID = "mediaId";
    private static final String KEY_MEDIA_ITEM = "mediaItem";
    private static final String KEY_MIME_TYPE = "mimeType";
    private static final String KEY_MIN_OFFSET_MS = "m3-minOffsetMs";
    private static final String KEY_MIN_PLAYBACK_SPEED = "m3-minPlaybackSpeed";
    private static final String KEY_PLAYER_CONFIG = "exoPlayerConfig";
    private static final String KEY_REQUEST_HEADERS = "requestHeaders";
    private static final String KEY_TARGET_OFFSET_MS = "m3-targetOffsetMs";
    private static final String KEY_TITLE = "title";
    private static final String KEY_URI = "uri";
    private static final String KEY_UUID = "uuid";
    private static final String TAG = "DefltMediaItemConverter";

    @Override // androidx.media3.cast.MediaItemConverter
    public MediaItem toMediaItem(MediaQueueItem mediaQueueItem) {
        MediaInfo media = mediaQueueItem.getMedia();
        Preconditions.checkNotNull(media);
        MediaMetadata.Builder builder = new MediaMetadata.Builder();
        com.google.android.gms.cast.MediaMetadata metadata = media.getMetadata();
        if (metadata != null) {
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_TITLE)) {
                builder.setTitle(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_TITLE));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_SUBTITLE)) {
                builder.setSubtitle(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_SUBTITLE));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_ARTIST)) {
                builder.setArtist(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_ARTIST));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_ARTIST)) {
                builder.setAlbumArtist(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_ARTIST));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_TITLE)) {
                builder.setAlbumTitle(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_TITLE));
            }
            if (!metadata.getImages().isEmpty()) {
                builder.setArtworkUri(metadata.getImages().get(0).getUrl());
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_COMPOSER)) {
                builder.setComposer(metadata.getString(com.google.android.gms.cast.MediaMetadata.KEY_COMPOSER));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_DISC_NUMBER)) {
                builder.setDiscNumber(Integer.valueOf(metadata.getInt(com.google.android.gms.cast.MediaMetadata.KEY_DISC_NUMBER)));
            }
            if (metadata.containsKey(com.google.android.gms.cast.MediaMetadata.KEY_TRACK_NUMBER)) {
                builder.setTrackNumber(Integer.valueOf(metadata.getInt(com.google.android.gms.cast.MediaMetadata.KEY_TRACK_NUMBER)));
            }
        }
        JSONObject customData = media.getCustomData();
        if (customData != null && customData.has(KEY_MEDIA_ITEM)) {
            try {
                return getMediaItem(customData, builder.build());
            } catch (RuntimeException e) {
                Log.w(TAG, "Failed to parse customData, falling back to MediaInfo", e);
            }
        }
        return toMediaItemFallback(media, builder.build());
    }

    private static MediaItem toMediaItemFallback(MediaInfo mediaInfo, MediaMetadata mediaMetadata) {
        MediaItem.Builder builder = new MediaItem.Builder();
        String contentId = mediaInfo.getContentId();
        builder.setMediaId(contentId);
        String contentUrl = mediaInfo.getContentUrl();
        if (contentUrl != null) {
            builder.setUri(Uri.parse(contentUrl));
        } else if (contentId != null) {
            Uri uri = Uri.parse(contentId);
            if (uri.getScheme() != null) {
                builder.setUri(uri);
            }
        }
        if (mediaInfo.getContentType() != null) {
            builder.setMimeType(mediaInfo.getContentType());
        }
        builder.setMediaMetadata(mediaMetadata);
        MediaItem mediaItemBuild = builder.build();
        if (mediaItemBuild.localConfiguration != null) {
            return mediaItemBuild;
        }
        throw new IllegalArgumentException("Insufficient media info to create a fallback MediaItem");
    }

    @Override // androidx.media3.cast.MediaItemConverter
    public MediaQueueItem toMediaQueueItem(MediaItem mediaItem) {
        Preconditions.checkNotNull(mediaItem.localConfiguration);
        com.google.android.gms.cast.MediaMetadata mediaMetadata = new com.google.android.gms.cast.MediaMetadata(getMediaType(mediaItem));
        if (mediaItem.mediaMetadata.title != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_TITLE, mediaItem.mediaMetadata.title.toString());
        }
        if (mediaItem.mediaMetadata.subtitle != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_SUBTITLE, mediaItem.mediaMetadata.subtitle.toString());
        }
        if (mediaItem.mediaMetadata.artist != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_ARTIST, mediaItem.mediaMetadata.artist.toString());
        }
        if (mediaItem.mediaMetadata.albumArtist != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_ARTIST, mediaItem.mediaMetadata.albumArtist.toString());
        }
        if (mediaItem.mediaMetadata.albumTitle != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_ALBUM_TITLE, mediaItem.mediaMetadata.albumTitle.toString());
        }
        if (mediaItem.mediaMetadata.artworkUri != null) {
            mediaMetadata.addImage(new WebImage(mediaItem.mediaMetadata.artworkUri));
        }
        if (mediaItem.mediaMetadata.composer != null) {
            mediaMetadata.putString(com.google.android.gms.cast.MediaMetadata.KEY_COMPOSER, mediaItem.mediaMetadata.composer.toString());
        }
        if (mediaItem.mediaMetadata.discNumber != null) {
            mediaMetadata.putInt(com.google.android.gms.cast.MediaMetadata.KEY_DISC_NUMBER, mediaItem.mediaMetadata.discNumber.intValue());
        }
        if (mediaItem.mediaMetadata.trackNumber != null) {
            mediaMetadata.putInt(com.google.android.gms.cast.MediaMetadata.KEY_TRACK_NUMBER, mediaItem.mediaMetadata.trackNumber.intValue());
        }
        String string = mediaItem.localConfiguration.uri.toString();
        String str = mediaItem.mediaId.equals("") ? string : mediaItem.mediaId;
        boolean zEquals = mediaItem.liveConfiguration.equals(MediaItem.LiveConfiguration.UNSET);
        MediaInfo.Builder customData = new MediaInfo.Builder(str).setContentType(mediaItem.localConfiguration.mimeType).setContentUrl(string).setMetadata(mediaMetadata).setCustomData(getCustomData(mediaItem));
        if (!zEquals) {
            customData.setStreamType(2);
        }
        return new MediaQueueItem.Builder(customData.build()).build();
    }

    private static int getMediaType(MediaItem mediaItem) {
        Integer num = mediaItem.mediaMetadata.mediaType;
        if (num != null) {
            int iIntValue = num.intValue();
            if (iIntValue != 1) {
                if (iIntValue == 2) {
                    return 5;
                }
                if (iIntValue != 4) {
                    if (iIntValue == 7 || iIntValue == 8) {
                        return 1;
                    }
                    if (iIntValue == 9) {
                        return 2;
                    }
                }
            }
            return 3;
        }
        String str = mediaItem.localConfiguration != null ? mediaItem.localConfiguration.mimeType : null;
        if (str == null) {
            Log.w(TAG, "Converting MediaItem with null MIME type and no media type. Assuming MEDIA_TYPE_MOVIE. Song metadata may not be rendered correctly by the default receiver.");
        }
        return MimeTypes.isAudio(str) ? 3 : 1;
    }

    private static MediaItem getMediaItem(JSONObject jSONObject, MediaMetadata mediaMetadata) {
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject(KEY_MEDIA_ITEM);
            MediaItem.Builder mediaMetadata2 = new MediaItem.Builder().setUri(Uri.parse(jSONObject2.getString(KEY_URI))).setMediaId(jSONObject2.getString(KEY_MEDIA_ID)).setMediaMetadata(mediaMetadata);
            if (jSONObject2.has(KEY_MIME_TYPE)) {
                mediaMetadata2.setMimeType(jSONObject2.getString(KEY_MIME_TYPE));
            }
            if (jSONObject2.has(KEY_DRM_CONFIGURATION)) {
                populateDrmConfiguration(jSONObject2.getJSONObject(KEY_DRM_CONFIGURATION), mediaMetadata2);
            }
            if (jSONObject2.has(KEY_LIVE_CONFIGURATION)) {
                mediaMetadata2.setLiveConfiguration(getLiveConfiguration(jSONObject2.getJSONObject(KEY_LIVE_CONFIGURATION)));
            }
            return mediaMetadata2.build();
        } catch (JSONException e) {
            throw new RuntimeException(e);
        }
    }

    private static MediaItem.LiveConfiguration getLiveConfiguration(JSONObject jSONObject) throws JSONException {
        MediaItem.LiveConfiguration.Builder builder = new MediaItem.LiveConfiguration.Builder();
        if (jSONObject.has(KEY_TARGET_OFFSET_MS)) {
            builder.setTargetOffsetMs(jSONObject.getLong(KEY_TARGET_OFFSET_MS));
        }
        if (jSONObject.has(KEY_MIN_OFFSET_MS)) {
            builder.setMinOffsetMs(jSONObject.getLong(KEY_MIN_OFFSET_MS));
        }
        if (jSONObject.has(KEY_MAX_OFFSET_MS)) {
            builder.setMaxOffsetMs(jSONObject.getLong(KEY_MAX_OFFSET_MS));
        }
        if (jSONObject.has(KEY_MIN_PLAYBACK_SPEED)) {
            builder.setMinPlaybackSpeed((float) jSONObject.getDouble(KEY_MIN_PLAYBACK_SPEED));
        }
        if (jSONObject.has(KEY_MAX_PLAYBACK_SPEED)) {
            builder.setMaxPlaybackSpeed((float) jSONObject.getDouble(KEY_MAX_PLAYBACK_SPEED));
        }
        return builder.build();
    }

    private static void populateDrmConfiguration(JSONObject jSONObject, MediaItem.Builder builder) throws JSONException {
        MediaItem.DrmConfiguration.Builder licenseUri = new MediaItem.DrmConfiguration.Builder(UUID.fromString(jSONObject.getString(KEY_UUID))).setLicenseUri(jSONObject.getString(KEY_LICENSE_URI));
        JSONObject jSONObject2 = jSONObject.getJSONObject(KEY_REQUEST_HEADERS);
        HashMap map = new HashMap();
        Iterator<String> itKeys = jSONObject2.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            map.put(next, jSONObject2.getString(next));
        }
        licenseUri.setLicenseRequestHeaders(map);
        builder.setDrmConfiguration(licenseUri.build());
    }

    private static JSONObject getCustomData(MediaItem mediaItem) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(KEY_MEDIA_ITEM, getMediaItemJson(mediaItem));
            JSONObject playerConfigJson = getPlayerConfigJson(mediaItem);
            if (playerConfigJson != null) {
                jSONObject.put(KEY_PLAYER_CONFIG, playerConfigJson);
            }
            return jSONObject;
        } catch (JSONException e) {
            throw new RuntimeException(e);
        }
    }

    private static JSONObject getMediaItemJson(MediaItem mediaItem) throws JSONException {
        Preconditions.checkNotNull(mediaItem.localConfiguration);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(KEY_MEDIA_ID, mediaItem.mediaId);
        jSONObject.put("title", mediaItem.mediaMetadata.title);
        jSONObject.put(KEY_URI, mediaItem.localConfiguration.uri.toString());
        jSONObject.put(KEY_MIME_TYPE, mediaItem.localConfiguration.mimeType);
        if (mediaItem.localConfiguration.drmConfiguration != null) {
            jSONObject.put(KEY_DRM_CONFIGURATION, getDrmConfigurationJson(mediaItem.localConfiguration.drmConfiguration));
        }
        if (!mediaItem.liveConfiguration.equals(MediaItem.LiveConfiguration.UNSET)) {
            jSONObject.put(KEY_LIVE_CONFIGURATION, getLiveConfigurationJson(mediaItem.liveConfiguration));
        }
        return jSONObject;
    }

    private static JSONObject getLiveConfigurationJson(MediaItem.LiveConfiguration liveConfiguration) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (liveConfiguration.targetOffsetMs != -9223372036854775807L) {
            jSONObject.put(KEY_TARGET_OFFSET_MS, liveConfiguration.targetOffsetMs);
        }
        if (liveConfiguration.minOffsetMs != -9223372036854775807L) {
            jSONObject.put(KEY_MIN_OFFSET_MS, liveConfiguration.minOffsetMs);
        }
        if (liveConfiguration.maxOffsetMs != -9223372036854775807L) {
            jSONObject.put(KEY_MAX_OFFSET_MS, liveConfiguration.maxOffsetMs);
        }
        if (liveConfiguration.minPlaybackSpeed != -3.4028235E38f) {
            jSONObject.put(KEY_MIN_PLAYBACK_SPEED, liveConfiguration.minPlaybackSpeed);
        }
        if (liveConfiguration.maxPlaybackSpeed != -3.4028235E38f) {
            jSONObject.put(KEY_MAX_PLAYBACK_SPEED, liveConfiguration.maxPlaybackSpeed);
        }
        return jSONObject;
    }

    private static JSONObject getDrmConfigurationJson(MediaItem.DrmConfiguration drmConfiguration) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(KEY_UUID, drmConfiguration.scheme);
        jSONObject.put(KEY_LICENSE_URI, drmConfiguration.licenseUri);
        jSONObject.put(KEY_REQUEST_HEADERS, new JSONObject(drmConfiguration.licenseRequestHeaders));
        return jSONObject;
    }

    private static JSONObject getPlayerConfigJson(MediaItem mediaItem) throws JSONException {
        String str;
        JSONObject jSONObject = null;
        if (mediaItem.localConfiguration != null && mediaItem.localConfiguration.drmConfiguration != null) {
            MediaItem.DrmConfiguration drmConfiguration = mediaItem.localConfiguration.drmConfiguration;
            if (C.WIDEVINE_UUID.equals(drmConfiguration.scheme)) {
                str = "widevine";
            } else if (C.PLAYREADY_UUID.equals(drmConfiguration.scheme)) {
                str = "playready";
            }
            jSONObject = new JSONObject();
            jSONObject.put("withCredentials", false);
            jSONObject.put("protectionSystem", str);
            if (drmConfiguration.licenseUri != null) {
                jSONObject.put("licenseUrl", drmConfiguration.licenseUri);
            }
            if (!drmConfiguration.licenseRequestHeaders.isEmpty()) {
                jSONObject.put("headers", new JSONObject(drmConfiguration.licenseRequestHeaders));
            }
        }
        return jSONObject;
    }
}
