package org.mozilla.gecko.media;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes8.dex */
public interface ICodecCallbacks extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.media.ICodecCallbacks";

    public static class Default implements ICodecCallbacks {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.media.ICodecCallbacks
        public void onError(boolean z) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodecCallbacks
        public void onInputPending(long j) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodecCallbacks
        public void onInputQueued(long j) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodecCallbacks
        public void onOutput(Sample sample) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.ICodecCallbacks
        public void onOutputFormatChanged(FormatParam formatParam) throws RemoteException {
        }
    }

    void onError(boolean z) throws RemoteException;

    void onInputPending(long j) throws RemoteException;

    void onInputQueued(long j) throws RemoteException;

    void onOutput(Sample sample) throws RemoteException;

    void onOutputFormatChanged(FormatParam formatParam) throws RemoteException;

    public static abstract class Stub extends Binder implements ICodecCallbacks {
        static final int TRANSACTION_onError = 5;
        static final int TRANSACTION_onInputPending = 2;
        static final int TRANSACTION_onInputQueued = 1;
        static final int TRANSACTION_onOutput = 4;
        static final int TRANSACTION_onOutputFormatChanged = 3;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, ICodecCallbacks.DESCRIPTOR);
        }

        public static ICodecCallbacks asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ICodecCallbacks.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof ICodecCallbacks)) {
                return (ICodecCallbacks) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(ICodecCallbacks.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(ICodecCallbacks.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                onInputQueued(parcel.readLong());
            } else if (i == 2) {
                onInputPending(parcel.readLong());
            } else if (i == 3) {
                onOutputFormatChanged((FormatParam) _Parcel.readTypedObject(parcel, FormatParam.CREATOR));
            } else if (i == 4) {
                onOutput((Sample) _Parcel.readTypedObject(parcel, Sample.CREATOR));
            } else if (i == 5) {
                onError(parcel.readInt() != 0);
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements ICodecCallbacks {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ICodecCallbacks.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.media.ICodecCallbacks
            public void onInputQueued(long j) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodecCallbacks.DESCRIPTOR);
                    parcelObtain.writeLong(j);
                    this.mRemote.transact(1, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodecCallbacks
            public void onInputPending(long j) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodecCallbacks.DESCRIPTOR);
                    parcelObtain.writeLong(j);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodecCallbacks
            public void onOutputFormatChanged(FormatParam formatParam) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodecCallbacks.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, formatParam, 0);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodecCallbacks
            public void onOutput(Sample sample) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodecCallbacks.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, sample, 0);
                    this.mRemote.transact(4, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.ICodecCallbacks
            public void onError(boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICodecCallbacks.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(5, parcelObtain, null, 1);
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
