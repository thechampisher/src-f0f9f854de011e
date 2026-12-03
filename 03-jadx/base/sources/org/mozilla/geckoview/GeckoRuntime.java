package org.mozilla.geckoview;

import android.app.ActivityManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.Process;
import android.provider.Settings;
import android.text.format.DateFormat;
import android.util.Log;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.OnLifecycleEvent;
import androidx.lifecycle.ProcessLifecycleOwner;
import com.google.android.gms.common.internal.ImagesContract;
import java.io.File;
import java.io.FileNotFoundException;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.List;
import java.util.Map;
import org.mozilla.gecko.Clipboard;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.GeckoNetworkManager;
import org.mozilla.gecko.GeckoScreenChangeListener;
import org.mozilla.gecko.GeckoScreenOrientation;
import org.mozilla.gecko.GeckoSystemStateListener;
import org.mozilla.gecko.GeckoThread;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.process.MemoryController;
import org.mozilla.gecko.util.BundleEventListener;
import org.mozilla.gecko.util.DebugConfig;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public final class GeckoRuntime implements Parcelable {
    public static final String ACTION_CRASHED = "org.mozilla.gecko.ACTION_CRASHED";
    private static final String CONFIG_FILE_PATH_TEMPLATE = "/data/local/tmp/%s-geckoview-config.yaml";
    public static final String CRASHED_PROCESS_TYPE_BACKGROUND_CHILD = "BACKGROUND_CHILD";
    public static final String CRASHED_PROCESS_TYPE_FOREGROUND_CHILD = "FOREGROUND_CHILD";
    public static final String CRASHED_PROCESS_TYPE_MAIN = "MAIN";
    public static final Parcelable.Creator<GeckoRuntime> CREATOR = new Parcelable.Creator<GeckoRuntime>() { // from class: org.mozilla.geckoview.GeckoRuntime.2
        @Override // android.os.Parcelable.Creator
        public GeckoRuntime createFromParcel(Parcel parcel) {
            GeckoRuntime geckoRuntime = new GeckoRuntime();
            geckoRuntime.readFromParcel(parcel);
            return geckoRuntime;
        }

        @Override // android.os.Parcelable.Creator
        public GeckoRuntime[] newArray(int i) {
            return new GeckoRuntime[i];
        }
    };
    private static final boolean DEBUG = false;
    public static final String EXTRA_CRASH_PROCESS_TYPE = "processType";
    public static final String EXTRA_CRASH_REMOTE_TYPE = "remoteType";
    public static final String EXTRA_EXTRAS_PATH = "extrasPath";
    public static final String EXTRA_MINIDUMP_PATH = "minidumpPath";
    private static final String LOGTAG = "GeckoRuntime";
    private static GeckoRuntime sDefaultRuntime;
    private static GeckoRuntime sRuntime;
    private ActivityDelegate mActivityDelegate;
    private final Autocomplete.StorageProxy mAutocompleteStorageProxy;
    private final ContentBlockingController mContentBlockingController;
    private Delegate mDelegate;
    private final BundleEventListener mEventListener;
    private final MemoryController mMemoryController;
    private WebNotificationDelegate mNotificationDelegate;
    private OrientationController mOrientationController;
    private final ProfilerController mProfilerController;
    private WebPushController mPushController;
    private final GeckoScreenChangeListener mScreenChangeListener;
    private ServiceWorkerDelegate mServiceWorkerDelegate;
    private GeckoRuntimeSettings mSettings;
    private StorageController mStorageController;
    private final WebExtensionController mWebExtensionController;

    public interface ActivityDelegate {
        GeckoResult<Intent> onStartActivityForResult(PendingIntent pendingIntent);
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface CrashedProcessType {
    }

    public interface Delegate {
        void onShutdown();
    }

    public interface ServiceWorkerDelegate {
        GeckoResult<GeckoSession> onOpenWindow(String str);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class LifecycleListener implements LifecycleObserver {
        private boolean mPaused = false;

        public LifecycleListener() {
        }

        @OnLifecycleEvent(Lifecycle.Event.ON_CREATE)
        void onCreate() {
            Log.d(GeckoRuntime.LOGTAG, "Lifecycle: onCreate");
        }

        @OnLifecycleEvent(Lifecycle.Event.ON_START)
        void onStart() {
            Log.d(GeckoRuntime.LOGTAG, "Lifecycle: onStart");
        }

        @OnLifecycleEvent(Lifecycle.Event.ON_RESUME)
        void onResume() throws Throwable {
            Log.d(GeckoRuntime.LOGTAG, "Lifecycle: onResume");
            if (this.mPaused) {
                GeckoThread.onResume();
            } else {
                EventDispatcher.getInstance().dispatch("GeckoView:InitialForeground", null);
            }
            this.mPaused = false;
            GeckoAppShell.resumeLocation();
            GeckoNetworkManager.getInstance().start(GeckoAppShell.getApplicationContext());
            GeckoAppShell.setIs24HourFormat(Boolean.valueOf(DateFormat.is24HourFormat(GeckoAppShell.getApplicationContext())));
            ThreadUtils.sGeckoHandler.post(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    Clipboard.updateSequenceNumber(GeckoAppShell.getApplicationContext());
                }
            });
        }

        @OnLifecycleEvent(Lifecycle.Event.ON_PAUSE)
        void onPause() {
            Log.d(GeckoRuntime.LOGTAG, "Lifecycle: onPause");
            this.mPaused = true;
            GeckoAppShell.pauseLocation();
            GeckoNetworkManager.getInstance().stop();
            GeckoThread.onPause();
            Clipboard.onPause();
        }
    }

    public static synchronized GeckoRuntime getDefault(Context context) {
        ThreadUtils.assertOnUiThread();
        if (sDefaultRuntime == null) {
            GeckoRuntime geckoRuntime = new GeckoRuntime();
            sDefaultRuntime = geckoRuntime;
            geckoRuntime.attachTo(context);
            sDefaultRuntime.init(context, new GeckoRuntimeSettings());
        }
        return sDefaultRuntime;
    }

    private GeckoRuntime() {
        this.mMemoryController = new MemoryController();
        this.mEventListener = new AnonymousClass1();
        this.mWebExtensionController = new WebExtensionController(this);
        this.mContentBlockingController = new ContentBlockingController();
        this.mAutocompleteStorageProxy = new Autocomplete.StorageProxy();
        this.mProfilerController = new ProfilerController();
        this.mScreenChangeListener = new GeckoScreenChangeListener();
        if (sRuntime != null) {
            throw new IllegalStateException("Only one GeckoRuntime instance is allowed");
        }
        sRuntime = this;
    }

    @WrapForJNI
    static GeckoRuntime getInstance() {
        return sRuntime;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static GeckoResult<GeckoSession> serviceWorkerOpenWindow(String str) {
        GeckoRuntime geckoRuntime = sRuntime;
        if (geckoRuntime != null && geckoRuntime.mServiceWorkerDelegate != null) {
            ThreadUtils.assertOnUiThread();
            return sRuntime.mServiceWorkerDelegate.onOpenWindow(str);
        }
        return GeckoResult.fromException(new RuntimeException("No available Service Worker delegate."));
    }

    public void attachTo(Context context) {
        ThreadUtils.assertOnUiThread();
        Context applicationContext = context.getApplicationContext();
        if (applicationContext.equals(GeckoAppShell.getApplicationContext())) {
            return;
        }
        GeckoAppShell.setApplicationContext(applicationContext);
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoRuntime$1, reason: invalid class name */
    class AnonymousClass1 implements BundleEventListener {
        AnonymousClass1() {
        }

        @Override // org.mozilla.gecko.util.BundleEventListener
        public void handleMessage(String str, GeckoBundle geckoBundle, final EventCallback eventCallback) {
            Class<? extends Service> cls = GeckoRuntime.this.getSettings().mCrashHandler;
            if ("Gecko:Exited".equals(str) && GeckoRuntime.this.mDelegate != null) {
                GeckoRuntime.this.mDelegate.onShutdown();
                EventDispatcher.getInstance().unregisterUiThreadListener(GeckoRuntime.this.mEventListener, "Gecko:Exited");
                return;
            }
            if ("GeckoView:Test:NewTab".equals(str)) {
                GeckoRuntime.serviceWorkerOpenWindow(geckoBundle.getString(ImagesContract.URL, "about:blank")).then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.GeckoRuntime$1$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                    public final GeckoResult onValue(Object obj) {
                        return GeckoRuntime.AnonymousClass1.lambda$handleMessage$0(eventCallback, (GeckoSession) obj);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoRuntime$1$$ExternalSyntheticLambda1
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoRuntime.AnonymousClass1.lambda$handleMessage$1(eventCallback, th);
                    }
                });
                return;
            }
            if ("GeckoView:ChildCrashReport".equals(str) && cls != null) {
                Context applicationContext = GeckoAppShell.getApplicationContext();
                Intent intent = new Intent(GeckoRuntime.ACTION_CRASHED, null, applicationContext, cls);
                intent.putExtra(GeckoRuntime.EXTRA_MINIDUMP_PATH, geckoBundle.getString(GeckoRuntime.EXTRA_MINIDUMP_PATH));
                intent.putExtra(GeckoRuntime.EXTRA_EXTRAS_PATH, geckoBundle.getString(GeckoRuntime.EXTRA_EXTRAS_PATH));
                intent.putExtra(GeckoRuntime.EXTRA_CRASH_PROCESS_TYPE, geckoBundle.getString(GeckoRuntime.EXTRA_CRASH_PROCESS_TYPE));
                intent.putExtra(GeckoRuntime.EXTRA_CRASH_REMOTE_TYPE, geckoBundle.getString(GeckoRuntime.EXTRA_CRASH_REMOTE_TYPE));
                if (Build.VERSION.SDK_INT >= 26) {
                    applicationContext.startForegroundService(intent);
                    return;
                } else {
                    applicationContext.startService(intent);
                    return;
                }
            }
            if ("GeckoView:ServiceWorkerOpenWindow".equals(str)) {
                GeckoRuntime.serviceWorkerOpenWindow(geckoBundle.getString(ImagesContract.URL, "about:blank")).then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.GeckoRuntime$1$$ExternalSyntheticLambda2
                    @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                    public final GeckoResult onValue(Object obj) {
                        return GeckoRuntime.AnonymousClass1.lambda$handleMessage$2(eventCallback, (GeckoSession) obj);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoRuntime$1$$ExternalSyntheticLambda3
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoRuntime.AnonymousClass1.lambda$handleMessage$3(eventCallback, th);
                    }
                });
            }
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$0(EventCallback eventCallback, GeckoSession geckoSession) throws Throwable {
            if (geckoSession == null) {
                eventCallback.sendSuccess(null);
                return null;
            }
            if (!geckoSession.isOpen()) {
                geckoSession.open(GeckoRuntime.sRuntime);
            }
            eventCallback.sendSuccess(geckoSession.getId());
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$1(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError(th + " Could not open tab.");
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$2(EventCallback eventCallback, GeckoSession geckoSession) throws Throwable {
            if (geckoSession == null) {
                eventCallback.sendSuccess(null);
                return null;
            }
            boolean zIsOpen = geckoSession.isOpen();
            if (!zIsOpen) {
                geckoSession.open(GeckoRuntime.sRuntime);
            }
            GeckoBundle geckoBundle = new GeckoBundle();
            geckoBundle.putBoolean("isOpen", zIsOpen);
            geckoBundle.putString("sessionId", geckoSession.getId());
            eventCallback.sendSuccess(geckoBundle);
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$3(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError(th + " Could not open tab.");
            return null;
        }
    }

    private static String getProcessName(Context context) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses();
        if (runningAppProcesses == null) {
            return null;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if (runningAppProcessInfo.pid == Process.myPid()) {
                return runningAppProcessInfo.processName;
            }
        }
        return null;
    }

    boolean init(Context context, GeckoRuntimeSettings geckoRuntimeSettings) {
        int i = geckoRuntimeSettings.getPauseForDebuggerEnabled() ? 3 : 2;
        Class<? extends Service> crashHandler = geckoRuntimeSettings.getCrashHandler();
        if (crashHandler != null) {
            try {
                if (context.getPackageManager().getServiceInfo(new ComponentName(context, crashHandler), 0).processName.equals(getProcessName(context))) {
                    throw new IllegalArgumentException("Crash handler service must run in a separate process");
                }
                EventDispatcher.getInstance().registerUiThreadListener(this.mEventListener, "GeckoView:ChildCrashReport");
                i |= 4;
            } catch (PackageManager.NameNotFoundException unused) {
                throw new IllegalArgumentException("Crash handler must be registered as a service");
            }
        }
        GeckoAppShell.useMaxScreenDepth(geckoRuntimeSettings.getUseMaxScreenDepth());
        GeckoAppShell.setDisplayDensityOverride(geckoRuntimeSettings.getDisplayDensityOverride());
        GeckoAppShell.setDisplayDpiOverride(geckoRuntimeSettings.getDisplayDpiOverride());
        GeckoAppShell.setScreenSizeOverride(geckoRuntimeSettings.getScreenSizeOverride());
        GeckoAppShell.setCrashHandlerService(geckoRuntimeSettings.getCrashHandler());
        GeckoFontScaleListener.getInstance().attachToContext(context, geckoRuntimeSettings);
        Bundle extras = geckoRuntimeSettings.getExtras();
        String[] arguments = geckoRuntimeSettings.getArguments();
        Map<String, Object> prefsMap = geckoRuntimeSettings.getPrefsMap();
        String configFilePath = geckoRuntimeSettings.getConfigFilePath();
        if (configFilePath == null && (isApplicationDebuggable(context) || isApplicationCurrentDebugApp(context))) {
            configFilePath = String.format(CONFIG_FILE_PATH_TEMPLATE, context.getApplicationInfo().packageName);
        }
        if (configFilePath != null && !configFilePath.isEmpty()) {
            try {
                DebugConfig debugConfigFromFile = DebugConfig.fromFile(new File(configFilePath));
                Log.i(LOGTAG, "Adding debug configuration from: " + configFilePath);
                prefsMap = debugConfigFromFile.mergeIntoPrefs(prefsMap);
                arguments = debugConfigFromFile.mergeIntoArgs(arguments);
                extras = debugConfigFromFile.mergeIntoExtras(extras);
            } catch (FileNotFoundException unused2) {
            } catch (DebugConfig.ConfigException e) {
                Log.w(LOGTAG, "Failed to add debug configuration from: " + configFilePath, e);
            }
        }
        GeckoThread.InitInfo initInfoBuild = GeckoThread.InitInfo.builder().args(arguments).extras(extras).flags(i).prefs(prefsMap).outFilePath(extras != null ? extras.getString("out_file") : null).build();
        if (initInfoBuild.xpcshell && !"org.mozilla.geckoview.test_runner".equals(context.getApplicationContext().getPackageName())) {
            throw new IllegalArgumentException("Only the test app can run -xpcshell.");
        }
        if (initInfoBuild.xpcshell) {
            geckoRuntimeSettings.setProcessCount(40);
        }
        if (!GeckoThread.init(initInfoBuild)) {
            Log.w(LOGTAG, "init failed (could not initiate GeckoThread)");
            return false;
        }
        if (!GeckoThread.launch()) {
            Log.w(LOGTAG, "init failed (GeckoThread already launched)");
            return false;
        }
        this.mSettings = geckoRuntimeSettings;
        EventDispatcher.getInstance().registerUiThreadListener(this.mEventListener, "Gecko:Exited", "GeckoView:Test:NewTab", "GeckoView:ServiceWorkerOpenWindow");
        this.mSettings.attachTo(this);
        GeckoAppShell.getApplicationContext().getSystemService("clipboard");
        ProcessLifecycleOwner.get().getLifecycleRegistry().addObserver(new LifecycleListener());
        GeckoScreenChangeListener geckoScreenChangeListener = this.mScreenChangeListener;
        if (geckoScreenChangeListener != null) {
            geckoScreenChangeListener.enable();
        }
        ProfilerController profilerController = this.mProfilerController;
        profilerController.addMarker("GeckoView Initialization START", profilerController.getProfilerTime());
        return true;
    }

    private boolean isApplicationDebuggable(Context context) {
        return (context.getApplicationInfo().flags & 2) != 0;
    }

    private boolean isApplicationCurrentDebugApp(Context context) {
        ApplicationInfo applicationInfo = context.getApplicationInfo();
        return applicationInfo.packageName.equals(Settings.Global.getString(context.getContentResolver(), "debug_app"));
    }

    void setDefaultPrefs(GeckoBundle geckoBundle) throws Throwable {
        EventDispatcher.getInstance().dispatch("GeckoView:SetDefaultPrefs", geckoBundle);
    }

    public static GeckoRuntime create(Context context) {
        ThreadUtils.assertOnUiThread();
        return create(context, new GeckoRuntimeSettings());
    }

    public WebExtensionController getWebExtensionController() {
        return this.mWebExtensionController;
    }

    public ContentBlockingController getContentBlockingController() {
        return this.mContentBlockingController;
    }

    public ProfilerController getProfilerController() {
        return this.mProfilerController;
    }

    public static GeckoRuntime create(Context context, GeckoRuntimeSettings geckoRuntimeSettings) {
        ThreadUtils.assertOnUiThread();
        GeckoRuntime geckoRuntime = new GeckoRuntime();
        geckoRuntime.attachTo(context);
        if (!geckoRuntime.init(context, geckoRuntimeSettings)) {
            throw new IllegalStateException("Failed to initialize GeckoRuntime");
        }
        context.registerComponentCallbacks(geckoRuntime.mMemoryController);
        return geckoRuntime;
    }

    public void shutdown() {
        GeckoSystemStateListener.getInstance().shutdown();
        GeckoScreenChangeListener geckoScreenChangeListener = this.mScreenChangeListener;
        if (geckoScreenChangeListener != null) {
            geckoScreenChangeListener.disable();
        }
        GeckoThread.forceQuit();
    }

    public void setDelegate(Delegate delegate) {
        ThreadUtils.assertOnUiThread();
        this.mDelegate = delegate;
    }

    public Delegate getDelegate() {
        return this.mDelegate;
    }

    public void setAutocompleteStorageDelegate(Autocomplete.StorageDelegate storageDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mAutocompleteStorageProxy.setDelegate(storageDelegate);
    }

    public Autocomplete.StorageDelegate getAutocompleteStorageDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mAutocompleteStorageProxy.getDelegate();
    }

    public void setServiceWorkerDelegate(ServiceWorkerDelegate serviceWorkerDelegate) {
        this.mServiceWorkerDelegate = serviceWorkerDelegate;
    }

    public ServiceWorkerDelegate getServiceWorkerDelegate() {
        return this.mServiceWorkerDelegate;
    }

    public void setWebNotificationDelegate(WebNotificationDelegate webNotificationDelegate) {
        this.mNotificationDelegate = webNotificationDelegate;
    }

    @WrapForJNI
    float textScaleFactor() {
        return getSettings().getFontSizeFactor();
    }

    @WrapForJNI
    boolean usesDarkTheme() {
        int preferredColorScheme = getSettings().getPreferredColorScheme();
        if (preferredColorScheme != -1) {
            return preferredColorScheme == 1;
        }
        return GeckoSystemStateListener.getInstance().isNightMode();
    }

    @WrapForJNI
    public WebNotificationDelegate getWebNotificationDelegate() {
        return this.mNotificationDelegate;
    }

    @WrapForJNI
    private void notifyOnShow(final WebNotification webNotification) {
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$notifyOnShow$0(webNotification);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$notifyOnShow$0(WebNotification webNotification) {
        WebNotificationDelegate webNotificationDelegate = this.mNotificationDelegate;
        if (webNotificationDelegate != null) {
            webNotificationDelegate.onShowNotification(webNotification);
        }
    }

    @WrapForJNI
    private void notifyOnClose(final WebNotification webNotification) {
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$notifyOnClose$1(webNotification);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$notifyOnClose$1(WebNotification webNotification) {
        WebNotificationDelegate webNotificationDelegate = this.mNotificationDelegate;
        if (webNotificationDelegate != null) {
            webNotificationDelegate.onCloseNotification(webNotification);
        }
    }

    public void setActivityDelegate(ActivityDelegate activityDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mActivityDelegate = activityDelegate;
    }

    public ActivityDelegate getActivityDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mActivityDelegate;
    }

    GeckoResult<Intent> startActivityForResult(final PendingIntent pendingIntent) {
        if (!ThreadUtils.isOnUiThread()) {
            final GeckoResult<Intent> geckoResult = new GeckoResult<>();
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$startActivityForResult$4(pendingIntent, geckoResult);
                }
            });
            return geckoResult;
        }
        ActivityDelegate activityDelegate = this.mActivityDelegate;
        if (activityDelegate == null) {
            return GeckoResult.fromException(new IllegalStateException("No delegate attached"));
        }
        GeckoResult<Intent> geckoResultOnStartActivityForResult = activityDelegate.onStartActivityForResult(pendingIntent);
        return geckoResultOnStartActivityForResult == null ? GeckoResult.fromException(new IllegalStateException("No result")) : geckoResultOnStartActivityForResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$startActivityForResult$4(PendingIntent pendingIntent, final GeckoResult geckoResult) {
        GeckoResult<Intent> geckoResultStartActivityForResult = startActivityForResult(pendingIntent);
        if (geckoResultStartActivityForResult != null) {
            geckoResultStartActivityForResult.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda2
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((Intent) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda3
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        } else {
            geckoResult.completeExceptionally(new IllegalStateException("No result"));
        }
    }

    public GeckoRuntimeSettings getSettings() {
        return this.mSettings;
    }

    public void orientationChanged() {
        ThreadUtils.assertOnUiThread();
        GeckoScreenOrientation.getInstance().update();
    }

    public void configurationChanged(Configuration configuration) {
        ThreadUtils.assertOnUiThread();
        GeckoSystemStateListener.getInstance().updateNightMode(configuration.uiMode);
    }

    public void orientationChanged(int i) {
        ThreadUtils.assertOnUiThread();
        GeckoScreenOrientation.getInstance().update(i);
    }

    public OrientationController getOrientationController() {
        ThreadUtils.assertOnUiThread();
        if (this.mOrientationController == null) {
            this.mOrientationController = new OrientationController();
        }
        return this.mOrientationController;
    }

    private int toAndroidOrientation(int i) {
        if (i == GeckoScreenOrientation.ScreenOrientation.PORTRAIT_PRIMARY.value) {
            return 1;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.PORTRAIT_SECONDARY.value) {
            return 9;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.LANDSCAPE_PRIMARY.value) {
            return 0;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.LANDSCAPE_SECONDARY.value) {
            return 8;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.DEFAULT.value) {
            return -1;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.PORTRAIT.value) {
            return 7;
        }
        if (i == GeckoScreenOrientation.ScreenOrientation.LANDSCAPE.value) {
            return 6;
        }
        return i == GeckoScreenOrientation.ScreenOrientation.ANY.value ? 10 : 1;
    }

    @WrapForJNI(calledFrom = "gecko")
    private GeckoResult<Boolean> lockScreenOrientation(final int i) {
        final GeckoResult<Boolean> geckoResult = new GeckoResult<>();
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$lockScreenOrientation$6(geckoResult, i);
            }
        });
        return geckoResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$lockScreenOrientation$6(GeckoResult geckoResult, int i) {
        OrientationController.OrientationDelegate delegate = getOrientationController().getDelegate();
        if (delegate == null) {
            geckoResult.completeExceptionally(new Exception("Not supported"));
            return;
        }
        GeckoResult<AllowOrDeny> geckoResultOnOrientationLock = delegate.onOrientationLock(toAndroidOrientation(i));
        if (geckoResultOnOrientationLock == null) {
            geckoResult.completeExceptionally(new Exception("Not supported"));
        } else {
            geckoResult.completeFrom(geckoResultOnOrientationLock.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return Boolean.valueOf(((AllowOrDeny) obj) == AllowOrDeny.ALLOW);
                }
            }));
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    private void unlockScreenOrientation() {
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoRuntime$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$unlockScreenOrientation$7();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$unlockScreenOrientation$7() {
        OrientationController.OrientationDelegate delegate = getOrientationController().getDelegate();
        if (delegate != null) {
            delegate.onOrientationUnlock();
        }
    }

    public StorageController getStorageController() {
        ThreadUtils.assertOnUiThread();
        if (this.mStorageController == null) {
            this.mStorageController = new StorageController();
        }
        return this.mStorageController;
    }

    public WebPushController getWebPushController() {
        ThreadUtils.assertOnUiThread();
        if (this.mPushController == null) {
            this.mPushController = new WebPushController();
        }
        return this.mPushController;
    }

    public void appendAppNotesToCrashReport(String str) {
        String str2 = str + "\n";
        if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
            GeckoAppShell.nativeAppendAppNotesToCrashReport(str2);
        } else {
            GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, (Class<?>) GeckoAppShell.class, "nativeAppendAppNotesToCrashReport", String.class, str2);
        }
        GeckoAppShell.appendAppNotesToCrashReport(str);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.mSettings, i);
    }

    public void readFromParcel(Parcel parcel) {
        this.mSettings = (GeckoRuntimeSettings) parcel.readParcelable(getClass().getClassLoader());
    }

    public boolean isInteractiveWidgetDefaultResizesVisual() {
        if (GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY)) {
            return GeckoAppShell.isInteractiveWidgetDefaultResizesVisual();
        }
        return false;
    }
}
