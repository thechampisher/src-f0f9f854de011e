package org.mozilla.gecko.process;

import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.os.RemoteException;
import android.util.Log;
import java.io.IOException;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.GeckoThread;
import org.mozilla.gecko.IGeckoEditableChild;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.gfx.ICompositorSurfaceManager;
import org.mozilla.gecko.gfx.ISurfaceAllocator;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoServiceChildProcess extends Service {
    private static final String LOGTAG = "ServiceChildProcess";
    private static String sOwnerProcessId;
    private static IProcessManager sProcessManager;
    private static ProcessState sState = ProcessState.NEW;
    private final MemoryController mMemoryController = new MemoryController();
    private final Binder mBinder = createBinder();

    private enum ProcessState {
        NEW,
        CREATED,
        BOUND,
        STARTED,
        DESTROYED
    }

    @WrapForJNI(calledFrom = "gecko")
    private static void getEditableParent(IGeckoEditableChild iGeckoEditableChild, long j, long j2) {
        try {
            sProcessManager.getEditableParent(iGeckoEditableChild, j, j2);
        } catch (RemoteException e) {
            Log.e(LOGTAG, "Cannot get editable", e);
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        Log.i(LOGTAG, "onCreate");
        if (sState != ProcessState.NEW) {
            throw new RuntimeException(String.format("Cannot reuse process %s: %s", getClass().getSimpleName(), sState));
        }
        sState = ProcessState.CREATED;
        GeckoAppShell.setApplicationContext(getApplicationContext());
        GeckoThread.launch();
    }

    protected static class ChildProcessBinder extends IChildProcess.Stub {
        protected ChildProcessBinder() {
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public int getPid() {
            return Process.myPid();
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public int start(IProcessManager iProcessManager, String str, final String[] strArr, final Bundle bundle, final int i, final String str2, final String str3, ParcelFileDescriptor[] parcelFileDescriptorArr) {
            synchronized (GeckoServiceChildProcess.class) {
                if (GeckoServiceChildProcess.sOwnerProcessId != null && !GeckoServiceChildProcess.sOwnerProcessId.equals(str)) {
                    Log.w(GeckoServiceChildProcess.LOGTAG, "This process belongs to a different GeckoRuntime owner: " + GeckoServiceChildProcess.sOwnerProcessId + " process: " + str);
                    closeFds(parcelFileDescriptorArr);
                    return 2;
                }
                if (GeckoServiceChildProcess.sProcessManager != null) {
                    Log.e(GeckoServiceChildProcess.LOGTAG, "Child process already started");
                    closeFds(parcelFileDescriptorArr);
                    return 1;
                }
                GeckoServiceChildProcess.sProcessManager = iProcessManager;
                GeckoServiceChildProcess.sOwnerProcessId = str;
                final int[] iArr = new int[parcelFileDescriptorArr.length];
                for (int i2 = 0; i2 < parcelFileDescriptorArr.length; i2++) {
                    iArr[i2] = parcelFileDescriptorArr[i2].detachFd();
                }
                ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.gecko.process.GeckoServiceChildProcess.ChildProcessBinder.1
                    @Override // java.lang.Runnable
                    public void run() {
                        String str4 = str3;
                        if (str4 != null) {
                            try {
                                Class<?> cls = Class.forName(str4);
                                GeckoAppShell.setCrashHandlerService(cls);
                                GeckoAppShell.ensureCrashHandling(cls);
                            } catch (ClassNotFoundException unused) {
                                Log.w(GeckoServiceChildProcess.LOGTAG, "Couldn't find crash handler service " + str3);
                            }
                        }
                        if (GeckoThread.init(GeckoThread.InitInfo.builder().args(strArr).extras(bundle).flags(i).userSerialNumber(str2).fds(iArr).build())) {
                            GeckoThread.launch();
                        }
                    }
                });
                GeckoServiceChildProcess.sState = ProcessState.STARTED;
                return 0;
            }
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public void crash() {
            GeckoThread.crash();
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public ICompositorSurfaceManager getCompositorSurfaceManager() {
            Log.e(GeckoServiceChildProcess.LOGTAG, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process");
            throw new AssertionError("Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process.");
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public ISurfaceAllocator getSurfaceAllocator(int i) {
            Log.e(GeckoServiceChildProcess.LOGTAG, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process");
            throw new AssertionError("Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process.");
        }

        private void closeFds(ParcelFileDescriptor[] parcelFileDescriptorArr) {
            for (ParcelFileDescriptor parcelFileDescriptor : parcelFileDescriptorArr) {
                try {
                    parcelFileDescriptor.close();
                } catch (IOException e) {
                    Log.d(GeckoServiceChildProcess.LOGTAG, "Failed to close File Descriptors.", e);
                }
            }
        }
    }

    protected Binder createBinder() {
        return new ChildProcessBinder();
    }

    @Override // android.app.Service
    public void onDestroy() {
        Log.i(LOGTAG, "Destroying GeckoServiceChildProcess");
        sState = ProcessState.DESTROYED;
        System.exit(0);
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        stopSelf();
        sState = ProcessState.BOUND;
        return this.mBinder;
    }

    @Override // android.app.Service, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        this.mMemoryController.onTrimMemory(i);
        super.onTrimMemory(i);
    }

    @Override // android.app.Service, android.content.ComponentCallbacks
    public void onLowMemory() {
        this.mMemoryController.onLowMemory();
        super.onLowMemory();
    }

    public static ISurfaceAllocator getSurfaceAllocator() throws RemoteException {
        return sProcessManager.getSurfaceAllocator();
    }
}
