package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewbinding.ViewBinding;
import com.gunes.tv.R;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.views.YouTubePlayerView;

/* JADX INFO: loaded from: classes9.dex */
public final class ViewYoutubePlayerSurfaceBinding implements ViewBinding {
    private final YouTubePlayerView rootView;
    public final YouTubePlayerView youtubePlayerView;

    private ViewYoutubePlayerSurfaceBinding(YouTubePlayerView rootView, YouTubePlayerView youtubePlayerView) {
        this.rootView = rootView;
        this.youtubePlayerView = youtubePlayerView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public YouTubePlayerView getRoot() {
        return this.rootView;
    }

    public static ViewYoutubePlayerSurfaceBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ViewYoutubePlayerSurfaceBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.view_youtube_player_surface, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ViewYoutubePlayerSurfaceBinding bind(View rootView) {
        if (rootView == null) {
            throw new NullPointerException("rootView");
        }
        YouTubePlayerView youTubePlayerView = (YouTubePlayerView) rootView;
        return new ViewYoutubePlayerSurfaceBinding(youTubePlayerView, youTubePlayerView);
    }
}
