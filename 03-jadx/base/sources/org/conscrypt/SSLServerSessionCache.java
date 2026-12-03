package org.conscrypt;

import javax.net.ssl.SSLSession;

/* JADX INFO: loaded from: classes9.dex */
public interface SSLServerSessionCache {
    byte[] getSessionData(byte[] bArr);

    void putSessionData(SSLSession sSLSession, byte[] bArr);
}
