package org.mozilla.gecko.process;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.Parcelable;
import android.os.RemoteException;
import org.mozilla.gecko.gfx.ICompositorSurfaceManager;
import org.mozilla.gecko.gfx.ISurfaceAllocator;

/* JADX INFO: loaded from: classes8.dex */
public interface IChildProcess extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.process.IChildProcess";
    public static final int STARTED_BUSY = 2;
    public static final int STARTED_FAIL = 1;
    public static final int STARTED_OK = 0;

    public static class Default implements IChildProcess {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public void crash() throws RemoteException {
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public ICompositorSurfaceManager getCompositorSurfaceManager() throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public int getPid() throws RemoteException {
            return 0;
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public ISurfaceAllocator getSurfaceAllocator(int i) throws RemoteException {
            return null;
        }

        @Override // org.mozilla.gecko.process.IChildProcess
        public int start(IProcessManager iProcessManager, String str, String[] strArr, Bundle bundle, int i, String str2, String str3, ParcelFileDescriptor[] parcelFileDescriptorArr) throws RemoteException {
            return 0;
        }
    }

    void crash() throws RemoteException;

    ICompositorSurfaceManager getCompositorSurfaceManager() throws RemoteException;

    int getPid() throws RemoteException;

    ISurfaceAllocator getSurfaceAllocator(int i) throws RemoteException;

    int start(IProcessManager iProcessManager, String str, String[] strArr, Bundle bundle, int i, String str2, String str3, ParcelFileDescriptor[] parcelFileDescriptorArr) throws RemoteException;

    public static abstract class Stub extends Binder implements IChildProcess {
        static final int TRANSACTION_crash = 3;
        static final int TRANSACTION_getCompositorSurfaceManager = 4;
        static final int TRANSACTION_getPid = 1;
        static final int TRANSACTION_getSurfaceAllocator = 5;
        static final int TRANSACTION_start = 2;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IChildProcess.DESCRIPTOR);
        }

        public static IChildProcess asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IChildProcess.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IChildProcess)) {
                return (IChildProcess) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IChildProcess.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IChildProcess.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                int pid = getPid();
                parcel2.writeNoException();
                parcel2.writeInt(pid);
            } else if (i == 2) {
                int iStart = start(IProcessManager.Stub.asInterface(parcel.readStrongBinder()), parcel.readString(), parcel.createStringArray(), (Bundle) _Parcel.readTypedObject(parcel, Bundle.CREATOR), parcel.readInt(), parcel.readString(), parcel.readString(), (ParcelFileDescriptor[]) parcel.createTypedArray(ParcelFileDescriptor.CREATOR));
                parcel2.writeNoException();
                parcel2.writeInt(iStart);
            } else if (i == 3) {
                crash();
                parcel2.writeNoException();
            } else if (i == 4) {
                ICompositorSurfaceManager compositorSurfaceManager = getCompositorSurfaceManager();
                parcel2.writeNoException();
                parcel2.writeStrongInterface(compositorSurfaceManager);
            } else if (i == 5) {
                ISurfaceAllocator surfaceAllocator = getSurfaceAllocator(parcel.readInt());
                parcel2.writeNoException();
                parcel2.writeStrongInterface(surfaceAllocator);
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements IChildProcess {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IChildProcess.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.process.IChildProcess
            public int getPid() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IChildProcess.DESCRIPTOR);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.process.IChildProcess
            public int start(IProcessManager iProcessManager, String str, String[] strArr, Bundle bundle, int i, String str2, String str3, ParcelFileDescriptor[] parcelFileDescriptorArr) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IChildProcess.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iProcessManager);
                    parcelObtain.writeString(str);
                    parcelObtain.writeStringArray(strArr);
                    _Parcel.writeTypedObject(parcelObtain, bundle, 0);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    parcelObtain.writeTypedArray(parcelFileDescriptorArr, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.process.IChildProcess
            public void crash() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IChildProcess.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.process.IChildProcess
            public ICompositorSurfaceManager getCompositorSurfaceManager() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IChildProcess.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return ICompositorSurfaceManager.Stub.asInterface(parcelObtain2.readStrongBinder());
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.process.IChildProcess
            public ISurfaceAllocator getSurfaceAllocator(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IChildProcess.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return ISurfaceAllocator.Stub.asInterface(parcelObtain2.readStrongBinder());
                } finally {
                    parcelObtain2.recycle();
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
