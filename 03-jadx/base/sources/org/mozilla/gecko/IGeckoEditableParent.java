package org.mozilla.gecko;

import android.graphics.RectF;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.KeyEvent;

/* JADX INFO: loaded from: classes6.dex */
public interface IGeckoEditableParent extends IInterface {
    public static final String DESCRIPTOR = "org.mozilla.gecko.IGeckoEditableParent";

    public static class Default implements IGeckoEditableParent {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void notifyIME(IGeckoEditableChild iGeckoEditableChild, int i) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void notifyIMEContext(IBinder iBinder, int i, String str, String str2, String str3, String str4, boolean z, int i2) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void onDefaultKeyEvent(IBinder iBinder, KeyEvent keyEvent) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void onSelectionChange(IBinder iBinder, int i, int i2, boolean z) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void onTextChange(IBinder iBinder, CharSequence charSequence, int i, int i2, boolean z) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void setDefaultChild(IGeckoEditableChild iGeckoEditableChild) throws RemoteException {
        }

        @Override // org.mozilla.gecko.IGeckoEditableParent
        public void updateCompositionRects(IBinder iBinder, RectF[] rectFArr, RectF rectF) throws RemoteException {
        }
    }

    void notifyIME(IGeckoEditableChild iGeckoEditableChild, int i) throws RemoteException;

    void notifyIMEContext(IBinder iBinder, int i, String str, String str2, String str3, String str4, boolean z, int i2) throws RemoteException;

    void onDefaultKeyEvent(IBinder iBinder, KeyEvent keyEvent) throws RemoteException;

    void onSelectionChange(IBinder iBinder, int i, int i2, boolean z) throws RemoteException;

    void onTextChange(IBinder iBinder, CharSequence charSequence, int i, int i2, boolean z) throws RemoteException;

    void setDefaultChild(IGeckoEditableChild iGeckoEditableChild) throws RemoteException;

    void updateCompositionRects(IBinder iBinder, RectF[] rectFArr, RectF rectF) throws RemoteException;

    public static abstract class Stub extends Binder implements IGeckoEditableParent {
        static final int TRANSACTION_notifyIME = 2;
        static final int TRANSACTION_notifyIMEContext = 3;
        static final int TRANSACTION_onDefaultKeyEvent = 6;
        static final int TRANSACTION_onSelectionChange = 4;
        static final int TRANSACTION_onTextChange = 5;
        static final int TRANSACTION_setDefaultChild = 1;
        static final int TRANSACTION_updateCompositionRects = 7;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IGeckoEditableParent.DESCRIPTOR);
        }

        public static IGeckoEditableParent asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IGeckoEditableParent.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IGeckoEditableParent)) {
                return (IGeckoEditableParent) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IGeckoEditableParent.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IGeckoEditableParent.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    setDefaultChild(IGeckoEditableChild.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 2:
                    notifyIME(IGeckoEditableChild.Stub.asInterface(parcel.readStrongBinder()), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 3:
                    IBinder strongBinder = parcel.readStrongBinder();
                    int i3 = parcel.readInt();
                    String string = parcel.readString();
                    String string2 = parcel.readString();
                    String string3 = parcel.readString();
                    boolean z = false;
                    String string4 = parcel.readString();
                    if (parcel.readInt() != 0) {
                        z = true;
                    }
                    notifyIMEContext(strongBinder, i3, string, string2, string3, string4, z, parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 4:
                    boolean z2 = false;
                    IBinder strongBinder2 = parcel.readStrongBinder();
                    int i4 = parcel.readInt();
                    int i5 = parcel.readInt();
                    if (parcel.readInt() != 0) {
                        z2 = true;
                    }
                    onSelectionChange(strongBinder2, i4, i5, z2);
                    parcel2.writeNoException();
                    return true;
                case 5:
                    IBinder strongBinder3 = parcel.readStrongBinder();
                    CharSequence charSequence = (CharSequence) _Parcel.readTypedObject(parcel, TextUtils.CHAR_SEQUENCE_CREATOR);
                    boolean z3 = false;
                    int i6 = parcel.readInt();
                    int i7 = parcel.readInt();
                    if (parcel.readInt() != 0) {
                        z3 = true;
                    }
                    onTextChange(strongBinder3, charSequence, i6, i7, z3);
                    parcel2.writeNoException();
                    return true;
                case 6:
                    onDefaultKeyEvent(parcel.readStrongBinder(), (KeyEvent) _Parcel.readTypedObject(parcel, KeyEvent.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 7:
                    updateCompositionRects(parcel.readStrongBinder(), (RectF[]) parcel.createTypedArray(RectF.CREATOR), (RectF) _Parcel.readTypedObject(parcel, RectF.CREATOR));
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IGeckoEditableParent {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IGeckoEditableParent.DESCRIPTOR;
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void setDefaultChild(IGeckoEditableChild iGeckoEditableChild) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iGeckoEditableChild);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void notifyIME(IGeckoEditableChild iGeckoEditableChild, int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iGeckoEditableChild);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void notifyIMEContext(IBinder iBinder, int i, String str, String str2, String str3, String str4, boolean z, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iBinder);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    parcelObtain.writeString(str4);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void onSelectionChange(IBinder iBinder, int i, int i2, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iBinder);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void onTextChange(IBinder iBinder, CharSequence charSequence, int i, int i2, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iBinder);
                    if (charSequence != null) {
                        parcelObtain.writeInt(1);
                        TextUtils.writeToParcel(charSequence, parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void onDefaultKeyEvent(IBinder iBinder, KeyEvent keyEvent) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iBinder);
                    _Parcel.writeTypedObject(parcelObtain, keyEvent, 0);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // org.mozilla.gecko.IGeckoEditableParent
            public void updateCompositionRects(IBinder iBinder, RectF[] rectFArr, RectF rectF) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGeckoEditableParent.DESCRIPTOR);
                    parcelObtain.writeStrongBinder(iBinder);
                    parcelObtain.writeTypedArray(rectFArr, 0);
                    _Parcel.writeTypedObject(parcelObtain, rectF, 0);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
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
