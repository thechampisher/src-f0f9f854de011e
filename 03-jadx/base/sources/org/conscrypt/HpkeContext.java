package org.conscrypt;

import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.Provider;
import java.security.Security;

/* JADX INFO: loaded from: classes9.dex */
public abstract class HpkeContext {
    protected final HpkeSpi spi;

    protected HpkeContext(HpkeSpi hpkeSpi) {
        this.spi = hpkeSpi;
    }

    public byte[] export(int i, byte[] bArr) {
        return this.spi.engineExport(i, bArr);
    }

    public HpkeSpi getSpi() {
        return this.spi;
    }

    protected static HpkeSpi findSpi(String str) throws NoSuchAlgorithmException {
        if (str == null) {
            throw new NoSuchAlgorithmException("null algorithm");
        }
        return findSpi(str, findFirstProvider(str));
    }

    private static Provider findFirstProvider(String str) throws NoSuchAlgorithmException {
        for (Provider provider : Security.getProviders()) {
            Provider.Service service = provider.getService("ConscryptHpke", str);
            if (service != null) {
                return service.getProvider();
            }
        }
        throw new NoSuchAlgorithmException("No Provider found for: " + str);
    }

    protected static HpkeSpi findSpi(String str, String str2) throws NoSuchAlgorithmException, IllegalArgumentException, NoSuchProviderException {
        if (str2 == null || str2.isEmpty()) {
            throw new IllegalArgumentException("Invalid provider name");
        }
        Provider provider = Security.getProvider(str2);
        if (provider == null) {
            throw new NoSuchProviderException("Unknown Provider: " + str2);
        }
        return findSpi(str, provider);
    }

    protected static HpkeSpi findSpi(String str, Provider provider) throws NoSuchAlgorithmException, IllegalArgumentException {
        if (provider == null) {
            throw new IllegalArgumentException("null Provider");
        }
        Provider.Service service = provider.getService("ConscryptHpke", str);
        if (service == null) {
            throw new NoSuchAlgorithmException("Unknown algorithm");
        }
        Object objNewInstance = service.newInstance(null);
        HpkeSpi hpkeSpiNewInstance = objNewInstance instanceof HpkeSpi ? (HpkeSpi) objNewInstance : DuckTypedHpkeSpi.newInstance(objNewInstance);
        if (hpkeSpiNewInstance != null) {
            return hpkeSpiNewInstance;
        }
        throw new IllegalStateException(String.format("Provider %s is providing incorrect instances", provider.getName()));
    }
}
