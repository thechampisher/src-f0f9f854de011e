package org.mozilla.geckoview;

import android.util.Log;
import androidx.core.app.NotificationCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONException;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
class PromptController {
    private static final String LOGTAG = "Prompts";
    private static final PromptHandlers sPromptHandlers;
    final PromptStorage mStorage = new PromptStorage();

    private interface PromptHandler<PromptType extends GeckoSession.PromptDelegate.BasePrompt> {
        GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(PromptType prompttype, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate);

        PromptType newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer);
    }

    PromptController() {
    }

    private static class PromptStorage implements GeckoSession.PromptDelegate.BasePrompt.Observer {
        private final Map<String, GeckoSession.PromptDelegate.BasePrompt> mPrompts;

        private PromptStorage() {
            this.mPrompts = new HashMap();
        }

        public void addPrompt(String str, GeckoSession.PromptDelegate.BasePrompt basePrompt) {
            if (this.mPrompts.containsKey(str)) {
                Log.e(PromptController.LOGTAG, "Prompt already exists! id=" + str);
            }
            this.mPrompts.put(str, basePrompt);
        }

        @Override // org.mozilla.geckoview.GeckoSession.PromptDelegate.BasePrompt.Observer
        public void onPromptCompleted(GeckoSession.PromptDelegate.BasePrompt basePrompt) {
            this.mPrompts.remove(basePrompt.id);
        }

        public void dismiss(String str) {
            GeckoSession.PromptDelegate.BasePrompt basePrompt = this.mPrompts.get(str);
            if (basePrompt == null) {
                return;
            }
            GeckoSession.PromptDelegate.PromptInstanceDelegate delegate = basePrompt.getDelegate();
            if (delegate != null) {
                delegate.onPromptDismiss(basePrompt);
            }
            this.mPrompts.remove(basePrompt.id);
        }

        public boolean contains(String str) {
            return this.mPrompts.containsKey(str);
        }

        public void update(GeckoSession.PromptDelegate.BasePrompt basePrompt) {
            GeckoSession.PromptDelegate.PromptInstanceDelegate delegate;
            GeckoSession.PromptDelegate.BasePrompt basePrompt2 = this.mPrompts.get(basePrompt.id);
            if (basePrompt2 == null || (delegate = basePrompt2.getDelegate()) == null) {
                return;
            }
            basePrompt.setDelegate(delegate);
            delegate.onPromptUpdate(basePrompt);
            this.mPrompts.put(basePrompt.id, basePrompt);
        }
    }

    public void dismissPrompt(String str) {
        this.mStorage.dismiss(str);
    }

    public void updatePrompt(GeckoBundle geckoBundle) {
        GeckoSession.PromptDelegate.BasePrompt basePromptNewPrompt;
        PromptHandler<?> promptHandlerHandlerFor = sPromptHandlers.handlerFor(geckoBundle.getString("type"));
        if (promptHandlerHandlerFor == null || (basePromptNewPrompt = promptHandlerHandlerFor.newPrompt(geckoBundle, this.mStorage)) == null || !this.mStorage.contains(basePromptNewPrompt.id)) {
            return;
        }
        this.mStorage.update(basePromptNewPrompt);
    }

    public void handleEvent(GeckoSession geckoSession, GeckoBundle geckoBundle, final EventCallback eventCallback) {
        Log.d(LOGTAG, "handleEvent " + geckoBundle.getString("type"));
        GeckoSession.PromptDelegate promptDelegate = geckoSession.getPromptDelegate();
        if (promptDelegate == null) {
            eventCallback.sendSuccess(null);
            return;
        }
        String string = geckoBundle.getString("type");
        PromptHandler<?> promptHandlerHandlerFor = sPromptHandlers.handlerFor(string);
        if (promptHandlerHandlerFor == null) {
            eventCallback.sendError("Invalid type: " + string);
        } else {
            GeckoResult<GeckoSession.PromptDelegate.PromptResponse> response = getResponse(geckoBundle, geckoSession, promptDelegate, promptHandlerHandlerFor);
            if (response == null) {
                eventCallback.sendSuccess(null);
            } else {
                response.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.PromptController$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        ((GeckoSession.PromptDelegate.PromptResponse) obj).dispatch(eventCallback);
                    }
                }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.PromptController$$ExternalSyntheticLambda1
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        eventCallback.sendError("Failed to get prompt response.");
                    }
                });
            }
        }
    }

    private <PromptType extends GeckoSession.PromptDelegate.BasePrompt> GeckoResult<GeckoSession.PromptDelegate.PromptResponse> getResponse(GeckoBundle geckoBundle, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate, PromptHandler<PromptType> promptHandler) {
        GeckoSession.PromptDelegate.BasePrompt basePromptNewPrompt = promptHandler.newPrompt(geckoBundle, this.mStorage);
        if (basePromptNewPrompt != null) {
            this.mStorage.addPrompt(basePromptNewPrompt.id, basePromptNewPrompt);
            return promptHandler.callDelegate(basePromptNewPrompt, geckoSession, promptDelegate);
        }
        try {
            Log.e(LOGTAG, "Invalid prompt: " + geckoBundle.toJSONObject().toString());
        } catch (JSONException e) {
            Log.e(LOGTAG, "Invalid prompt, invalid data", e);
        }
        return GeckoResult.fromException(new IllegalArgumentException("Invalid prompt data."));
    }

    private static final class AlertHandler implements PromptHandler<GeckoSession.PromptDelegate.AlertPrompt> {
        private AlertHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AlertPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.AlertPrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString(NotificationCompat.CATEGORY_MESSAGE), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AlertPrompt alertPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onAlertPrompt(geckoSession, alertPrompt);
        }
    }

    private static final class BeforeUnloadHandler implements PromptHandler<GeckoSession.PromptDelegate.BeforeUnloadPrompt> {
        private BeforeUnloadHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.BeforeUnloadPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.BeforeUnloadPrompt(geckoBundle.getString("id"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.BeforeUnloadPrompt beforeUnloadPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onBeforeUnloadPrompt(geckoSession, beforeUnloadPrompt);
        }
    }

    private static final class ButtonHandler implements PromptHandler<GeckoSession.PromptDelegate.ButtonPrompt> {
        private ButtonHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.ButtonPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.ButtonPrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString(NotificationCompat.CATEGORY_MESSAGE), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.ButtonPrompt buttonPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onButtonPrompt(geckoSession, buttonPrompt);
        }
    }

    private static final class TextHandler implements PromptHandler<GeckoSession.PromptDelegate.TextPrompt> {
        private TextHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.TextPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.TextPrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString(NotificationCompat.CATEGORY_MESSAGE), geckoBundle.getString("value"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.TextPrompt textPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onTextPrompt(geckoSession, textPrompt);
        }
    }

    private static final class AuthHandler implements PromptHandler<GeckoSession.PromptDelegate.AuthPrompt> {
        private AuthHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AuthPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.AuthPrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString(NotificationCompat.CATEGORY_MESSAGE), new GeckoSession.PromptDelegate.AuthPrompt.AuthOptions(geckoBundle.getBundle("options")), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AuthPrompt authPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onAuthPrompt(geckoSession, authPrompt);
        }
    }

    private static final class ChoiceHandler implements PromptHandler<GeckoSession.PromptDelegate.ChoicePrompt> {
        private ChoiceHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.ChoicePrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            int i;
            GeckoSession.PromptDelegate.ChoicePrompt.Choice[] choiceArr;
            String string = geckoBundle.getString("mode");
            if ("menu".equals(string)) {
                i = 1;
            } else if ("single".equals(string)) {
                i = 2;
            } else {
                if (!"multiple".equals(string)) {
                    return null;
                }
                i = 3;
            }
            int i2 = i;
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("choices");
            if (bundleArray == null || bundleArray.length == 0) {
                choiceArr = new GeckoSession.PromptDelegate.ChoicePrompt.Choice[0];
            } else {
                choiceArr = new GeckoSession.PromptDelegate.ChoicePrompt.Choice[bundleArray.length];
                for (int i3 = 0; i3 < bundleArray.length; i3++) {
                    choiceArr[i3] = new GeckoSession.PromptDelegate.ChoicePrompt.Choice(bundleArray[i3]);
                }
            }
            return new GeckoSession.PromptDelegate.ChoicePrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString(NotificationCompat.CATEGORY_MESSAGE), i2, choiceArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.ChoicePrompt choicePrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onChoicePrompt(geckoSession, choicePrompt);
        }
    }

    private static final class ColorHandler implements PromptHandler<GeckoSession.PromptDelegate.ColorPrompt> {
        private ColorHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.ColorPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.ColorPrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString("value"), geckoBundle.getStringArray("predefinedValues"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.ColorPrompt colorPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onColorPrompt(geckoSession, colorPrompt);
        }
    }

    private static final class DateTimeHandler implements PromptHandler<GeckoSession.PromptDelegate.DateTimePrompt> {
        private DateTimeHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.DateTimePrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            int i;
            String string = geckoBundle.getString("mode");
            if ("date".equals(string)) {
                i = 1;
            } else if ("month".equals(string)) {
                i = 2;
            } else if ("week".equals(string)) {
                i = 3;
            } else if ("time".equals(string)) {
                i = 4;
            } else {
                if (!"datetime-local".equals(string)) {
                    return null;
                }
                i = 5;
            }
            return new GeckoSession.PromptDelegate.DateTimePrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), i, geckoBundle.getString("value"), geckoBundle.getString("min"), geckoBundle.getString("max"), geckoBundle.getString("step"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.DateTimePrompt dateTimePrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onDateTimePrompt(geckoSession, dateTimePrompt);
        }
    }

    private static final class FileHandler implements PromptHandler<GeckoSession.PromptDelegate.FilePrompt> {
        private FileHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.FilePrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            int i;
            String string = geckoBundle.getString("mode");
            if ("single".equals(string)) {
                i = 1;
            } else {
                if (!"multiple".equals(string)) {
                    return null;
                }
                i = 2;
            }
            int i2 = i;
            String[] stringArray = geckoBundle.getStringArray("mimeTypes");
            return new GeckoSession.PromptDelegate.FilePrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), i2, geckoBundle.getInt("capture"), stringArray, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.FilePrompt filePrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onFilePrompt(geckoSession, filePrompt);
        }
    }

    private static final class PopupHandler implements PromptHandler<GeckoSession.PromptDelegate.PopupPrompt> {
        private PopupHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.PopupPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.PopupPrompt(geckoBundle.getString("id"), geckoBundle.getString("targetUri"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.PopupPrompt popupPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onPopupPrompt(geckoSession, popupPrompt);
        }
    }

    private static final class RepostHandler implements PromptHandler<GeckoSession.PromptDelegate.RepostConfirmPrompt> {
        private RepostHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.RepostConfirmPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.RepostConfirmPrompt(geckoBundle.getString("id"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.RepostConfirmPrompt repostConfirmPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onRepostConfirmPrompt(geckoSession, repostConfirmPrompt);
        }
    }

    private static final class ShareHandler implements PromptHandler<GeckoSession.PromptDelegate.SharePrompt> {
        private ShareHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.SharePrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.SharePrompt(geckoBundle.getString("id"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString("text"), geckoBundle.getString("uri"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.SharePrompt sharePrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onSharePrompt(geckoSession, sharePrompt);
        }
    }

    private static final class LoginSaveHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSaveOption>> {
        private LoginSaveHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSaveOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            int i = geckoBundle.getInt("hint");
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("logins");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.LoginSaveOption[] loginSaveOptionArr = new Autocomplete.LoginSaveOption[length];
            for (int i2 = 0; i2 < length; i2++) {
                loginSaveOptionArr[i2] = new Autocomplete.LoginSaveOption(new Autocomplete.LoginEntry(bundleArray[i2]), i);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), loginSaveOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSaveOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onLoginSave(geckoSession, autocompleteRequest);
        }
    }

    private static final class CreditCardSaveHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSaveOption>> {
        private CreditCardSaveHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSaveOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            int i = geckoBundle.getInt("hint");
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("creditCards");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.CreditCardSaveOption[] creditCardSaveOptionArr = new Autocomplete.CreditCardSaveOption[length];
            for (int i2 = 0; i2 < length; i2++) {
                creditCardSaveOptionArr[i2] = new Autocomplete.CreditCardSaveOption(new Autocomplete.CreditCard(bundleArray[i2]), i);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), creditCardSaveOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSaveOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onCreditCardSave(geckoSession, autocompleteRequest);
        }
    }

    private static final class AddressSaveHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSaveOption>> {
        private AddressSaveHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSaveOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("addresses");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.AddressSaveOption[] addressSaveOptionArr = new Autocomplete.AddressSaveOption[length];
            int i = geckoBundle.getInt("hint");
            for (int i2 = 0; i2 < length; i2++) {
                addressSaveOptionArr[i2] = new Autocomplete.AddressSaveOption(new Autocomplete.Address(bundleArray[i2]), i);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), addressSaveOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSaveOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onAddressSave(geckoSession, autocompleteRequest);
        }
    }

    private static final class LoginSelectHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSelectOption>> {
        private LoginSelectHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSelectOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("options");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.LoginSelectOption[] loginSelectOptionArr = new Autocomplete.LoginSelectOption[length];
            for (int i = 0; i < length; i++) {
                loginSelectOptionArr[i] = Autocomplete.LoginSelectOption.fromBundle(bundleArray[i]);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), loginSelectOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.LoginSelectOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onLoginSelect(geckoSession, autocompleteRequest);
        }
    }

    private static final class IdentityCredentialSelectProviderHandler implements PromptHandler<GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt> {
        private IdentityCredentialSelectProviderHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("providers");
            if (bundleArray == null) {
                return null;
            }
            GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt.Provider[] providerArr = new GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt.Provider[bundleArray.length];
            for (int i = 0; i < bundleArray.length; i++) {
                providerArr[i] = GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt.Provider.fromBundle(bundleArray[i]);
            }
            return new GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt(geckoBundle.getString("id"), providerArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.IdentityCredential.ProviderSelectorPrompt providerSelectorPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onSelectIdentityCredentialProvider(geckoSession, providerSelectorPrompt);
        }
    }

    private static final class IdentityCredentialSelectAccountHandler implements PromptHandler<GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt> {
        private IdentityCredentialSelectAccountHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray;
            GeckoBundle bundle = geckoBundle.getBundle("accounts");
            if (bundle == null || (bundleArray = bundle.getBundleArray("accounts")) == null) {
                return null;
            }
            GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt.Account[] accountArr = new GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt.Account[bundleArray.length];
            for (int i = 0; i < bundleArray.length; i++) {
                accountArr[i] = GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt.Account.fromBundle(bundleArray[i]);
            }
            return new GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt(geckoBundle.getString("id"), accountArr, GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt.Provider.fromBundle(bundle.getBundle("provider")), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.IdentityCredential.AccountSelectorPrompt accountSelectorPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onSelectIdentityCredentialAccount(geckoSession, accountSelectorPrompt);
        }
    }

    private static final class IdentityCredentialShowPrivacyPolicyHandler implements PromptHandler<GeckoSession.PromptDelegate.IdentityCredential.PrivacyPolicyPrompt> {
        private IdentityCredentialShowPrivacyPolicyHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.IdentityCredential.PrivacyPolicyPrompt newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            return new GeckoSession.PromptDelegate.IdentityCredential.PrivacyPolicyPrompt(geckoBundle.getString("id"), geckoBundle.getString("privacyPolicyUrl"), geckoBundle.getString("termsOfServiceUrl"), geckoBundle.getString("providerDomain"), geckoBundle.getString("host"), geckoBundle.getString("icon"), observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.IdentityCredential.PrivacyPolicyPrompt privacyPolicyPrompt, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onShowPrivacyPolicyIdentityCredential(geckoSession, privacyPolicyPrompt);
        }
    }

    private static final class CreditCardSelectHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSelectOption>> {
        private CreditCardSelectHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSelectOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("options");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.CreditCardSelectOption[] creditCardSelectOptionArr = new Autocomplete.CreditCardSelectOption[length];
            for (int i = 0; i < length; i++) {
                creditCardSelectOptionArr[i] = Autocomplete.CreditCardSelectOption.fromBundle(bundleArray[i]);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), creditCardSelectOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.CreditCardSelectOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onCreditCardSelect(geckoSession, autocompleteRequest);
        }
    }

    private static final class AddressSelectHandler implements PromptHandler<GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSelectOption>> {
        private AddressSelectHandler() {
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSelectOption> newPrompt(GeckoBundle geckoBundle, GeckoSession.PromptDelegate.BasePrompt.Observer observer) {
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("options");
            if (bundleArray == null) {
                return null;
            }
            int length = bundleArray.length;
            Autocomplete.AddressSelectOption[] addressSelectOptionArr = new Autocomplete.AddressSelectOption[length];
            for (int i = 0; i < length; i++) {
                addressSelectOptionArr[i] = Autocomplete.AddressSelectOption.fromBundle(bundleArray[i]);
            }
            return new GeckoSession.PromptDelegate.AutocompleteRequest<>(geckoBundle.getString("id"), addressSelectOptionArr, observer);
        }

        @Override // org.mozilla.geckoview.PromptController.PromptHandler
        public GeckoResult<GeckoSession.PromptDelegate.PromptResponse> callDelegate(GeckoSession.PromptDelegate.AutocompleteRequest<Autocomplete.AddressSelectOption> autocompleteRequest, GeckoSession geckoSession, GeckoSession.PromptDelegate promptDelegate) {
            return promptDelegate.onAddressSelect(geckoSession, autocompleteRequest);
        }
    }

    private static class PromptHandlers {
        final Map<String, PromptHandler<?>> mPromptHandlers;

        private PromptHandlers() {
            this.mPromptHandlers = new HashMap();
        }

        public void register(PromptHandler<?> promptHandler, String str) {
            this.mPromptHandlers.put(str, promptHandler);
        }

        public PromptHandler<?> handlerFor(String str) {
            return this.mPromptHandlers.get(str);
        }
    }

    static {
        PromptHandlers promptHandlers = new PromptHandlers();
        sPromptHandlers = promptHandlers;
        promptHandlers.register(new AlertHandler(), "alert");
        promptHandlers.register(new BeforeUnloadHandler(), "beforeUnload");
        promptHandlers.register(new ButtonHandler(), "button");
        promptHandlers.register(new TextHandler(), "text");
        promptHandlers.register(new AuthHandler(), "auth");
        promptHandlers.register(new ChoiceHandler(), "choice");
        promptHandlers.register(new ColorHandler(), "color");
        promptHandlers.register(new DateTimeHandler(), "datetime");
        promptHandlers.register(new FileHandler(), "file");
        promptHandlers.register(new PopupHandler(), "popup");
        promptHandlers.register(new RepostHandler(), "repost");
        promptHandlers.register(new ShareHandler(), FirebaseAnalytics.Event.SHARE);
        promptHandlers.register(new LoginSaveHandler(), "Autocomplete:Save:Login");
        promptHandlers.register(new CreditCardSaveHandler(), "Autocomplete:Save:CreditCard");
        promptHandlers.register(new AddressSaveHandler(), "Autocomplete:Save:Address");
        promptHandlers.register(new LoginSelectHandler(), "Autocomplete:Select:Login");
        promptHandlers.register(new IdentityCredentialSelectProviderHandler(), "IdentityCredential:Select:Provider");
        promptHandlers.register(new IdentityCredentialShowPrivacyPolicyHandler(), "IdentityCredential:Show:Policy");
        promptHandlers.register(new IdentityCredentialSelectAccountHandler(), "IdentityCredential:Select:Account");
        promptHandlers.register(new CreditCardSelectHandler(), "Autocomplete:Select:CreditCard");
        promptHandlers.register(new AddressSelectHandler(), "Autocomplete:Select:Address");
    }
}
