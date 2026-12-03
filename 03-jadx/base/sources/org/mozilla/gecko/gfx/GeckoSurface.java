package org.mozilla.gecko.gfx;

import android.os.Parcel;
import android.os.Parcelable;
import android.os.Process;
import android.view.Surface;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes8.dex */
public final class GeckoSurface implements Parcelable {
    public static final Parcelable.Creator<GeckoSurface> CREATOR = new Parcelable.Creator<GeckoSurface>() { // from class: org.mozilla.gecko.gfx.GeckoSurface.1
        @Override // android.os.Parcelable.Creator
        public GeckoSurface createFromParcel(Parcel parcel) {
            return new GeckoSurface(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public GeckoSurface[] newArray(int i) {
            return new GeckoSurface[i];
        }
    };
    private static final String LOGTAG = "GeckoSurface";
    private long mHandle;
    private volatile boolean mIsAvailable;
    private volatile boolean mIsReleased;
    private boolean mIsSingleBuffer;
    private int mMyPid;
    private boolean mOwned;
    private Surface mSurface;
    private GeckoSurface mSyncSurface;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @WrapForJNI(exceptionMode = "nsresult")
    public GeckoSurface(GeckoSurfaceTexture geckoSurfaceTexture) {
        this.mOwned = true;
        this.mIsReleased = false;
        this.mSurface = new Surface(geckoSurfaceTexture);
        this.mHandle = geckoSurfaceTexture.getHandle();
        this.mIsSingleBuffer = geckoSurfaceTexture.isSingleBuffer();
        this.mIsAvailable = true;
        this.mMyPid = Process.myPid();
    }

    public GeckoSurface(Parcel parcel) {
        this.mOwned = true;
        this.mIsReleased = false;
        this.mSurface = (Surface) Surface.CREATOR.createFromParcel(parcel);
        this.mHandle = parcel.readLong();
        this.mIsSingleBuffer = parcel.readByte() == 1;
        this.mIsAvailable = parcel.readByte() == 1;
        this.mMyPid = parcel.readInt();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        this.mSurface.writeToParcel(parcel, i);
        if ((i & 1) == 0) {
            this.mSurface.release();
        }
        this.mOwned = false;
        parcel.writeLong(this.mHandle);
        parcel.writeByte(this.mIsSingleBuffer ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.mIsAvailable ? (byte) 1 : (byte) 0);
        parcel.writeInt(this.mMyPid);
    }

    public void release() {
        if (this.mIsReleased) {
            return;
        }
        this.mIsReleased = true;
        GeckoSurface geckoSurface = this.mSyncSurface;
        if (geckoSurface != null) {
            geckoSurface.release();
            GeckoSurfaceTexture geckoSurfaceTextureLookup = GeckoSurfaceTexture.lookup(this.mSyncSurface.getHandle());
            if (geckoSurfaceTextureLookup != null) {
                geckoSurfaceTextureLookup.decrementUse();
            }
            this.mSyncSurface = null;
        }
        if (this.mOwned) {
            this.mSurface.release();
        }
    }

    @WrapForJNI
    public long getHandle() {
        return this.mHandle;
    }

    @WrapForJNI
    public Surface getSurface() {
        return this.mSurface;
    }

    @WrapForJNI
    public boolean getAvailable() {
        return this.mIsAvailable;
    }

    @WrapForJNI
    public boolean isReleased() {
        return this.mIsReleased;
    }

    @WrapForJNI
    public void setAvailable(boolean z) {
        this.mIsAvailable = z;
    }

    boolean inProcess() {
        return Process.myPid() == this.mMyPid;
    }

    SyncConfig initSyncSurface(int i, int i2) {
        if (GeckoSurfaceTexture.lookup(this.mHandle) != null) {
            throw new AssertionError("texture#" + this.mHandle + " already in use.");
        }
        GeckoSurfaceTexture geckoSurfaceTextureAcquire = GeckoSurfaceTexture.acquire(true, this.mHandle);
        if (geckoSurfaceTextureAcquire == null) {
            return null;
        }
        geckoSurfaceTextureAcquire.setDefaultBufferSize(i, i2);
        geckoSurfaceTextureAcquire.track(this.mHandle);
        this.mSyncSurface = new GeckoSurface(geckoSurfaceTextureAcquire);
        return new SyncConfig(this.mHandle, this.mSyncSurface, i, i2);
    }
}
