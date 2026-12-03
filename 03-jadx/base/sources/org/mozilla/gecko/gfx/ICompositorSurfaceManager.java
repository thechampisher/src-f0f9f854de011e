package org.mozilla.gecko.gfx;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.view.Surface;

/* JADX INFO: loaded from: classes8.dex */
public interface ICompositorSurfaceManager extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.gfx.ICompositorSurfaceManager";

    public static class Default implements ICompositorSurfaceManager {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.gfx.ICompositorSurfaceManager
        public void onSurfaceChanged(int i, Surface surface) throws RemoteException {
        }
    }

    void onSurfaceChanged(int i, Surface surface) throws RemoteException;

    public static abstract class Stub extends Binder implements ICompositorSurfaceManager {
        static final int TRANSACTION_onSurfaceChanged = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, ICompositorSurfaceManager.DESCRIPTOR);
        }

        public static ICompositorSurfaceManager asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ICompositorSurfaceManager.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof ICompositorSurfaceManager)) {
                return (ICompositorSurfaceManager) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(ICompositorSurfaceManager.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(ICompositorSurfaceManager.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                onSurfaceChanged(parcel.readInt(), (Surface) _Parcel.readTypedObject(parcel, Surface.CREATOR));
                parcel2.writeNoException();
                return true;
            }
            return super.onTransact(i, parcel, parcel2, i2);
        }

        private static class Proxy implements ICompositorSurfaceManager {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ICompositorSurfaceManager.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.gfx.ICompositorSurfaceManager
            public void onSurfaceChanged(int i, Surface surface) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICompositorSurfaceManager.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    _Parcel.writeTypedObject(parcelObtain, surface, 0);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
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
