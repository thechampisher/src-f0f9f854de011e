package org.conscrypt.ct;

/* JADX INFO: loaded from: classes9.dex */
public interface LogStore {

    public enum State {
        UNINITIALIZED,
        NOT_FOUND,
        MALFORMED,
        LOADED,
        COMPLIANT,
        NON_COMPLIANT
    }

    int getCompatVersion();

    LogInfo getKnownLog(byte[] bArr) throws InvalidLogException;

    int getMajorVersion();

    int getMinCompatVersionAvailable();

    int getMinorVersion();

    State getState();

    long getTimestamp();

    public static class InvalidLogException extends Exception {
        public InvalidLogException(Throwable th) {
            super(th);
        }
    }
}
