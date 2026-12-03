package org.mozilla.gecko.media;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import org.mozilla.gecko.gfx.GeckoSurface;

/* JADX INFO: loaded from: classes8.dex */
public interface ICodec extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.media.ICodec";

    public static class Default implements ICodec {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public boolean configure(FormatParam formatParam, GeckoSurface geckoSurface, int i, String str) throws RemoteException {
            return false;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public Sample dequeueInput(int i) throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void flush() throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public SampleBuffer getInputBuffer(int i) throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public SampleBuffer getOutputBuffer(int i) throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public boolean isAdaptivePlaybackSupported() throws RemoteException {
            return false;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public boolean isHardwareAccelerated() throws RemoteException {
            return false;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public boolean isTunneledPlaybackSupported() throws RemoteException {
            return false;
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void queueInput(Sample sample) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void release() throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void releaseOutput(Sample sample, boolean z) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void setBitrate(int i) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void setCallbacks(ICodecCallbacks iCodecCallbacks) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void start() throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodec
        public void stop() throws RemoteException {
        }
    }

    boolean configure(FormatParam formatParam, GeckoSurface geckoSurface, int i, String str) throws RemoteException;

    Sample dequeueInput(int i) throws RemoteException;

    void flush() throws RemoteException;

    SampleBuffer getInputBuffer(int i) throws RemoteException;

    SampleBuffer getOutputBuffer(int i) throws RemoteException;

    boolean isAdaptivePlaybackSupported() throws RemoteException;

    boolean isHardwareAccelerated() throws RemoteException;

    boolean isTunneledPlaybackSupported() throws RemoteException;

    void queueInput(Sample sample) throws RemoteException;

    void release() throws RemoteException;

    void releaseOutput(Sample sample, boolean z) throws RemoteException;

    void setBitrate(int i) throws RemoteException;

    void setCallbacks(ICodecCallbacks iCodecCallbacks) throws RemoteException;

    void start() throws RemoteException;

    void stop() throws RemoteException;

    public static abstract class Stub extends Binder implements ICodec {
        static final int TRANSACTION_configure = 2;
        static final int TRANSACTION_dequeueInput = 10;
        static final int TRANSACTION_flush = 8;
        static final int TRANSACTION_getInputBuffer = 12;
        static final int TRANSACTION_getOutputBuffer = 13;
        static final int TRANSACTION_isAdaptivePlaybackSupported = 3;
        static final int TRANSACTION_isHardwareAccelerated = 4;
        static final int TRANSACTION_isTunneledPlaybackSupported = 5;
        static final int TRANSACTION_queueInput = 11;
        static final int TRANSACTION_release = 9;
        static final int TRANSACTION_releaseOutput = 14;
        static final int TRANSACTION_setBitrate = 15;
        static final int TRANSACTION_setCallbacks = 1;
        static final int TRANSACTION_start = 6;
        static final int TRANSACTION_stop = 7;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, ICodec.DESCRIPTOR);
        }

        public static ICodec asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ICodec.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof ICodec)) {
                return (ICodec) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(ICodec.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(ICodec.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    setCallbacks(ICodecCallbacks.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 2:
                    FormatParam formatParam = (FormatParam) _Parcel.readTypedObject(parcel, FormatParam.CREATOR);
                    boolean zConfigure = configure(formatParam, (GeckoSurface) _Parcel.readTypedObject(parcel, GeckoSurface.CREATOR), parcel.readInt(), parcel.readString());
                    parcel2.writeNoException();
                    parcel2.writeInt(zConfigure ? 1 : 0);
                    _Parcel.writeTypedObject(parcel2, formatParam, 1);
                    return true;
                case 3:
                    boolean zIsAdaptivePlaybackSupported = isAdaptivePlaybackSupported();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsAdaptivePlaybackSupported ? 1 : 0);
                    return true;
                case 4:
                    boolean zIsHardwareAccelerated = isHardwareAccelerated();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsHardwareAccelerated ? 1 : 0);
                    return true;
                case 5:
                    boolean zIsTunneledPlaybackSupported = isTunneledPlaybackSupported();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsTunneledPlaybackSupported ? 1 : 0);
                    return true;
                case 6:
                    start();
                    parcel2.writeNoException();
                    return true;
                case 7:
                    stop();
                    parcel2.writeNoException();
                    return true;
                case 8:
                    flush();
                    parcel2.writeNoException();
                    return true;
                case 9:
                    release();
                    parcel2.writeNoException();
                    return true;
                case 10:
                    Sample sampleDequeueInput = dequeueInput(parcel.readInt());
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, sampleDequeueInput, 1);
                    return true;
                case 11:
                    queueInput((Sample) _Parcel.readTypedObject(parcel, Sample.CREATOR));
                    return true;
                case 12:
                    SampleBuffer inputBuffer = getInputBuffer(parcel.readInt());
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, inputBuffer, 1);
                    return true;
                case 13:
                    SampleBuffer outputBuffer = getOutputBuffer(parcel.readInt());
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, outputBuffer, 1);
                    return true;
                case 14:
                    releaseOutput((Sample) _Parcel.readTypedObject(parcel, Sample.CREATOR), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 15:
                    setBitrate(parcel.readInt());
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements ICodec {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ICodec.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void setCallbacks(ICodecCallbacks iCodecCallbacks) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iCodecCallbacks);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public boolean configure(FormatParam formatParam, GeckoSurface geckoSurface, int i, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, formatParam, 0);
                    _Parcel.writeTypedObject(parcelObtain, geckoSurface, 0);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    boolean z = parcelObtain2.readInt() != 0;
                    if (parcelObtain2.readInt() != 0) {
                        formatParam.readFromParcel(parcelObtain2);
                    }
                    return z;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public boolean isAdaptivePlaybackSupported() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public boolean isHardwareAccelerated() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public boolean isTunneledPlaybackSupported() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void start() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void stop() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void flush() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(8, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void release() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    this.mRemote.transact(9, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public Sample dequeueInput(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(10, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (Sample) _Parcel.readTypedObject(parcelObtain2, Sample.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void queueInput(Sample sample) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, sample, 0);
                    this.mRemote.transact(11, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public SampleBuffer getInputBuffer(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(12, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (SampleBuffer) _Parcel.readTypedObject(parcelObtain2, SampleBuffer.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public SampleBuffer getOutputBuffer(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(13, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (SampleBuffer) _Parcel.readTypedObject(parcelObtain2, SampleBuffer.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void releaseOutput(Sample sample, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, sample, 0);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(14, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodec
            public void setBitrate(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodec.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(15, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }
    }

    public static class _Parcel {
        /* JADX INFO: Access modifiers changed from: private */
        public static <T> T readTypedObject(Parcel parcel, Parcelable.Creator<T> creator) {
            if (parcel.readInt() != 0) {
                return creator.createFromParcel(parcel);
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static <T extends Parcelable> void writeTypedObject(Parcel parcel, T t, int i) {
            if (t != null) {
                parcel.writeInt(1);
                t.writeToParcel(parcel, i);
            } else {
                parcel.writeInt(0);
            }
        }
    }
}
