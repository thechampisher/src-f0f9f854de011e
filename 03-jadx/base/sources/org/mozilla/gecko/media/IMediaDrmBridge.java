package org.mozilla.gecko.media;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes8.dex */
public interface IMediaDrmBridge extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.media.IMediaDrmBridge";

    public static class Default implements IMediaDrmBridge {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void closeSession(int i, String str) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void createSession(int i, int i2, String str, byte[] bArr) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void release() throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void setCallbacks(IMediaDrmBridgeCallbacks iMediaDrmBridgeCallbacks) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void setServerCertificate(byte[] bArr) throws RemoteException {
        }

        @Override // org.mozilla.gecko.media.IMediaDrmBridge
        public void updateSession(int i, String str, byte[] bArr) throws RemoteException {
        }
    }

    void closeSession(int i, String str) throws RemoteException;

    void createSession(int i, int i2, String str, byte[] bArr) throws RemoteException;

    void release() throws RemoteException;

    void setCallbacks(IMediaDrmBridgeCallbacks iMediaDrmBridgeCallbacks) throws RemoteException;

    void setServerCertificate(byte[] bArr) throws RemoteException;

    void updateSession(int i, String str, byte[] bArr) throws RemoteException;

    public static abstract class Stub extends Binder implements IMediaDrmBridge {
        static final int TRANSACTION_closeSession = 4;
        static final int TRANSACTION_createSession = 2;
        static final int TRANSACTION_release = 5;
        static final int TRANSACTION_setCallbacks = 1;
        static final int TRANSACTION_setServerCertificate = 6;
        static final int TRANSACTION_updateSession = 3;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IMediaDrmBridge.DESCRIPTOR);
        }

        public static IMediaDrmBridge asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IMediaDrmBridge.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IMediaDrmBridge)) {
                return (IMediaDrmBridge) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IMediaDrmBridge.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IMediaDrmBridge.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    setCallbacks(IMediaDrmBridgeCallbacks.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 2:
                    createSession(parcel.readInt(), parcel.readInt(), parcel.readString(), parcel.createByteArray());
                    return true;
                case 3:
                    updateSession(parcel.readInt(), parcel.readString(), parcel.createByteArray());
                    return true;
                case 4:
                    closeSession(parcel.readInt(), parcel.readString());
                    return true;
                case 5:
                    release();
                    return true;
                case 6:
                    setServerCertificate(parcel.createByteArray());
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IMediaDrmBridge {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IMediaDrmBridge.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void setCallbacks(IMediaDrmBridgeCallbacks iMediaDrmBridgeCallbacks) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iMediaDrmBridgeCallbacks);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void createSession(int i, int i2, String str, byte[] bArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeString(str);
                    parcelObtain.writeByteArray(bArr);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void updateSession(int i, String str, byte[] bArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str);
                    parcelObtain.writeByteArray(bArr);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void closeSession(int i, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(4, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void release() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    this.mRemote.transact(5, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaDrmBridge
            public void setServerCertificate(byte[] bArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaDrmBridge.DESCRIPTOR);
                    parcelObtain.writeByteArray(bArr);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }
}
