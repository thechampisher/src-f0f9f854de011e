package androidx.media3.cast;

import android.content.Context;
import android.view.Menu;
import android.view.MenuItem;
import androidx.concurrent.futures.CallbackToFutureAdapter;
import androidx.core.content.ContextCompat;
import androidx.core.view.MenuItemCompat;
import androidx.media3.common.util.BackgroundExecutor;
import androidx.media3.common.util.Consumer;
import androidx.mediarouter.app.MediaRouteActionProvider;
import androidx.mediarouter.app.MediaRouteButton;
import androidx.mediarouter.media.MediaRouteSelector;
import com.google.common.base.Function;
import com.google.common.base.Preconditions;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public final class MediaRouteButtonFactory {
    private static final String MESSAGE_FAILED_TO_GET_SELECTOR = "media route button failed to get the media route selector.";

    static /* synthetic */ MenuItem lambda$setUpMediaRouteButton$0(MenuItem menuItem, Void r1) {
        return menuItem;
    }

    public static ListenableFuture<MenuItem> setUpMediaRouteButton(Context context, Menu menu, int i) {
        CastUtils.verifyMainThread();
        MenuItem menuItemFindItem = menu.findItem(i);
        if (menuItemFindItem == null) {
            throw new IllegalArgumentException("menu doesn't contain a menu item");
        }
        MediaRouteActionProvider mediaRouteActionProvider = (MediaRouteActionProvider) MenuItemCompat.getActionProvider(menuItemFindItem);
        if (mediaRouteActionProvider == null) {
            throw new IllegalArgumentException("menu item doesn't have a MediaRouteActionProvider.");
        }
        return setUpMediaRouteButton(context, menuItemFindItem, mediaRouteActionProvider);
    }

    static ListenableFuture<MenuItem> setUpMediaRouteButton(Context context, final MenuItem menuItem, final MediaRouteActionProvider mediaRouteActionProvider) {
        Objects.requireNonNull(mediaRouteActionProvider);
        return Futures.transform(setUpMediaRouteButton(context, (Consumer<MediaRouteSelector>) new Consumer() { // from class: androidx.media3.cast.MediaRouteButtonFactory$$ExternalSyntheticLambda1
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                mediaRouteActionProvider.setRouteSelector((MediaRouteSelector) obj);
            }
        }), new Function() { // from class: androidx.media3.cast.MediaRouteButtonFactory$$ExternalSyntheticLambda2
            @Override // com.google.common.base.Function
            public final Object apply(Object obj) {
                return MediaRouteButtonFactory.lambda$setUpMediaRouteButton$0(menuItem, (Void) obj);
            }
        }, BackgroundExecutor.get());
    }

    public static ListenableFuture<Void> setUpMediaRouteButton(Context context, final MediaRouteButton mediaRouteButton) {
        CastUtils.verifyMainThread();
        Preconditions.checkNotNull(mediaRouteButton, "media route button can't be null.");
        Objects.requireNonNull(mediaRouteButton);
        return setUpMediaRouteButton(context, (Consumer<MediaRouteSelector>) new Consumer() { // from class: androidx.media3.cast.MediaRouteButtonFactory$$ExternalSyntheticLambda3
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                mediaRouteButton.setRouteSelector((MediaRouteSelector) obj);
            }
        });
    }

    private static ListenableFuture<Void> setUpMediaRouteButton(final Context context, final Consumer<MediaRouteSelector> consumer) {
        final Cast singletonInstance = Cast.getSingletonInstance(context);
        singletonInstance.ensureInitialized(context);
        return CallbackToFutureAdapter.getFuture(new CallbackToFutureAdapter.Resolver() { // from class: androidx.media3.cast.MediaRouteButtonFactory$$ExternalSyntheticLambda0
            @Override // androidx.concurrent.futures.CallbackToFutureAdapter.Resolver
            public final Object attachCompleter(CallbackToFutureAdapter.Completer completer) {
                return MediaRouteButtonFactory.lambda$setUpMediaRouteButton$2(consumer, singletonInstance, context, completer);
            }
        });
    }

    static /* synthetic */ Object lambda$setUpMediaRouteButton$2(final Consumer consumer, final Cast cast, Context context, final CallbackToFutureAdapter.Completer completer) throws Exception {
        final Cast.MediaRouteSelectorListener mediaRouteSelectorListener = new Cast.MediaRouteSelectorListener() { // from class: androidx.media3.cast.MediaRouteButtonFactory.1
            @Override // androidx.media3.cast.Cast.MediaRouteSelectorListener
            void onMediaRouteSelectorChanged(MediaRouteSelector mediaRouteSelector) {
                if (!mediaRouteSelector.isEmpty()) {
                    consumer.accept(mediaRouteSelector);
                    completer.set(null);
                } else {
                    completer.setException(new IllegalStateException(MediaRouteButtonFactory.MESSAGE_FAILED_TO_GET_SELECTOR));
                }
            }
        };
        MediaRouteSelector mediaRouteSelectorRegisterListenerAndGetCurrentSelector = cast.registerListenerAndGetCurrentSelector(mediaRouteSelectorListener);
        if (mediaRouteSelectorRegisterListenerAndGetCurrentSelector != null) {
            if (!mediaRouteSelectorRegisterListenerAndGetCurrentSelector.isEmpty()) {
                consumer.accept(mediaRouteSelectorRegisterListenerAndGetCurrentSelector);
                completer.set(null);
            } else {
                completer.setException(new IllegalStateException(MESSAGE_FAILED_TO_GET_SELECTOR));
            }
        }
        completer.addCancellationListener(new Runnable() { // from class: androidx.media3.cast.MediaRouteButtonFactory$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                cast.unregisterListener(mediaRouteSelectorListener);
            }
        }, ContextCompat.getMainExecutor(context));
        return "MediaRouteButtonFactory.setUpMediaRouteButton";
    }

    private MediaRouteButtonFactory() {
    }
}
