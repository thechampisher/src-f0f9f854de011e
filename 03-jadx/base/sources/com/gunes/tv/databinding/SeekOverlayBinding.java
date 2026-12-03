package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class SeekOverlayBinding implements ViewBinding {
    private final FrameLayout rootView;
    public final LinearLayout seekForwardContainer;
    public final ImageView seekForwardIcon;
    public final TextView seekForwardPosition;
    public final TextView seekForwardSeconds;
    public final FrameLayout seekOverlayRoot;
    public final LinearLayout seekRewindContainer;
    public final ImageView seekRewindIcon;
    public final TextView seekRewindPosition;
    public final TextView seekRewindSeconds;
    public final LinearLayout seekThumbnailContainer;
    public final TextView seekThumbnailDelta;
    public final FrameLayout seekThumbnailFrameBox;
    public final ImageView seekThumbnailImage;
    public final ProgressBar seekThumbnailLoading;
    public final LinearLayout seekThumbnailPill;
    public final ImageView seekThumbnailPosterBg;
    public final TextureView seekThumbnailTexture;
    public final TextView seekThumbnailTime;
    public final LinearLayout seekTimelineContainer;
    public final TextView seekTimelineCurrentTime;
    public final TextView seekTimelineDurationTime;
    public final View seekTimelinePlayedBar;
    public final View seekTimelineTargetBar;
    public final View seekTimelineThumb;
    public final FrameLayout seekTimelineTrackContainer;
    public final ImageView seekTotalIcon;
    public final LinearLayout seekTotalInfo;
    public final TextView seekTotalText;

    private SeekOverlayBinding(FrameLayout rootView, LinearLayout seekForwardContainer, ImageView seekForwardIcon, TextView seekForwardPosition, TextView seekForwardSeconds, FrameLayout seekOverlayRoot, LinearLayout seekRewindContainer, ImageView seekRewindIcon, TextView seekRewindPosition, TextView seekRewindSeconds, LinearLayout seekThumbnailContainer, TextView seekThumbnailDelta, FrameLayout seekThumbnailFrameBox, ImageView seekThumbnailImage, ProgressBar seekThumbnailLoading, LinearLayout seekThumbnailPill, ImageView seekThumbnailPosterBg, TextureView seekThumbnailTexture, TextView seekThumbnailTime, LinearLayout seekTimelineContainer, TextView seekTimelineCurrentTime, TextView seekTimelineDurationTime, View seekTimelinePlayedBar, View seekTimelineTargetBar, View seekTimelineThumb, FrameLayout seekTimelineTrackContainer, ImageView seekTotalIcon, LinearLayout seekTotalInfo, TextView seekTotalText) {
        this.rootView = rootView;
        this.seekForwardContainer = seekForwardContainer;
        this.seekForwardIcon = seekForwardIcon;
        this.seekForwardPosition = seekForwardPosition;
        this.seekForwardSeconds = seekForwardSeconds;
        this.seekOverlayRoot = seekOverlayRoot;
        this.seekRewindContainer = seekRewindContainer;
        this.seekRewindIcon = seekRewindIcon;
        this.seekRewindPosition = seekRewindPosition;
        this.seekRewindSeconds = seekRewindSeconds;
        this.seekThumbnailContainer = seekThumbnailContainer;
        this.seekThumbnailDelta = seekThumbnailDelta;
        this.seekThumbnailFrameBox = seekThumbnailFrameBox;
        this.seekThumbnailImage = seekThumbnailImage;
        this.seekThumbnailLoading = seekThumbnailLoading;
        this.seekThumbnailPill = seekThumbnailPill;
        this.seekThumbnailPosterBg = seekThumbnailPosterBg;
        this.seekThumbnailTexture = seekThumbnailTexture;
        this.seekThumbnailTime = seekThumbnailTime;
        this.seekTimelineContainer = seekTimelineContainer;
        this.seekTimelineCurrentTime = seekTimelineCurrentTime;
        this.seekTimelineDurationTime = seekTimelineDurationTime;
        this.seekTimelinePlayedBar = seekTimelinePlayedBar;
        this.seekTimelineTargetBar = seekTimelineTargetBar;
        this.seekTimelineThumb = seekTimelineThumb;
        this.seekTimelineTrackContainer = seekTimelineTrackContainer;
        this.seekTotalIcon = seekTotalIcon;
        this.seekTotalInfo = seekTotalInfo;
        this.seekTotalText = seekTotalText;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static SeekOverlayBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static SeekOverlayBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.seek_overlay, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static SeekOverlayBinding bind(View rootView) {
        View viewFindChildViewById;
        View viewFindChildViewById2;
        View viewFindChildViewById3;
        int i = R.id.seek_forward_container;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
        if (linearLayout != null) {
            i = R.id.seek_forward_icon;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.seek_forward_position;
                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView != null) {
                    i = R.id.seek_forward_seconds;
                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView2 != null) {
                        FrameLayout frameLayout = (FrameLayout) rootView;
                        i = R.id.seek_rewind_container;
                        LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                        if (linearLayout2 != null) {
                            i = R.id.seek_rewind_icon;
                            ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                            if (imageView2 != null) {
                                i = R.id.seek_rewind_position;
                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView3 != null) {
                                    i = R.id.seek_rewind_seconds;
                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView4 != null) {
                                        i = R.id.seek_thumbnail_container;
                                        LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                        if (linearLayout3 != null) {
                                            i = R.id.seek_thumbnail_delta;
                                            TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView5 != null) {
                                                i = R.id.seek_thumbnail_frame_box;
                                                FrameLayout frameLayout2 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                if (frameLayout2 != null) {
                                                    i = R.id.seek_thumbnail_image;
                                                    ImageView imageView3 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageView3 != null) {
                                                        i = R.id.seek_thumbnail_loading;
                                                        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                        if (progressBar != null) {
                                                            i = R.id.seek_thumbnail_pill;
                                                            LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                            if (linearLayout4 != null) {
                                                                i = R.id.seek_thumbnail_poster_bg;
                                                                ImageView imageView4 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                if (imageView4 != null) {
                                                                    i = R.id.seek_thumbnail_texture;
                                                                    TextureView textureView = (TextureView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (textureView != null) {
                                                                        i = R.id.seek_thumbnail_time;
                                                                        TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (textView6 != null) {
                                                                            i = R.id.seek_timeline_container;
                                                                            LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                            if (linearLayout5 != null) {
                                                                                i = R.id.seek_timeline_current_time;
                                                                                TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView7 != null) {
                                                                                    i = R.id.seek_timeline_duration_time;
                                                                                    TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView8 != null && (viewFindChildViewById = ViewBindings.findChildViewById(rootView, (i = R.id.seek_timeline_played_bar))) != null && (viewFindChildViewById2 = ViewBindings.findChildViewById(rootView, (i = R.id.seek_timeline_target_bar))) != null && (viewFindChildViewById3 = ViewBindings.findChildViewById(rootView, (i = R.id.seek_timeline_thumb))) != null) {
                                                                                        i = R.id.seek_timeline_track_container;
                                                                                        FrameLayout frameLayout3 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (frameLayout3 != null) {
                                                                                            i = R.id.seek_total_icon;
                                                                                            ImageView imageView5 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (imageView5 != null) {
                                                                                                i = R.id.seek_total_info;
                                                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (linearLayout6 != null) {
                                                                                                    i = R.id.seek_total_text;
                                                                                                    TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (textView9 != null) {
                                                                                                        return new SeekOverlayBinding(frameLayout, linearLayout, imageView, textView, textView2, frameLayout, linearLayout2, imageView2, textView3, textView4, linearLayout3, textView5, frameLayout2, imageView3, progressBar, linearLayout4, imageView4, textureView, textView6, linearLayout5, textView7, textView8, viewFindChildViewById, viewFindChildViewById2, viewFindChildViewById3, frameLayout3, imageView5, linearLayout6, textView9);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
