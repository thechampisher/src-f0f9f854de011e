package org.mozilla.gecko;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.view.KeyEvent;

/* JADX INFO: loaded from: classes6.dex */
public interface IGeckoEditableChild extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.IGeckoEditableChild";

    public static class Default implements IGeckoEditableChild {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeAddCompositionRange(int i, int i2, int i3, int i4, int i5, boolean z, int i6, int i7, int i8) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeInsertImage(byte[] bArr, String str) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeReplaceText(int i, int i2, String str) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeRequestCommit() throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeRequestCursorUpdates(int i) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeSynchronize() throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onImeUpdateComposition(int i, int i2, int i3) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void onKeyEvent(int i, int i2, int i3, int i4, int i5, long j, int i6, int i7, int i8, boolean z, KeyEvent keyEvent) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableChild
        public void transferParent(IGeckoEditableParent iGeckoEditableParent) throws RemoteException {
        }
    }

    void onImeAddCompositionRange(int i, int i2, int i3, int i4, int i5, boolean z, int i6, int i7, int i8) throws RemoteException;

    void onImeInsertImage(byte[] bArr, String str) throws RemoteException;

    void onImeReplaceText(int i, int i2, String str) throws RemoteException;

    void onImeRequestCommit() throws RemoteException;

    void onImeRequestCursorUpdates(int i) throws RemoteException;

    void onImeSynchronize() throws RemoteException;

    void onImeUpdateComposition(int i, int i2, int i3) throws RemoteException;

    void onKeyEvent(int i, int i2, int i3, int i4, int i5, long j, int i6, int i7, int i8, boolean z, KeyEvent keyEvent) throws RemoteException;

    void transferParent(IGeckoEditableParent iGeckoEditableParent) throws RemoteException;

    public static abstract class Stub extends Binder implements IGeckoEditableChild {
        static final int TRANSACTION_onImeAddCompositionRange = 5;
        static final int TRANSACTION_onImeInsertImage = 9;
        static final int TRANSACTION_onImeReplaceText = 4;
        static final int TRANSACTION_onImeRequestCommit = 8;
        static final int TRANSACTION_onImeRequestCursorUpdates = 7;
        static final int TRANSACTION_onImeSynchronize = 3;
        static final int TRANSACTION_onImeUpdateComposition = 6;
        static final int TRANSACTION_onKeyEvent = 2;
        static final int TRANSACTION_transferParent = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IGeckoEditableChild.DESCRIPTOR);
        }

        public static IGeckoEditableChild asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IGeckoEditableChild.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IGeckoEditableChild)) {
                return (IGeckoEditableChild) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IGeckoEditableChild.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IGeckoEditableChild.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    transferParent(IGeckoEditableParent.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 2:
                    int i3 = parcel.readInt();
                    int i4 = parcel.readInt();
                    int i5 = parcel.readInt();
                    int i6 = parcel.readInt();
                    int i7 = parcel.readInt();
                    long j = parcel.readLong();
                    int i8 = parcel.readInt();
                    int i9 = parcel.readInt();
                    boolean z = false;
                    int i10 = parcel.readInt();
                    if (parcel.readInt() != 0) {
                        z = true;
                    }
                    onKeyEvent(i3, i4, i5, i6, i7, j, i8, i9, i10, z, (KeyEvent) _Parcel.readTypedObject(parcel, KeyEvent.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 3:
                    onImeSynchronize();
                    parcel2.writeNoException();
                    return true;
                case 4:
                    onImeReplaceText(parcel.readInt(), parcel.readInt(), parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 5:
                    onImeAddCompositionRange(parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt() != 0, parcel.readInt(), parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 6:
                    onImeUpdateComposition(parcel.readInt(), parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 7:
                    onImeRequestCursorUpdates(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 8:
                    onImeRequestCommit();
                    parcel2.writeNoException();
                    return true;
                case 9:
                    onImeInsertImage(parcel.createByteArray(), parcel.readString());
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IGeckoEditableChild {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IGeckoEditableChild.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void transferParent(IGeckoEditableParent iGeckoEditableParent) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iGeckoEditableParent);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onKeyEvent(int i, int i2, int i3, int i4, int i5, long j, int i6, int i7, int i8, boolean z, KeyEvent keyEvent) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(i3);
                    parcelObtain.writeInt(i4);
                    parcelObtain.writeInt(i5);
                    parcelObtain.writeLong(j);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i7);
                    parcelObtain.writeInt(i8);
                    parcelObtain.writeInt(z ? 1 : 0);
                    _Parcel.writeTypedObject(parcelObtain, keyEvent, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeSynchronize() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeReplaceText(int i, int i2, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeAddCompositionRange(int i, int i2, int i3, int i4, int i5, boolean z, int i6, int i7, int i8) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(i3);
                    parcelObtain.writeInt(i4);
                    parcelObtain.writeInt(i5);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i7);
                    parcelObtain.writeInt(i8);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeUpdateComposition(int i, int i2, int i3) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(i3);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeRequestCursorUpdates(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeRequestCommit() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    this.mRemote.transact(8, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableChild
            public void onImeInsertImage(byte[] bArr, String str) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableChild.DESCRIPTOR);
                    parcelObtain.writeByteArray(bArr);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(9, parcelObtain, parcelObtain2, 0);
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
