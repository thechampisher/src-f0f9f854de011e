package org.conscrypt;

import java.security.InvalidParameterException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;

/* JADX INFO: loaded from: classes9.dex */
public class OpenSslMlDsaKeyPairGenerator extends KeyPairGenerator {
    private OpenSslMlDsaKeyPairGenerator(String str) {
        super(str);
    }

    public static class MlDsa44 extends OpenSslMlDsaKeyPairGenerator {
        public MlDsa44() {
            super("ML-DSA-44");
        }

        @Override // java.security.KeyPairGenerator, java.security.KeyPairGeneratorSpi
        public KeyPair generateKeyPair() {
            byte[] bArr = new byte[32];
            NativeCrypto.RAND_bytes(bArr);
            return new KeyPair(new OpenSslMlDsaPublicKey(NativeCrypto.MLDSA44_public_key_from_seed(bArr), MlDsaAlgorithm.ML_DSA_44), new OpenSslMlDsaPrivateKey(bArr, MlDsaAlgorithm.ML_DSA_44));
        }
    }

    public static class MlDsa65 extends OpenSslMlDsaKeyPairGenerator {
        public MlDsa65() {
            super("ML-DSA-65");
        }

        MlDsa65(String str) {
            super(str);
        }

        @Override // java.security.KeyPairGenerator, java.security.KeyPairGeneratorSpi
        public KeyPair generateKeyPair() {
            byte[] bArr = new byte[32];
            NativeCrypto.RAND_bytes(bArr);
            return new KeyPair(new OpenSslMlDsaPublicKey(NativeCrypto.MLDSA65_public_key_from_seed(bArr), MlDsaAlgorithm.ML_DSA_65), new OpenSslMlDsaPrivateKey(bArr, MlDsaAlgorithm.ML_DSA_65));
        }
    }

    public static class MlDsa extends MlDsa65 {
        public MlDsa() {
            super("ML-DSA");
        }
    }

    public static final class MlDsa87 extends OpenSslMlDsaKeyPairGenerator {
        public MlDsa87() {
            super("ML-DSA-87");
        }

        @Override // java.security.KeyPairGenerator, java.security.KeyPairGeneratorSpi
        public KeyPair generateKeyPair() {
            byte[] bArr = new byte[32];
            NativeCrypto.RAND_bytes(bArr);
            return new KeyPair(new OpenSslMlDsaPublicKey(NativeCrypto.MLDSA87_public_key_from_seed(bArr), MlDsaAlgorithm.ML_DSA_87), new OpenSslMlDsaPrivateKey(bArr, MlDsaAlgorithm.ML_DSA_87));
        }
    }

    @Override // java.security.KeyPairGenerator
    public void initialize(int i) throws InvalidParameterException {
        if (i != -1) {
            throw new InvalidParameterException("ML-DSA only supports -1 for bits");
        }
    }
}
