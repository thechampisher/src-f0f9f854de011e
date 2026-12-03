package org.mozilla.gecko.media;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes8.dex */
public interface IMediaManager extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.media.IMediaManager";

    public static class Default implements IMediaManager {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.media.IMediaManager
        public ICodec createCodec() throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.media.IMediaManager
        public IMediaDrmBridge createRemoteMediaDrmBridge(String str, String str2) throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.media.IMediaManager
        public void endRequest() throws RemoteException {
        }
    }

    ICodec createCodec() throws RemoteException;

    IMediaDrmBridge createRemoteMediaDrmBridge(String str, String str2) throws RemoteException;

    void endRequest() throws RemoteException;

    public static abstract class Stub extends Binder implements IMediaManager {
        static final int TRANSACTION_createCodec = 1;
        static final int TRANSACTION_createRemoteMediaDrmBridge = 2;
        static final int TRANSACTION_endRequest = 3;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IMediaManager.DESCRIPTOR);
        }

        public static IMediaManager asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IMediaManager.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IMediaManager)) {
                return (IMediaManager) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IMediaManager.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IMediaManager.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                ICodec iCodecCreateCodec = createCodec();
                parcel2.writeNoException();
                parcel2.writeStrongInterface(iCodecCreateCodec);
            } else if (i == 2) {
                IMediaDrmBridge iMediaDrmBridgeCreateRemoteMediaDrmBridge = createRemoteMediaDrmBridge(parcel.readString(), parcel.readString());
                parcel2.writeNoException();
                parcel2.writeStrongInterface(iMediaDrmBridgeCreateRemoteMediaDrmBridge);
            } else if (i == 3) {
                endRequest();
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements IMediaManager {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IMediaManager.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.media.IMediaManager
            public ICodec createCodec() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaManager.DESCRIPTOR);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return ICodec.Stub.asInterface(parcelObtain2.readStrongBinder());
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaManager
            public IMediaDrmBridge createRemoteMediaDrmBridge(String str, String str2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaManager.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return IMediaDrmBridge.Stub.asInterface(parcelObtain2.readStrongBinder());
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.media.IMediaManager
            public void endRequest() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IMediaManager.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }
    }
}
