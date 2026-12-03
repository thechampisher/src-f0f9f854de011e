package androidx.media3.session;

import android.app.NotificationManager;
import android.content.ComponentName;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import com.google.common.base.Function;
import com.google.common.base.Predicate;
import com.google.common.base.Predicates;
import com.google.common.base.Supplier;
import com.google.common.base.Suppliers;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.Iterables;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.MoreExecutors;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public final class MediaSessionManager {
    private static final String TAG = "MediaSessionManager";
    private static final Map<OnActiveSessionsChangedListener, ListenerWrapper> listenersMap = new HashMap();
    private static final Supplier<Method> GET_ACTIVE_SESSIONS_FOR_PACKAGE_METHOD_SUPPLIER = Suppliers.memoize(new Supplier<Method>() { // from class: androidx.media3.session.MediaSessionManager.1
        @Override // com.google.common.base.Supplier
        public Method get() {
            if (Build.VERSION.SDK_INT < 37) {
                return null;
            }
            try {
                return android.media.session.MediaSessionManager.class.getMethod("getActiveSessionsForPackage", String.class, ComponentName.class);
            } catch (ReflectiveOperationException e) {
                Log.w(MediaSessionManager.TAG, "Failed to resolve getActiveSessionsForPackage method", e);
                return null;
            }
        }
    });
    private static final Supplier<Method> ADD_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER = Suppliers.memoize(new Supplier<Method>() { // from class: androidx.media3.session.MediaSessionManager.2
        @Override // com.google.common.base.Supplier
        public Method get() {
            if (Build.VERSION.SDK_INT < 37) {
                return null;
            }
            try {
                return android.media.session.MediaSessionManager.class.getMethod("addOnActiveSessionsForPackageChangedListener", String.class, Executor.class, android.media.session.MediaSessionManager.OnActiveSessionsChangedListener.class);
            } catch (ReflectiveOperationException e) {
                Log.w(MediaSessionManager.TAG, "Failed to resolve addOnActiveSessionsForPackageChangedListener method", e);
                return null;
            }
        }
    });
    private static final Supplier<Method> REMOVE_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER = Suppliers.memoize(new Supplier<Method>() { // from class: androidx.media3.session.MediaSessionManager.3
        @Override // com.google.common.base.Supplier
        public Method get() {
            if (Build.VERSION.SDK_INT < 37) {
                return null;
            }
            try {
                return android.media.session.MediaSessionManager.class.getMethod("removeOnActiveSessionsForPackageChangedListener", android.media.session.MediaSessionManager.OnActiveSessionsChangedListener.class);
            } catch (ReflectiveOperationException e) {
                Log.w(MediaSessionManager.TAG, "Failed to resolve removeOnActiveSessionsForPackageChangedListener method", e);
                return null;
            }
        }
    });

    public interface OnActiveSessionsChangedListener {
        void onActiveSessionsChanged(List<SessionToken> list);
    }

    private MediaSessionManager() {
    }

    public static ListenableFuture<List<SessionToken>> getActiveSessions(Context context, String str, ComponentName componentName) {
        ListenableFuture<List<SessionToken>> activeSessionsForPackageReflection;
        Context applicationContext = context.getApplicationContext();
        android.media.session.MediaSessionManager mediaSessionManager = (android.media.session.MediaSessionManager) applicationContext.getSystemService(android.media.session.MediaSessionManager.class);
        boolean z = true;
        boolean z2 = str != null && str.equals(applicationContext.getPackageName());
        if (!hasMediaContentControlPermission(applicationContext) && !hasEnabledNotificationListener(applicationContext, componentName)) {
            z = false;
        }
        if (!z2 && !z) {
            throw new SecurityException("Requires MEDIA_CONTENT_CONTROL or enabled notification listener");
        }
        if (Build.VERSION.SDK_INT < 37 && z2 && !z) {
            return Futures.immediateFuture(ImmutableList.of());
        }
        if (str != null && (activeSessionsForPackageReflection = getActiveSessionsForPackageReflection(applicationContext, mediaSessionManager, str, componentName)) != null) {
            return activeSessionsForPackageReflection;
        }
        List<android.media.session.MediaController> activeSessions = mediaSessionManager.getActiveSessions(componentName);
        if (str != null) {
            activeSessions = filterControllersByPackage(activeSessions, str);
        }
        return convertControllersToTokens(applicationContext, activeSessions);
    }

    public static void addOnActiveSessionsChangedListener(Context context, final String str, final OnActiveSessionsChangedListener onActiveSessionsChangedListener, final Executor executor, ComponentName componentName) {
        final Context applicationContext = context.getApplicationContext();
        boolean z = true;
        boolean z2 = str != null && str.equals(applicationContext.getPackageName());
        boolean z3 = hasMediaContentControlPermission(applicationContext) || hasEnabledNotificationListener(applicationContext, componentName);
        if (!z2 && !z3) {
            throw new SecurityException("Requires MEDIA_CONTENT_CONTROL or enabled notification listener");
        }
        if (Build.VERSION.SDK_INT >= 37 || !z2 || z3) {
            android.media.session.MediaSessionManager mediaSessionManager = (android.media.session.MediaSessionManager) applicationContext.getSystemService(android.media.session.MediaSessionManager.class);
            android.media.session.MediaSessionManager.OnActiveSessionsChangedListener onActiveSessionsChangedListener2 = new android.media.session.MediaSessionManager.OnActiveSessionsChangedListener() { // from class: androidx.media3.session.MediaSessionManager$$ExternalSyntheticLambda4
                @Override // android.media.session.MediaSessionManager.OnActiveSessionsChangedListener
                public final void onActiveSessionsChanged(List list) {
                    MediaSessionManager.lambda$addOnActiveSessionsChangedListener$0(str, applicationContext, onActiveSessionsChangedListener, executor, list);
                }
            };
            Map<OnActiveSessionsChangedListener, ListenerWrapper> map = listenersMap;
            synchronized (map) {
                if (map.containsKey(onActiveSessionsChangedListener)) {
                    return;
                }
                if (str == null || !tryAddOnActiveSessionsForPackageChangedListenerReflection(mediaSessionManager, str, onActiveSessionsChangedListener2, executor)) {
                    z = false;
                }
                map.put(onActiveSessionsChangedListener, new ListenerWrapper(onActiveSessionsChangedListener2, z));
                if (!z) {
                    mediaSessionManager.addOnActiveSessionsChangedListener(onActiveSessionsChangedListener2, componentName, new Handler(Looper.getMainLooper()));
                }
            }
        }
    }

    static /* synthetic */ void lambda$addOnActiveSessionsChangedListener$0(String str, Context context, final OnActiveSessionsChangedListener onActiveSessionsChangedListener, Executor executor, List list) {
        if (list == null) {
            return;
        }
        if (str != null) {
            list = filterControllersByPackage(list, str);
        }
        Futures.addCallback(convertControllersToTokens(context, list), new FutureCallback<List<SessionToken>>() { // from class: androidx.media3.session.MediaSessionManager.4
            @Override // com.google.common.util.concurrent.FutureCallback
            public void onSuccess(List<SessionToken> list2) {
                onActiveSessionsChangedListener.onActiveSessionsChanged(list2);
            }

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onFailure(Throwable th) {
                Log.e(MediaSessionManager.TAG, "Failed to create session tokens", th);
            }
        }, executor);
    }

    public static void removeOnActiveSessionsChangedListener(Context context, OnActiveSessionsChangedListener onActiveSessionsChangedListener) {
        ListenerWrapper listenerWrapperRemove;
        android.media.session.MediaSessionManager mediaSessionManager = (android.media.session.MediaSessionManager) context.getApplicationContext().getSystemService(android.media.session.MediaSessionManager.class);
        Map<OnActiveSessionsChangedListener, ListenerWrapper> map = listenersMap;
        synchronized (map) {
            listenerWrapperRemove = map.remove(onActiveSessionsChangedListener);
        }
        if (listenerWrapperRemove != null) {
            if (listenerWrapperRemove.isPackageSpecific) {
                tryRemoveOnActiveSessionsForPackageChangedListenerReflection(mediaSessionManager, listenerWrapperRemove.platformListener);
            } else {
                mediaSessionManager.removeOnActiveSessionsChangedListener(listenerWrapperRemove.platformListener);
            }
        }
    }

    public static ListenableFuture<SessionToken> getMediaKeyEventSession(Context context) {
        if (Build.VERSION.SDK_INT < 33) {
            return Futures.immediateFuture(null);
        }
        Context applicationContext = context.getApplicationContext();
        android.media.session.MediaSession.Token mediaKeyEventSession = ((android.media.session.MediaSessionManager) applicationContext.getSystemService(android.media.session.MediaSessionManager.class)).getMediaKeyEventSession();
        if (mediaKeyEventSession == null) {
            return Futures.immediateFuture(null);
        }
        return SessionToken.createSessionToken(applicationContext, mediaKeyEventSession);
    }

    private static ListenableFuture<List<SessionToken>> convertControllersToTokens(Context context, List<android.media.session.MediaController> list) {
        ImmutableList.Builder builderBuilderWithExpectedSize = ImmutableList.builderWithExpectedSize(list.size());
        for (int i = 0; i < list.size(); i++) {
            builderBuilderWithExpectedSize.add(SessionToken.createSessionToken(context, list.get(i).getSessionToken()));
        }
        return convertFuturesToTokens(builderBuilderWithExpectedSize.build());
    }

    private static ListenableFuture<List<SessionToken>> convertFuturesToTokens(List<ListenableFuture<SessionToken>> list) {
        return Futures.transform(Futures.successfulAsList(list), new Function() { // from class: androidx.media3.session.MediaSessionManager$$ExternalSyntheticLambda3
            @Override // com.google.common.base.Function
            public final Object apply(Object obj) {
                return ImmutableList.copyOf(Iterables.filter((List) obj, Predicates.notNull()));
            }
        }, MoreExecutors.directExecutor());
    }

    private static boolean hasMediaContentControlPermission(Context context) {
        return context.checkSelfPermission("android.permission.MEDIA_CONTENT_CONTROL") == 0;
    }

    private static boolean hasEnabledNotificationListener(Context context, ComponentName componentName) {
        if (componentName == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 27) {
            return ((NotificationManager) context.getSystemService(NotificationManager.class)).isNotificationListenerAccessGranted(componentName);
        }
        String string = Settings.Secure.getString(context.getContentResolver(), "enabled_notification_listeners");
        if (string != null) {
            for (String str : Util.split(string, ":")) {
                if (str.equals(componentName.flattenToString())) {
                    return true;
                }
            }
        }
        return false;
    }

    private static ListenableFuture<List<SessionToken>> getActiveSessionsForPackageReflection(Context context, android.media.session.MediaSessionManager mediaSessionManager, String str, ComponentName componentName) {
        Method method = GET_ACTIVE_SESSIONS_FOR_PACKAGE_METHOD_SUPPLIER.get();
        if (method == null) {
            return null;
        }
        try {
            List list = (List) method.invoke(mediaSessionManager, str, componentName);
            if (list == null) {
                return null;
            }
            ArrayList arrayList = new ArrayList(list.size());
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(SessionToken.createSessionToken(context, (android.media.session.MediaSession.Token) it.next()));
            }
            return convertFuturesToTokens(arrayList);
        } catch (ReflectiveOperationException e) {
            Log.w(TAG, "Failed to call getActiveSessionsForPackage via reflection", e);
            return null;
        }
    }

    private static boolean tryAddOnActiveSessionsForPackageChangedListenerReflection(android.media.session.MediaSessionManager mediaSessionManager, String str, android.media.session.MediaSessionManager.OnActiveSessionsChangedListener onActiveSessionsChangedListener, Executor executor) {
        Method method = ADD_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER.get();
        if (method == null) {
            return false;
        }
        try {
            method.invoke(mediaSessionManager, str, executor, onActiveSessionsChangedListener);
            return true;
        } catch (ReflectiveOperationException e) {
            Log.w(TAG, "Failed to call addOnActiveSessionsForPackageChangedListener via reflection", e);
            return false;
        }
    }

    private static boolean tryRemoveOnActiveSessionsForPackageChangedListenerReflection(android.media.session.MediaSessionManager mediaSessionManager, android.media.session.MediaSessionManager.OnActiveSessionsChangedListener onActiveSessionsChangedListener) {
        Method method = REMOVE_ON_ACTIVE_SESSIONS_FOR_PACKAGE_CHANGED_LISTENER_METHOD_SUPPLIER.get();
        if (method == null) {
            return false;
        }
        try {
            method.invoke(mediaSessionManager, onActiveSessionsChangedListener);
            return true;
        } catch (ReflectiveOperationException e) {
            Log.w(TAG, "Failed to call removeOnActiveSessionsForPackageChangedListener via reflection", e);
            return false;
        }
    }

    private static ImmutableList<android.media.session.MediaController> filterControllersByPackage(List<android.media.session.MediaController> list, final String str) {
        return ImmutableList.copyOf(Iterables.filter(list, new Predicate() { // from class: androidx.media3.session.MediaSessionManager$$ExternalSyntheticLambda2
            @Override // com.google.common.base.Predicate
            public final boolean apply(Object obj) {
                return ((android.media.session.MediaController) obj).getPackageName().equals(str);
            }
        }));
    }

    private static final class ListenerWrapper {
        private final boolean isPackageSpecific;
        private final android.media.session.MediaSessionManager.OnActiveSessionsChangedListener platformListener;

        private ListenerWrapper(android.media.session.MediaSessionManager.OnActiveSessionsChangedListener onActiveSessionsChangedListener, boolean z) {
            this.platformListener = onActiveSessionsChangedListener;
            this.isPackageSpecific = z;
        }
    }
}
