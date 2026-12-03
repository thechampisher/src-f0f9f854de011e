package org.mozilla.gecko.util;

import android.text.TextUtils;
import androidx.webkit.ProxyConfig;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URI;
import java.net.URLConnection;
import java.util.List;

/* JADX INFO: loaded from: classes8.dex */
public class ProxySelector {
    public static URLConnection openConnectionWithProxy(URI uri) throws IOException {
        List<Proxy> listSelect;
        java.net.ProxySelector proxySelector = java.net.ProxySelector.getDefault();
        Proxy proxy = Proxy.NO_PROXY;
        if (proxySelector != null && (listSelect = proxySelector.select(uri)) != null && !listSelect.isEmpty()) {
            proxy = listSelect.get(0);
        }
        return uri.toURL().openConnection(proxy);
    }

    public Proxy select(String str, String str2) {
        Proxy proxyLookupProxy;
        String str3;
        Proxy proxyLookupProxy2;
        int i = 80;
        boolean z = true;
        if (ProxyConfig.MATCH_HTTP.equalsIgnoreCase(str)) {
            proxyLookupProxy = lookupProxy("http.proxyHost", "http.proxyPort", Proxy.Type.HTTP, 80);
            str3 = "http.nonProxyHosts";
        } else if (ProxyConfig.MATCH_HTTPS.equalsIgnoreCase(str)) {
            proxyLookupProxy = lookupProxy("https.proxyHost", "https.proxyPort", Proxy.Type.HTTP, 443);
            str3 = "https.nonProxyHosts";
            i = 443;
        } else if ("ftp".equalsIgnoreCase(str)) {
            proxyLookupProxy = lookupProxy("ftp.proxyHost", "ftp.proxyPort", Proxy.Type.HTTP, 80);
            str3 = "ftp.nonProxyHosts";
        } else {
            if (!"socket".equalsIgnoreCase(str)) {
                return Proxy.NO_PROXY;
            }
            i = -1;
            proxyLookupProxy = null;
            z = false;
            str3 = null;
        }
        if (str3 != null && isNonProxyHost(str2, System.getProperty(str3))) {
            return Proxy.NO_PROXY;
        }
        if (proxyLookupProxy != null) {
            return proxyLookupProxy;
        }
        if (z && (proxyLookupProxy2 = lookupProxy("proxyHost", "proxyPort", Proxy.Type.HTTP, i)) != null) {
            return proxyLookupProxy2;
        }
        Proxy proxyLookupProxy3 = lookupProxy("socksProxyHost", "socksProxyPort", Proxy.Type.SOCKS, 1080);
        return proxyLookupProxy3 != null ? proxyLookupProxy3 : Proxy.NO_PROXY;
    }

    private Proxy lookupProxy(String str, String str2, Proxy.Type type, int i) {
        int systemPropertyInt;
        String property = System.getProperty(str);
        if (TextUtils.isEmpty(property) || (systemPropertyInt = getSystemPropertyInt(str2, i)) == -1) {
            return null;
        }
        return new Proxy(type, InetSocketAddress.createUnresolved(property, systemPropertyInt));
    }

    private int getSystemPropertyInt(String str, int i) {
        String property = System.getProperty(str);
        if (property != null) {
            try {
                return Integer.parseInt(property);
            } catch (NumberFormatException unused) {
            }
        }
        return i;
    }

    private boolean isNonProxyHost(String str, String str2) {
        if (str == null || str2 == null) {
            return false;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < str2.length(); i++) {
            char cCharAt = str2.charAt(i);
            if (cCharAt == '*') {
                sb.append(".*");
            } else if (cCharAt == '.') {
                sb.append("\\.");
            } else {
                sb.append(cCharAt);
            }
        }
        return str.matches(sb.toString());
    }
}
