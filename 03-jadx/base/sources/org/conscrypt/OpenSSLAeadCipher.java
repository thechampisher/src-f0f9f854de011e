package org.conscrypt;

import java.lang.reflect.InvocationTargetException;
import java.nio.ByteBuffer;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.SecureRandom;
import java.security.spec.AlgorithmParameterSpec;
import java.util.Arrays;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.ShortBufferException;
import javax.crypto.spec.IvParameterSpec;

/* JADX INFO: loaded from: classes9.dex */
public abstract class OpenSSLAeadCipher extends OpenSSLCipher {
    static final int DEFAULT_TAG_SIZE_BITS = 128;
    private static final boolean ENABLE_BYTEBUFFER_OPTIMIZATIONS = true;
    private ExposedByteArrayOutputStream aadBuf;
    private ExposedByteArrayOutputStream buf;
    int bufCount;
    long evpAead;
    private boolean mustInitialize;
    private byte[] previousIv;
    private byte[] previousKey;
    int tagLengthInBytes;

    boolean allowsNonceReuse() {
        return false;
    }

    abstract long getEVP_AEAD(int i) throws InvalidKeyException;

    @Override // org.conscrypt.OpenSSLCipher
    int getOutputSizeForUpdate(int i) {
        return 0;
    }

    protected OpenSSLAeadCipher(OpenSSLCipher.Mode mode) {
        super(mode, OpenSSLCipher.Padding.NOPADDING);
        this.buf = null;
        this.aadBuf = null;
    }

    private void checkInitialization() {
        if (this.mustInitialize) {
            throw new IllegalStateException("Cannot re-use same key and IV for multiple encryptions");
        }
    }

    private boolean arraysAreEqual(byte[] bArr, byte[] bArr2) {
        if (bArr.length != bArr2.length) {
            return false;
        }
        int i = 0;
        for (int i2 = 0; i2 < bArr.length; i2++) {
            i |= bArr[i2] ^ bArr2[i2];
        }
        return i == 0;
    }

    private void reset() {
        this.aadBuf = null;
        ExposedByteArrayOutputStream exposedByteArrayOutputStream = this.buf;
        if (exposedByteArrayOutputStream == null) {
            this.bufCount = 0;
            return;
        }
        int length = exposedByteArrayOutputStream.array().length;
        if (length > 1024 && this.bufCount < length / 8) {
            this.buf = null;
        } else {
            this.buf.reset();
        }
        this.bufCount = 0;
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0005  */
    @Override // org.conscrypt.OpenSSLCipher
    void engineInitInternal(byte[] bArr, AlgorithmParameterSpec algorithmParameterSpec, SecureRandom secureRandom) throws InvalidKeyException, InvalidAlgorithmParameterException {
        byte[] iv;
        int tLen = 128;
        if (algorithmParameterSpec != null) {
            GCMParameters gCMParametersFromGCMParameterSpec = Platform.fromGCMParameterSpec(algorithmParameterSpec);
            if (gCMParametersFromGCMParameterSpec != null) {
                iv = gCMParametersFromGCMParameterSpec.getIV();
                tLen = gCMParametersFromGCMParameterSpec.getTLen();
            } else if (algorithmParameterSpec instanceof IvParameterSpec) {
                iv = ((IvParameterSpec) algorithmParameterSpec).getIV();
            } else {
                iv = null;
            }
        } else {
            iv = null;
        }
        checkSupportedTagLength(tLen);
        this.tagLengthInBytes = tLen / 8;
        boolean zIsEncrypting = isEncrypting();
        long evp_aead = getEVP_AEAD(bArr.length);
        this.evpAead = evp_aead;
        int iEVP_AEAD_nonce_length = NativeCrypto.EVP_AEAD_nonce_length(evp_aead);
        if (iv != null || iEVP_AEAD_nonce_length == 0) {
            if (iEVP_AEAD_nonce_length == 0 && iv != null) {
                throw new InvalidAlgorithmParameterException("IV not used in " + this.mode + " mode");
            }
            if (iv != null && iv.length != iEVP_AEAD_nonce_length) {
                throw new InvalidAlgorithmParameterException("Expected IV length of " + iEVP_AEAD_nonce_length + " but was " + iv.length);
            }
        } else {
            if (!zIsEncrypting) {
                throw new InvalidAlgorithmParameterException("IV must be specified in " + this.mode + " mode");
            }
            iv = new byte[iEVP_AEAD_nonce_length];
            if (secureRandom != null) {
                secureRandom.nextBytes(iv);
            } else {
                NativeCrypto.RAND_bytes(iv);
            }
        }
        if (isEncrypting() && iv != null && !allowsNonceReuse()) {
            byte[] bArr2 = this.previousKey;
            if (bArr2 != null && this.previousIv != null && arraysAreEqual(bArr2, bArr) && arraysAreEqual(this.previousIv, iv)) {
                this.mustInitialize = true;
                throw new InvalidAlgorithmParameterException("When using AEAD key and IV must not be re-used");
            }
            this.previousKey = bArr;
            this.previousIv = iv;
        }
        this.mustInitialize = false;
        this.iv = iv;
        this.aadBuf = null;
        ExposedByteArrayOutputStream exposedByteArrayOutputStream = this.buf;
        if (exposedByteArrayOutputStream != null) {
            exposedByteArrayOutputStream.reset();
        }
        this.bufCount = 0;
    }

    void checkSupportedTagLength(int i) throws InvalidAlgorithmParameterException {
        if (i % 8 == 0) {
            return;
        }
        throw new InvalidAlgorithmParameterException("Tag length must be a multiple of 8; was " + i);
    }

    @Override // javax.crypto.CipherSpi
    protected int engineDoFinal(ByteBuffer byteBuffer, ByteBuffer byteBuffer2) throws BadPaddingException, IllegalBlockSizeException, ShortBufferException {
        if (byteBuffer == null || byteBuffer2 == null) {
            throw new NullPointerException("Null ByteBuffer Error");
        }
        if (getOutputSizeForFinal(byteBuffer.remaining()) > byteBuffer2.remaining()) {
            throw new ShortBufferWithoutStackTraceException("Insufficient Bytes for Output Buffer");
        }
        if (byteBuffer2.isReadOnly()) {
            throw new IllegalArgumentException("Cannot write to Read Only ByteBuffer");
        }
        if (this.bufCount != 0) {
            return super.engineDoFinal(byteBuffer, byteBuffer2);
        }
        if (!byteBuffer.isDirect()) {
            ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(byteBuffer.remaining());
            byteBufferAllocateDirect.mark();
            byteBufferAllocateDirect.put(byteBuffer);
            byteBufferAllocateDirect.reset();
            byteBuffer = byteBufferAllocateDirect;
        }
        if (!byteBuffer2.isDirect()) {
            ByteBuffer byteBufferAllocateDirect2 = ByteBuffer.allocateDirect(getOutputSizeForFinal(byteBuffer.remaining()));
            int iDoFinalInternal = doFinalInternal(byteBuffer, byteBufferAllocateDirect2);
            byteBuffer2.put(byteBufferAllocateDirect2);
            byteBuffer.position(byteBuffer.limit());
            return iDoFinalInternal;
        }
        int iDoFinalInternal2 = doFinalInternal(byteBuffer, byteBuffer2);
        byteBuffer2.position(byteBuffer2.position() + iDoFinalInternal2);
        byteBuffer.position(byteBuffer.limit());
        return iDoFinalInternal2;
    }

    @Override // javax.crypto.CipherSpi
    protected byte[] engineDoFinal(byte[] bArr, int i, int i2) throws BadPaddingException, IllegalBlockSizeException {
        int outputSizeForFinal = getOutputSizeForFinal(i2);
        byte[] bArr2 = new byte[outputSizeForFinal];
        try {
            int iDoFinalInternal = doFinalInternal(bArr, i, i2, bArr2, 0);
            if (iDoFinalInternal == outputSizeForFinal) {
                return bArr2;
            }
            if (iDoFinalInternal == 0) {
                return EmptyArray.BYTE;
            }
            return Arrays.copyOf(bArr2, iDoFinalInternal);
        } catch (ShortBufferException e) {
            throw new RuntimeException("our calculated buffer was too small", e);
        }
    }

    @Override // javax.crypto.CipherSpi
    protected int engineDoFinal(byte[] bArr, int i, int i2, byte[] bArr2, int i3) throws BadPaddingException, IllegalBlockSizeException, ShortBufferException {
        if (bArr2 == null) {
            throw new NullPointerException("output == null");
        }
        if (getOutputSizeForFinal(i2) > bArr2.length - i3) {
            throw new ShortBufferWithoutStackTraceException("Insufficient output space");
        }
        return doFinalInternal(bArr, i, i2, bArr2, i3);
    }

    void appendToBuf(byte[] bArr, int i, int i2) {
        ArrayUtils.checkOffsetAndCount(bArr.length, i, i2);
        if (this.buf == null) {
            this.buf = new ExposedByteArrayOutputStream(i2);
        }
        this.buf.write(bArr, i, i2);
        this.bufCount += i2;
    }

    @Override // org.conscrypt.OpenSSLCipher
    int updateInternal(byte[] bArr, int i, int i2, byte[] bArr2, int i3, int i4) throws ShortBufferException {
        checkInitialization();
        appendToBuf(bArr, i, i2);
        return 0;
    }

    private void throwAEADBadTagExceptionIfAvailable(String str, Throwable th) throws BadPaddingException {
        BadPaddingException badPaddingException;
        try {
            BadPaddingException badPaddingException2 = null;
            try {
                try {
                    badPaddingException = (BadPaddingException) Class.forName("javax.crypto.AEADBadTagException").getConstructor(String.class).newInstance(str);
                    try {
                        badPaddingException.initCause(th);
                    } catch (IllegalAccessException | InstantiationException unused) {
                        badPaddingException2 = badPaddingException;
                        badPaddingException = badPaddingException2;
                    }
                } catch (IllegalAccessException | InstantiationException unused2) {
                }
                if (badPaddingException != null) {
                    throw badPaddingException;
                }
            } catch (InvocationTargetException e) {
                throw ((BadPaddingException) new BadPaddingException().initCause(e.getTargetException()));
            }
        } catch (Exception unused3) {
        }
    }

    private byte[] getAad() {
        ExposedByteArrayOutputStream exposedByteArrayOutputStream = this.aadBuf;
        if (exposedByteArrayOutputStream == null) {
            return EmptyArray.BYTE;
        }
        if (exposedByteArrayOutputStream.array().length == this.aadBuf.size()) {
            return this.aadBuf.array();
        }
        return this.aadBuf.toByteArray();
    }

    int doFinalInternal(ByteBuffer byteBuffer, ByteBuffer byteBuffer2) throws BadPaddingException, IllegalBlockSizeException, ShortBufferException {
        int iEVP_AEAD_CTX_open_buf;
        checkInitialization();
        byte[] aad = getAad();
        try {
            if (isEncrypting()) {
                iEVP_AEAD_CTX_open_buf = NativeCrypto.EVP_AEAD_CTX_seal_buf(this.evpAead, this.encodedKey, this.tagLengthInBytes, byteBuffer2, this.iv, byteBuffer, aad);
            } else {
                iEVP_AEAD_CTX_open_buf = NativeCrypto.EVP_AEAD_CTX_open_buf(this.evpAead, this.encodedKey, this.tagLengthInBytes, byteBuffer2, this.iv, byteBuffer, aad);
            }
            if (isEncrypting()) {
                this.mustInitialize = true;
            }
            return iEVP_AEAD_CTX_open_buf;
        } catch (BadPaddingException e) {
            throwAEADBadTagExceptionIfAvailable(e.getMessage(), e.getCause());
            throw e;
        }
    }

    int doFinalInternal(byte[] bArr, int i, int i2, byte[] bArr2, int i3) throws BadPaddingException, IllegalBlockSizeException, ShortBufferException {
        int i4;
        int i5;
        int iEVP_AEAD_CTX_open;
        checkInitialization();
        if (this.bufCount > 0) {
            if (i2 > 0) {
                appendToBuf(bArr, i, i2);
            }
            bArr = this.buf.array();
            i2 = this.bufCount;
            i5 = 0;
        } else {
            if (i2 == 0 && bArr == null) {
                bArr = EmptyArray.BYTE;
            } else if (bArr == bArr2 && (((i4 = i + i2) > i3 && i <= i3) || (i >= i3 && i3 + i2 + this.tagLengthInBytes > i))) {
                bArr = Arrays.copyOfRange(bArr, i, i4);
                i = 0;
            }
            i5 = i;
        }
        byte[] bArr3 = bArr;
        int i6 = i2;
        byte[] aad = getAad();
        try {
            if (isEncrypting()) {
                iEVP_AEAD_CTX_open = NativeCrypto.EVP_AEAD_CTX_seal(this.evpAead, this.encodedKey, this.tagLengthInBytes, bArr2, i3, this.iv, bArr3, i5, i6, aad);
            } else {
                iEVP_AEAD_CTX_open = NativeCrypto.EVP_AEAD_CTX_open(this.evpAead, this.encodedKey, this.tagLengthInBytes, bArr2, i3, this.iv, bArr3, i5, i6, aad);
            }
            if (isEncrypting()) {
                this.mustInitialize = true;
            }
            reset();
            return iEVP_AEAD_CTX_open;
        } catch (BadPaddingException e) {
            throwAEADBadTagExceptionIfAvailable(e.getMessage(), e.getCause());
            throw e;
        }
    }

    @Override // org.conscrypt.OpenSSLCipher
    void checkSupportedPadding(OpenSSLCipher.Padding padding) throws NoSuchPaddingException {
        if (padding != OpenSSLCipher.Padding.NOPADDING) {
            throw new NoSuchPaddingException("Must be NoPadding for AEAD ciphers");
        }
    }

    @Override // javax.crypto.CipherSpi
    protected void engineUpdateAAD(byte[] bArr, int i, int i2) {
        checkInitialization();
        if (this.aadBuf == null) {
            this.aadBuf = new ExposedByteArrayOutputStream(i2);
        }
        this.aadBuf.write(bArr, i, i2);
    }

    @Override // javax.crypto.CipherSpi
    protected void engineUpdateAAD(ByteBuffer byteBuffer) {
        checkInitialization();
        int iRemaining = byteBuffer.remaining();
        if (this.aadBuf == null) {
            ExposedByteArrayOutputStream exposedByteArrayOutputStream = new ExposedByteArrayOutputStream(iRemaining);
            this.aadBuf = exposedByteArrayOutputStream;
            byteBuffer.get(exposedByteArrayOutputStream.array(), 0, iRemaining);
            this.aadBuf.setCountManually(iRemaining);
            return;
        }
        byte[] bArr = new byte[iRemaining];
        byteBuffer.get(bArr);
        this.aadBuf.write(bArr, 0, iRemaining);
    }
}
