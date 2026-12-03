package org.mozilla.geckoview;

import android.app.Service;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.LocaleList;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.GeckoSystemStateListener;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.LocaleUtils;

/* JADX INFO: loaded from: classes8.dex */
public final class GeckoRuntimeSettings extends RuntimeSettings {
    public static final int ALLOW_ALL = 0;
    public static final int COLOR_SCHEME_DARK = 1;
    public static final int COLOR_SCHEME_LIGHT = 0;
    public static final int COLOR_SCHEME_SYSTEM = -1;
    public static final Parcelable.Creator<GeckoRuntimeSettings> CREATOR = new Parcelable.Creator<GeckoRuntimeSettings>() { // from class: org.mozilla.geckoview.GeckoRuntimeSettings.1
        @Override // android.os.Parcelable.Creator
        public GeckoRuntimeSettings createFromParcel(Parcel parcel) {
            GeckoRuntimeSettings geckoRuntimeSettings = new GeckoRuntimeSettings();
            geckoRuntimeSettings.readFromParcel(parcel);
            return geckoRuntimeSettings;
        }

        @Override // android.os.Parcelable.Creator
        public GeckoRuntimeSettings[] newArray(int i) {
            return new GeckoRuntimeSettings[i];
        }
    };
    private static final float DEFAULT_FONT_SIZE_FACTOR = 1.0f;
    private static final int DEFAULT_LARGE_KEEPALIVE_FACTOR = 1;
    private static final int FONT_INFLATION_BASE_VALUE = 120;
    public static final int HTTPS_ONLY = 2;
    public static final int HTTPS_ONLY_PRIVATE = 1;
    private static final String LOGTAG = "GeckoRuntimeSettings";
    public static final int STRATEGY_ISOLATE_EVERYTHING = 1;
    public static final int STRATEGY_ISOLATE_HIGH_VALUE = 2;
    public static final int STRATEGY_ISOLATE_NOTHING = 0;
    public static final int TRR_MODE_DISABLED = 5;
    public static final int TRR_MODE_FIRST = 2;
    public static final int TRR_MODE_OFF = 0;
    public static final int TRR_MODE_ONLY = 3;
    final RuntimeSettings.Pref<Boolean> mAboutConfig;
    String[] mArgs;
    final RuntimeSettings.Pref<Boolean> mAutofillLogins;
    final RuntimeSettings.Pref<Boolean> mAutomaticallyOfferPopup;
    final RuntimeSettings.Pref<Integer> mCertificateTransparencyMode;
    String mConfigFilePath;
    final RuntimeSettings.Pref<Boolean> mConsoleOutput;
    final RuntimeSettings.Pref<Boolean> mConsoleServiceToLogcat;
    ContentBlocking.Settings mContentBlocking;
    final RuntimeSettings.Pref<Boolean> mCookieBehaviorOptInPartitioning;
    final RuntimeSettings.Pref<Boolean> mCookieBehaviorOptInPartitioningPBM;
    Class<? extends Service> mCrashHandler;
    boolean mDebugPause;
    final RuntimeSettings.Pref<Boolean> mDevToolsConsoleToLogcat;
    RuntimeSettings.PrefWithoutDefault<Boolean> mDisableShip;
    float mDisplayDensityOverride;
    int mDisplayDpiOverride;
    final RuntimeSettings.Pref<Boolean> mDoubleTapZooming;
    final RuntimeSettings.Pref<Boolean> mEnterpriseRootsEnabled;
    ExperimentDelegate mExperimentDelegate;
    final RuntimeSettings.PrefWithoutDefault<Boolean> mExtensionsProcess;
    final RuntimeSettings.PrefWithoutDefault<Integer> mExtensionsProcessCrashThreshold;
    final RuntimeSettings.PrefWithoutDefault<Long> mExtensionsProcessCrashTimeframe;
    final RuntimeSettings.Pref<Boolean> mExtensionsWebAPIEnabled;
    Bundle mExtras;
    final RuntimeSettings.Pref<Boolean> mFdlibmMathEnabled;
    final RuntimeSettings.Pref<Boolean> mFetchPriorityEnabled;
    final RuntimeSettings.Pref<Boolean> mFingerprintingProtection;
    final RuntimeSettings.PrefWithoutDefault<String> mFingerprintingProtectionOverrides;
    final RuntimeSettings.Pref<Boolean> mFingerprintingProtectionPrivateMode;
    final RuntimeSettings.PrefWithoutDefault<Boolean> mFissionEnabled;
    final RuntimeSettings.Pref<Integer> mFontInflationMinTwips;
    float mFontSizeFactor;
    boolean mForceEnableAccessibility;
    final RuntimeSettings.Pref<Boolean> mForceUserScalable;
    final RuntimeSettings.Pref<String> mGeckoViewLogLevel;
    final RuntimeSettings.Pref<Integer> mGlMsaaLevel;
    final RuntimeSettings.Pref<Boolean> mGlobalPrivacyControlEnabled;
    final RuntimeSettings.Pref<Boolean> mGlobalPrivacyControlEnabledPrivateMode;
    final RuntimeSettings.Pref<Boolean> mGlobalPrivacyControlFunctionalityEnabled;
    final RuntimeSettings.Pref<Boolean> mHttpsOnly;
    final RuntimeSettings.Pref<Boolean> mHttpsOnlyPrivateMode;
    final RuntimeSettings.Pref<Boolean> mInputAutoZoom;
    final RuntimeSettings.Pref<Boolean> mJavaScript;
    final RuntimeSettings.PrefWithoutDefault<Integer> mLargeKeepalivefactor;
    final RuntimeSettings.Pref<Boolean> mParallelMarkingEnabled;
    int mPreferredColorScheme;
    final RuntimeSettings.Pref<Integer> mProcessCount;
    final RuntimeSettings.Pref<Boolean> mRemoteDebugging;
    String[] mRequestedLocales;
    private GeckoRuntime mRuntime;
    int mScreenHeightOverride;
    int mScreenWidthOverride;
    final RuntimeSettings.PrefWithoutDefault<String> mTrustedRecursiveResolverExcludedDomains;
    final RuntimeSettings.PrefWithoutDefault<Integer> mTrustedRecursiveResolverMode;
    final RuntimeSettings.PrefWithoutDefault<String> mTrustedRecursiveResolverUri;
    boolean mUseMaxScreenDepth;
    final RuntimeSettings.Pref<Integer> mUserCharacteristicPingCurrentVersion;
    final RuntimeSettings.PrefWithoutDefault<Integer> mWebContentIsolationStrategy;
    final RuntimeSettings.Pref<Integer> mWebFonts;
    final RuntimeSettings.Pref<Boolean> mWebManifest;

    @Retention(RetentionPolicy.SOURCE)
    public @interface ColorScheme {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface HttpsOnlyMode {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface TrustedRecursiveResolverMode {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface WebContentIsolationStrategy {
    }

    public static final class Builder extends RuntimeSettings.Builder<GeckoRuntimeSettings> {
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.mozilla.geckoview.RuntimeSettings.Builder
        public GeckoRuntimeSettings newSettings(GeckoRuntimeSettings geckoRuntimeSettings) {
            return new GeckoRuntimeSettings(geckoRuntimeSettings);
        }

        public Builder arguments(String[] strArr) {
            if (strArr == null) {
                throw new IllegalArgumentException("Arguments must not  be null");
            }
            getSettings().mArgs = strArr;
            return this;
        }

        public Builder extras(Bundle bundle) {
            if (bundle == null) {
                throw new IllegalArgumentException("Extras must not  be null");
            }
            getSettings().mExtras = bundle;
            return this;
        }

        public Builder configFilePath(String str) {
            getSettings().mConfigFilePath = str;
            return this;
        }

        public Builder extensionsProcessEnabled(boolean z) {
            getSettings().mExtensionsProcess.set(Boolean.valueOf(z));
            return this;
        }

        public Builder extensionsProcessCrashThreshold(Integer num) {
            getSettings().mExtensionsProcessCrashThreshold.set(num);
            return this;
        }

        public Builder extensionsProcessCrashTimeframe(Long l) {
            getSettings().mExtensionsProcessCrashTimeframe.set(l);
            return this;
        }

        public Builder javaScriptEnabled(boolean z) {
            getSettings().mJavaScript.set(Boolean.valueOf(z));
            return this;
        }

        public Builder globalPrivacyControlEnabled(boolean z) {
            getSettings().setGlobalPrivacyControl(z);
            return this;
        }

        public Builder remoteDebuggingEnabled(boolean z) {
            getSettings().mRemoteDebugging.set(Boolean.valueOf(z));
            return this;
        }

        public Builder webFontsEnabled(boolean z) {
            getSettings().mWebFonts.set(Integer.valueOf(z ? 1 : 0));
            return this;
        }

        public Builder pauseForDebugger(boolean z) {
            getSettings().mDebugPause = z;
            return this;
        }

        public Builder useMaxScreenDepth(boolean z) {
            getSettings().mUseMaxScreenDepth = z;
            return this;
        }

        public Builder webManifest(boolean z) {
            getSettings().mWebManifest.set(Boolean.valueOf(z));
            return this;
        }

        public Builder consoleOutput(boolean z) {
            getSettings().mConsoleOutput.set(Boolean.valueOf(z));
            return this;
        }

        public Builder automaticFontSizeAdjustment(boolean z) {
            getSettings().setAutomaticFontSizeAdjustment(z);
            return this;
        }

        public Builder fontSizeFactor(float f) {
            getSettings().setFontSizeFactor(f);
            return this;
        }

        public Builder enterpriseRootsEnabled(boolean z) {
            getSettings().setEnterpriseRootsEnabled(z);
            return this;
        }

        public Builder fontInflation(boolean z) {
            getSettings().setFontInflationEnabled(z);
            return this;
        }

        public Builder displayDensityOverride(float f) {
            getSettings().mDisplayDensityOverride = f;
            return this;
        }

        public Builder displayDpiOverride(int i) {
            getSettings().mDisplayDpiOverride = i;
            return this;
        }

        public Builder screenSizeOverride(int i, int i2) {
            getSettings().mScreenWidthOverride = i;
            getSettings().mScreenHeightOverride = i2;
            return this;
        }

        public Builder loginAutofillEnabled(boolean z) {
            getSettings().setLoginAutofillEnabled(z);
            return this;
        }

        public Builder fissionEnabled(boolean z) {
            getSettings().mFissionEnabled.set(Boolean.valueOf(z));
            return this;
        }

        public Builder translationsOfferPopup(boolean z) {
            getSettings().setTranslationsOfferPopup(z);
            return this;
        }

        public Builder disableShip(boolean z) {
            getSettings().mDisableShip.set(Boolean.valueOf(z));
            return this;
        }

        public Builder crashHandler(Class<? extends Service> cls) {
            getSettings().mCrashHandler = cls;
            return this;
        }

        public Builder locales(String[] strArr) {
            getSettings().mRequestedLocales = strArr;
            return this;
        }

        public Builder contentBlocking(ContentBlocking.Settings settings) {
            getSettings().mContentBlocking = settings;
            return this;
        }

        public Builder preferredColorScheme(int i) {
            getSettings().setPreferredColorScheme(i);
            return this;
        }

        public Builder inputAutoZoomEnabled(boolean z) {
            getSettings().mInputAutoZoom.set(Boolean.valueOf(z));
            return this;
        }

        public Builder doubleTapZoomingEnabled(boolean z) {
            getSettings().mDoubleTapZooming.set(Boolean.valueOf(z));
            return this;
        }

        public Builder glMsaaLevel(int i) {
            getSettings().mGlMsaaLevel.set(Integer.valueOf(i));
            return this;
        }

        public Builder experimentDelegate(ExperimentDelegate experimentDelegate) {
            getSettings().mExperimentDelegate = experimentDelegate;
            return this;
        }

        public Builder debugLogging(boolean z) {
            getSettings().mDevToolsConsoleToLogcat.set(Boolean.valueOf(z));
            getSettings().mConsoleServiceToLogcat.set(Boolean.valueOf(z));
            getSettings().mGeckoViewLogLevel.set(z ? "Debug" : "Fatal");
            return this;
        }

        public Builder aboutConfigEnabled(boolean z) {
            getSettings().mAboutConfig.set(Boolean.valueOf(z));
            return this;
        }

        public Builder forceUserScalableEnabled(boolean z) {
            getSettings().mForceUserScalable.set(Boolean.valueOf(z));
            return this;
        }

        public Builder allowInsecureConnections(int i) {
            getSettings().setAllowInsecureConnections(i);
            return this;
        }

        public Builder extensionsWebAPIEnabled(boolean z) {
            getSettings().mExtensionsWebAPIEnabled.set(Boolean.valueOf(z));
            return this;
        }

        public Builder trustedRecursiveResolverMode(int i) {
            getSettings().setTrustedRecursiveResolverMode(i);
            return this;
        }

        public Builder trustedRecursiveResolverUri(String str) {
            getSettings().setTrustedRecursiveResolverUri(str);
            return this;
        }

        public Builder largeKeepaliveFactor(int i) {
            getSettings().setLargeKeepaliveFactor(i);
            return this;
        }
    }

    public ContentBlocking.Settings getContentBlocking() {
        return this.mContentBlocking;
    }

    void attachTo(GeckoRuntime geckoRuntime) {
        this.mRuntime = geckoRuntime;
        commit();
    }

    @Override // org.mozilla.geckoview.RuntimeSettings
    public GeckoRuntime getRuntime() {
        return this.mRuntime;
    }

    GeckoRuntimeSettings() {
        this(null);
    }

    GeckoRuntimeSettings(GeckoRuntimeSettings geckoRuntimeSettings) {
        super(null);
        this.mWebManifest = new RuntimeSettings.Pref<>("dom.manifest.enabled", true);
        this.mJavaScript = new RuntimeSettings.Pref<>("javascript.enabled", true);
        this.mRemoteDebugging = new RuntimeSettings.Pref<>("devtools.debugger.remote-enabled", false);
        this.mWebFonts = new RuntimeSettings.Pref<>("browser.display.use_document_fonts", 1);
        this.mConsoleOutput = new RuntimeSettings.Pref<>("geckoview.console.enabled", false);
        this.mFontSizeFactor = 1.0f;
        this.mEnterpriseRootsEnabled = new RuntimeSettings.Pref<>("security.enterprise_roots.enabled", false);
        this.mFontInflationMinTwips = new RuntimeSettings.Pref<>("font.size.inflation.minTwips", 0);
        this.mInputAutoZoom = new RuntimeSettings.Pref<>("formhelper.autozoom", true);
        this.mDoubleTapZooming = new RuntimeSettings.Pref<>("apz.allow_double_tap_zooming", true);
        this.mGlMsaaLevel = new RuntimeSettings.Pref<>("webgl.msaa-samples", 4);
        this.mGeckoViewLogLevel = new RuntimeSettings.Pref<>("geckoview.logging", "Warn");
        this.mConsoleServiceToLogcat = new RuntimeSettings.Pref<>("consoleservice.logcat", true);
        this.mDevToolsConsoleToLogcat = new RuntimeSettings.Pref<>("devtools.console.stdout.chrome", true);
        this.mAboutConfig = new RuntimeSettings.Pref<>("general.aboutConfig.enable", false);
        this.mFissionEnabled = new RuntimeSettings.PrefWithoutDefault<>("fission.autostart");
        this.mForceUserScalable = new RuntimeSettings.Pref<>("browser.ui.zoom.force-user-scalable", false);
        this.mWebContentIsolationStrategy = new RuntimeSettings.PrefWithoutDefault<>("fission.webContentIsolationStrategy");
        this.mAutofillLogins = new RuntimeSettings.Pref<>("signon.autofillForms", true);
        this.mAutomaticallyOfferPopup = new RuntimeSettings.Pref<>("browser.translations.automaticallyPopup", true);
        this.mHttpsOnly = new RuntimeSettings.Pref<>("dom.security.https_only_mode", false);
        this.mHttpsOnlyPrivateMode = new RuntimeSettings.Pref<>("dom.security.https_only_mode_pbm", false);
        this.mTrustedRecursiveResolverMode = new RuntimeSettings.PrefWithoutDefault<>("network.trr.mode");
        this.mTrustedRecursiveResolverUri = new RuntimeSettings.PrefWithoutDefault<>("network.trr.uri");
        this.mTrustedRecursiveResolverExcludedDomains = new RuntimeSettings.PrefWithoutDefault<>("network.trr.excluded-domains");
        this.mLargeKeepalivefactor = new RuntimeSettings.PrefWithoutDefault<>("network.http.largeKeepaliveFactor");
        this.mProcessCount = new RuntimeSettings.Pref<>("dom.ipc.processCount", 2);
        this.mExtensionsWebAPIEnabled = new RuntimeSettings.Pref<>("extensions.webapi.enabled", false);
        this.mExtensionsProcess = new RuntimeSettings.PrefWithoutDefault<>("extensions.webextensions.remote");
        this.mExtensionsProcessCrashTimeframe = new RuntimeSettings.PrefWithoutDefault<>("extensions.webextensions.crash.timeframe");
        this.mExtensionsProcessCrashThreshold = new RuntimeSettings.PrefWithoutDefault<>("extensions.webextensions.crash.threshold");
        this.mGlobalPrivacyControlEnabled = new RuntimeSettings.Pref<>("privacy.globalprivacycontrol.enabled", false);
        this.mGlobalPrivacyControlEnabledPrivateMode = new RuntimeSettings.Pref<>("privacy.globalprivacycontrol.pbmode.enabled", true);
        this.mGlobalPrivacyControlFunctionalityEnabled = new RuntimeSettings.Pref<>("privacy.globalprivacycontrol.functionality.enabled", true);
        this.mFingerprintingProtection = new RuntimeSettings.Pref<>("privacy.fingerprintingProtection", false);
        this.mFingerprintingProtectionPrivateMode = new RuntimeSettings.Pref<>("privacy.fingerprintingProtection.pbmode", true);
        this.mFingerprintingProtectionOverrides = new RuntimeSettings.PrefWithoutDefault<>("privacy.fingerprintingProtection.overrides");
        this.mFdlibmMathEnabled = new RuntimeSettings.Pref<>("javascript.options.use_fdlibm_for_sin_cos_tan", false);
        this.mUserCharacteristicPingCurrentVersion = new RuntimeSettings.Pref<>("toolkit.telemetry.user_characteristics_ping.current_version", 0);
        this.mDisableShip = new RuntimeSettings.PrefWithoutDefault<>("fission.disableSessionHistoryInParent");
        this.mFetchPriorityEnabled = new RuntimeSettings.Pref<>("network.fetchpriority.enabled", false);
        this.mParallelMarkingEnabled = new RuntimeSettings.Pref<>("javascript.options.mem.gc_parallel_marking", false);
        this.mCookieBehaviorOptInPartitioning = new RuntimeSettings.Pref<>("network.cookie.cookieBehavior.optInPartitioning", false);
        this.mCookieBehaviorOptInPartitioningPBM = new RuntimeSettings.Pref<>("network.cookie.cookieBehavior.optInPartitioning.pbmode", false);
        this.mCertificateTransparencyMode = new RuntimeSettings.Pref<>("security.pki.certificate_transparency.mode", 0);
        this.mPreferredColorScheme = -1;
        this.mDisplayDensityOverride = -1.0f;
        if (geckoRuntimeSettings == null) {
            this.mArgs = new String[0];
            this.mExtras = new Bundle();
            this.mContentBlocking = new ContentBlocking.Settings(this, null);
            return;
        }
        updateSettings(geckoRuntimeSettings);
    }

    private void updateSettings(GeckoRuntimeSettings geckoRuntimeSettings) {
        updatePrefs(geckoRuntimeSettings);
        this.mArgs = (String[]) geckoRuntimeSettings.getArguments().clone();
        this.mExtras = new Bundle(geckoRuntimeSettings.getExtras());
        this.mContentBlocking = new ContentBlocking.Settings(this, geckoRuntimeSettings.mContentBlocking);
        this.mForceEnableAccessibility = geckoRuntimeSettings.mForceEnableAccessibility;
        this.mDebugPause = geckoRuntimeSettings.mDebugPause;
        this.mUseMaxScreenDepth = geckoRuntimeSettings.mUseMaxScreenDepth;
        this.mDisplayDensityOverride = geckoRuntimeSettings.mDisplayDensityOverride;
        this.mDisplayDpiOverride = geckoRuntimeSettings.mDisplayDpiOverride;
        this.mScreenWidthOverride = geckoRuntimeSettings.mScreenWidthOverride;
        this.mScreenHeightOverride = geckoRuntimeSettings.mScreenHeightOverride;
        this.mCrashHandler = geckoRuntimeSettings.mCrashHandler;
        this.mRequestedLocales = geckoRuntimeSettings.mRequestedLocales;
        this.mConfigFilePath = geckoRuntimeSettings.mConfigFilePath;
        this.mExperimentDelegate = geckoRuntimeSettings.mExperimentDelegate;
    }

    void commit() throws Throwable {
        commitLocales();
        commitResetPrefs();
    }

    public String[] getArguments() {
        return this.mArgs;
    }

    public Bundle getExtras() {
        return this.mExtras;
    }

    public String getConfigFilePath() {
        return this.mConfigFilePath;
    }

    public boolean getJavaScriptEnabled() {
        return this.mJavaScript.get().booleanValue();
    }

    public GeckoRuntimeSettings setJavaScriptEnabled(boolean z) {
        this.mJavaScript.commit(Boolean.valueOf(z));
        return this;
    }

    public GeckoRuntimeSettings setGlobalPrivacyControl(boolean z) {
        this.mGlobalPrivacyControlEnabled.commit(Boolean.valueOf(z));
        this.mGlobalPrivacyControlEnabledPrivateMode.commit(true);
        this.mGlobalPrivacyControlFunctionalityEnabled.commit(true);
        return this;
    }

    public GeckoRuntimeSettings setFingerprintingProtection(boolean z) {
        this.mFingerprintingProtection.commit(Boolean.valueOf(z));
        return this;
    }

    public GeckoRuntimeSettings setFingerprintingProtectionPrivateBrowsing(boolean z) {
        this.mFingerprintingProtectionPrivateMode.commit(Boolean.valueOf(z));
        return this;
    }

    public GeckoRuntimeSettings setFingerprintingProtectionOverrides(String str) {
        this.mFingerprintingProtectionOverrides.commit(str);
        return this;
    }

    public GeckoRuntimeSettings setFdlibmMathEnabled(boolean z) {
        this.mFdlibmMathEnabled.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getFingerprintingProtection() {
        return this.mFingerprintingProtection.get().booleanValue();
    }

    public boolean getFingerprintingProtectionPrivateBrowsing() {
        return this.mFingerprintingProtectionPrivateMode.get().booleanValue();
    }

    public String getFingerprintingProtectionOverrides() {
        return this.mFingerprintingProtectionOverrides.get();
    }

    public boolean getFdlibmMathEnabled() {
        return this.mFdlibmMathEnabled.get().booleanValue();
    }

    public GeckoRuntimeSettings setCookieBehaviorOptInPartitioning(boolean z) {
        this.mCookieBehaviorOptInPartitioning.commit(Boolean.valueOf(z));
        return this;
    }

    public GeckoRuntimeSettings setCookieBehaviorOptInPartitioningPBM(boolean z) {
        this.mCookieBehaviorOptInPartitioningPBM.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getCookieBehaviorOptInPartitioning() {
        return this.mCookieBehaviorOptInPartitioning.get().booleanValue();
    }

    public boolean getCookieBehaviorOptInPartitioningPBM() {
        return this.mCookieBehaviorOptInPartitioningPBM.get().booleanValue();
    }

    public Boolean getExtensionsProcessEnabled() {
        return this.mExtensionsProcess.get();
    }

    public GeckoRuntimeSettings setExtensionsProcessEnabled(boolean z) {
        this.mExtensionsProcess.commit(Boolean.valueOf(z));
        return this;
    }

    public Integer getExtensionsProcessCrashThreshold() {
        return this.mExtensionsProcessCrashThreshold.get();
    }

    public Long getExtensionsProcessCrashTimeframe() {
        return this.mExtensionsProcessCrashTimeframe.get();
    }

    public GeckoRuntimeSettings setExtensionsProcessCrashThreshold(Integer num) {
        this.mExtensionsProcessCrashThreshold.commit(num);
        return this;
    }

    public GeckoRuntimeSettings setExtensionsProcessCrashTimeframe(Long l) {
        this.mExtensionsProcessCrashTimeframe.commit(l);
        return this;
    }

    public GeckoRuntimeSettings setFetchPriorityEnabled(boolean z) {
        this.mFetchPriorityEnabled.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getFetchPriorityEnabled() {
        return this.mFetchPriorityEnabled.get().booleanValue();
    }

    public GeckoRuntimeSettings setCertificateTransparencyMode(int i) {
        this.mCertificateTransparencyMode.commit(Integer.valueOf(i));
        return this;
    }

    public int getCertificateTransparencyMode() {
        return this.mCertificateTransparencyMode.get().intValue();
    }

    public GeckoRuntimeSettings setParallelMarkingEnabled(boolean z) {
        this.mParallelMarkingEnabled.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getParallelMarkingEnabled() {
        return this.mParallelMarkingEnabled.get().booleanValue();
    }

    public boolean getRemoteDebuggingEnabled() {
        return this.mRemoteDebugging.get().booleanValue();
    }

    public GeckoRuntimeSettings setRemoteDebuggingEnabled(boolean z) {
        this.mRemoteDebugging.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getWebFontsEnabled() {
        return this.mWebFonts.get().intValue() != 0;
    }

    public GeckoRuntimeSettings setWebFontsEnabled(boolean z) {
        this.mWebFonts.commit(Integer.valueOf(z ? 1 : 0));
        return this;
    }

    public boolean getPauseForDebuggerEnabled() {
        return this.mDebugPause;
    }

    public boolean getForceEnableAccessibility() {
        return this.mForceEnableAccessibility;
    }

    public GeckoRuntimeSettings setForceEnableAccessibility(boolean z) {
        this.mForceEnableAccessibility = z;
        SessionAccessibility.setForceEnabled(z);
        return this;
    }

    public boolean getUseMaxScreenDepth() {
        return this.mUseMaxScreenDepth;
    }

    public Float getDisplayDensityOverride() {
        float f = this.mDisplayDensityOverride;
        if (f > 0.0f) {
            return Float.valueOf(f);
        }
        return null;
    }

    public Integer getDisplayDpiOverride() {
        int i = this.mDisplayDpiOverride;
        if (i > 0) {
            return Integer.valueOf(i);
        }
        return null;
    }

    public Class<? extends Service> getCrashHandler() {
        return this.mCrashHandler;
    }

    public Rect getScreenSizeOverride() {
        if (this.mScreenWidthOverride <= 0 || this.mScreenHeightOverride <= 0) {
            return null;
        }
        return new Rect(0, 0, this.mScreenWidthOverride, this.mScreenHeightOverride);
    }

    public String[] getLocales() {
        return this.mRequestedLocales;
    }

    public void setLocales(String[] strArr) throws Throwable {
        this.mRequestedLocales = strArr;
        commitLocales();
    }

    public boolean getExtensionsWebAPIEnabled() {
        return this.mExtensionsWebAPIEnabled.get().booleanValue();
    }

    public boolean getGlobalPrivacyControl() {
        return this.mGlobalPrivacyControlEnabled.get().booleanValue();
    }

    public boolean getGlobalPrivacyControlPrivateMode() {
        return this.mGlobalPrivacyControlEnabledPrivateMode.get().booleanValue();
    }

    public GeckoRuntimeSettings setExtensionsWebAPIEnabled(boolean z) {
        this.mExtensionsWebAPIEnabled.commit(Boolean.valueOf(z));
        return this;
    }

    private void commitLocales() throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putStringArray("requestedLocales", this.mRequestedLocales);
        geckoBundle.putString("acceptLanguages", computeAcceptLanguages());
        EventDispatcher.getInstance().dispatch("GeckoView:SetLocale", geckoBundle);
    }

    private String computeAcceptLanguages() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String[] strArr = this.mRequestedLocales;
        if (strArr != null) {
            for (String str : strArr) {
                linkedHashMap.put(str.toLowerCase(Locale.ROOT), str);
            }
        }
        for (String str2 : getSystemLocalesForAcceptLanguage()) {
            String lowerCase = str2.toLowerCase(Locale.ROOT);
            if (!linkedHashMap.containsKey(lowerCase)) {
                linkedHashMap.put(lowerCase, str2);
            }
        }
        return TextUtils.join(",", linkedHashMap.values());
    }

    private static String[] getSystemLocalesForAcceptLanguage() {
        LocaleList localeList = LocaleList.getDefault();
        String[] strArr = new String[localeList.size()];
        for (int i = 0; i < localeList.size(); i++) {
            strArr[i] = LocaleUtils.getLanguageTagForAcceptLanguage(localeList.get(i));
        }
        return strArr;
    }

    public GeckoRuntimeSettings setWebManifestEnabled(boolean z) {
        this.mWebManifest.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getWebManifestEnabled() {
        return this.mWebManifest.get().booleanValue();
    }

    public GeckoRuntimeSettings setConsoleOutputEnabled(boolean z) {
        this.mConsoleOutput.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getConsoleOutputEnabled() {
        return this.mConsoleOutput.get().booleanValue();
    }

    public GeckoRuntimeSettings setAutomaticFontSizeAdjustment(boolean z) {
        GeckoFontScaleListener.getInstance().setEnabled(z);
        return this;
    }

    public boolean getAutomaticFontSizeAdjustment() {
        return GeckoFontScaleListener.getInstance().getEnabled();
    }

    public GeckoRuntimeSettings setFontSizeFactor(float f) {
        if (getAutomaticFontSizeAdjustment()) {
            throw new IllegalStateException("Not allowed when automatic font size adjustment is enabled");
        }
        return setFontSizeFactorInternal(f);
    }

    public GeckoRuntimeSettings setEnterpriseRootsEnabled(boolean z) {
        this.mEnterpriseRootsEnabled.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getEnterpriseRootsEnabled() {
        return this.mEnterpriseRootsEnabled.get().booleanValue();
    }

    private float sanitizeFontSizeFactor(float f) {
        if (f >= 0.0f) {
            return f;
        }
        Log.e(LOGTAG, "fontSizeFactor cannot be < 0");
        return 1.0f;
    }

    GeckoRuntimeSettings setFontSizeFactorInternal(float f) {
        float fSanitizeFontSizeFactor = sanitizeFontSizeFactor(f);
        if (this.mFontSizeFactor == fSanitizeFontSizeFactor) {
            return this;
        }
        this.mFontSizeFactor = fSanitizeFontSizeFactor;
        if (getFontInflationEnabled()) {
            this.mFontInflationMinTwips.commit(Integer.valueOf(Math.round(fSanitizeFontSizeFactor * 120.0f)));
        }
        GeckoSystemStateListener.onDeviceChanged();
        return this;
    }

    public float getFontSizeFactor() {
        return this.mFontSizeFactor;
    }

    public GeckoRuntimeSettings setFontInflationEnabled(boolean z) {
        this.mFontInflationMinTwips.commit(Integer.valueOf(z ? Math.round(getFontSizeFactor() * 120.0f) : 0));
        return this;
    }

    public boolean getFontInflationEnabled() {
        return this.mFontInflationMinTwips.get().intValue() > 0;
    }

    public int getPreferredColorScheme() {
        return this.mPreferredColorScheme;
    }

    public GeckoRuntimeSettings setPreferredColorScheme(int i) {
        if (this.mPreferredColorScheme != i) {
            this.mPreferredColorScheme = i;
            GeckoSystemStateListener.onDeviceChanged();
        }
        return this;
    }

    public boolean getInputAutoZoomEnabled() {
        return this.mInputAutoZoom.get().booleanValue();
    }

    public GeckoRuntimeSettings setInputAutoZoomEnabled(boolean z) {
        this.mInputAutoZoom.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getDoubleTapZoomingEnabled() {
        return this.mDoubleTapZooming.get().booleanValue();
    }

    public GeckoRuntimeSettings setDoubleTapZoomingEnabled(boolean z) {
        this.mDoubleTapZooming.commit(Boolean.valueOf(z));
        return this;
    }

    public int getGlMsaaLevel() {
        return this.mGlMsaaLevel.get().intValue();
    }

    public GeckoRuntimeSettings setGlMsaaLevel(int i) {
        this.mGlMsaaLevel.commit(Integer.valueOf(i));
        return this;
    }

    public ExperimentDelegate getExperimentDelegate() {
        return this.mExperimentDelegate;
    }

    public boolean getAboutConfigEnabled() {
        return this.mAboutConfig.get().booleanValue();
    }

    public GeckoRuntimeSettings setAboutConfigEnabled(boolean z) {
        this.mAboutConfig.commit(Boolean.valueOf(z));
        return this;
    }

    public Integer getWebContentIsolationStrategy() {
        return this.mWebContentIsolationStrategy.get();
    }

    public GeckoRuntimeSettings setWebContentIsolationStrategy(Integer num) {
        this.mWebContentIsolationStrategy.commit(num);
        return this;
    }

    public boolean getForceUserScalableEnabled() {
        return this.mForceUserScalable.get().booleanValue();
    }

    public GeckoRuntimeSettings setForceUserScalableEnabled(boolean z) {
        this.mForceUserScalable.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getLoginAutofillEnabled() {
        return this.mAutofillLogins.get().booleanValue();
    }

    public Boolean getFissionEnabled() {
        return this.mFissionEnabled.get();
    }

    public GeckoRuntimeSettings setTranslationsOfferPopup(boolean z) {
        this.mAutomaticallyOfferPopup.commit(Boolean.valueOf(z));
        return this;
    }

    public boolean getTranslationsOfferPopup() {
        return this.mAutomaticallyOfferPopup.get().booleanValue();
    }

    public GeckoRuntimeSettings setLoginAutofillEnabled(boolean z) {
        this.mAutofillLogins.commit(Boolean.valueOf(z));
        return this;
    }

    public int getAllowInsecureConnections() {
        boolean zBooleanValue = this.mHttpsOnly.get().booleanValue();
        boolean zBooleanValue2 = this.mHttpsOnlyPrivateMode.get().booleanValue();
        if (zBooleanValue) {
            return 2;
        }
        return zBooleanValue2 ? 1 : 0;
    }

    public GeckoRuntimeSettings setAllowInsecureConnections(int i) {
        if (i == 0) {
            this.mHttpsOnly.commit(false);
            this.mHttpsOnlyPrivateMode.commit(false);
            return this;
        }
        if (i == 1) {
            this.mHttpsOnly.commit(false);
            this.mHttpsOnlyPrivateMode.commit(true);
            return this;
        }
        if (i == 2) {
            this.mHttpsOnly.commit(true);
            this.mHttpsOnlyPrivateMode.commit(false);
            return this;
        }
        throw new IllegalArgumentException("Invalid setting for setAllowInsecureConnections");
    }

    public int getTrustedRecusiveResolverMode() {
        int iIntValue = this.mTrustedRecursiveResolverMode.get().intValue();
        int i = 2;
        if (iIntValue != 2) {
            i = 3;
            if (iIntValue != 3) {
                i = 5;
                if (iIntValue != 5) {
                    return 0;
                }
            }
        }
        return i;
    }

    public int getLargeKeepaliveFactor() {
        return this.mLargeKeepalivefactor.get().intValue();
    }

    public GeckoRuntimeSettings setTrustedRecursiveResolverMode(int i) {
        if (i == 0 || i == 5 || i == 2 || i == 3) {
            this.mTrustedRecursiveResolverMode.commit(Integer.valueOf(i));
            return this;
        }
        throw new IllegalArgumentException("Invalid setting for setTrustedRecursiveResolverMode");
    }

    private int sanitizeLargeKeepaliveFactor(int i) {
        if (i >= 1 && i <= 10) {
            return i;
        }
        Log.e(LOGTAG, "largeKeepaliveFactor must be between 1 to 10 inclusive");
        return 1;
    }

    public GeckoRuntimeSettings setLargeKeepaliveFactor(int i) {
        this.mLargeKeepalivefactor.commit(Integer.valueOf(sanitizeLargeKeepaliveFactor(i)));
        return this;
    }

    public String getTrustedRecursiveResolverUri() {
        return this.mTrustedRecursiveResolverUri.get();
    }

    public GeckoRuntimeSettings setTrustedRecursiveResolverUri(String str) {
        this.mTrustedRecursiveResolverUri.commit(str);
        return this;
    }

    public List<String> getTrustedRecursiveResolverExcludedDomains() {
        String str = this.mTrustedRecursiveResolverExcludedDomains.get();
        if (str.isEmpty()) {
            return Collections.EMPTY_LIST;
        }
        return Arrays.asList(str.split("[\\s,]+"));
    }

    public GeckoRuntimeSettings setTrustedRecursiveResolverExcludedDomains(List<String> list) {
        this.mTrustedRecursiveResolverExcludedDomains.commit(UByte$$ExternalSyntheticBackport0.m((CharSequence) ",", (Iterable) list));
        return this;
    }

    public int getUserCharacteristicPingCurrentVersion() {
        return this.mUserCharacteristicPingCurrentVersion.get().intValue();
    }

    public GeckoRuntimeSettings setUserCharacteristicPingCurrentVersion(int i) {
        this.mUserCharacteristicPingCurrentVersion.commit(Integer.valueOf(i));
        return this;
    }

    public Boolean getDisableShip() {
        return this.mDisableShip.get();
    }

    GeckoRuntimeSettings setProcessCount(int i) {
        this.mProcessCount.commit(Integer.valueOf(i));
        return this;
    }

    @Override // org.mozilla.geckoview.RuntimeSettings, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeStringArray(this.mArgs);
        this.mExtras.writeToParcel(parcel, i);
        ParcelableUtils.writeBoolean(parcel, this.mForceEnableAccessibility);
        ParcelableUtils.writeBoolean(parcel, this.mDebugPause);
        ParcelableUtils.writeBoolean(parcel, this.mUseMaxScreenDepth);
        parcel.writeFloat(this.mDisplayDensityOverride);
        parcel.writeInt(this.mDisplayDpiOverride);
        parcel.writeInt(this.mScreenWidthOverride);
        parcel.writeInt(this.mScreenHeightOverride);
        Class<? extends Service> cls = this.mCrashHandler;
        parcel.writeString(cls != null ? cls.getName() : null);
        parcel.writeStringArray(this.mRequestedLocales);
        parcel.writeString(this.mConfigFilePath);
    }

    @Override // org.mozilla.geckoview.RuntimeSettings
    public void readFromParcel(Parcel parcel) {
        super.readFromParcel(parcel);
        this.mArgs = parcel.createStringArray();
        this.mExtras.readFromParcel(parcel);
        this.mForceEnableAccessibility = ParcelableUtils.readBoolean(parcel);
        this.mDebugPause = ParcelableUtils.readBoolean(parcel);
        this.mUseMaxScreenDepth = ParcelableUtils.readBoolean(parcel);
        this.mDisplayDensityOverride = parcel.readFloat();
        this.mDisplayDpiOverride = parcel.readInt();
        this.mScreenWidthOverride = parcel.readInt();
        this.mScreenHeightOverride = parcel.readInt();
        String string = parcel.readString();
        if (string != null) {
            try {
                this.mCrashHandler = Class.forName(string);
            } catch (ClassNotFoundException unused) {
            }
        }
        this.mRequestedLocales = parcel.createStringArray();
        this.mConfigFilePath = parcel.readString();
    }
}
