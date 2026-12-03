package org.conscrypt;

import java.lang.reflect.InvocationTargetException;
import java.security.spec.EncodedKeySpec;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.KeySpec;

/* JADX INFO: loaded from: classes9.dex */
public final class KeySpecUtil {
    private KeySpecUtil() {
    }

    public static <T extends KeySpec> T makeRawKeySpec(byte[] bArr, Class<T> cls) throws InvalidKeySpecException {
        try {
            T tNewInstance = cls.getConstructor(byte[].class).newInstance(bArr);
            if (((EncodedKeySpec) tNewInstance).getFormat().equalsIgnoreCase("raw")) {
                return tNewInstance;
            }
            throw new InvalidKeySpecException("EncodedKeySpec class must be raw format");
        } catch (IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e) {
            throw new InvalidKeySpecException("Can't process KeySpec class " + cls.getName(), e);
        }
    }
}
