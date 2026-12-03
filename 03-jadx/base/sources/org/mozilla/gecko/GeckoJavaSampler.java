package org.mozilla.gecko;

import android.os.Build;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Queue;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.mozglue.JNIObject;
import org.mozilla.geckoview.GeckoResult;

/* JADX INFO: loaded from: classes6.dex */
public class GeckoJavaSampler {
    private static final String LOGTAG = "GeckoJavaSampler";
    private static final long REPLACEMENT_MAIN_THREAD_ID = 1;
    private static final String REPLACEMENT_MAIN_THREAD_NAME = "AndroidUI";
    private static SamplingRunnable sSamplingRunnable;
    private static ScheduledExecutorService sSamplingScheduler;
    private static final AtomicReference<ScheduledFuture<?>> sSamplingFuture = new AtomicReference<>();
    private static final MarkerStorage sMarkerStorage = new MarkerStorage();

    /* JADX INFO: Access modifiers changed from: private */
    @WrapForJNI
    public static native double getProfilerTime();

    @WrapForJNI(dispatchTo = "gecko", stubName = "StartProfiler")
    private static native void startProfilerNative(String[] strArr, String[] strArr2);

    @WrapForJNI(dispatchTo = "gecko", stubName = "StopProfiler")
    private static native void stopProfilerNative(GeckoResult<byte[]> geckoResult);

    public static boolean isProfilerActive() {
        return sSamplingFuture.get() != null;
    }

    public static Double tryToGetProfilerTime() {
        if (isProfilerActive() && GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY)) {
            return Double.valueOf(getProfilerTime());
        }
        return null;
    }

    private static class Sample {
        public final Frame[] mFrames;
        public final long mJavaTime;
        public final long mThreadId;
        public final double mTime;

        public Sample(long j, StackTraceElement[] stackTraceElementArr) {
            this.mThreadId = j;
            this.mFrames = new Frame[stackTraceElementArr.length];
            double profilerTime = GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY) ? GeckoJavaSampler.getProfilerTime() : 0.0d;
            this.mTime = profilerTime;
            this.mJavaTime = profilerTime == FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? SystemClock.elapsedRealtime() : 0L;
            for (int i = 0; i < stackTraceElementArr.length; i++) {
                this.mFrames[(stackTraceElementArr.length - 1) - i] = new Frame(stackTraceElementArr[i].getMethodName(), stackTraceElementArr[i].getClassName());
            }
        }
    }

    private static class Frame {
        public final String className;
        public final String methodName;

        private Frame(String str, String str2) {
            this.methodName = str;
            this.className = str2;
        }
    }

    private static class ThreadInfo {
        private final long mId;
        private final String mName;

        public ThreadInfo(long j, String str) {
            this.mId = j;
            this.mName = str;
        }

        @WrapForJNI
        public long getId() {
            return this.mId;
        }

        @WrapForJNI
        public String getName() {
            return this.mName;
        }
    }

    private static class Marker extends JNIObject {
        private final long mEndJavaTime;
        private final double mEndTime;
        private final long mJavaTime;
        private final String mMarkerName;
        private final String mText;
        private final long mThreadId;
        private final double mTime;

        @Override // org.mozilla.gecko.mozglue.JNIObject
        @WrapForJNI
        protected native void disposeNative();

        public Marker(long j, String str, Double d, Double d2, String str2) {
            this.mThreadId = GeckoJavaSampler.getAdjustedThreadId(j);
            this.mMarkerName = str;
            this.mText = str2;
            if (d != null) {
                this.mTime = d.doubleValue();
                this.mJavaTime = 0L;
                if (d2 != null) {
                    this.mEndTime = d2.doubleValue();
                    this.mEndJavaTime = 0L;
                    return;
                } else {
                    double profilerTime = GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY) ? GeckoJavaSampler.getProfilerTime() : 0.0d;
                    this.mEndTime = profilerTime;
                    this.mEndJavaTime = profilerTime == FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? SystemClock.elapsedRealtime() : 0L;
                    return;
                }
            }
            this.mEndTime = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
            this.mEndJavaTime = 0L;
            if (d2 != null) {
                this.mTime = d2.doubleValue();
                this.mJavaTime = 0L;
            } else {
                double profilerTime2 = GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY) ? GeckoJavaSampler.getProfilerTime() : 0.0d;
                this.mTime = profilerTime2;
                this.mJavaTime = profilerTime2 == FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? SystemClock.elapsedRealtime() : 0L;
            }
        }

        @WrapForJNI
        public double getStartTime() {
            long j = this.mJavaTime;
            if (j != 0) {
                return (j - SystemClock.elapsedRealtime()) + GeckoJavaSampler.getProfilerTime();
            }
            return this.mTime;
        }

        @WrapForJNI
        public double getEndTime() {
            long j = this.mEndJavaTime;
            if (j != 0) {
                return (j - SystemClock.elapsedRealtime()) + GeckoJavaSampler.getProfilerTime();
            }
            return this.mEndTime;
        }

        @WrapForJNI
        public long getThreadId() {
            return this.mThreadId;
        }

        @WrapForJNI
        public String getMarkerName() {
            return this.mMarkerName;
        }

        @WrapForJNI
        public String getMarkerText() {
            return this.mText;
        }
    }

    public static void addMarker(String str, Double d, Double d2, String str2) {
        sMarkerStorage.addMarker(str, d, d2, str2);
    }

    private static class SamplingRunnable implements Runnable {
        public final int mInterval;
        private final int mSampleCount;
        private final Sample[] mSamples;
        private final List<Thread> mThreadsToProfile;
        private final long mMainThreadId = Looper.getMainLooper().getThread().getId();
        private boolean mBufferOverflowed = false;
        private int mSamplePos = 0;

        public SamplingRunnable(List<Thread> list, int i, int i2) {
            this.mThreadsToProfile = list;
            this.mInterval = Math.max(1, i);
            this.mSampleCount = i2;
            this.mSamples = new Sample[i2];
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (GeckoJavaSampler.class) {
                for (int i = 0; i < this.mThreadsToProfile.size(); i++) {
                    Thread thread = this.mThreadsToProfile.get(i);
                    StackTraceElement[] stackTrace = thread.getStackTrace();
                    if (stackTrace.length != 0) {
                        this.mSamples[this.mSamplePos] = new Sample(thread.getId(), stackTrace);
                        int i2 = this.mSamplePos + 1;
                        this.mSamplePos = i2;
                        if (i2 == this.mSampleCount) {
                            this.mSamplePos = 0;
                            this.mBufferOverflowed = true;
                        }
                    }
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Sample getSample(int i) {
            synchronized (GeckoJavaSampler.class) {
                int i2 = this.mSampleCount;
                if (i >= i2) {
                    return null;
                }
                if (this.mBufferOverflowed) {
                    i = (i + this.mSamplePos) % i2;
                }
                return this.mSamples[i];
            }
        }
    }

    private static synchronized Sample getSample(int i) {
        return sSamplingRunnable.getSample(i);
    }

    @WrapForJNI
    public static Marker pollNextMarker() {
        return sMarkerStorage.pollNextMarker();
    }

    @WrapForJNI
    public static synchronized int getRegisteredThreadCount() {
        return sSamplingRunnable.mThreadsToProfile.size();
    }

    @WrapForJNI
    public static synchronized ThreadInfo getRegisteredThreadInfo(int i) {
        Thread thread;
        String name;
        thread = (Thread) sSamplingRunnable.mThreadsToProfile.get(i);
        if (thread.getId() == sSamplingRunnable.mMainThreadId) {
            name = REPLACEMENT_MAIN_THREAD_NAME;
        } else {
            name = thread.getName();
        }
        return new ThreadInfo(getAdjustedThreadId(thread.getId()), name + " (JVM)");
    }

    @WrapForJNI
    public static synchronized long getThreadId(int i) {
        Sample sample;
        sample = getSample(i);
        return getAdjustedThreadId(sample != null ? sample.mThreadId : 0L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized long getAdjustedThreadId(long j) {
        if (j == sSamplingRunnable.mMainThreadId) {
            j = 1;
        }
        return j;
    }

    @WrapForJNI
    public static synchronized double getSampleTime(int i) {
        Sample sample = getSample(i);
        if (sample == null) {
            return FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
        }
        if (sample.mJavaTime != 0) {
            return (sample.mJavaTime - SystemClock.elapsedRealtime()) + getProfilerTime();
        }
        return sample.mTime;
    }

    @WrapForJNI
    public static synchronized String getFrameName(int i, int i2) {
        Sample sample = getSample(i);
        if (sample == null || i2 >= sample.mFrames.length) {
            return null;
        }
        Frame frame = sample.mFrames[i2];
        if (frame == null) {
            return null;
        }
        return frame.className + "." + frame.methodName + "()";
    }

    private static class MarkerStorage {
        private volatile Queue<Marker> mMarkers;
        private volatile Set<Long> mProfiledThreadIds = Collections.EMPTY_SET;

        MarkerStorage() {
        }

        public synchronized void start(int i, List<Thread> list) {
            if (this.mMarkers != null) {
                return;
            }
            this.mMarkers = new LinkedBlockingQueue(i);
            HashSet hashSet = new HashSet(list.size());
            Iterator<Thread> it = list.iterator();
            while (it.hasNext()) {
                hashSet.add(Long.valueOf(it.next().getId()));
            }
            this.mProfiledThreadIds = Collections.unmodifiableSet(hashSet);
        }

        public synchronized void stop() {
            if (this.mMarkers == null) {
                return;
            }
            this.mMarkers = null;
            this.mProfiledThreadIds = Collections.EMPTY_SET;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addMarker(String str, Double d, Double d2, String str2) {
            Queue<Marker> queue = this.mMarkers;
            if (queue == null) {
                return;
            }
            long id = Thread.currentThread().getId();
            if (this.mProfiledThreadIds.contains(Long.valueOf(id))) {
                Marker marker = new Marker(id, str, d, d2, str2);
                for (boolean zOffer = queue.offer(marker); !zOffer; zOffer = queue.offer(marker)) {
                    queue.poll();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Marker pollNextMarker() {
            Queue<Marker> queue = this.mMarkers;
            if (queue == null) {
                return null;
            }
            return queue.poll();
        }
    }

    @WrapForJNI
    public static void start(Object[] objArr, int i, int i2) {
        synchronized (GeckoJavaSampler.class) {
            if (sSamplingRunnable != null) {
                return;
            }
            AtomicReference<ScheduledFuture<?>> atomicReference = sSamplingFuture;
            ScheduledFuture<?> scheduledFuture = atomicReference.get();
            if (scheduledFuture == null || scheduledFuture.isDone()) {
                Log.i(LOGTAG, "Profiler starting. Calling thread: " + Thread.currentThread().getName());
                int iMin = Math.min(i2, 120000);
                List<Thread> threadsToProfile = getThreadsToProfile(objArr);
                if (threadsToProfile.size() < 1) {
                    throw new IllegalStateException("Expected >= 1 thread to profile (main thread).");
                }
                Log.i(LOGTAG, "Number of threads to profile: " + threadsToProfile.size());
                sSamplingRunnable = new SamplingRunnable(threadsToProfile, i, iMin);
                sMarkerStorage.start(iMin, threadsToProfile);
                ScheduledExecutorService scheduledExecutorServiceNewSingleThreadScheduledExecutor = Executors.newSingleThreadScheduledExecutor();
                sSamplingScheduler = scheduledExecutorServiceNewSingleThreadScheduledExecutor;
                SamplingRunnable samplingRunnable = sSamplingRunnable;
                atomicReference.set(scheduledExecutorServiceNewSingleThreadScheduledExecutor.scheduleAtFixedRate(samplingRunnable, 0L, samplingRunnable.mInterval, TimeUnit.MILLISECONDS));
            }
        }
    }

    private static List<Thread> getThreadsToProfile(Object[] objArr) {
        ArrayList arrayList = new ArrayList();
        for (Object obj : objArr) {
            String lowerCase = ((String) obj).trim().toLowerCase(Locale.US);
            if (!lowerCase.isEmpty()) {
                arrayList.add(lowerCase);
            }
        }
        Thread[] activeThreads = getActiveThreads(getRootThreadGroup());
        Thread thread = Looper.getMainLooper().getThread();
        if (arrayList.contains(ProxyConfig.MATCH_ALL_SCHEMES) || doAnyFiltersMatchPid(arrayList, Process.myPid())) {
            ArrayList arrayList2 = new ArrayList();
            Collections.addAll(arrayList2, activeThreads);
            if (!arrayList2.contains(thread)) {
                arrayList2.add(thread);
            }
            return arrayList2;
        }
        ArrayList arrayList3 = new ArrayList();
        arrayList3.add(thread);
        for (Thread thread2 : activeThreads) {
            if (shouldProfileThread(thread2, arrayList, thread)) {
                arrayList3.add(thread2);
            }
        }
        return arrayList3;
    }

    private static boolean shouldProfileThread(Thread thread, List<String> list, Thread thread2) {
        String lowerCase = thread.getName().trim().toLowerCase(Locale.US);
        if (lowerCase.isEmpty() || thread.equals(thread2)) {
            return false;
        }
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (lowerCase.contains(it.next())) {
                return true;
            }
        }
        return false;
    }

    private static boolean doAnyFiltersMatchPid(List<String> list, long j) {
        for (String str : list) {
            if (str.startsWith("pid:")) {
                try {
                    if (Long.parseLong(str.substring(4)) == j) {
                        return true;
                    }
                } catch (NumberFormatException unused) {
                    continue;
                }
            }
        }
        return false;
    }

    private static Thread[] getActiveThreads(ThreadGroup threadGroup) {
        int iActiveCount;
        Thread[] threadArr;
        int iEnumerate;
        do {
            iActiveCount = threadGroup.activeCount() + 15;
            threadArr = new Thread[iActiveCount];
            iEnumerate = threadGroup.enumerate(threadArr, true);
        } while (iEnumerate >= iActiveCount);
        return (Thread[]) Arrays.copyOfRange(threadArr, 0, iEnumerate);
    }

    private static ThreadGroup getRootThreadGroup() {
        ThreadGroup threadGroup = null;
        for (ThreadGroup parent = (ThreadGroup) Objects.requireNonNull(Thread.currentThread().getThreadGroup()); parent != null; parent = parent.getParent()) {
            threadGroup = parent;
        }
        return threadGroup;
    }

    @WrapForJNI
    public static void pauseSampling() {
        synchronized (GeckoJavaSampler.class) {
            sSamplingFuture.getAndSet(null).cancel(false);
        }
    }

    @WrapForJNI
    public static void unpauseSampling() {
        synchronized (GeckoJavaSampler.class) {
            AtomicReference<ScheduledFuture<?>> atomicReference = sSamplingFuture;
            if (atomicReference.get() != null) {
                return;
            }
            ScheduledExecutorService scheduledExecutorService = sSamplingScheduler;
            SamplingRunnable samplingRunnable = sSamplingRunnable;
            atomicReference.set(scheduledExecutorService.scheduleAtFixedRate(samplingRunnable, 0L, samplingRunnable.mInterval, TimeUnit.MILLISECONDS));
        }
    }

    @WrapForJNI
    public static void stop() {
        synchronized (GeckoJavaSampler.class) {
            if (sSamplingRunnable == null) {
                return;
            }
            Log.i(LOGTAG, "Profiler stopping. Sample array position: " + sSamplingRunnable.mSamplePos + ". Overflowed? " + sSamplingRunnable.mBufferOverflowed);
            try {
                sSamplingScheduler.shutdown();
                sSamplingScheduler.awaitTermination(1000L, TimeUnit.MILLISECONDS);
            } catch (InterruptedException unused) {
                Log.e(LOGTAG, "Sampling scheduler isn't terminated. Last sampling data might be broken.");
                sSamplingScheduler.shutdownNow();
            }
            sSamplingScheduler = null;
            sSamplingRunnable = null;
            sSamplingFuture.set(null);
            sMarkerStorage.stop();
        }
    }

    public static void startProfiler(String[] strArr, String[] strArr2) {
        startProfilerNative(strArr, strArr2);
    }

    public static GeckoResult<byte[]> stopProfiler() {
        GeckoResult<byte[]> geckoResult = new GeckoResult<>();
        stopProfilerNative(geckoResult);
        return geckoResult;
    }

    @WrapForJNI
    public static String getDeviceInformation() {
        return Build.BRAND + " " + Build.MODEL;
    }
}
