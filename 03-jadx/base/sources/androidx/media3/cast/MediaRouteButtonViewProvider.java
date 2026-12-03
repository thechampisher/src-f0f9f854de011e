package androidx.media3.cast;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.media3.common.ViewProvider;
import androidx.media3.common.util.BackgroundExecutor;
import androidx.mediarouter.app.MediaRouteButton;
import com.google.common.base.Function;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: loaded from: classes6.dex */
public final class MediaRouteButtonViewProvider implements ViewProvider {
    static /* synthetic */ View lambda$getView$0(MediaRouteButton mediaRouteButton, Void r1) {
        return mediaRouteButton;
    }

    @Override // androidx.media3.common.ViewProvider
    public ListenableFuture<View> getView(ViewGroup viewGroup) {
        Context context = viewGroup.getContext();
        final MediaRouteButton mediaRouteButton = (MediaRouteButton) LayoutInflater.from(context).inflate(R.layout.media_route_button_view, viewGroup, false);
        return Futures.transform(MediaRouteButtonFactory.setUpMediaRouteButton(context, mediaRouteButton), new Function() { // from class: androidx.media3.cast.MediaRouteButtonViewProvider$$ExternalSyntheticLambda0
            @Override // com.google.common.base.Function
            public final Object apply(Object obj) {
                return MediaRouteButtonViewProvider.lambda$getView$0(mediaRouteButton, (Void) obj);
            }
        }, BackgroundExecutor.get());
    }
}
