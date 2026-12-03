package org.conscrypt;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.util.Arrays;

/* JADX INFO: loaded from: classes9.dex */
public class OpenSslMlDsaPrivateKey implements PrivateKey, OpenSSLKeyHolder {
    private static final long serialVersionUID = 4300026724137109155L;
    private transient MlDsaAlgorithm algorithm;
    private transient OpenSSLKey key;
    private byte[] seed = null;

    private static OpenSSLKey getOpenSslKeyFromSeed(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) throws OpenSSLX509CertificateFactory.ParsingException {
        if (bArr.length != 32) {
            throw new OpenSSLX509CertificateFactory.ParsingException("Invalid key size");
        }
        return new OpenSSLKey(NativeCrypto.EVP_PKEY_from_private_seed(OpenSslMlDsaKeyFactory.getPKeyType(mlDsaAlgorithm), bArr));
    }

    private static boolean isValid(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) {
        if (mlDsaAlgorithm == MlDsaAlgorithm.ML_DSA_44) {
            return bArr.length == 33 && bArr[32] == 44;
        }
        if (mlDsaAlgorithm == MlDsaAlgorithm.ML_DSA_65) {
            return bArr.length == 32;
        }
        return mlDsaAlgorithm == MlDsaAlgorithm.ML_DSA_87 && bArr.length == 33 && bArr[32] == 87;
    }

    private static MlDsaAlgorithm getAlgorithmFromEncodedSeed(byte[] bArr) {
        if (bArr.length == 33 && bArr[32] == 44) {
            return MlDsaAlgorithm.ML_DSA_44;
        }
        if (bArr.length == 32) {
            return MlDsaAlgorithm.ML_DSA_65;
        }
        if (bArr.length == 33 && bArr[32] == 87) {
            return MlDsaAlgorithm.ML_DSA_87;
        }
        throw new IllegalArgumentException("Invalid encoded seed");
    }

    private static byte[] encodeSeed(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) {
        if (bArr.length != 32) {
            throw new IllegalArgumentException("Invalid seed");
        }
        if (mlDsaAlgorithm == MlDsaAlgorithm.ML_DSA_65) {
            return (byte[]) bArr.clone();
        }
        if (mlDsaAlgorithm == MlDsaAlgorithm.ML_DSA_44) {
            byte[] bArrCopyOf = Arrays.copyOf(bArr, 33);
            bArrCopyOf[32] = 44;
            return bArrCopyOf;
        }
        byte[] bArrCopyOf2 = Arrays.copyOf(bArr, 33);
        bArrCopyOf2[32] = 87;
        return bArrCopyOf2;
    }

    OpenSslMlDsaPrivateKey(OpenSSLKey openSSLKey, MlDsaAlgorithm mlDsaAlgorithm) {
        if (NativeCrypto.EVP_PKEY_type(openSSLKey.getNativeRef()) != OpenSslMlDsaKeyFactory.getPKeyType(mlDsaAlgorithm)) {
            throw new IllegalArgumentException("Invalid key type");
        }
        this.algorithm = mlDsaAlgorithm;
        this.key = openSSLKey;
    }

    public OpenSslMlDsaPrivateKey(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) {
        this.algorithm = mlDsaAlgorithm;
        try {
            this.key = getOpenSslKeyFromSeed(bArr, mlDsaAlgorithm);
        } catch (OpenSSLX509CertificateFactory.ParsingException e) {
            throw new IllegalArgumentException("Invalid key", e);
        }
    }

    @Override // java.security.Key
    public String getAlgorithm() {
        return "ML-DSA";
    }

    public MlDsaAlgorithm getMlDsaAlgorithm() {
        return this.algorithm;
    }

    @Override // java.security.Key
    public String getFormat() {
        return "PKCS#8";
    }

    @Override // java.security.Key
    public byte[] getEncoded() {
        OpenSSLKey openSSLKey = this.key;
        if (openSSLKey == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return NativeCrypto.EVP_marshal_private_key(openSSLKey.getNativeRef());
    }

    public byte[] getSeed() {
        OpenSSLKey openSSLKey = this.key;
        if (openSSLKey == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return NativeCrypto.EVP_PKEY_get_private_seed(openSSLKey.getNativeRef());
    }

    @Override // org.conscrypt.OpenSSLKeyHolder
    public OpenSSLKey getOpenSSLKey() {
        return this.key;
    }

    @Override // javax.security.auth.Destroyable
    public void destroy() {
        this.key = null;
    }

    @Override // javax.security.auth.Destroyable
    public boolean isDestroyed() {
        return this.key == null;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OpenSslMlDsaPrivateKey)) {
            return false;
        }
        OpenSslMlDsaPrivateKey openSslMlDsaPrivateKey = (OpenSslMlDsaPrivateKey) obj;
        return this.algorithm.equals(openSslMlDsaPrivateKey.algorithm) && MessageDigest.isEqual(getSeed(), openSslMlDsaPrivateKey.getSeed());
    }

    public int hashCode() {
        return Arrays.hashCode(getEncoded());
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        MlDsaAlgorithm algorithmFromEncodedSeed = getAlgorithmFromEncodedSeed(this.seed);
        this.algorithm = algorithmFromEncodedSeed;
        if (!isValid(this.seed, algorithmFromEncodedSeed)) {
            throw new IOException("Invalid key");
        }
        try {
            this.key = getOpenSslKeyFromSeed(Arrays.copyOf(this.seed, 32), this.algorithm);
            this.seed = null;
        } catch (OpenSSLX509CertificateFactory.ParsingException e) {
            throw new IOException("Invalid key", e);
        }
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        synchronized (this) {
            this.seed = encodeSeed(getSeed(), this.algorithm);
            objectOutputStream.defaultWriteObject();
            this.seed = null;
        }
    }
}
