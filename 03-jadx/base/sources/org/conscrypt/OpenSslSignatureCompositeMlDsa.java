package org.conscrypt;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.SignatureException;
import java.security.SignatureSpi;
import java.util.Arrays;

/* JADX INFO: loaded from: classes9.dex */
public abstract class OpenSslSignatureCompositeMlDsa extends SignatureSpi {
    private final CompositeMlDsaAlgorithm algorithm;
    private OpenSSLMessageDigestJDK messageDigest;
    private OpenSslCompositeMlDsaPrivateKey signKey;
    private OpenSslCompositeMlDsaPublicKey verifyKey;

    @Override // java.security.SignatureSpi
    protected Object engineGetParameter(String str) {
        return null;
    }

    @Override // java.security.SignatureSpi
    protected void engineSetParameter(String str, Object obj) {
    }

    private OpenSslSignatureCompositeMlDsa(CompositeMlDsaAlgorithm compositeMlDsaAlgorithm) {
        this.algorithm = compositeMlDsaAlgorithm;
    }

    public static class Mldsa44Rsa2048PssSha256 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa44Rsa2048PssSha256() {
            super(CompositeMlDsaAlgorithm.MLDSA44_RSA2048_PSS_SHA256);
        }
    }

    public static class Mldsa44Rsa2048Pkcs15Sha256 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa44Rsa2048Pkcs15Sha256() {
            super(CompositeMlDsaAlgorithm.MLDSA44_RSA2048_PKCS15_SHA256);
        }
    }

    public static class Mldsa44Ed25519Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa44Ed25519Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA44_ED25519_SHA512);
        }
    }

    public static class Mldsa44EcdsaP256Sha256 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa44EcdsaP256Sha256() {
            super(CompositeMlDsaAlgorithm.MLDSA44_ECDSA_P256_SHA256);
        }
    }

    public static class Mldsa65Rsa3072PssSha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65Rsa3072PssSha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_RSA3072_PSS_SHA512);
        }
    }

    public static class Mldsa65Rsa3072Pkcs15Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65Rsa3072Pkcs15Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_RSA3072_PKCS15_SHA512);
        }
    }

    public static class Mldsa65Rsa4096PssSha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65Rsa4096PssSha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_RSA4096_PSS_SHA512);
        }
    }

    public static class Mldsa65Rsa4096Pkcs15Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65Rsa4096Pkcs15Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_RSA4096_PKCS15_SHA512);
        }
    }

    public static class Mldsa65Ed25519Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65Ed25519Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_ED25519_SHA512);
        }
    }

    public static class Mldsa65EcdsaP256Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65EcdsaP256Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_ECDSA_P256_SHA512);
        }
    }

    public static class Mldsa65EcdsaP384Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa65EcdsaP384Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA65_ECDSA_P384_SHA512);
        }
    }

    public static class Mldsa87Rsa3072PssSha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa87Rsa3072PssSha512() {
            super(CompositeMlDsaAlgorithm.MLDSA87_RSA3072_PSS_SHA512);
        }
    }

    public static class Mldsa87Rsa4096PssSha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa87Rsa4096PssSha512() {
            super(CompositeMlDsaAlgorithm.MLDSA87_RSA4096_PSS_SHA512);
        }
    }

    public static class Mldsa87EcdsaP384Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa87EcdsaP384Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA87_ECDSA_P384_SHA512);
        }
    }

    public static class Mldsa87EcdsaP521Sha512 extends OpenSslSignatureCompositeMlDsa {
        public Mldsa87EcdsaP521Sha512() {
            super(CompositeMlDsaAlgorithm.MLDSA87_ECDSA_P521_SHA512);
        }
    }

    private void resetDigest() {
        try {
            String preHashAlgorithm = this.algorithm.getPreHashAlgorithm();
            int iHashCode = preHashAlgorithm.hashCode();
            if (iHashCode != -1523887726) {
                if (iHashCode == -1523884971 && preHashAlgorithm.equals("SHA-512")) {
                    this.messageDigest = new OpenSSLMessageDigestJDK.SHA512();
                    return;
                }
            } else if (preHashAlgorithm.equals("SHA-256")) {
                this.messageDigest = new OpenSSLMessageDigestJDK.SHA256();
                return;
            }
            throw new IllegalStateException("Unsupported pre-hash algorithm: " + this.algorithm.getPreHashAlgorithm());
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Failed to create message digest", e);
        }
    }

    @Override // java.security.SignatureSpi
    protected void engineUpdate(byte b) throws SignatureException {
        OpenSSLMessageDigestJDK openSSLMessageDigestJDK = this.messageDigest;
        if (openSSLMessageDigestJDK == null) {
            throw new SignatureException("Not initialized");
        }
        openSSLMessageDigestJDK.engineUpdate(b);
    }

    @Override // java.security.SignatureSpi
    protected void engineUpdate(byte[] bArr, int i, int i2) throws SignatureException {
        OpenSSLMessageDigestJDK openSSLMessageDigestJDK = this.messageDigest;
        if (openSSLMessageDigestJDK == null) {
            throw new SignatureException("Not initialized");
        }
        openSSLMessageDigestJDK.engineUpdate(bArr, i, i2);
    }

    @Override // java.security.SignatureSpi
    protected void engineInitSign(PrivateKey privateKey) throws InvalidKeyException {
        if (!(privateKey instanceof OpenSslCompositeMlDsaPrivateKey)) {
            throw new InvalidKeyException("Require OpenSslCompositeMlDsaPrivateKey");
        }
        OpenSslCompositeMlDsaPrivateKey openSslCompositeMlDsaPrivateKey = (OpenSslCompositeMlDsaPrivateKey) privateKey;
        if (openSslCompositeMlDsaPrivateKey.getCompositeMlDsaAlgorithm() != this.algorithm) {
            throw new InvalidKeyException("Algorithm mismatch: expected " + this.algorithm + ", got " + openSslCompositeMlDsaPrivateKey.getCompositeMlDsaAlgorithm());
        }
        this.signKey = openSslCompositeMlDsaPrivateKey;
        this.verifyKey = null;
        resetDigest();
    }

    @Override // java.security.SignatureSpi
    protected void engineInitVerify(PublicKey publicKey) throws InvalidKeyException {
        if (!(publicKey instanceof OpenSslCompositeMlDsaPublicKey)) {
            throw new InvalidKeyException("Require OpenSslCompositeMlDsaPublicKey");
        }
        OpenSslCompositeMlDsaPublicKey openSslCompositeMlDsaPublicKey = (OpenSslCompositeMlDsaPublicKey) publicKey;
        if (openSslCompositeMlDsaPublicKey.getCompositeMlDsaAlgorithm() != this.algorithm) {
            throw new InvalidKeyException("Algorithm mismatch: expected " + this.algorithm + ", got " + openSslCompositeMlDsaPublicKey.getCompositeMlDsaAlgorithm());
        }
        this.verifyKey = openSslCompositeMlDsaPublicKey;
        this.signKey = null;
        resetDigest();
    }

    private byte[] createMessageRepresentative() throws SignatureException {
        byte[] bytes = "CompositeAlgorithmSignatures2025".getBytes(StandardCharsets.US_ASCII);
        byte[] bytes2 = this.algorithm.getLabel().getBytes(StandardCharsets.US_ASCII);
        OpenSSLMessageDigestJDK openSSLMessageDigestJDK = this.messageDigest;
        if (openSSLMessageDigestJDK == null) {
            throw new SignatureException("Not initialized");
        }
        byte[] bArrEngineDigest = openSSLMessageDigestJDK.engineDigest();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byteArrayOutputStream.write(bytes);
            byteArrayOutputStream.write(bytes2);
            byteArrayOutputStream.write(0);
            byteArrayOutputStream.write(bArrEngineDigest);
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e) {
            throw new SignatureException("Failed to create message representative", e);
        }
    }

    @Override // java.security.SignatureSpi
    protected byte[] engineSign() throws SignatureException {
        byte[] bArrEngineSign;
        SignatureSpi sha512ecdsa;
        SignatureSpi sha512rsa;
        if (this.signKey == null) {
            throw new SignatureException("No key provided");
        }
        byte[] bArrCreateMessageRepresentative = createMessageRepresentative();
        NativeRef.EVP_MD_CTX evp_md_ctx = new NativeRef.EVP_MD_CTX(NativeCrypto.EVP_MD_CTX_create());
        NativeCrypto.EVP_PKEY_CTX_set1_signature_context_string(NativeCrypto.EVP_DigestSignInit(evp_md_ctx, 0L, this.signKey.getMlDsaPrivateKey().getOpenSSLKey().getNativeRef()), this.algorithm.getLabel().getBytes(StandardCharsets.US_ASCII));
        byte[] bArrEVP_DigestSign = NativeCrypto.EVP_DigestSign(evp_md_ctx, bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
        String classicAlgorithm = this.algorithm.getClassicAlgorithm();
        classicAlgorithm.hashCode();
        switch (classicAlgorithm) {
            case "Ed25519":
                OpenSslSignatureEdDsa openSslSignatureEdDsa = new OpenSslSignatureEdDsa();
                try {
                    openSslSignatureEdDsa.engineInitSign(this.signKey.getClassicPrivateKey());
                    openSslSignatureEdDsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    bArrEngineSign = openSslSignatureEdDsa.engineSign();
                    break;
                } catch (InvalidKeyException e) {
                    throw new SignatureException("Failed to initialize Ed25519 signature", e);
                }
                break;
            case "EC":
                String classicSignatureDigest = this.algorithm.getClassicSignatureDigest();
                if (classicSignatureDigest == null) {
                    throw new IllegalStateException("Classic signature digest is null");
                }
                if (classicSignatureDigest.equals("SHA-256")) {
                    sha512ecdsa = new OpenSSLSignature.SHA256ECDSA();
                } else if (classicSignatureDigest.equals("SHA-384")) {
                    sha512ecdsa = new OpenSSLSignature.SHA384ECDSA();
                } else if (classicSignatureDigest.equals("SHA-512")) {
                    sha512ecdsa = new OpenSSLSignature.SHA512ECDSA();
                } else {
                    throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest);
                }
                try {
                    sha512ecdsa.engineInitSign(this.signKey.getClassicPrivateKey());
                    sha512ecdsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    bArrEngineSign = sha512ecdsa.engineSign();
                } catch (InvalidKeyException e2) {
                    throw new SignatureException("Failed to initialize EC signature", e2);
                }
                break;
                break;
            case "RSA":
                String classicSignatureDigest2 = this.algorithm.getClassicSignatureDigest();
                if (classicSignatureDigest2 == null) {
                    throw new IllegalStateException("Classic signature digest is null");
                }
                if (this.algorithm.isPss()) {
                    if (classicSignatureDigest2.equals("SHA-256")) {
                        sha512rsa = new OpenSSLSignature.SHA256RSAPSS();
                    } else if (classicSignatureDigest2.equals("SHA-384")) {
                        sha512rsa = new OpenSSLSignature.SHA384RSAPSS();
                    } else if (classicSignatureDigest2.equals("SHA-512")) {
                        sha512rsa = new OpenSSLSignature.SHA512RSAPSS();
                    } else {
                        throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest2);
                    }
                } else if (classicSignatureDigest2.equals("SHA-256")) {
                    sha512rsa = new OpenSSLSignature.SHA256RSA();
                } else if (classicSignatureDigest2.equals("SHA-384")) {
                    sha512rsa = new OpenSSLSignature.SHA384RSA();
                } else if (classicSignatureDigest2.equals("SHA-512")) {
                    sha512rsa = new OpenSSLSignature.SHA512RSA();
                } else {
                    throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest2);
                }
                try {
                    sha512rsa.engineInitSign(this.signKey.getClassicPrivateKey());
                    sha512rsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    bArrEngineSign = sha512rsa.engineSign();
                } catch (InvalidKeyException e3) {
                    throw new SignatureException("Failed to initialize RSA signature", e3);
                }
                break;
                break;
            default:
                throw new IllegalStateException("Unsupported classic algorithm: " + this.algorithm.getClassicAlgorithm());
        }
        byte[] bArr = new byte[bArrEVP_DigestSign.length + bArrEngineSign.length];
        System.arraycopy(bArrEVP_DigestSign, 0, bArr, 0, bArrEVP_DigestSign.length);
        System.arraycopy(bArrEngineSign, 0, bArr, bArrEVP_DigestSign.length, bArrEngineSign.length);
        return bArr;
    }

    @Override // java.security.SignatureSpi
    protected boolean engineVerify(byte[] bArr) throws SignatureException {
        int i;
        boolean zEngineVerify;
        SignatureSpi sha512ecdsa;
        SignatureSpi sha512rsa;
        if (this.verifyKey == null) {
            throw new SignatureException("No verify key provided");
        }
        byte[] bArrCreateMessageRepresentative = createMessageRepresentative();
        if (this.algorithm.getMlDsaAlgorithm().equals(MlDsaAlgorithm.ML_DSA_44)) {
            i = 2420;
        } else if (this.algorithm.getMlDsaAlgorithm().equals(MlDsaAlgorithm.ML_DSA_65)) {
            i = 3309;
        } else {
            if (!this.algorithm.getMlDsaAlgorithm().equals(MlDsaAlgorithm.ML_DSA_87)) {
                throw new IllegalStateException("Unsupported ML-DSA algorithm: " + this.algorithm.getMlDsaAlgorithm());
            }
            i = 4627;
        }
        if (bArr.length <= i) {
            return false;
        }
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 0, i);
        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr, i, bArr.length);
        NativeRef.EVP_MD_CTX evp_md_ctx = new NativeRef.EVP_MD_CTX(NativeCrypto.EVP_MD_CTX_create());
        NativeCrypto.EVP_PKEY_CTX_set1_signature_context_string(NativeCrypto.EVP_DigestVerifyInit(evp_md_ctx, 0L, this.verifyKey.getMlDsaPublicKey().getOpenSSLKey().getNativeRef()), this.algorithm.getLabel().getBytes(StandardCharsets.US_ASCII));
        boolean zEVP_DigestVerify = NativeCrypto.EVP_DigestVerify(evp_md_ctx, bArrCopyOfRange, 0, bArrCopyOfRange.length, bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
        String classicAlgorithm = this.algorithm.getClassicAlgorithm();
        classicAlgorithm.hashCode();
        switch (classicAlgorithm) {
            case "Ed25519":
                OpenSslSignatureEdDsa openSslSignatureEdDsa = new OpenSslSignatureEdDsa();
                try {
                    openSslSignatureEdDsa.engineInitVerify(this.verifyKey.getClassicPublicKey());
                    openSslSignatureEdDsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    zEngineVerify = openSslSignatureEdDsa.engineVerify(bArrCopyOfRange2);
                    break;
                } catch (InvalidKeyException e) {
                    throw new SignatureException("Failed to initialize Ed25519 signature", e);
                }
                break;
            case "EC":
                String classicSignatureDigest = this.algorithm.getClassicSignatureDigest();
                if (classicSignatureDigest == null) {
                    throw new IllegalStateException("Classic signature digest is null");
                }
                if (classicSignatureDigest.equals("SHA-256")) {
                    sha512ecdsa = new OpenSSLSignature.SHA256ECDSA();
                } else if (classicSignatureDigest.equals("SHA-384")) {
                    sha512ecdsa = new OpenSSLSignature.SHA384ECDSA();
                } else if (classicSignatureDigest.equals("SHA-512")) {
                    sha512ecdsa = new OpenSSLSignature.SHA512ECDSA();
                } else {
                    throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest);
                }
                try {
                    sha512ecdsa.engineInitVerify(this.verifyKey.getClassicPublicKey());
                    sha512ecdsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    zEngineVerify = sha512ecdsa.engineVerify(bArrCopyOfRange2);
                } catch (InvalidKeyException e2) {
                    throw new SignatureException("Failed to initialize EC signature", e2);
                }
                break;
                break;
            case "RSA":
                String classicSignatureDigest2 = this.algorithm.getClassicSignatureDigest();
                if (classicSignatureDigest2 == null) {
                    throw new IllegalStateException("Classic signature digest is null");
                }
                if (this.algorithm.isPss()) {
                    if (classicSignatureDigest2.equals("SHA-256")) {
                        sha512rsa = new OpenSSLSignature.SHA256RSAPSS();
                    } else if (classicSignatureDigest2.equals("SHA-384")) {
                        sha512rsa = new OpenSSLSignature.SHA384RSAPSS();
                    } else if (classicSignatureDigest2.equals("SHA-512")) {
                        sha512rsa = new OpenSSLSignature.SHA512RSAPSS();
                    } else {
                        throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest2);
                    }
                } else if (classicSignatureDigest2.equals("SHA-256")) {
                    sha512rsa = new OpenSSLSignature.SHA256RSA();
                } else if (classicSignatureDigest2.equals("SHA-384")) {
                    sha512rsa = new OpenSSLSignature.SHA384RSA();
                } else if (classicSignatureDigest2.equals("SHA-512")) {
                    sha512rsa = new OpenSSLSignature.SHA512RSA();
                } else {
                    throw new IllegalStateException("Unsupported digest: " + classicSignatureDigest2);
                }
                try {
                    sha512rsa.engineInitVerify(this.verifyKey.getClassicPublicKey());
                    sha512rsa.engineUpdate(bArrCreateMessageRepresentative, 0, bArrCreateMessageRepresentative.length);
                    zEngineVerify = sha512rsa.engineVerify(bArrCopyOfRange2);
                } catch (InvalidKeyException e3) {
                    throw new SignatureException("Failed to initialize RSA signature", e3);
                }
                break;
                break;
            default:
                throw new IllegalStateException("Unsupported classic algorithm: " + this.algorithm.getClassicAlgorithm());
        }
        return zEVP_DigestVerify && zEngineVerify;
    }
}
