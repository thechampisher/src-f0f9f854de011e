package androidx.media3.common.video;

import android.hardware.HardwareBuffer;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import com.google.common.base.Preconditions;
import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.Queue;

/* JADX INFO: loaded from: classes6.dex */
public final class HardwareBufferPool {
    private int allocatedBufferCount;
    private final int capacity;
    private boolean isReleased;
    private final Object lock = new Object();
    private final Queue<HardwareBufferWithFence> pool;
    private Runnable wakeupListener;

    private static long adjustUsageFlags(long j) {
        return j | 256;
    }

    public static final class HardwareBufferWithFence {
        public final SyncFenceWrapper acquireFence;
        public final HardwareBuffer hardwareBuffer;

        public HardwareBufferWithFence(HardwareBuffer hardwareBuffer, SyncFenceWrapper syncFenceWrapper) {
            this.hardwareBuffer = hardwareBuffer;
            this.acquireFence = syncFenceWrapper;
        }
    }

    public HardwareBufferPool(int i) {
        this.capacity = i;
        this.pool = new ArrayDeque(i);
    }

    public HardwareBufferWithFence get(Format format, long j, Runnable runnable) {
        synchronized (this.lock) {
            if (this.isReleased) {
                return null;
            }
            while (true) {
                HardwareBufferWithFence hardwareBufferWithFencePoll = this.pool.poll();
                if (hardwareBufferWithFencePoll != null) {
                    HardwareBuffer hardwareBuffer = hardwareBufferWithFencePoll.hardwareBuffer;
                    if (isCompatible(hardwareBuffer, format, j)) {
                        return hardwareBufferWithFencePoll;
                    }
                    hardwareBuffer.close();
                    closeFence(hardwareBufferWithFencePoll.acquireFence);
                    this.allocatedBufferCount--;
                } else {
                    int i = this.allocatedBufferCount;
                    if (i >= this.capacity) {
                        this.wakeupListener = runnable;
                        return null;
                    }
                    this.allocatedBufferCount = i + 1;
                    return createNewBufferWithFence(format, j);
                }
            }
        }
    }

    public void recycle(HardwareBuffer hardwareBuffer, SyncFenceWrapper syncFenceWrapper) {
        Preconditions.checkArgument(!hardwareBuffer.isClosed());
        closeFence(syncFenceWrapper);
        synchronized (this.lock) {
            if (this.isReleased) {
                hardwareBuffer.close();
                closeFence(syncFenceWrapper);
                return;
            }
            Runnable runnable = null;
            if (!poolContainsBuffer(hardwareBuffer)) {
                this.pool.add(new HardwareBufferWithFence(hardwareBuffer, null));
                Runnable runnable2 = this.wakeupListener;
                if (runnable2 != null) {
                    this.wakeupListener = null;
                    runnable = runnable2;
                }
            }
            if (runnable != null) {
                runnable.run();
            }
        }
    }

    public void release() {
        synchronized (this.lock) {
            if (this.isReleased) {
                return;
            }
            this.isReleased = true;
            while (true) {
                HardwareBufferWithFence hardwareBufferWithFencePoll = this.pool.poll();
                if (hardwareBufferWithFencePoll == null) {
                    return;
                }
                hardwareBufferWithFencePoll.hardwareBuffer.close();
                closeFence(hardwareBufferWithFencePoll.acquireFence);
            }
        }
    }

    private static HardwareBufferWithFence createNewBufferWithFence(Format format, long j) {
        HardwareBuffer hardwareBufferCreate = HardwareBuffer.create(format.width, format.height, getPixelFormat(format), 1, adjustUsageFlags(j));
        Preconditions.checkState(!hardwareBufferCreate.isClosed());
        return new HardwareBufferWithFence(hardwareBufferCreate, null);
    }

    private boolean poolContainsBuffer(HardwareBuffer hardwareBuffer) {
        Iterator<HardwareBufferWithFence> it = this.pool.iterator();
        while (it.hasNext()) {
            if (it.next().hardwareBuffer == hardwareBuffer) {
                return true;
            }
        }
        return false;
    }

    private void closeFence(SyncFenceWrapper syncFenceWrapper) {
        if (syncFenceWrapper != null) {
            syncFenceWrapper.close();
        }
    }

    private static boolean isCompatible(HardwareBuffer hardwareBuffer, Format format, long j) {
        return hardwareBuffer.getWidth() == format.width && hardwareBuffer.getHeight() == format.height && hardwareBuffer.getFormat() == getPixelFormat(format) && hardwareBuffer.getUsage() == adjustUsageFlags(j);
    }

    private static int getPixelFormat(Format format) {
        if (format.pixelFormat != -1) {
            return format.pixelFormat;
        }
        return ColorInfo.isTransferHdr(format.colorInfo) ? 43 : 1;
    }
}
