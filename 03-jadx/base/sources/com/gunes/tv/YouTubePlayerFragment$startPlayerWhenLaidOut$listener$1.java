package com.gunes.tv;

import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubePlayerFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016¨\u0006\u0004"}, d2 = {"com/gunes/tv/YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1", "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;", "onGlobalLayout", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1 implements ViewTreeObserver.OnGlobalLayoutListener {
    final /* synthetic */ String $videoId;
    final /* synthetic */ YouTubePlayerFragment this$0;

    YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1(YouTubePlayerFragment youTubePlayerFragment, String str) {
        this.this$0 = youTubePlayerFragment;
        this.$videoId = str;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        if (this.this$0.isAdded()) {
            FrameLayout frameLayout = this.this$0.rootContainer;
            FrameLayout frameLayout2 = null;
            if (frameLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                frameLayout = null;
            }
            if (frameLayout.getWidth() > 0) {
                FrameLayout frameLayout3 = this.this$0.rootContainer;
                if (frameLayout3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                    frameLayout3 = null;
                }
                if (frameLayout3.getHeight() > 0) {
                    FrameLayout frameLayout4 = this.this$0.rootContainer;
                    if (frameLayout4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                        frameLayout4 = null;
                    }
                    if (frameLayout4.getViewTreeObserver().isAlive()) {
                        FrameLayout frameLayout5 = this.this$0.rootContainer;
                        if (frameLayout5 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                            frameLayout5 = null;
                        }
                        frameLayout5.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    }
                    this.this$0.pendingInitLayoutListener = null;
                    this.this$0.applyNativeViewportQuality();
                    FrameLayout frameLayout6 = this.this$0.rootContainer;
                    if (frameLayout6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("rootContainer");
                    } else {
                        frameLayout2 = frameLayout6;
                    }
                    final YouTubePlayerFragment youTubePlayerFragment = this.this$0;
                    final String str = this.$videoId;
                    frameLayout2.post(new Runnable() { // from class: com.gunes.tv.YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            YouTubePlayerFragment$startPlayerWhenLaidOut$listener$1.onGlobalLayout$lambda$0(youTubePlayerFragment, str);
                        }
                    });
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onGlobalLayout$lambda$0(YouTubePlayerFragment youTubePlayerFragment, String str) {
        if (!youTubePlayerFragment.isAdded() || youTubePlayerFragment.isDirectEmbedReady || youTubePlayerFragment.isIframeInitialized) {
            return;
        }
        String str2 = youTubePlayerFragment.youtubeVideoId;
        if (str2 != null) {
            str = str2;
        }
        YouTubePlayerFragment.startDirectEmbedPlayer$default(youTubePlayerFragment, str, null, 2, null);
    }
}
