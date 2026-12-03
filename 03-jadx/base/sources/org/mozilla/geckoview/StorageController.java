package org.mozilla.geckoview;

import android.util.Log;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.math.BigInteger;
import java.nio.charset.Charset;
import java.util.List;
import java.util.Locale;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
public final class StorageController {
    private static final String LOGTAG = "StorageController";

    public static class ClearFlags {
        public static final long ALL = 512;
        public static final long ALL_CACHES = 6;
        public static final long AUTH_SESSIONS = 32;
        public static final long COOKIES = 1;
        public static final long DOM_STORAGES = 16;
        public static final long IMAGE_CACHE = 4;
        public static final long NETWORK_CACHE = 2;
        public static final long PERMISSIONS = 64;
        public static final long SITE_DATA = 471;
        public static final long SITE_SETTINGS = 192;
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface StorageControllerClearFlags {
    }

    public GeckoResult<Void> clearData(long j) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putLong("flags", j);
        return EventDispatcher.getInstance().queryVoid("GeckoView:ClearData", geckoBundle);
    }

    public GeckoResult<Void> clearDataFromHost(String str, long j) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("host", str);
        geckoBundle.putLong("flags", j);
        return EventDispatcher.getInstance().queryVoid("GeckoView:ClearHostData", geckoBundle);
    }

    public GeckoResult<Void> clearDataFromBaseDomain(String str, long j) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("baseDomain", str);
        geckoBundle.putLong("flags", j);
        return EventDispatcher.getInstance().queryVoid("GeckoView:ClearBaseDomainData", geckoBundle);
    }

    public void clearDataForSessionContext(String str) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("contextId", createSafeSessionContextId(str));
        EventDispatcher.getInstance().dispatch("GeckoView:ClearSessionContextData", geckoBundle);
    }

    static String createSafeSessionContextId(String str) {
        if (str == null) {
            return null;
        }
        if (str.isEmpty()) {
            return "gvctxempty";
        }
        return String.format("gvctx%x", new BigInteger(str.getBytes())).toLowerCase(Locale.ROOT);
    }

    static String retrieveUnsafeSessionContextId(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        if ("gvctxempty".equals(str)) {
            return "";
        }
        return new String(new BigInteger(str.substring(5), 16).toByteArray(), Charset.forName("UTF-8"));
    }

    public GeckoResult<List<GeckoSession.PermissionDelegate.ContentPermission>> getAllPermissions() {
        return EventDispatcher.getInstance().queryBundle("GeckoView:GetAllPermissions").map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.StorageController$$ExternalSyntheticLambda3
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.PermissionDelegate.ContentPermission.fromBundleArray(((GeckoBundle) obj).getBundleArray("permissions"));
            }
        });
    }

    public GeckoResult<List<GeckoSession.PermissionDelegate.ContentPermission>> getPermissions(String str) {
        return getPermissions(str, null, false);
    }

    public GeckoResult<List<GeckoSession.PermissionDelegate.ContentPermission>> getPermissions(String str, boolean z) {
        return getPermissions(str, null, z);
    }

    public GeckoResult<List<GeckoSession.PermissionDelegate.ContentPermission>> getPermissions(String str, String str2, boolean z) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("uri", str);
        geckoBundle.putString("contextId", createSafeSessionContextId(str2));
        geckoBundle.putInt("privateBrowsingId", z ? 1 : 0);
        return EventDispatcher.getInstance().queryBundle("GeckoView:GetPermissionsByURI", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.StorageController$$ExternalSyntheticLambda0
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.PermissionDelegate.ContentPermission.fromBundleArray(((GeckoBundle) obj).getBundleArray("permissions"));
            }
        });
    }

    public void setPermission(GeckoSession.PermissionDelegate.ContentPermission contentPermission, int i) throws Throwable {
        setPermissionInternal(contentPermission, i, false);
    }

    public void setPrivateBrowsingPermanentPermission(GeckoSession.PermissionDelegate.ContentPermission contentPermission, int i) throws Throwable {
        setPermissionInternal(contentPermission, i, true);
    }

    private void setPermissionInternal(GeckoSession.PermissionDelegate.ContentPermission contentPermission, int i, boolean z) throws Throwable {
        if (contentPermission.permission == 7 && i == 3) {
            Log.w(LOGTAG, "Cannot set a tracking permission to VALUE_PROMPT, aborting.");
            return;
        }
        GeckoBundle geckoBundle = contentPermission.toGeckoBundle();
        geckoBundle.putInt("newValue", i);
        geckoBundle.putBoolean("allowPermanentPrivateBrowsing", z);
        EventDispatcher.getInstance().dispatch("GeckoView:SetPermission", geckoBundle);
    }

    public GeckoResult<Void> setCookieBannerModeForDomain(String str, int i, boolean z) {
        GeckoBundle geckoBundle = new GeckoBundle(3);
        geckoBundle.putString("uri", str);
        geckoBundle.putInt("mode", i);
        geckoBundle.putBoolean("allowPermanentPrivateBrowsing", false);
        geckoBundle.putBoolean("isPrivateBrowsing", z);
        return EventDispatcher.getInstance().queryVoid("GeckoView:SetCookieBannerModeForDomain", geckoBundle);
    }

    public GeckoResult<Void> setCookieBannerModeAndPersistInPrivateBrowsingForDomain(String str, int i) {
        GeckoBundle geckoBundle = new GeckoBundle(3);
        geckoBundle.putString("uri", str);
        geckoBundle.putInt("mode", i);
        geckoBundle.putBoolean("allowPermanentPrivateBrowsing", true);
        return EventDispatcher.getInstance().queryVoid("GeckoView:SetCookieBannerModeForDomain", geckoBundle);
    }

    public GeckoResult<Void> removeCookieBannerModeForDomain(String str, boolean z) {
        GeckoBundle geckoBundle = new GeckoBundle(3);
        geckoBundle.putString("uri", str);
        geckoBundle.putBoolean("isPrivateBrowsing", z);
        return EventDispatcher.getInstance().queryVoid("GeckoView:RemoveCookieBannerModeForDomain", geckoBundle);
    }

    public GeckoResult<Integer> getCookieBannerModeForDomain(String str, boolean z) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("uri", str);
        geckoBundle.putBoolean("isPrivateBrowsing", z);
        return EventDispatcher.getInstance().queryBundle("GeckoView:GetCookieBannerModeForDomain", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.StorageController$$ExternalSyntheticLambda1
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return Integer.valueOf(StorageController.cookieBannerModeFromBundle((GeckoBundle) obj));
            }
        }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.StorageController$$ExternalSyntheticLambda2
            @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
            public final Throwable onException(Throwable th) {
                return StorageController.fromQueryException(th);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int cookieBannerModeFromBundle(GeckoBundle geckoBundle) throws Exception {
        if (geckoBundle == null) {
            throw new Exception("Unable to parse cookie banner mode");
        }
        return geckoBundle.getInt("mode");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Throwable fromQueryException(Throwable th) {
        return new Exception(((EventDispatcher.QueryException) th).data.toString());
    }
}
