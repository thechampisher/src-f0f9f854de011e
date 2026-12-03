package androidx.media3.cast;

import android.net.Uri;
import androidx.media3.common.MediaItem;
import androidx.media3.common.Player;
import androidx.media3.common.PlayerTransferState;
import com.google.common.collect.ImmutableList;

/* JADX INFO: loaded from: classes6.dex */
public final class DefaultCastPlayerTransferCallback implements CastPlayer.TransferCallback {
    @Override // androidx.media3.cast.CastPlayer.TransferCallback
    public void transferState(Player player, Player player2) {
        PlayerTransferState playerTransferStateFromPlayer = PlayerTransferState.fromPlayer(player);
        ImmutableList<MediaItem> mediaItems = playerTransferStateFromPlayer.getMediaItems();
        ImmutableList.Builder builder = ImmutableList.builder();
        int currentMediaItemIndex = playerTransferStateFromPlayer.getCurrentMediaItemIndex();
        int i = currentMediaItemIndex;
        boolean z = false;
        for (int i2 = 0; i2 < mediaItems.size(); i2++) {
            MediaItem mediaItem = mediaItems.get(i2);
            if (isPlayable(mediaItem)) {
                builder.add(mediaItem);
            } else if (i2 < currentMediaItemIndex) {
                i--;
            } else if (i2 == currentMediaItemIndex) {
                z = true;
            }
        }
        ImmutableList immutableListBuild = builder.build();
        if (immutableListBuild.size() < mediaItems.size()) {
            PlayerTransferState.Builder currentMediaItemIndex2 = playerTransferStateFromPlayer.buildUpon().setMediaItems(immutableListBuild).setCurrentMediaItemIndex(immutableListBuild.isEmpty() ? -1 : Math.min(i, immutableListBuild.size() - 1));
            if (z) {
                currentMediaItemIndex2.setCurrentPosition(0L);
            }
            playerTransferStateFromPlayer = currentMediaItemIndex2.build();
        }
        playerTransferStateFromPlayer.setToPlayer(player2);
    }

    private static boolean isPlayable(MediaItem mediaItem) {
        return (mediaItem.localConfiguration == null || Uri.EMPTY.equals(mediaItem.localConfiguration.uri)) ? false : true;
    }
}
