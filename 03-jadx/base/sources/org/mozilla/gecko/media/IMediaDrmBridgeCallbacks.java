package org.mozilla.gecko.media;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes8.dex */
public interface IMediaDrmBridgeCallbacks extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks";

    public static class Default implements IMediaDrmBridgeCallbacks {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onRejectPromise(int i, String str) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionBatchedKeyChanged(byte[] bArr, SessionKeyInfo[] sessionKeyInfoArr) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionClosed(int i, byte[] bArr) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionCreated(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionError(byte[] bArr, String str) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionMessage(byte[] bArr, int i, byte[] bArr2) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
        public void onSessionUpdated(int i, byte[] bArr) throws RemoteException {
        }
    }

    void onRejectPromise(int i, String str) throws RemoteException;

    void onSessionBatchedKeyChanged(byte[] bArr, SessionKeyInfo[] sessionKeyInfoArr) throws RemoteException;

    void onSessionClosed(int i, byte[] bArr) throws RemoteException;

    void onSessionCreated(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException;

    void onSessionError(byte[] bArr, String str) throws RemoteException;

    void onSessionMessage(byte[] bArr, int i, byte[] bArr2) throws RemoteException;

    void onSessionUpdated(int i, byte[] bArr) throws RemoteException;

    public static abstract class Stub extends Binder implements IMediaDrmBridgeCallbacks {
        static final int TRANSACTION_onRejectPromise = 7;
        static final int TRANSACTION_onSessionBatchedKeyChanged = 6;
        static final int TRANSACTION_onSessionClosed = 3;
        static final int TRANSACTION_onSessionCreated = 1;
        static final int TRANSACTION_onSessionError = 5;
        static final int TRANSACTION_onSessionMessage = 4;
        static final int TRANSACTION_onSessionUpdated = 2;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IMediaDrmBridgeCallbacks.DESCRIPTOR);
        }

        public static IMediaDrmBridgeCallbacks asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IMediaDrmBridgeCallbacks.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IMediaDrmBridgeCallbacks)) {
                return (IMediaDrmBridgeCallbacks) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IMediaDrmBridgeCallbacks.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    onSessionCreated(parcel.readInt(), parcel.readInt(), parcel.createByteArray(), parcel.createByteArray());
                    return true;
                case 2:
                    onSessionUpdated(parcel.readInt(), parcel.createByteArray());
                    return true;
                case 3:
                    onSessionClosed(parcel.readInt(), parcel.createByteArray());
                    return true;
                case 4:
                    onSessionMessage(parcel.createByteArray(), parcel.readInt(), parcel.createByteArray());
                    return true;
                case 5:
                    onSessionError(parcel.createByteArray(), parcel.readString());
                    return true;
                case 6:
                    onSessionBatchedKeyChanged(parcel.createByteArray(), (SessionKeyInfo[]) parcel.createTypedArray(SessionKeyInfo.CREATOR));
                    return true;
                case 7:
                    onRejectPromise(parcel.readInt(), parcel.readString());
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IMediaDrmBridgeCallbacks {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IMediaDrmBridgeCallbacks.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionCreated(int i, int i2, byte[] bArr, byte[] bArr2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeByteArray(bArr2);
                    this.mRemote.transact(1, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionUpdated(int i, byte[] bArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionClosed(int i, byte[] bArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionMessage(byte[] bArr, int i, byte[] bArr2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeByteArray(bArr2);
                    this.mRemote.transact(4, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionError(byte[] bArr, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(5, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onSessionBatchedKeyChanged(byte[] bArr, SessionKeyInfo[] sessionKeyInfoArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeTypedArray(sessionKeyInfoArr, 0);
                    this.mRemote.transact(6, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridgeCallbacks
            public void onRejectPromise(int i, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridgeCallbacks.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(7, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }
    }
}
