package org.mozilla.gecko.process;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import org.mozilla.gecko.IGeckoEditableChild;
import org.mozilla.gecko.gfx.ISurfaceAllocator;

/* JADX INFO: loaded from: classes8.dex */
public interface IProcessManager extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.process.IProcessManager";

    public static class Default implements IProcessManager {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.process.IProcessManager
        public void getEditableParent(IGeckoEditableChild iGeckoEditableChild, long j, long j2) throws RemoteException {
        }

        @Override // org.mozilla.gecko.process.IProcessManager
        public ISurfaceAllocator getSurfaceAllocator() throws RemoteException {
            return null;
        }
    }

    void getEditableParent(IGeckoEditableChild iGeckoEditableChild, long j, long j2) throws RemoteException;

    ISurfaceAllocator getSurfaceAllocator() throws RemoteException;

    public static abstract class Stub extends Binder implements IProcessManager {
        static final int TRANSACTION_getEditableParent = 1;
        static final int TRANSACTION_getSurfaceAllocator = 2;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IProcessManager.DESCRIPTOR);
        }

        public static IProcessManager asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IProcessManager.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IProcessManager)) {
                return (IProcessManager) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IProcessManager.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IProcessManager.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                getEditableParent(IGeckoEditableChild.Stub.asInterface(parcel.readStrongBinder()), parcel.readLong(), parcel.readLong());
                parcel2.writeNoException();
            } else if (i == 2) {
                ISurfaceAllocator surfaceAllocator = getSurfaceAllocator();
                parcel2.writeNoException();
                parcel2.writeStrongInterface(surfaceAllocator);
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements IProcessManager {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IProcessManager.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.process.IProcessManager
            public void getEditableParent(IGeckoEditableChild iGeckoEditableChild, long j, long j2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IProcessManager.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iGeckoEditableChild);
                    parcelObtain.writeLong(j);
                    parcelObtain.writeLong(j2);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.process.IProcessManager
            public ISurfaceAllocator getSurfaceAllocator() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IProcessManager.DESCRIPTOR);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return ISurfaceAllocator.Stub.asInterface(parcelObtain2.readStrongBinder());
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }
}
