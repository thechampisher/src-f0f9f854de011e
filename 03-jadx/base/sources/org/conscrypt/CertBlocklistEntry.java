package org.conscrypt;

/* JADX INFO: loaded from: classes9.dex */
public interface CertBlocklistEntry {

    public enum Origin {
        SHA1_TEST,
        SHA1_BUILT_IN,
        SHA1_FILE,
        SHA256_TEST,
        SHA256_BUILT_IN,
        SHA256_FILE
    }

    int getIndex();

    Origin getOrigin();
}
