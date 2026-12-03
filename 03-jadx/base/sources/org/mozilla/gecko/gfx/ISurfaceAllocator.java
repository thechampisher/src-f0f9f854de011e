package org.mozilla.gecko.gfx;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes8.dex */
public interface ISurfaceAllocator extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.gfx.ISurfaceAllocator";

    public static class Default implements ISurfaceAllocator {
        @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
        public GeckoSurface acquireSurface(int i, int i2, boolean z) throws RemoteException {
            return null;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
        public void configureSync(SyncConfig syncConfig) throws RemoteException {
        }

        @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
        public void releaseSurface(long j) throws RemoteException {
        }

        @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
        public void sync(long j) throws RemoteException {
        }
    }

    GeckoSurface acquireSurface(int i, int i2, boolean z) throws RemoteException;

    void configureSync(SyncConfig syncConfig) throws RemoteException;

    void releaseSurface(long j) throws RemoteException;

    void sync(long j) throws RemoteException;

    public static abstract class Stub extends Binder implements ISurfaceAllocator {
        static final int TRANSACTION_acquireSurface = 1;
        static final int TRANSACTION_configureSync = 3;
        static final int TRANSACTION_releaseSurface = 2;
        static final int TRANSACTION_sync = 4;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, ISurfaceAllocator.DESCRIPTOR);
        }

        public static ISurfaceAllocator asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ISurfaceAllocator.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof ISurfaceAllocator)) {
                return (ISurfaceAllocator) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(ISurfaceAllocator.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(ISurfaceAllocator.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                GeckoSurface geckoSurfaceAcquireSurface = acquireSurface(parcel.readInt(), parcel.readInt(), parcel.readInt() != 0);
                parcel2.writeNoException();
                _Parcel.writeTypedObject(parcel2, geckoSurfaceAcquireSurface, 1);
            } else if (i == 2) {
                releaseSurface(parcel.readLong());
                parcel2.writeNoException();
            } else if (i == 3) {
                configureSync((SyncConfig) _Parcel.readTypedObject(parcel, SyncConfig.CREATOR));
                parcel2.writeNoException();
            } else if (i == 4) {
                sync(parcel.readLong());
                parcel2.writeNoException();
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements ISurfaceAllocator {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ISurfaceAllocator.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
            public GeckoSurface acquireSurface(int i, int i2, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ISurfaceAllocator.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (GeckoSurface) _Parcel.readTypedObject(parcelObtain2, GeckoSurface.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
            public void releaseSurface(long j) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ISurfaceAllocator.DESCRIPTOR);
                    parcelObtain.writeLong(j);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
            public void configureSync(SyncConfig syncConfig) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ISurfaceAllocator.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, syncConfig, 0);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
            public void sync(long j) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ISurfaceAllocator.DESCRIPTOR);
                    parcelObtain.writeLong(j);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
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
