package org.conscrypt;

import java.security.InvalidParameterException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;

/* JADX INFO: loaded from: classes9.dex */
public class OpenSslMlKemKeyPairGenerator extends KeyPairGenerator {
    private OpenSslMlKemKeyPairGenerator(String str) {
        super(str);
    }

    public static class MlKem768 extends OpenSslMlKemKeyPairGenerator {
        public MlKem768() {
            super("ML-KEM-768");
        }

        MlKem768(String str) {
            super(str);
        }

        @Override // java.security.KeyPairGenerator, java.security.KeyPairGeneratorSpi
        public KeyPair generateKeyPair() {
            byte[] bArr = new byte[64];
            NativeCrypto.RAND_bytes(bArr);
            return new KeyPair(new OpenSslMlKemPublicKey(NativeCrypto.MLKEM768_public_key_from_seed(bArr), MlKemAlgorithm.ML_KEM_768), new OpenSslMlKemPrivateKey(bArr, MlKemAlgorithm.ML_KEM_768));
        }
    }

    public static class MlKem extends MlKem768 {
        public MlKem() {
            super("ML-KEM");
        }
    }

    public static final class MlKem1024 extends OpenSslMlKemKeyPairGenerator {
        public MlKem1024() {
            super("ML-KEM-1024");
        }

        @Override // java.security.KeyPairGenerator, java.security.KeyPairGeneratorSpi
        public KeyPair generateKeyPair() {
            byte[] bArr = new byte[64];
            NativeCrypto.RAND_bytes(bArr);
            return new KeyPair(new OpenSslMlKemPublicKey(NativeCrypto.MLKEM1024_public_key_from_seed(bArr), MlKemAlgorithm.ML_KEM_1024), new OpenSslMlKemPrivateKey(bArr, MlKemAlgorithm.ML_KEM_1024));
        }
    }

    @Override // java.security.KeyPairGenerator
    public void initialize(int i) throws InvalidParameterException {
        if (i != -1) {
            throw new InvalidParameterException("ML-DSA only supports -1 for bits");
        }
    }
}
