package org.conscrypt;

import javax.net.ssl.SSLHandshakeException;

/* JADX INFO: loaded from: classes9.dex */
public class EchRejectedException extends SSLHandshakeException {
    public EchRejectedException(String str) {
        super(str);
    }
}
