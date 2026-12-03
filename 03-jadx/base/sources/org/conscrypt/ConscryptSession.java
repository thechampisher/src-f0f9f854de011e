package org.conscrypt;

import java.security.cert.X509Certificate;
import java.util.List;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSession;

/* JADX INFO: loaded from: classes9.dex */
interface ConscryptSession extends SSLSession {
    String getApplicationProtocol();

    String[] getLocalSupportedSignatureAlgorithms();

    @Override // javax.net.ssl.SSLSession
    X509Certificate[] getPeerCertificates() throws SSLPeerUnverifiedException;

    byte[] getPeerSignedCertificateTimestamp();

    String[] getPeerSupportedSignatureAlgorithms();

    String getRequestedServerName();

    List<byte[]> getStatusResponses();
}
