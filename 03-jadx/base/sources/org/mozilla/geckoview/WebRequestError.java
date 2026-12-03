package org.mozilla.geckoview;

import java.io.ByteArrayInputStream;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.Arrays;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.util.XPCOMError;

/* JADX INFO: loaded from: classes8.dex */
public class WebRequestError extends Exception {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final int ERROR_BAD_HSTS_CERT = 179;
    public static final int ERROR_CATEGORY_CONTENT = 4;
    public static final int ERROR_CATEGORY_NETWORK = 3;
    public static final int ERROR_CATEGORY_PROXY = 6;
    public static final int ERROR_CATEGORY_SAFEBROWSING = 7;
    public static final int ERROR_CATEGORY_SECURITY = 2;
    public static final int ERROR_CATEGORY_UNKNOWN = 1;
    public static final int ERROR_CATEGORY_URI = 5;
    public static final int ERROR_CONNECTION_REFUSED = 67;
    public static final int ERROR_CONTENT_CRASHED = 68;
    public static final int ERROR_CORRUPTED_CONTENT = 52;
    public static final int ERROR_DATA_URI_TOO_LONG = 117;
    public static final int ERROR_FILE_ACCESS_DENIED = 101;
    public static final int ERROR_FILE_NOT_FOUND = 85;
    public static final int ERROR_HTTPS_ONLY = 163;
    public static final int ERROR_INVALID_CONTENT_ENCODING = 84;
    public static final int ERROR_MALFORMED_URI = 53;
    public static final int ERROR_NET_INTERRUPT = 35;
    public static final int ERROR_NET_RESET = 147;
    public static final int ERROR_NET_TIMEOUT = 51;
    public static final int ERROR_OFFLINE = 115;
    public static final int ERROR_PORT_BLOCKED = 131;
    public static final int ERROR_PROXY_CONNECTION_REFUSED = 38;
    public static final int ERROR_REDIRECT_LOOP = 99;
    public static final int ERROR_SAFEBROWSING_HARMFUL_URI = 71;
    public static final int ERROR_SAFEBROWSING_MALWARE_URI = 39;
    public static final int ERROR_SAFEBROWSING_PHISHING_URI = 87;
    public static final int ERROR_SAFEBROWSING_UNWANTED_URI = 55;
    public static final int ERROR_SECURITY_BAD_CERT = 50;
    public static final int ERROR_SECURITY_SSL = 34;
    public static final int ERROR_UNKNOWN = 17;
    public static final int ERROR_UNKNOWN_HOST = 37;
    public static final int ERROR_UNKNOWN_PROTOCOL = 69;
    public static final int ERROR_UNKNOWN_PROXY_HOST = 54;
    public static final int ERROR_UNKNOWN_SOCKET_TYPE = 83;
    public static final int ERROR_UNSAFE_CONTENT_TYPE = 36;
    public final int category;
    public final X509Certificate certificate;
    public final int code;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Error {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface ErrorCategory {
    }

    @WrapForJNI
    static int getErrorCategory(long j, int i) {
        if (j == 21) {
            return 2;
        }
        return i & 15;
    }

    public WebRequestError(int i, int i2) {
        this(i, i2, null);
    }

    public WebRequestError(int i, int i2, X509Certificate x509Certificate) {
        super(String.format("Request failed, error=0x%x, category=0x%x", Integer.valueOf(i), Integer.valueOf(i2)));
        this.code = i;
        this.category = i2;
        this.certificate = x509Certificate;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof WebRequestError)) {
            return false;
        }
        WebRequestError webRequestError = (WebRequestError) obj;
        return webRequestError.code == this.code && webRequestError.category == this.category;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.category), Integer.valueOf(this.code)});
    }

    @WrapForJNI
    static WebRequestError fromGeckoError(long j, int i, int i2, byte[] bArr) {
        X509Certificate x509Certificate;
        int iConvertGeckoError = convertGeckoError(j, i2);
        int errorCategory = getErrorCategory(XPCOMError.getErrorModule(j), iConvertGeckoError);
        if (bArr != null) {
            try {
                x509Certificate = (X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream(bArr));
            } catch (CertificateException unused) {
                throw new IllegalArgumentException("Unable to parse DER certificate");
            }
        } else {
            x509Certificate = null;
        }
        return new WebRequestError(iConvertGeckoError, errorCategory, x509Certificate);
    }

    @WrapForJNI
    static int convertGeckoError(long j, int i) {
        if (j == XPCOMError.NS_ERROR_PHISHING_URI) {
            return 87;
        }
        if (j == XPCOMError.NS_ERROR_MALWARE_URI) {
            return 39;
        }
        if (j == XPCOMError.NS_ERROR_UNWANTED_URI) {
            return 55;
        }
        if (j == XPCOMError.NS_ERROR_HARMFUL_URI) {
            return 71;
        }
        if (j == XPCOMError.NS_ERROR_CONTENT_CRASHED) {
            return 68;
        }
        if (j == XPCOMError.NS_ERROR_INVALID_CONTENT_ENCODING) {
            return 84;
        }
        if (j == XPCOMError.NS_ERROR_UNSAFE_CONTENT_TYPE) {
            return 36;
        }
        if (j == XPCOMError.NS_ERROR_CORRUPTED_CONTENT) {
            return 52;
        }
        if (j == XPCOMError.NS_ERROR_NET_RESET) {
            return ERROR_NET_RESET;
        }
        if (j == XPCOMError.NS_ERROR_NET_RESET) {
            return 35;
        }
        if (j == XPCOMError.NS_ERROR_NET_TIMEOUT) {
            return 51;
        }
        if (j == XPCOMError.NS_ERROR_CONNECTION_REFUSED) {
            return 67;
        }
        if (j == XPCOMError.NS_ERROR_UNKNOWN_SOCKET_TYPE) {
            return 83;
        }
        if (j == XPCOMError.NS_ERROR_REDIRECT_LOOP) {
            return 99;
        }
        if (j == XPCOMError.NS_ERROR_HTTPS_ONLY) {
            return ERROR_HTTPS_ONLY;
        }
        if (j == XPCOMError.NS_ERROR_BAD_HSTS_CERT) {
            return ERROR_BAD_HSTS_CERT;
        }
        if (j == XPCOMError.NS_ERROR_OFFLINE) {
            return ERROR_OFFLINE;
        }
        if (j == XPCOMError.NS_ERROR_PORT_ACCESS_NOT_ALLOWED) {
            return ERROR_PORT_BLOCKED;
        }
        if (j == XPCOMError.NS_ERROR_UNKNOWN_PROTOCOL) {
            return 69;
        }
        if (j == XPCOMError.NS_ERROR_UNKNOWN_HOST) {
            return 37;
        }
        if (j == XPCOMError.NS_ERROR_MALFORMED_URI) {
            return 53;
        }
        if (j == XPCOMError.NS_ERROR_FILE_NOT_FOUND) {
            return 85;
        }
        if (j == XPCOMError.NS_ERROR_FILE_ACCESS_DENIED) {
            return 101;
        }
        if (j == XPCOMError.NS_ERROR_UNKNOWN_PROXY_HOST) {
            return 54;
        }
        if (j == XPCOMError.NS_ERROR_PROXY_CONNECTION_REFUSED) {
            return 38;
        }
        if (XPCOMError.getErrorModule(j) != 21) {
            return 17;
        }
        if (i == 1) {
            return 34;
        }
        return i == 2 ? 50 : 17;
    }
}
