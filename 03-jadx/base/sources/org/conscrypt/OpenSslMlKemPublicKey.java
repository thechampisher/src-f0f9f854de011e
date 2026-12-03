package org.conscrypt;

import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.security.PublicKey;
import java.util.Arrays;

/* JADX INFO: loaded from: classes9.dex */
public class OpenSslMlKemPublicKey implements PublicKey {
    private static final long serialVersionUID = 1;
    private final MlKemAlgorithm algorithm;
    private final byte[] raw;

    public OpenSslMlKemPublicKey(byte[] bArr, MlKemAlgorithm mlKemAlgorithm) {
        if (!mlKemAlgorithm.equals(MlKemAlgorithm.ML_KEM_768) && !mlKemAlgorithm.equals(MlKemAlgorithm.ML_KEM_1024)) {
            throw new IllegalArgumentException("Unsupported algorithm");
        }
        if (bArr.length != mlKemAlgorithm.publicKeySize()) {
            throw new IllegalArgumentException("Invalid raw key of length " + bArr.length);
        }
        this.raw = (byte[]) bArr.clone();
        this.algorithm = mlKemAlgorithm;
    }

    @Override // java.security.Key
    public String getAlgorithm() {
        return "ML-KEM";
    }

    public MlKemAlgorithm getMlKemAlgorithm() {
        return this.algorithm;
    }

    @Override // java.security.Key
    public String getFormat() {
        return "X.509";
    }

    /* JADX INFO: renamed from: org.conscrypt.OpenSslMlKemPublicKey$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$org$conscrypt$MlKemAlgorithm;

        static {
            int[] iArr = new int[MlKemAlgorithm.values().length];
            $SwitchMap$org$conscrypt$MlKemAlgorithm = iArr;
            try {
                iArr[MlKemAlgorithm.ML_KEM_768.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$conscrypt$MlKemAlgorithm[MlKemAlgorithm.ML_KEM_1024.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private static byte[] getX509Preamble(MlKemAlgorithm mlKemAlgorithm) {
        int i = AnonymousClass1.$SwitchMap$org$conscrypt$MlKemAlgorithm[mlKemAlgorithm.ordinal()];
        if (i == 1) {
            return OpenSslMlKemKeyFactory.x509PreambleMlKem768;
        }
        if (i == 2) {
            return OpenSslMlKemKeyFactory.x509PreambleMlKem1024;
        }
        throw new IllegalArgumentException("Unsupported algorithm: " + mlKemAlgorithm);
    }

    @Override // java.security.Key
    public byte[] getEncoded() {
        return ArrayUtils.concat(getX509Preamble(this.algorithm), this.raw);
    }

    public byte[] getRaw() {
        byte[] bArr = this.raw;
        if (bArr == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return (byte[]) bArr.clone();
    }

    public boolean equals(Object obj) {
        byte[] bArr = this.raw;
        if (bArr == null) {
            throw new IllegalStateException("key is destroyed");
        }
        if (this == obj) {
            return true;
        }
        if (obj instanceof OpenSslMlKemPublicKey) {
            return Arrays.equals(bArr, ((OpenSslMlKemPublicKey) obj).raw);
        }
        return false;
    }

    public int hashCode() {
        byte[] bArr = this.raw;
        if (bArr == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return Arrays.hashCode(bArr) ^ this.algorithm.hashCode();
    }

    private void readObject(ObjectInputStream objectInputStream) {
        throw new UnsupportedOperationException("serialization not supported");
    }

    private void writeObject(ObjectOutputStream objectOutputStream) {
        throw new UnsupportedOperationException("serialization not supported");
    }
}
