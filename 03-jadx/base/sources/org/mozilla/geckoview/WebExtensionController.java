package org.mozilla.geckoview;

import android.util.Log;
import android.util.SparseArray;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.measurement.api.AppMeasurementSdk;
import com.gunes.tv.SearchKeyboardPreference;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import org.json.JSONException;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.MultiMap;
import org.mozilla.gecko.util.BundleEventListener;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
public class WebExtensionController {
    public static final String INSTALLATION_METHOD_FROM_FILE = "install-from-file";
    public static final String INSTALLATION_METHOD_MANAGER = "manager";
    public static final String INSTALLATION_METHOD_ONBOARDING = "onboarding";
    private static final String LOGTAG = "WebExtension";
    private AddonManagerDelegate mAddonManagerDelegate;
    private DebuggerDelegate mDebuggerDelegate;
    private final SparseArray<WebExtension.Download> mDownloads;
    private ExtensionProcessDelegate mExtensionProcessDelegate;
    private ExtensionStore mExtensions;
    private Internals mInternals;
    private final WebExtension.Listener<WebExtension.TabDelegate> mListener;
    private PromptDelegate mPromptDelegate;
    final WebExtension.DelegateControllerProvider mDelegateControllerProvider = new WebExtension.DelegateControllerProvider() { // from class: org.mozilla.geckoview.WebExtensionController.1
        @Override // org.mozilla.geckoview.WebExtension.DelegateControllerProvider
        public WebExtension.DelegateController controllerFor(WebExtension webExtension) {
            return WebExtensionController.this.new DelegateController(webExtension);
        }
    };
    private final MultiMap<MessageRecipient, Message> mPendingMessages = new MultiMap<>();
    private final MultiMap<String, Message> mPendingNewTab = new MultiMap<>();
    private final MultiMap<String, Message> mPendingBrowsingData = new MultiMap<>();
    private final MultiMap<String, Message> mPendingDownload = new MultiMap<>();

    public interface AddonManagerDelegate {
        default void onDisabled(WebExtension webExtension) {
        }

        default void onDisabling(WebExtension webExtension) {
        }

        default void onEnabled(WebExtension webExtension) {
        }

        default void onEnabling(WebExtension webExtension) {
        }

        default void onInstallationFailed(WebExtension webExtension, WebExtension.InstallException installException) {
        }

        default void onInstalled(WebExtension webExtension) {
        }

        default void onInstalling(WebExtension webExtension) {
        }

        default void onOptionalPermissionsChanged(WebExtension webExtension) {
        }

        default void onReady(WebExtension webExtension) {
        }

        default void onUninstalled(WebExtension webExtension) {
        }

        default void onUninstalling(WebExtension webExtension) {
        }
    }

    public interface DebuggerDelegate {
        default void onExtensionListUpdated() {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface EnableSources {
    }

    public interface ExtensionProcessDelegate {
        default void onDisabledProcessSpawning() {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface InstallationMethod {
    }

    public interface PromptDelegate {
        default GeckoResult<WebExtension.PermissionPromptResponse> onInstallPromptRequest(WebExtension webExtension, String[] strArr, String[] strArr2) {
            return null;
        }

        default GeckoResult<AllowOrDeny> onOptionalPrompt(WebExtension webExtension, String[] strArr, String[] strArr2) {
            return null;
        }

        default GeckoResult<AllowOrDeny> onUpdatePrompt(WebExtension webExtension, WebExtension webExtension2, String[] strArr, String[] strArr2) {
            return null;
        }
    }

    static GeckoResult<List<WebExtension.Menu>> getMenu(GeckoBundle geckoBundle) {
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class Message {
        final GeckoBundle bundle;
        final EventCallback callback;
        final String event;
        final GeckoSession session;

        public Message(String str, GeckoBundle geckoBundle, EventCallback eventCallback, GeckoSession geckoSession) {
            this.bundle = geckoBundle;
            this.callback = eventCallback;
            this.event = str;
            this.session = geckoSession;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class ExtensionStore {
        private final Map<String, WebExtension> mData;
        private Observer mObserver;

        interface Observer {
            WebExtension onNewExtension(GeckoBundle geckoBundle);
        }

        private ExtensionStore() {
            this.mData = new HashMap();
        }

        public GeckoResult<WebExtension> get(String str) {
            WebExtension webExtension = this.mData.get(str);
            if (webExtension != null) {
                return GeckoResult.fromValue(webExtension);
            }
            GeckoBundle geckoBundle = new GeckoBundle(1);
            geckoBundle.putString("extensionId", str);
            return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Get", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return this.f$0.lambda$get$0((GeckoBundle) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ WebExtension lambda$get$0(GeckoBundle geckoBundle) throws Throwable {
            WebExtension webExtensionOnNewExtension = this.mObserver.onNewExtension(geckoBundle);
            this.mData.put(webExtensionOnNewExtension.id, webExtensionOnNewExtension);
            return webExtensionOnNewExtension;
        }

        public void setObserver(Observer observer) {
            this.mObserver = observer;
        }

        public void remove(String str) {
            this.mData.remove(str);
        }

        public void update(String str, WebExtension webExtension) {
            this.mData.put(str, webExtension);
        }
    }

    private class Internals implements BundleEventListener, ExtensionStore.Observer {
        private Internals() {
        }

        @Override // org.mozilla.gecko.util.BundleEventListener
        public void handleMessage(String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            WebExtensionController.this.handleMessage(str, geckoBundle, eventCallback, null);
        }

        @Override // org.mozilla.geckoview.WebExtensionController.ExtensionStore.Observer
        public WebExtension onNewExtension(GeckoBundle geckoBundle) {
            return WebExtension.fromBundle(WebExtensionController.this.mDelegateControllerProvider, geckoBundle);
        }
    }

    void releasePendingMessages(WebExtension webExtension, String str, GeckoSession geckoSession) {
        Log.i(LOGTAG, "releasePendingMessages: extension=" + webExtension.id + " nativeApp=" + str + " session=" + geckoSession);
        List<Message> listRemove = this.mPendingMessages.remove(new MessageRecipient(str, webExtension.id, geckoSession));
        if (listRemove == null) {
            return;
        }
        for (Message message : listRemove) {
            handleMessage(message.event, message.bundle, message.callback, message.session);
        }
    }

    private class DelegateController implements WebExtension.DelegateController {
        private final WebExtension mExtension;

        public DelegateController(WebExtension webExtension) {
            this.mExtension = webExtension;
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public void onMessageDelegate(String str, WebExtension.MessageDelegate messageDelegate) {
            WebExtensionController.this.mListener.setMessageDelegate(this.mExtension, messageDelegate, str);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public void onActionDelegate(WebExtension.ActionDelegate actionDelegate) {
            WebExtensionController.this.mListener.setActionDelegate(this.mExtension, actionDelegate);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public WebExtension.ActionDelegate getActionDelegate() {
            return WebExtensionController.this.mListener.getActionDelegate(this.mExtension);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public void onBrowsingDataDelegate(WebExtension.BrowsingDataDelegate browsingDataDelegate) {
            WebExtensionController.this.mListener.setBrowsingDataDelegate(this.mExtension, browsingDataDelegate);
            for (Message message : WebExtensionController.this.mPendingBrowsingData.get(this.mExtension.id)) {
                WebExtensionController.this.handleMessage(message.event, message.bundle, message.callback, message.session);
            }
            WebExtensionController.this.mPendingBrowsingData.remove(this.mExtension.id);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public WebExtension.BrowsingDataDelegate getBrowsingDataDelegate() {
            return WebExtensionController.this.mListener.getBrowsingDataDelegate(this.mExtension);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public void onTabDelegate(WebExtension.TabDelegate tabDelegate) {
            WebExtensionController.this.mListener.setTabDelegate(this.mExtension, tabDelegate);
            for (Message message : WebExtensionController.this.mPendingNewTab.get(this.mExtension.id)) {
                WebExtensionController.this.handleMessage(message.event, message.bundle, message.callback, message.session);
            }
            WebExtensionController.this.mPendingNewTab.remove(this.mExtension.id);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public WebExtension.TabDelegate getTabDelegate() {
            return (WebExtension.TabDelegate) WebExtensionController.this.mListener.getTabDelegate(this.mExtension);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public void onDownloadDelegate(WebExtension.DownloadDelegate downloadDelegate) {
            WebExtensionController.this.mListener.setDownloadDelegate(this.mExtension, downloadDelegate);
            for (Message message : WebExtensionController.this.mPendingDownload.get(this.mExtension.id)) {
                WebExtensionController.this.handleMessage(message.event, message.bundle, message.callback, message.session);
            }
            WebExtensionController.this.mPendingDownload.remove(this.mExtension.id);
        }

        @Override // org.mozilla.geckoview.WebExtension.DelegateController
        public WebExtension.DownloadDelegate getDownloadDelegate() {
            return WebExtensionController.this.mListener.getDownloadDelegate(this.mExtension);
        }
    }

    public PromptDelegate getPromptDelegate() {
        return this.mPromptDelegate;
    }

    public void setPromptDelegate(PromptDelegate promptDelegate) {
        if (promptDelegate == null && this.mPromptDelegate != null) {
            EventDispatcher.getInstance().unregisterUiThreadListener(this.mInternals, "GeckoView:WebExtension:InstallPrompt", "GeckoView:WebExtension:UpdatePrompt", "GeckoView:WebExtension:OptionalPrompt");
        } else if (promptDelegate != null && this.mPromptDelegate == null) {
            EventDispatcher.getInstance().registerUiThreadListener(this.mInternals, "GeckoView:WebExtension:InstallPrompt", "GeckoView:WebExtension:UpdatePrompt", "GeckoView:WebExtension:OptionalPrompt");
        }
        this.mPromptDelegate = promptDelegate;
    }

    public void setDebuggerDelegate(DebuggerDelegate debuggerDelegate) {
        if (debuggerDelegate == null && this.mDebuggerDelegate != null) {
            EventDispatcher.getInstance().unregisterUiThreadListener(this.mInternals, "GeckoView:WebExtension:DebuggerListUpdated");
        } else if (debuggerDelegate != null && this.mDebuggerDelegate == null) {
            EventDispatcher.getInstance().registerUiThreadListener(this.mInternals, "GeckoView:WebExtension:DebuggerListUpdated");
        }
        this.mDebuggerDelegate = debuggerDelegate;
    }

    public void setAddonManagerDelegate(AddonManagerDelegate addonManagerDelegate) {
        if (addonManagerDelegate == null && this.mAddonManagerDelegate != null) {
            EventDispatcher.getInstance().unregisterUiThreadListener(this.mInternals, "GeckoView:WebExtension:OnOptionalPermissionsChanged", "GeckoView:WebExtension:OnDisabling", "GeckoView:WebExtension:OnDisabled", "GeckoView:WebExtension:OnEnabling", "GeckoView:WebExtension:OnEnabled", "GeckoView:WebExtension:OnUninstalling", "GeckoView:WebExtension:OnUninstalled", "GeckoView:WebExtension:OnInstalling", "GeckoView:WebExtension:OnInstallationFailed", "GeckoView:WebExtension:OnInstalled", "GeckoView:WebExtension:OnReady");
        } else if (addonManagerDelegate != null && this.mAddonManagerDelegate == null) {
            EventDispatcher.getInstance().registerUiThreadListener(this.mInternals, "GeckoView:WebExtension:OnOptionalPermissionsChanged", "GeckoView:WebExtension:OnDisabling", "GeckoView:WebExtension:OnDisabled", "GeckoView:WebExtension:OnEnabling", "GeckoView:WebExtension:OnEnabled", "GeckoView:WebExtension:OnUninstalling", "GeckoView:WebExtension:OnUninstalled", "GeckoView:WebExtension:OnInstalling", "GeckoView:WebExtension:OnInstallationFailed", "GeckoView:WebExtension:OnInstalled", "GeckoView:WebExtension:OnReady");
        }
        this.mAddonManagerDelegate = addonManagerDelegate;
    }

    public void setExtensionProcessDelegate(ExtensionProcessDelegate extensionProcessDelegate) {
        if (extensionProcessDelegate == null && this.mExtensionProcessDelegate != null) {
            EventDispatcher.getInstance().unregisterUiThreadListener(this.mInternals, "GeckoView:WebExtension:OnDisabledProcessSpawning");
        } else if (extensionProcessDelegate != null && this.mExtensionProcessDelegate == null) {
            EventDispatcher.getInstance().registerUiThreadListener(this.mInternals, "GeckoView:WebExtension:OnDisabledProcessSpawning");
        }
        this.mExtensionProcessDelegate = extensionProcessDelegate;
    }

    public void enableExtensionProcessSpawning() throws Throwable {
        EventDispatcher.getInstance().dispatch("GeckoView:WebExtension:EnableProcessSpawning", null);
    }

    public void disableExtensionProcessSpawning() throws Throwable {
        EventDispatcher.getInstance().dispatch("GeckoView:WebExtension:DisableProcessSpawning", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class InstallCanceller implements GeckoResult.CancellationDelegate {
        public final String installId = UUID.randomUUID().toString();

        @Override // org.mozilla.geckoview.GeckoResult.CancellationDelegate
        public GeckoResult<Boolean> cancel() {
            GeckoBundle geckoBundle = new GeckoBundle(1);
            geckoBundle.putString("installId", this.installId);
            return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:CancelInstall", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$InstallCanceller$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return Boolean.valueOf(((GeckoBundle) obj).getBoolean("cancelled"));
                }
            });
        }
    }

    public GeckoResult<WebExtension> install(String str, String str2) {
        InstallCanceller installCanceller = new InstallCanceller();
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("locationUri", str);
        geckoBundle.putString("installId", installCanceller.installId);
        geckoBundle.putString("installMethod", str2);
        GeckoResult<WebExtension> map = EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Install", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda13
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$install$0((GeckoBundle) obj);
            }
        }, new WebExtensionController$$ExternalSyntheticLambda16()).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
        map.setCancellationDelegate(installCanceller);
        return map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$install$0(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> install(String str) {
        return install(str, null);
    }

    public GeckoResult<WebExtension> setAllowedInPrivateBrowsing(WebExtension webExtension, boolean z) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("extensionId", webExtension.id);
        geckoBundle.putBoolean("allowed", z);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:SetPBAllowed", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda3
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$setAllowedInPrivateBrowsing$1((GeckoBundle) obj);
            }
        }).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$setAllowedInPrivateBrowsing$1(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> addOptionalPermissions(String str, String[] strArr, String[] strArr2) {
        GeckoBundle geckoBundle = new GeckoBundle(3);
        geckoBundle.putString("extensionId", str);
        geckoBundle.putStringArray("permissions", strArr);
        geckoBundle.putStringArray("origins", strArr2);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:AddOptionalPermissions", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda21
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$addOptionalPermissions$2((GeckoBundle) obj);
            }
        }).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$addOptionalPermissions$2(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> removeOptionalPermissions(String str, String[] strArr, String[] strArr2) {
        GeckoBundle geckoBundle = new GeckoBundle(3);
        geckoBundle.putString("extensionId", str);
        geckoBundle.putStringArray("permissions", strArr);
        geckoBundle.putStringArray("origins", strArr2);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:RemoveOptionalPermissions", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda18
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$removeOptionalPermissions$3((GeckoBundle) obj);
            }
        }).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$removeOptionalPermissions$3(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> installBuiltIn(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("locationUri", str);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:InstallBuiltIn", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda15
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$installBuiltIn$4((GeckoBundle) obj);
            }
        }, new WebExtensionController$$ExternalSyntheticLambda16()).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$installBuiltIn$4(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> ensureBuiltIn(String str, String str2) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("locationUri", str);
        geckoBundle.putString("webExtensionId", str2);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:EnsureBuiltIn", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda8
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$ensureBuiltIn$5((GeckoBundle) obj);
            }
        }, new WebExtensionController$$ExternalSyntheticLambda16()).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$ensureBuiltIn$5(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<Void> uninstall(final WebExtension webExtension) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("webExtensionId", webExtension.id);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Uninstall", geckoBundle).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda1
            @Override // org.mozilla.geckoview.GeckoResult.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$uninstall$6(webExtension, (GeckoBundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$uninstall$6(WebExtension webExtension, GeckoBundle geckoBundle) {
        unregisterWebExtension(webExtension);
    }

    public static class EnableSource {
        public static final int APP = 2;
        public static final int USER = 1;

        static String toString(int i) {
            if (i == 1) {
                return "user";
            }
            if (i == 2) {
                return SearchKeyboardPreference.TYPE_APP;
            }
            throw new IllegalArgumentException("Value provided in flags is not valid.");
        }
    }

    public GeckoResult<WebExtension> enable(WebExtension webExtension, int i) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("webExtensionId", webExtension.id);
        geckoBundle.putString("source", EnableSource.toString(i));
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Enable", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda12
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$enable$7((GeckoBundle) obj);
            }
        }).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$enable$7(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    public GeckoResult<WebExtension> disable(WebExtension webExtension, int i) {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putString("webExtensionId", webExtension.id);
        geckoBundle.putString("source", EnableSource.toString(i));
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Disable", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda10
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$disable$8((GeckoBundle) obj);
            }
        }).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$disable$8(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<WebExtension> listFromBundle(GeckoBundle geckoBundle) {
        GeckoBundle[] bundleArray = geckoBundle.getBundleArray("extensions");
        ArrayList arrayList = new ArrayList(bundleArray.length);
        for (GeckoBundle geckoBundle2 : bundleArray) {
            arrayList.add(registerWebExtension(new WebExtension(this.mDelegateControllerProvider, geckoBundle2)));
        }
        return arrayList;
    }

    public GeckoResult<List<WebExtension>> list() {
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:List").map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda19
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.listFromBundle((GeckoBundle) obj);
            }
        });
    }

    public GeckoResult<WebExtension> update(WebExtension webExtension) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("webExtensionId", webExtension.id);
        return EventDispatcher.getInstance().queryBundle("GeckoView:WebExtension:Update", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda9
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$update$9((GeckoBundle) obj);
            }
        }, new WebExtensionController$$ExternalSyntheticLambda16()).map(new WebExtensionController$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WebExtension lambda$update$9(GeckoBundle geckoBundle) throws Throwable {
        return WebExtension.fromBundle(this.mDelegateControllerProvider, geckoBundle);
    }

    WebExtensionController(GeckoRuntime geckoRuntime) {
        this.mExtensions = new ExtensionStore();
        this.mInternals = new Internals();
        this.mListener = new WebExtension.Listener<>(geckoRuntime);
        this.mExtensions.setObserver(this.mInternals);
        this.mDownloads = new SparseArray<>();
    }

    WebExtension registerWebExtension(WebExtension webExtension) {
        if (webExtension != null) {
            this.mExtensions.update(webExtension.id, webExtension);
        }
        return webExtension;
    }

    void handleMessage(final String str, final GeckoBundle geckoBundle, final EventCallback eventCallback, final GeckoSession geckoSession) {
        final Message message = new Message(str, geckoBundle, eventCallback, geckoSession);
        Log.d(LOGTAG, "handleMessage " + str);
        if ("GeckoView:WebExtension:InstallPrompt".equals(str)) {
            installPromptRequest(geckoBundle, eventCallback);
            return;
        }
        if ("GeckoView:WebExtension:UpdatePrompt".equals(str)) {
            updatePrompt(geckoBundle, eventCallback);
            return;
        }
        if ("GeckoView:WebExtension:DebuggerListUpdated".equals(str)) {
            DebuggerDelegate debuggerDelegate = this.mDebuggerDelegate;
            if (debuggerDelegate != null) {
                debuggerDelegate.onExtensionListUpdated();
                return;
            }
            return;
        }
        if ("GeckoView:WebExtension:OnDisabling".equals(str)) {
            onDisabling(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnOptionalPermissionsChanged".equals(str)) {
            onOptionalPermissionsChanged(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnDisabled".equals(str)) {
            onDisabled(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnEnabling".equals(str)) {
            onEnabling(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnEnabled".equals(str)) {
            onEnabled(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnUninstalling".equals(str)) {
            onUninstalling(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnUninstalled".equals(str)) {
            onUninstalled(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnInstalling".equals(str)) {
            onInstalling(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnInstalled".equals(str)) {
            onInstalled(geckoBundle);
            return;
        }
        if ("GeckoView:WebExtension:OnDisabledProcessSpawning".equals(str)) {
            onDisabledProcessSpawning();
            return;
        }
        if ("GeckoView:WebExtension:OnInstallationFailed".equals(str)) {
            onInstallationFailed(geckoBundle);
        } else if ("GeckoView:WebExtension:OnReady".equals(str)) {
            onReady(geckoBundle);
        } else {
            extensionFromBundle(geckoBundle).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda14
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$handleMessage$10(str, message, geckoBundle, eventCallback, geckoSession, (WebExtension) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$handleMessage$10(String str, Message message, GeckoBundle geckoBundle, EventCallback eventCallback, GeckoSession geckoSession, WebExtension webExtension) {
        if ("GeckoView:WebExtension:NewTab".equals(str)) {
            newTab(message, webExtension);
            return;
        }
        if ("GeckoView:WebExtension:UpdateTab".equals(str)) {
            updateTab(message, webExtension);
            return;
        }
        if ("GeckoView:WebExtension:CloseTab".equals(str)) {
            closeTab(message, webExtension);
            return;
        }
        if ("GeckoView:BrowserAction:Update".equals(str)) {
            actionUpdate(message, webExtension, 1);
            return;
        }
        if ("GeckoView:PageAction:Update".equals(str)) {
            actionUpdate(message, webExtension, 2);
            return;
        }
        if ("GeckoView:BrowserAction:OpenPopup".equals(str)) {
            openPopup(message, webExtension, 1);
            return;
        }
        if ("GeckoView:PageAction:OpenPopup".equals(str)) {
            openPopup(message, webExtension, 2);
            return;
        }
        if ("GeckoView:WebExtension:OpenOptionsPage".equals(str)) {
            openOptionsPage(message, webExtension);
            return;
        }
        if ("GeckoView:BrowsingData:GetSettings".equals(str)) {
            getSettings(message, webExtension);
            return;
        }
        if ("GeckoView:BrowsingData:Clear".equals(str)) {
            browsingDataClear(message, webExtension);
            return;
        }
        if ("GeckoView:WebExtension:Download".equals(str)) {
            download(message, webExtension);
            return;
        }
        if ("GeckoView:WebExtension:OptionalPrompt".equals(str)) {
            optionalPrompt(message, webExtension);
            return;
        }
        String string = geckoBundle.getString("nativeApp");
        if (string == null) {
            eventCallback.sendError("Missing nativeApp parameter.");
            return;
        }
        WebExtension.MessageSender messageSenderFromBundle = fromBundle(webExtension, geckoBundle.getBundle("sender"), geckoSession);
        if (messageSenderFromBundle == null) {
            if (eventCallback != null) {
                eventCallback.sendError("Could not find recipient for " + geckoBundle.getBundle("sender"));
                return;
            }
            return;
        }
        if ("GeckoView:WebExtension:Connect".equals(str)) {
            connect(string, geckoBundle.getLong("portId", -1L), message, messageSenderFromBundle);
        } else if ("GeckoView:WebExtension:Message".equals(str)) {
            message(string, message, messageSenderFromBundle);
        }
    }

    private void installPromptRequest(GeckoBundle geckoBundle, EventCallback eventCallback) {
        GeckoBundle bundle = geckoBundle.getBundle("extension");
        if (bundle == null || !bundle.containsKey("webExtensionId") || !bundle.containsKey("locationURI")) {
            Log.e(LOGTAG, "Missing webExtensionId or locationURI");
            return;
        }
        WebExtension webExtension = new WebExtension(this.mDelegateControllerProvider, bundle);
        PromptDelegate promptDelegate = this.mPromptDelegate;
        if (promptDelegate == null) {
            Log.e(LOGTAG, "Tried to install extension " + webExtension.id + " but no delegate is registered");
            return;
        }
        GeckoResult<WebExtension.PermissionPromptResponse> geckoResultOnInstallPromptRequest = promptDelegate.onInstallPromptRequest(webExtension, geckoBundle.getStringArray("permissions"), geckoBundle.getStringArray("origins"));
        if (geckoResultOnInstallPromptRequest == null) {
            return;
        }
        eventCallback.resolveTo(geckoResultOnInstallPromptRequest.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda2
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return WebExtensionController.lambda$installPromptRequest$11((WebExtension.PermissionPromptResponse) obj);
            }
        }));
    }

    static /* synthetic */ GeckoBundle lambda$installPromptRequest$11(WebExtension.PermissionPromptResponse permissionPromptResponse) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putBoolean("allow", permissionPromptResponse.isPermissionsGranted.booleanValue());
        geckoBundle.putBoolean("privateBrowsingAllowed", permissionPromptResponse.isPrivateModeGranted.booleanValue());
        return geckoBundle;
    }

    private void updatePrompt(GeckoBundle geckoBundle, EventCallback eventCallback) {
        GeckoBundle bundle = geckoBundle.getBundle("currentlyInstalled");
        GeckoBundle bundle2 = geckoBundle.getBundle("updatedExtension");
        String[] stringArray = geckoBundle.getStringArray("newPermissions");
        String[] stringArray2 = geckoBundle.getStringArray("newOrigins");
        if (bundle == null || bundle2 == null) {
            Log.e(LOGTAG, "Missing bundle");
            return;
        }
        WebExtension webExtension = new WebExtension(this.mDelegateControllerProvider, bundle);
        WebExtension webExtension2 = new WebExtension(this.mDelegateControllerProvider, bundle2);
        PromptDelegate promptDelegate = this.mPromptDelegate;
        if (promptDelegate == null) {
            Log.e(LOGTAG, "Tried to update extension " + webExtension.id + " but no delegate is registered");
            return;
        }
        GeckoResult<AllowOrDeny> geckoResultOnUpdatePrompt = promptDelegate.onUpdatePrompt(webExtension, webExtension2, stringArray, stringArray2);
        if (geckoResultOnUpdatePrompt == null) {
            return;
        }
        eventCallback.resolveTo(geckoResultOnUpdatePrompt.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda5
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return WebExtensionController.lambda$updatePrompt$12((AllowOrDeny) obj);
            }
        }));
    }

    static /* synthetic */ GeckoBundle lambda$updatePrompt$12(AllowOrDeny allowOrDeny) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("allow", AllowOrDeny.ALLOW.equals(allowOrDeny));
        return geckoBundle;
    }

    private void optionalPrompt(Message message, WebExtension webExtension) {
        if (this.mPromptDelegate == null) {
            Log.e(LOGTAG, "Tried to request optional permissions for extension " + webExtension.id + " but no delegate is registered");
            return;
        }
        GeckoResult<AllowOrDeny> geckoResultOnOptionalPrompt = this.mPromptDelegate.onOptionalPrompt(webExtension, message.bundle.getBundle("permissions").getStringArray("permissions"), message.bundle.getBundle("permissions").getStringArray("origins"));
        if (geckoResultOnOptionalPrompt == null) {
            return;
        }
        message.callback.resolveTo(geckoResultOnOptionalPrompt.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda7
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return WebExtensionController.lambda$optionalPrompt$13((AllowOrDeny) obj);
            }
        }));
    }

    static /* synthetic */ GeckoBundle lambda$optionalPrompt$13(AllowOrDeny allowOrDeny) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("allow", AllowOrDeny.ALLOW.equals(allowOrDeny));
        return geckoBundle;
    }

    private void onInstallationFailed(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        int i = geckoBundle.getInt("error");
        GeckoBundle bundle = geckoBundle.getBundle("extension");
        this.mAddonManagerDelegate.onInstallationFailed(bundle != null ? new WebExtension(this.mDelegateControllerProvider, bundle) : null, new WebExtension.InstallException(i, geckoBundle.getString("addonId"), geckoBundle.getString("addonName"), geckoBundle.getString("addonVersion")));
    }

    private void onDisabling(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onDisabling(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onOptionalPermissionsChanged(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onOptionalPermissionsChanged(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onDisabled(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onDisabled(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onEnabling(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onEnabling(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onEnabled(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onEnabled(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onUninstalling(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onUninstalling(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onUninstalled(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onUninstalled(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onInstalling(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onInstalling(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onInstalled(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onInstalled(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onReady(GeckoBundle geckoBundle) {
        if (this.mAddonManagerDelegate == null) {
            Log.e(LOGTAG, "no AddonManager delegate registered");
            return;
        }
        this.mAddonManagerDelegate.onReady(new WebExtension(this.mDelegateControllerProvider, geckoBundle.getBundle("extension")));
    }

    private void onDisabledProcessSpawning() {
        ExtensionProcessDelegate extensionProcessDelegate = this.mExtensionProcessDelegate;
        if (extensionProcessDelegate == null) {
            Log.e(LOGTAG, "no extension process delegate registered");
        } else {
            extensionProcessDelegate.onDisabledProcessSpawning();
        }
    }

    private void getSettings(Message message, WebExtension webExtension) {
        WebExtension.BrowsingDataDelegate browsingDataDelegate = this.mListener.getBrowsingDataDelegate(webExtension);
        if (browsingDataDelegate == null) {
            this.mPendingBrowsingData.add(webExtension.id, message);
            return;
        }
        GeckoResult<WebExtension.BrowsingDataDelegate.Settings> geckoResultOnGetSettings = browsingDataDelegate.onGetSettings();
        if (geckoResultOnGetSettings == null) {
            message.callback.sendError("browsingData.settings is not supported");
        } else {
            message.callback.resolveTo(geckoResultOnGetSettings.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda11
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return ((WebExtension.BrowsingDataDelegate.Settings) obj).toGeckoBundle();
                }
            }));
        }
    }

    private void browsingDataClear(Message message, WebExtension webExtension) {
        GeckoResult<Void> geckoResultOnClearPasswords;
        WebExtension.BrowsingDataDelegate browsingDataDelegate = this.mListener.getBrowsingDataDelegate(webExtension);
        if (browsingDataDelegate == null) {
            this.mPendingBrowsingData.add(webExtension.id, message);
            return;
        }
        long j = message.bundle.getLong("since");
        String string = message.bundle.getString("dataType");
        if ("downloads".equals(string)) {
            geckoResultOnClearPasswords = browsingDataDelegate.onClearDownloads(j);
        } else if ("formData".equals(string)) {
            geckoResultOnClearPasswords = browsingDataDelegate.onClearFormData(j);
        } else if ("history".equals(string)) {
            geckoResultOnClearPasswords = browsingDataDelegate.onClearHistory(j);
        } else if ("passwords".equals(string)) {
            geckoResultOnClearPasswords = browsingDataDelegate.onClearPasswords(j);
        } else {
            throw new IllegalStateException("Illegal clear data type: " + string);
        }
        message.callback.resolveTo(geckoResultOnClearPasswords);
    }

    void download(Message message, WebExtension webExtension) {
        WebExtension.DownloadDelegate downloadDelegate = this.mListener.getDownloadDelegate(webExtension);
        if (downloadDelegate == null) {
            this.mPendingDownload.add(webExtension.id, message);
            return;
        }
        GeckoResult<WebExtension.DownloadInitData> geckoResultOnDownload = downloadDelegate.onDownload(webExtension, WebExtension.DownloadRequest.fromBundle(message.bundle.getBundle("options")));
        if (geckoResultOnDownload == null) {
            message.callback.sendError("downloads.download is not supported");
        } else {
            message.callback.resolveTo(geckoResultOnDownload.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda20
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return WebExtensionController.lambda$download$15((WebExtension.DownloadInitData) obj);
                }
            }));
        }
    }

    static /* synthetic */ GeckoBundle lambda$download$15(WebExtension.DownloadInitData downloadInitData) throws Throwable {
        if (downloadInitData == null) {
            Log.e(LOGTAG, "onDownload returned invalid null value");
            throw new IllegalArgumentException("downloads.download is not supported");
        }
        GeckoBundle geckoBundleDownloadInfoToBundle = WebExtension.Download.downloadInfoToBundle(downloadInitData.initData);
        geckoBundleDownloadInfoToBundle.putInt("id", downloadInitData.download.id);
        return geckoBundleDownloadInfoToBundle;
    }

    void openOptionsPage(Message message, WebExtension webExtension) {
        GeckoBundle geckoBundle = message.bundle;
        WebExtension.TabDelegate tabDelegate = this.mListener.getTabDelegate(webExtension);
        if (tabDelegate != null) {
            tabDelegate.onOpenOptionsPage(webExtension);
        } else {
            message.callback.sendError("runtime.openOptionsPage is not supported");
        }
        message.callback.sendSuccess(null);
    }

    void newTab(Message message, WebExtension webExtension) {
        GeckoBundle geckoBundle = message.bundle;
        WebExtension.TabDelegate tabDelegate = this.mListener.getTabDelegate(webExtension);
        WebExtension.CreateTabDetails createTabDetails = new WebExtension.CreateTabDetails(geckoBundle.getBundle("createProperties"));
        if (tabDelegate != null) {
            GeckoResult<GeckoSession> geckoResultOnNewTab = tabDelegate.onNewTab(webExtension, createTabDetails);
            if (geckoResultOnNewTab == null) {
                message.callback.sendSuccess(false);
                return;
            } else {
                final String string = message.bundle.getString("newSessionId");
                message.callback.resolveTo(geckoResultOnNewTab.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                    public final Object onValue(Object obj) {
                        return this.f$0.lambda$newTab$16(string, (GeckoSession) obj);
                    }
                }));
                return;
            }
        }
        this.mPendingNewTab.add(webExtension.id, message);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Boolean lambda$newTab$16(String str, GeckoSession geckoSession) throws Throwable {
        if (geckoSession == null) {
            return false;
        }
        if (geckoSession.isOpen()) {
            throw new IllegalArgumentException("Must use an unopened GeckoSession instance");
        }
        geckoSession.open(this.mListener.runtime, str);
        return true;
    }

    void updateTab(Message message, WebExtension webExtension) {
        WebExtension.SessionTabDelegate tabDelegate = message.session.getWebExtensionController().getTabDelegate(webExtension);
        EventCallback eventCallback = message.callback;
        if (tabDelegate == null) {
            eventCallback.sendError("tabs.update is not supported");
        } else {
            eventCallback.resolveTo(tabDelegate.onUpdateTab(webExtension, message.session, new WebExtension.UpdateTabDetails(message.bundle.getBundle("updateProperties"))).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda4
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return WebExtensionController.lambda$updateTab$17((AllowOrDeny) obj);
                }
            }));
        }
    }

    static /* synthetic */ Object lambda$updateTab$17(AllowOrDeny allowOrDeny) throws Exception {
        if (allowOrDeny == AllowOrDeny.ALLOW) {
            return null;
        }
        throw new Exception("tabs.update is not supported");
    }

    void closeTab(Message message, WebExtension webExtension) {
        GeckoResult<AllowOrDeny> geckoResultDeny;
        WebExtension.SessionTabDelegate tabDelegate = message.session.getWebExtensionController().getTabDelegate(webExtension);
        if (tabDelegate != null) {
            geckoResultDeny = tabDelegate.onCloseTab(webExtension, message.session);
        } else {
            geckoResultDeny = GeckoResult.deny();
        }
        message.callback.resolveTo(geckoResultDeny.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.WebExtensionController$$ExternalSyntheticLambda6
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return WebExtensionController.lambda$closeTab$18((AllowOrDeny) obj);
            }
        }));
    }

    static /* synthetic */ Object lambda$closeTab$18(AllowOrDeny allowOrDeny) throws Exception {
        if (allowOrDeny == AllowOrDeny.ALLOW) {
            return null;
        }
        throw new Exception("tabs.remove is not supported");
    }

    public void setTabActive(GeckoSession geckoSession, boolean z) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean(AppMeasurementSdk.ConditionalUserProperty.ACTIVE, z);
        geckoSession.getEventDispatcher().dispatch("GeckoView:WebExtension:SetTabActive", geckoBundle);
    }

    void unregisterWebExtension(WebExtension webExtension) {
        this.mExtensions.remove(webExtension.id);
        this.mListener.unregisterWebExtension(webExtension);
    }

    private WebExtension.MessageSender fromBundle(WebExtension webExtension, GeckoBundle geckoBundle, GeckoSession geckoSession) {
        int i;
        boolean z;
        if (webExtension == null) {
            return null;
        }
        String string = geckoBundle.getString("envType");
        if ("content_child".equals(string)) {
            i = 2;
        } else {
            i = "addon_child".equals(string) ? 1 : 0;
        }
        if (i == 0) {
            return null;
        }
        String string2 = geckoBundle.getString(ImagesContract.URL);
        if (geckoSession == null || i == 1) {
            z = true;
        } else {
            boolean z2 = geckoBundle.containsKey("frameId") && geckoBundle.getInt("frameId", -1) != -1;
            boolean zContainsKey = geckoBundle.containsKey(ImagesContract.URL);
            if (!z2 || !zContainsKey) {
                return null;
            }
            z = geckoBundle.getInt("frameId", -1) == 0;
        }
        return new WebExtension.MessageSender(webExtension, geckoSession, string2, i, z);
    }

    private WebExtension.MessageDelegate getDelegate(String str, WebExtension.MessageSender messageSender, EventCallback eventCallback) {
        if ((messageSender.webExtension.flags & 1) == 0 && messageSender.environmentType == 2) {
            eventCallback.sendError("This NativeApp can't receive messages from Content Scripts.");
            return null;
        }
        if (messageSender.session != null) {
            return messageSender.session.getWebExtensionController().getMessageDelegate(messageSender.webExtension, str);
        }
        if (messageSender.environmentType == 1) {
            return this.mListener.getMessageDelegate(messageSender.webExtension, str);
        }
        return null;
    }

    private static class MessageRecipient {
        public final String nativeApp;
        public final GeckoSession session;
        public final String webExtensionId;

        public MessageRecipient(String str, String str2, GeckoSession geckoSession) {
            this.webExtensionId = str;
            this.nativeApp = str2;
            this.session = geckoSession;
        }

        private static boolean equals(Object obj, Object obj2) {
            return Objects.equals(obj, obj2);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof MessageRecipient)) {
                return false;
            }
            MessageRecipient messageRecipient = (MessageRecipient) obj;
            return equals(this.webExtensionId, messageRecipient.webExtensionId) && equals(this.nativeApp, messageRecipient.nativeApp) && equals(this.session, messageRecipient.session);
        }

        public int hashCode() {
            return Arrays.hashCode(new Object[]{this.webExtensionId, this.nativeApp, this.session});
        }
    }

    private void connect(String str, long j, Message message, WebExtension.MessageSender messageSender) {
        if (j == -1) {
            message.callback.sendError("Missing portId.");
            return;
        }
        WebExtension.Port port = new WebExtension.Port(str, j, messageSender);
        WebExtension.MessageDelegate delegate = getDelegate(str, messageSender, message.callback);
        if (delegate == null) {
            this.mPendingMessages.add(new MessageRecipient(str, messageSender.webExtension.id, messageSender.session), message);
        } else {
            delegate.onConnect(port);
            message.callback.sendSuccess(true);
        }
    }

    private void message(String str, Message message, WebExtension.MessageSender messageSender) {
        EventCallback eventCallback = message.callback;
        try {
            Object obj = message.bundle.toJSONObject().get("data");
            WebExtension.MessageDelegate delegate = getDelegate(str, messageSender, eventCallback);
            if (delegate == null) {
                this.mPendingMessages.add(new MessageRecipient(str, messageSender.webExtension.id, messageSender.session), message);
                return;
            }
            GeckoResult<Object> geckoResultOnMessage = delegate.onMessage(str, obj, messageSender);
            if (geckoResultOnMessage == null) {
                eventCallback.sendSuccess(null);
            } else {
                eventCallback.resolveTo(geckoResultOnMessage);
            }
        } catch (JSONException e) {
            eventCallback.sendError(e.getMessage());
        }
    }

    private GeckoResult<WebExtension> extensionFromBundle(GeckoBundle geckoBundle) {
        return this.mExtensions.get(geckoBundle.getString("extensionId"));
    }

    private void openPopup(Message message, WebExtension webExtension, int i) {
        if (webExtension == null) {
            return;
        }
        WebExtension.Action action = new WebExtension.Action(i, message.bundle.getBundle("action"), webExtension);
        String string = message.bundle.getString("popupUri");
        WebExtension.ActionDelegate actionDelegateActionDelegateFor = actionDelegateFor(webExtension, message.session);
        if (actionDelegateActionDelegateFor == null) {
            return;
        }
        action.openPopup(actionDelegateActionDelegateFor.onOpenPopup(webExtension, action), string);
    }

    private WebExtension.ActionDelegate actionDelegateFor(WebExtension webExtension, GeckoSession geckoSession) {
        if (geckoSession == null) {
            return this.mListener.getActionDelegate(webExtension);
        }
        return geckoSession.getWebExtensionController().getActionDelegate(webExtension);
    }

    private void actionUpdate(Message message, WebExtension webExtension, int i) {
        WebExtension.ActionDelegate actionDelegateActionDelegateFor;
        if (webExtension == null || (actionDelegateActionDelegateFor = actionDelegateFor(webExtension, message.session)) == null) {
            return;
        }
        WebExtension.Action action = new WebExtension.Action(i, message.bundle.getBundle("action"), webExtension);
        if (i == 1) {
            actionDelegateActionDelegateFor.onBrowserAction(webExtension, message.session, action);
        } else if (i == 2) {
            actionDelegateActionDelegateFor.onPageAction(webExtension, message.session, action);
        }
    }

    public WebExtension.Download createDownload(int i) {
        if (this.mDownloads.indexOfKey(i) >= 0) {
            throw new IllegalArgumentException("Download with this id already exists");
        }
        WebExtension.Download download = new WebExtension.Download(i);
        this.mDownloads.put(i, download);
        return download;
    }
}
