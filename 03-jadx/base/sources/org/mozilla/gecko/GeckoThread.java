package org.mozilla.gecko;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.MessageQueue;
import android.os.Process;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.StringTokenizer;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.mozglue.GeckoLoader;
import org.mozilla.gecko.process.GeckoProcessManager;
import org.mozilla.gecko.process.GeckoProcessType;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.ThreadUtils;
import org.mozilla.geckoview.GeckoResult;

/* JADX INFO: loaded from: classes6.dex */
public class GeckoThread extends Thread {
    static final String EXTRA_ARGS = "args";
    public static final int FLAG_DEBUGGING = 1;
    public static final int FLAG_ENABLE_NATIVE_CRASHREPORTER = 4;
    public static final int FLAG_PRELOAD_CHILD = 2;
    private static final int INVALID_FD = -1;
    private static final String LOGTAG = "GeckoThread";

    @WrapForJNI
    private static MessageQueue msgQueue;
    private static TelemetryUtils.Timer sInitTimer;

    @WrapForJNI
    private static int uiThreadId;
    private InitInfo mInitInfo;
    private boolean mInitialized;
    private static final NativeQueue sNativeQueue = new NativeQueue(State.INITIAL, State.RUNNING);
    public static final State MIN_STATE = State.INITIAL;
    public static final State MAX_STATE = State.EXITED;
    private static final Runnable UI_THREAD_CALLBACK = new Runnable() { // from class: org.mozilla.gecko.GeckoThread.1
        @Override // java.lang.Runnable
        public void run() {
            ThreadUtils.assertOnUiThread();
            long jRunUiThreadCallback = GeckoThread.runUiThreadCallback();
            if (jRunUiThreadCallback >= 0) {
                ThreadUtils.getUiHandler().postDelayed(this, jRunUiThreadCallback);
            }
        }
    };
    private static final GeckoThread INSTANCE = new GeckoThread();

    @WrapForJNI
    private static final ClassLoader clsLoader = GeckoThread.class.getClassLoader();
    private static LinkedList<StateGeckoResult> sStateListeners = new LinkedList<>();

    @WrapForJNI(dispatchTo = "gecko")
    public static native void crash();

    @WrapForJNI(dispatchTo = "gecko")
    public static native void forceQuit();

    @WrapForJNI(dispatchTo = "gecko", stubName = "CreateServices")
    private static native void nativeCreateServices(String str, String str2);

    @WrapForJNI(dispatchTo = "gecko", stubName = "OnPause")
    private static native void nativeOnPause();

    @WrapForJNI(dispatchTo = "gecko", stubName = "OnResume")
    private static native void nativeOnResume();

    @WrapForJNI(calledFrom = "ui")
    static native long runUiThreadCallback();

    @WrapForJNI(stubName = "SpeculativeConnect")
    private static native void speculativeConnectNative(String str);

    public enum State implements NativeQueue.State {
        INITIAL(0),
        LAUNCHED(1),
        MOZGLUE_READY(2),
        LIBS_READY(3),
        JNI_READY(4),
        PROFILE_READY(5),
        RUNNING(6),
        EXITING(3),
        RESTARTING(3),
        CORRUPT_APK(2),
        EXITED(0);

        private final int mRank;

        @Override // org.mozilla.gecko.NativeQueue.State
        public boolean is(NativeQueue.State state) {
            return this == state;
        }

        State(int i) {
            this.mRank = i;
        }

        @Override // org.mozilla.gecko.NativeQueue.State
        public boolean isAtLeast(NativeQueue.State state) {
            return (state instanceof State) && this.mRank >= ((State) state).mRank;
        }

        @Override // java.lang.Enum
        public String toString() {
            return name();
        }
    }

    static NativeQueue getNativeQueue() {
        return sNativeQueue;
    }

    public static class InitInfo {
        public final String[] args;
        public final Bundle extras;
        public final int[] fds;
        public final int flags;
        public final String outFilePath;
        public final Map<String, Object> prefs;
        public final String userSerialNumber;
        public final boolean xpcshell;

        private InitInfo(Builder builder) {
            ArrayList arrayList = new ArrayList(builder.mArgs.length);
            boolean z = false;
            for (String str : builder.mArgs) {
                if ("-xpcshell".equals(str)) {
                    z = true;
                } else {
                    arrayList.add(str);
                }
            }
            this.xpcshell = z;
            this.args = (String[]) arrayList.toArray(new String[0]);
            this.extras = builder.mExtras != null ? new Bundle(builder.mExtras) : new Bundle(3);
            this.flags = builder.mFlags;
            this.prefs = builder.mPrefs;
            this.userSerialNumber = builder.mUserSerialNumber;
            this.outFilePath = z ? builder.mOutFilePath : null;
            this.fds = builder.mFds;
        }

        public static Builder builder() {
            return new Builder();
        }

        public static class Builder {
            private String[] mArgs;
            private Bundle mExtras;
            private int[] mFds;
            private int mFlags;
            private String mOutFilePath;
            private Map<String, Object> mPrefs;
            private String mUserSerialNumber;

            private Builder() {
            }

            public InitInfo build() {
                return new InitInfo(this);
            }

            public Builder args(String[] strArr) {
                this.mArgs = strArr;
                return this;
            }

            public Builder extras(Bundle bundle) {
                this.mExtras = bundle;
                return this;
            }

            public Builder flags(int i) {
                this.mFlags = i;
                return this;
            }

            public Builder prefs(Map<String, Object> map) {
                this.mPrefs = map;
                return this;
            }

            public Builder userSerialNumber(String str) {
                this.mUserSerialNumber = str;
                return this;
            }

            public Builder outFilePath(String str) {
                this.mOutFilePath = str;
                return this;
            }

            public Builder fds(int[] iArr) {
                this.mFds = iArr;
                return this;
            }
        }
    }

    private static class StateGeckoResult extends GeckoResult<Void> {
        final State state;

        public StateGeckoResult(State state) {
            this.state = state;
        }
    }

    GeckoThread() {
        super(null, null, "Gecko", 8388608L);
    }

    @WrapForJNI
    private static boolean isChildProcess() {
        InitInfo initInfo = INSTANCE.mInitInfo;
        return (initInfo == null || initInfo.fds == null) ? false : true;
    }

    public static boolean init(InitInfo initInfo) {
        return INSTANCE.initInternal(initInfo);
    }

    private synchronized boolean initInternal(InitInfo initInfo) {
        ThreadUtils.assertOnUiThread();
        uiThreadId = Process.myTid();
        if (this.mInitialized) {
            return false;
        }
        sInitTimer = new TelemetryUtils.UptimeTimer("GV_STARTUP_RUNTIME_MS");
        this.mInitInfo = initInfo;
        this.mInitialized = true;
        notifyAll();
        return true;
    }

    public static boolean launch() {
        ThreadUtils.assertOnUiThread();
        if (!checkAndSetState(State.INITIAL, State.LAUNCHED)) {
            return false;
        }
        INSTANCE.start();
        return true;
    }

    public static boolean isLaunched() {
        return !isState(State.INITIAL);
    }

    public static boolean isRunning() {
        return isState(State.RUNNING);
    }

    private static void loadGeckoLibs(Context context) {
        GeckoLoader.loadSQLiteLibs(context);
        GeckoLoader.loadNSSLibs(context);
        GeckoLoader.loadGeckoLibs(context);
        setState(State.LIBS_READY);
    }

    private static void initGeckoEnvironment() {
        Context applicationContext = GeckoAppShell.getApplicationContext();
        Locale locale = Locale.getDefault();
        Resources resources = applicationContext.getResources();
        if (locale.toString().equalsIgnoreCase("zh_hk")) {
            Locale locale2 = Locale.TRADITIONAL_CHINESE;
            Locale.setDefault(locale2);
            Configuration configuration = resources.getConfiguration();
            configuration.locale = locale2;
            resources.updateConfiguration(configuration, null);
        }
        if (!isChildProcess()) {
            GeckoSystemStateListener.getInstance().initialize(applicationContext);
        }
        loadGeckoLibs(applicationContext);
    }

    private String[] getMainProcessArgs() {
        Context applicationContext = GeckoAppShell.getApplicationContext();
        ArrayList arrayList = new ArrayList();
        arrayList.add(applicationContext.getPackageName());
        if (!this.mInitInfo.xpcshell) {
            arrayList.add("-greomni");
            arrayList.add(applicationContext.getPackageResourcePath());
        }
        if (this.mInitInfo.args != null) {
            arrayList.addAll(Arrays.asList(this.mInitInfo.args));
        }
        String string = this.mInitInfo.extras.getString(EXTRA_ARGS, null);
        if (string != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(string);
            while (stringTokenizer.hasMoreTokens()) {
                arrayList.add(stringTokenizer.nextToken());
            }
        }
        int i = 0;
        while (true) {
            if (this.mInitInfo.extras.containsKey("arg" + i)) {
                arrayList.add(this.mInitInfo.extras.getString("arg" + i));
                i++;
            } else {
                return (String[]) arrayList.toArray(new String[0]);
            }
        }
    }

    public static Bundle getActiveExtras() {
        GeckoThread geckoThread = INSTANCE;
        synchronized (geckoThread) {
            if (!geckoThread.mInitialized) {
                return null;
            }
            return new Bundle(geckoThread.mInitInfo.extras);
        }
    }

    public static int getActiveFlags() {
        GeckoThread geckoThread = INSTANCE;
        synchronized (geckoThread) {
            if (!geckoThread.mInitialized) {
                return 0;
            }
            return geckoThread.mInitInfo.flags;
        }
    }

    private static ArrayList<String> getEnvFromExtras(Bundle bundle) {
        if (bundle == null) {
            return new ArrayList<>();
        }
        ArrayList<String> arrayList = new ArrayList<>();
        if (bundle != null) {
            String string = bundle.getString("env0");
            int i = 1;
            while (string != null) {
                arrayList.add(string);
                string = bundle.getString("env" + i);
                i++;
            }
        }
        return arrayList;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() throws Throwable {
        Log.i(LOGTAG, "preparing to run Gecko");
        Looper.prepare();
        msgQueue = Looper.myQueue();
        ThreadUtils.sGeckoThread = this;
        ThreadUtils.sGeckoHandler = new Handler();
        MessageQueue.IdleHandler idleHandler = new MessageQueue.IdleHandler() { // from class: org.mozilla.gecko.GeckoThread.2
            @Override // android.os.MessageQueue.IdleHandler
            public boolean queueIdle() {
                Handler handler = ThreadUtils.sGeckoHandler;
                Message messageObtain = Message.obtain(handler);
                messageObtain.obj = handler;
                handler.sendMessageAtFrontOfQueue(messageObtain);
                return true;
            }
        };
        Looper.myQueue().addIdleHandler(idleHandler);
        synchronized (this) {
            while (!this.mInitialized) {
                try {
                    wait();
                } catch (InterruptedException unused) {
                }
            }
        }
        Context applicationContext = GeckoAppShell.getApplicationContext();
        ArrayList<String> envFromExtras = getEnvFromExtras(this.mInitInfo.extras);
        if ((this.mInitInfo.flags & 4) == 0) {
            envFromExtras.add(0, "MOZ_CRASHREPORTER_DISABLE=1");
        } else {
            int i = this.mInitInfo.flags;
        }
        if (this.mInitInfo.userSerialNumber != null) {
            envFromExtras.add(0, "MOZ_ANDROID_USER_SERIAL_NUMBER=" + this.mInitInfo.userSerialNumber);
        }
        maybeStartGeckoProfiler(envFromExtras);
        GeckoLoader.loadMozGlue(applicationContext);
        setState(State.MOZGLUE_READY);
        boolean zIsChildProcess = isChildProcess();
        GeckoLoader.setupGeckoEnvironment(applicationContext, zIsChildProcess, applicationContext.getFilesDir().getPath(), envFromExtras, this.mInitInfo.prefs, this.mInitInfo.xpcshell);
        initGeckoEnvironment();
        if ((this.mInitInfo.flags & 2) != 0) {
            GeckoProcessManager.getInstance().preload(GeckoProcessType.CONTENT);
        }
        if ((this.mInitInfo.flags & 1) != 0) {
            try {
                Thread.sleep(5000L);
            } catch (InterruptedException unused2) {
            }
        }
        Log.w(LOGTAG, "zerdatime " + SystemClock.elapsedRealtime() + " - runGecko");
        String[] mainProcessArgs = zIsChildProcess ? this.mInitInfo.args : getMainProcessArgs();
        if ((this.mInitInfo.flags & 1) != 0) {
            Log.i(LOGTAG, "RunGecko - args = " + TextUtils.join(" ", mainProcessArgs));
        }
        GeckoLoader.nativeRun(mainProcessArgs, this.mInitInfo.fds, !zIsChildProcess && this.mInitInfo.xpcshell, zIsChildProcess ? null : this.mInitInfo.outFilePath);
        boolean zIsState = isState(State.RESTARTING);
        setState(State.EXITED);
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("restart", zIsState);
        EventDispatcher.getInstance().dispatch("Gecko:Exited", geckoBundle);
        Looper.myQueue().removeIdleHandler(idleHandler);
        if (zIsChildProcess) {
            System.exit(0);
        }
    }

    private static void maybeStartGeckoProfiler(List<String> list) {
        boolean z = false;
        String[] strArrSplit = new String[0];
        int iMax = 1;
        int iMax2 = 16777216;
        for (String str : list) {
            if (str != null) {
                if (str.startsWith("MOZ_PROFILER_STARTUP=")) {
                    String strSubstring = str.substring(21);
                    if (strSubstring.isEmpty() || strSubstring.equals(SessionDescription.SUPPORTED_SDP_VERSION) || strSubstring.equals("n") || strSubstring.equals("N")) {
                        break;
                    } else {
                        z = true;
                    }
                } else if (str.startsWith("MOZ_PROFILER_STARTUP_INTERVAL=")) {
                    try {
                        iMax = Math.max(Integer.parseInt(str.substring(30)), iMax);
                    } catch (NumberFormatException unused) {
                    }
                } else if (str.startsWith("MOZ_PROFILER_STARTUP_ENTRIES=")) {
                    iMax2 = Math.max(Integer.parseInt(str.substring(29)), 16777216);
                } else if (str.startsWith("MOZ_PROFILER_STARTUP_FILTERS=")) {
                    strArrSplit = str.substring(29).split(",");
                }
            }
        }
        if (z) {
            GeckoJavaSampler.start(strArrSplit, iMax, iMax2);
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    private static boolean pumpMessageLoop(Message message) {
        Handler handler = ThreadUtils.sGeckoHandler;
        if (message.obj == handler && message.getTarget() == handler) {
            return false;
        }
        if (message.getTarget() == null) {
            Looper.myLooper().quit();
            return true;
        }
        message.getTarget().dispatchMessage(message);
        return true;
    }

    public static boolean isState(State state) {
        return sNativeQueue.getState().is(state);
    }

    public static boolean isStateAtLeast(State state) {
        return sNativeQueue.getState().isAtLeast(state);
    }

    public static boolean isStateAtMost(State state) {
        return state.isAtLeast(sNativeQueue.getState());
    }

    public static boolean isStateBetween(State state, State state2) {
        return isStateAtLeast(state) && isStateAtMost(state2);
    }

    @WrapForJNI(calledFrom = "gecko")
    private static void setState(State state) {
        checkAndSetState(null, state);
    }

    @WrapForJNI(calledFrom = "gecko")
    private static boolean checkAndSetState(State state, State state2) {
        boolean zCheckAndSetState = sNativeQueue.checkAndSetState(state, state2);
        if (zCheckAndSetState) {
            Log.d(LOGTAG, "State changed to " + state2);
            if (sInitTimer != null && isRunning()) {
                sInitTimer.stop();
                sInitTimer = null;
            }
            notifyStateListeners();
        }
        return zCheckAndSetState;
    }

    public static void speculativeConnect(String str) {
        queueNativeCallUntil(State.PROFILE_READY, (Class<?>) GeckoThread.class, "speculativeConnectNative", str);
    }

    public static GeckoResult<Void> waitForState(State state) {
        StateGeckoResult stateGeckoResult = new StateGeckoResult(state);
        if (isStateAtLeast(state)) {
            stateGeckoResult.complete(null);
            return stateGeckoResult;
        }
        synchronized (sStateListeners) {
            sStateListeners.add(stateGeckoResult);
        }
        return stateGeckoResult;
    }

    private static void notifyStateListeners() {
        synchronized (sStateListeners) {
            LinkedList<StateGeckoResult> linkedList = new LinkedList<>();
            for (StateGeckoResult stateGeckoResult : sStateListeners) {
                if (!isStateAtLeast(stateGeckoResult.state)) {
                    linkedList.add(stateGeckoResult);
                } else {
                    stateGeckoResult.complete(null);
                }
            }
            sStateListeners = linkedList;
        }
    }

    public static void onPause() {
        if (isStateAtLeast(State.PROFILE_READY)) {
            nativeOnPause();
        } else {
            queueNativeCallUntil(State.PROFILE_READY, (Class<?>) GeckoThread.class, "nativeOnPause", new Object[0]);
        }
    }

    public static void onResume() {
        if (isStateAtLeast(State.PROFILE_READY)) {
            nativeOnResume();
        } else {
            queueNativeCallUntil(State.PROFILE_READY, (Class<?>) GeckoThread.class, "nativeOnResume", new Object[0]);
        }
    }

    public static void createServices(String str, String str2) {
        if (isStateAtLeast(State.PROFILE_READY)) {
            nativeCreateServices(str, str2);
        } else {
            queueNativeCallUntil(State.PROFILE_READY, (Class<?>) GeckoThread.class, "nativeCreateServices", String.class, str, String.class, str2);
        }
    }

    @WrapForJNI
    private static void requestUiThreadCallback(long j) {
        ThreadUtils.getUiHandler().postDelayed(UI_THREAD_CALLBACK, j);
    }

    public static void queueNativeCall(Class<?> cls, String str, Object... objArr) {
        sNativeQueue.queueUntilReady(cls, str, objArr);
    }

    public static void queueNativeCall(Object obj, String str, Object... objArr) throws Throwable {
        sNativeQueue.queueUntilReady(obj, str, objArr);
    }

    public static void queueNativeCallUntil(State state, Object obj, String str, Object... objArr) throws Throwable {
        sNativeQueue.queueUntil(state, obj, str, objArr);
    }

    public static void queueNativeCallUntil(State state, Class<?> cls, String str, Object... objArr) {
        sNativeQueue.queueUntil((NativeQueue.State) state, cls, str, objArr);
    }
}
