package com.sun.jna;

/* JADX INFO: loaded from: classes9.dex */
public interface ToNativeConverter {
    Class<?> nativeType();

    Object toNative(Object obj, ToNativeContext toNativeContext);
}
