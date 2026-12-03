package org.conscrypt;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.security.PublicKey;
import java.util.Arrays;

/* JADX INFO: loaded from: classes9.dex */
public class OpenSslMlDsaPublicKey implements PublicKey, OpenSSLKeyHolder {
    private static final long serialVersionUID = 453861992373478445L;
    private transient MlDsaAlgorithm algorithm;
    private transient OpenSSLKey key;
    private byte[] raw = null;

    private static boolean isValid(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) {
        return bArr.length == mlDsaAlgorithm.publicKeySize();
    }

    private static MlDsaAlgorithm getAlgorithmFromRaw(byte[] bArr) {
        if (bArr.length == MlDsaAlgorithm.ML_DSA_44.publicKeySize()) {
            return MlDsaAlgorithm.ML_DSA_44;
        }
        if (bArr.length == MlDsaAlgorithm.ML_DSA_65.publicKeySize()) {
            return MlDsaAlgorithm.ML_DSA_65;
        }
        if (bArr.length == MlDsaAlgorithm.ML_DSA_87.publicKeySize()) {
            return MlDsaAlgorithm.ML_DSA_87;
        }
        throw new IllegalArgumentException("Invalid raw key of length " + bArr.length);
    }

    private static OpenSSLKey getOpenSslKeyFromRaw(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) throws OpenSSLX509CertificateFactory.ParsingException {
        return new OpenSSLKey(NativeCrypto.EVP_PKEY_from_raw_public_key(OpenSslMlDsaKeyFactory.getPKeyType(mlDsaAlgorithm), bArr));
    }

    OpenSslMlDsaPublicKey(OpenSSLKey openSSLKey, MlDsaAlgorithm mlDsaAlgorithm) {
        if (NativeCrypto.EVP_PKEY_type(openSSLKey.getNativeRef()) != OpenSslMlDsaKeyFactory.getPKeyType(mlDsaAlgorithm)) {
            throw new IllegalArgumentException("Invalid key type");
        }
        this.algorithm = mlDsaAlgorithm;
        this.key = openSSLKey;
    }

    public OpenSslMlDsaPublicKey(byte[] bArr, MlDsaAlgorithm mlDsaAlgorithm) {
        this.algorithm = mlDsaAlgorithm;
        try {
            this.key = getOpenSslKeyFromRaw(bArr, mlDsaAlgorithm);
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
        return "X.509";
    }

    @Override // java.security.Key
    public byte[] getEncoded() {
        OpenSSLKey openSSLKey = this.key;
        if (openSSLKey == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return NativeCrypto.EVP_marshal_public_key(openSSLKey.getNativeRef());
    }

    @Override // org.conscrypt.OpenSSLKeyHolder
    public OpenSSLKey getOpenSSLKey() {
        return this.key;
    }

    public byte[] getRaw() {
        OpenSSLKey openSSLKey = this.key;
        if (openSSLKey == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return NativeCrypto.EVP_PKEY_get_raw_public_key(openSSLKey.getNativeRef());
    }

    public boolean equals(Object obj) {
        if (this.key == null) {
            throw new IllegalStateException("key is destroyed");
        }
        if (this == obj) {
            return true;
        }
        if (obj instanceof OpenSslMlDsaPublicKey) {
            return Arrays.equals(getRaw(), ((OpenSslMlDsaPublicKey) obj).getRaw());
        }
        return false;
    }

    public int hashCode() {
        if (this.key == null) {
            throw new IllegalStateException("key is destroyed");
        }
        return Arrays.hashCode(getRaw());
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        MlDsaAlgorithm algorithmFromRaw = getAlgorithmFromRaw(this.raw);
        this.algorithm = algorithmFromRaw;
        if (!isValid(this.raw, algorithmFromRaw)) {
            throw new IOException("Invalid key");
        }
        try {
            this.key = getOpenSslKeyFromRaw(this.raw, this.algorithm);
            this.raw = null;
        } catch (OpenSSLX509CertificateFactory.ParsingException e) {
            throw new IOException("Invalid key", e);
        }
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        synchronized (this) {
            this.raw = NativeCrypto.EVP_PKEY_get_raw_public_key(this.key.getNativeRef());
            objectOutputStream.defaultWriteObject();
            this.raw = null;
        }
    }
}
