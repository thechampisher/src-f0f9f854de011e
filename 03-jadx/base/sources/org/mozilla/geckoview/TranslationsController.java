package org.mozilla.geckoview;

import android.util.Log;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
public class TranslationsController {
    private static final boolean DEBUG = false;
    private static final String LOGTAG = "TranslationsController";

    public static class RuntimeTranslation {
        public static final String ALL = "all";
        public static final String ALWAYS = "always";
        public static final String CACHE = "cache";
        public static final String DELETE = "delete";
        public static final String DOWNLOAD = "download";
        private static final String ENGINE_SUPPORTED_EVENT = "GeckoView:Translations:IsTranslationEngineSupported";
        private static final String GET_LANGUAGE_SETTINGS_EVENT = "GeckoView:Translations:GetLanguageSettings";
        private static final String GET_LANGUAGE_SETTING_EVENT = "GeckoView:Translations:GetLanguageSetting";
        private static final String GET_SPECIFIED_SITES_SETTINGS_EVENT = "GeckoView:Translations:GetNeverTranslateSpecifiedSites";
        private static final String GET_TRANSLATE_PAIR_DOWNLOAD_SIZE = "GeckoView:Translations:GetTranslateDownloadSize";
        public static final String LANGUAGE = "language";
        private static final String MANAGE_MODEL_EVENT = "GeckoView:Translations:ManageModel";
        private static final String MODEL_INFORMATION_EVENT = "GeckoView:Translations:ModelInformation";
        public static final String NEVER = "never";
        public static final String OFFER = "offer";
        private static final String PREFERRED_LANGUAGES_EVENT = "GeckoView:Translations:PreferredLanguages";
        private static final String SET_LANGUAGE_SETTINGS_EVENT = "GeckoView:Translations:SetLanguageSettings";
        private static final String SET_SPECIFIED_SITE_SETTINGS_EVENT = "GeckoView:Translations:SetNeverTranslateSpecifiedSite";
        private static final String TRANSLATION_INFORMATION_EVENT = "GeckoView:Translations:TranslationInformation";

        @Retention(RetentionPolicy.SOURCE)
        public @interface LanguageSetting {
        }

        @Retention(RetentionPolicy.SOURCE)
        public @interface ModelOperation {
        }

        @Retention(RetentionPolicy.SOURCE)
        public @interface OperationLevel {
        }

        static /* synthetic */ Boolean lambda$isTranslationsEngineSupported$0(Boolean bool) throws Throwable {
            return bool;
        }

        static /* synthetic */ Void lambda$manageLanguageModel$4(Void r0) throws Throwable {
            return r0;
        }

        public static GeckoResult<Boolean> isTranslationsEngineSupported() {
            return EventDispatcher.getInstance().queryBoolean(ENGINE_SUPPORTED_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda5
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$isTranslationsEngineSupported$0((Boolean) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda6
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.RuntimeTranslation.lambda$isTranslationsEngineSupported$1(th);
                }
            });
        }

        static /* synthetic */ Throwable lambda$isTranslationsEngineSupported$1(Throwable th) throws Throwable {
            return new TranslationsException(-2);
        }

        public static GeckoResult<List<String>> preferredLanguages() {
            return EventDispatcher.getInstance().queryBundle(PREFERRED_LANGUAGES_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda7
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$preferredLanguages$2((GeckoBundle) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda8
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.RuntimeTranslation.lambda$preferredLanguages$3(th);
                }
            });
        }

        static /* synthetic */ List lambda$preferredLanguages$2(GeckoBundle geckoBundle) throws Throwable {
            try {
                String[] stringArray = geckoBundle.getStringArray("preferredLanguages");
                if (stringArray != null) {
                    return Arrays.asList(stringArray);
                }
                return null;
            } catch (Exception e) {
                Log.w(TranslationsController.LOGTAG, "Could not deserialize preferredLanguages: " + e);
                return null;
            }
        }

        static /* synthetic */ Throwable lambda$preferredLanguages$3(Throwable th) throws Throwable {
            return new TranslationsException(-5);
        }

        public static GeckoResult<Void> manageLanguageModel(ModelManagementOptions modelManagementOptions) {
            return EventDispatcher.getInstance().queryVoid(MANAGE_MODEL_EVENT, modelManagementOptions.toBundle()).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda9
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$manageLanguageModel$4((Void) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda10
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.RuntimeTranslation.lambda$manageLanguageModel$5(th);
                }
            });
        }

        static /* synthetic */ Throwable lambda$manageLanguageModel$5(Throwable th) throws Throwable {
            String string = ((EventDispatcher.QueryException) th).data.toString();
            if (string.contains("COULD_NOT_DELETE")) {
                return new TranslationsException(-8);
            }
            if (string.contains("LANGUAGE_REQUIRED")) {
                return new TranslationsException(-10);
            }
            if (string.contains("COULD_NOT_DOWNLOAD")) {
                return new TranslationsException(-9);
            }
            return new TranslationsException(-1);
        }

        public static GeckoResult<TranslationSupport> listSupportedLanguages() {
            return EventDispatcher.getInstance().queryBundle(TRANSLATION_INFORMATION_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda12
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.TranslationSupport.fromBundle((GeckoBundle) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.RuntimeTranslation.lambda$listSupportedLanguages$7(th);
                }
            });
        }

        static /* synthetic */ Throwable lambda$listSupportedLanguages$7(Throwable th) throws Throwable {
            return new TranslationsException(-5);
        }

        public static GeckoResult<Long> checkPairDownloadSize(String str, String str2) {
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putString("fromLanguage", str);
            geckoBundle.putString("toLanguage", str2);
            return EventDispatcher.getInstance().queryBundle(GET_TRANSLATE_PAIR_DOWNLOAD_SIZE, geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda2
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return Long.valueOf(((GeckoBundle) obj).getLong("bytes", 0L));
                }
            });
        }

        public static GeckoResult<Long> checkPairDownloadSize(SessionTranslation.TranslationPair translationPair) {
            return checkPairDownloadSize(translationPair.fromLanguage, translationPair.toLanguage);
        }

        public static GeckoResult<List<LanguageModel>> listModelDownloadStates() {
            return EventDispatcher.getInstance().queryBundle(MODEL_INFORMATION_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$listModelDownloadStates$9((GeckoBundle) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda4
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.RuntimeTranslation.lambda$listModelDownloadStates$10(th);
                }
            });
        }

        static /* synthetic */ List lambda$listModelDownloadStates$9(GeckoBundle geckoBundle) throws Throwable {
            try {
                GeckoBundle[] bundleArray = geckoBundle.getBundleArray("models");
                if (bundleArray == null) {
                    return null;
                }
                ArrayList arrayList = new ArrayList();
                for (GeckoBundle geckoBundle2 : bundleArray) {
                    arrayList.add(LanguageModel.fromBundle(geckoBundle2));
                }
                return arrayList;
            } catch (Exception unused) {
                Log.d(TranslationsController.LOGTAG, "Could not deserialize the model states.");
                return null;
            }
        }

        static /* synthetic */ Throwable lambda$listModelDownloadStates$10(Throwable th) throws Throwable {
            return new TranslationsException(-7);
        }

        public static GeckoResult<String> getLanguageSetting(String str) {
            GeckoBundle geckoBundle = new GeckoBundle(1);
            geckoBundle.putString(LANGUAGE, str);
            return EventDispatcher.getInstance().queryString(GET_LANGUAGE_SETTING_EVENT, geckoBundle);
        }

        public static GeckoResult<Map<String, String>> getLanguageSettings() {
            return EventDispatcher.getInstance().queryBundle(GET_LANGUAGE_SETTINGS_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda11
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$getLanguageSettings$11((GeckoBundle) obj);
                }
            });
        }

        static /* synthetic */ Map lambda$getLanguageSettings$11(GeckoBundle geckoBundle) throws Throwable {
            HashMap map = new HashMap();
            try {
                for (GeckoBundle geckoBundle2 : geckoBundle.getBundleArray("settings")) {
                    String string = geckoBundle2.getString("langTag");
                    String string2 = geckoBundle2.getString("setting", OFFER);
                    if (string != null) {
                        map.put(string, string2);
                    }
                }
                return map;
            } catch (Exception e) {
                Log.w(TranslationsController.LOGTAG, "An issue occurred while deserializing translation language settings: " + e);
                return null;
            }
        }

        public static GeckoResult<Void> setLanguageSettings(String str, String str2) {
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putString(LANGUAGE, str);
            geckoBundle.putString("languageSetting", String.valueOf(str2));
            return EventDispatcher.getInstance().queryVoid(SET_LANGUAGE_SETTINGS_EVENT, geckoBundle);
        }

        public static GeckoResult<List<String>> getNeverTranslateSiteList() {
            return EventDispatcher.getInstance().queryBundle(GET_SPECIFIED_SITES_SETTINGS_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda3
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.RuntimeTranslation.lambda$getNeverTranslateSiteList$12((GeckoBundle) obj);
                }
            });
        }

        static /* synthetic */ List lambda$getNeverTranslateSiteList$12(GeckoBundle geckoBundle) throws Throwable {
            try {
                String[] stringArray = geckoBundle.getStringArray("sites");
                if (stringArray != null) {
                    return Arrays.asList(stringArray);
                }
                return null;
            } catch (Exception unused) {
                Log.d(TranslationsController.LOGTAG, "Could not deserialize the sites.");
                return null;
            }
        }

        public static GeckoResult<Void> setNeverTranslateSpecifiedSite(Boolean bool, String str) {
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putBoolean("neverTranslate", bool.booleanValue());
            geckoBundle.putString("origin", str);
            return EventDispatcher.getInstance().queryVoid(SET_SPECIFIED_SITE_SETTINGS_EVENT, geckoBundle);
        }

        public static class ModelManagementOptions {
            public final String language;
            public final String operation;
            public final String operationLevel;

            protected ModelManagementOptions(Builder builder) {
                if (builder.mLanguage != null) {
                    this.language = builder.mLanguage.toLowerCase(Locale.ROOT);
                } else {
                    this.language = builder.mLanguage;
                }
                this.operation = builder.mOperation.toLowerCase(Locale.ROOT);
                this.operationLevel = builder.mOperationLevel.toLowerCase(Locale.ROOT);
            }

            GeckoBundle toBundle() {
                GeckoBundle geckoBundle = new GeckoBundle(2);
                String str = this.language;
                if (str != null) {
                    geckoBundle.putString(RuntimeTranslation.LANGUAGE, str);
                }
                geckoBundle.putString("operation", this.operation.toString());
                geckoBundle.putString("operationLevel", this.operationLevel.toString());
                return geckoBundle;
            }

            public static class Builder {
                String mOperation;
                String mLanguage = null;
                String mOperationLevel = "all";

                public Builder languageToManage(String str) {
                    this.mLanguage = str;
                    return this;
                }

                public Builder operation(String str) {
                    this.mOperation = str;
                    return this;
                }

                public Builder operationLevel(String str) {
                    this.mOperationLevel = str;
                    return this;
                }

                public ModelManagementOptions build() {
                    return new ModelManagementOptions(this);
                }
            }
        }

        public static class TranslationSupport {
            public final List<Language> fromLanguages;
            public final List<Language> toLanguages;

            public TranslationSupport(List<Language> list, List<Language> list2) {
                this.fromLanguages = list;
                this.toLanguages = list2;
            }

            public String toString() {
                return "TranslationSupport {fromLanguages=" + this.fromLanguages + ", toLanguages=" + this.toLanguages + AbstractJsonLexerKt.END_OBJ;
            }

            /* JADX INFO: Access modifiers changed from: package-private */
            public static TranslationSupport fromBundle(GeckoBundle geckoBundle) {
                if (geckoBundle == null) {
                    return null;
                }
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                try {
                    for (GeckoBundle geckoBundle2 : geckoBundle.getBundleArray("sourceLanguages")) {
                        Language languageFromBundle = Language.fromBundle(geckoBundle2);
                        if (languageFromBundle != null) {
                            arrayList.add(languageFromBundle);
                        }
                    }
                    for (GeckoBundle geckoBundle3 : geckoBundle.getBundleArray("targetLanguages")) {
                        Language languageFromBundle2 = Language.fromBundle(geckoBundle3);
                        if (languageFromBundle2 != null) {
                            arrayList2.add(languageFromBundle2);
                        }
                    }
                } catch (Exception e) {
                    Log.w(TranslationsController.LOGTAG, "An issue occurred while deserializing translation support information: " + e);
                }
                return new TranslationSupport(arrayList, arrayList2);
            }
        }

        public static class LanguageModel {
            public final Boolean isDownloaded;
            public final Language language;
            public final long size;

            public LanguageModel(Language language, Boolean bool, long j) {
                this.language = language;
                this.isDownloaded = bool;
                this.size = j;
            }

            public String toString() {
                return "LanguageModel {language=" + this.language + ", isDownloaded=" + this.isDownloaded + ", size=" + this.size + AbstractJsonLexerKt.END_OBJ;
            }

            static LanguageModel fromBundle(GeckoBundle geckoBundle) {
                if (geckoBundle == null) {
                    return null;
                }
                try {
                    return new LanguageModel(Language.fromBundle(geckoBundle), Boolean.valueOf(geckoBundle.getBoolean("isDownloaded")), geckoBundle.getLong("size"));
                } catch (Exception e) {
                    Log.w(TranslationsController.LOGTAG, "Could not deserialize LanguageModel object: " + e);
                    return null;
                }
            }
        }
    }

    public static class SessionTranslation {
        private static final String GET_NEVER_TRANSLATE_SITE = "GeckoView:Translations:GetNeverTranslateSite";
        private static final String ON_OFFER_EVENT = "GeckoView:Translations:Offer";
        private static final String ON_STATE_CHANGE_EVENT = "GeckoView:Translations:StateChange";
        private static final String RESTORE_PAGE_EVENT = "GeckoView:Translations:RestorePage";
        private static final String SET_NEVER_TRANSLATE_SITE = "GeckoView:Translations:SetNeverTranslateSite";
        private static final String TRANSLATE_EVENT = "GeckoView:Translations:Translate";
        private final Handler mHandler;
        private final GeckoSession mSession;

        public interface Delegate {
            default void onExpectedTranslate(GeckoSession geckoSession) {
            }

            default void onOfferTranslate(GeckoSession geckoSession) {
            }

            default void onTranslationStateChange(GeckoSession geckoSession, TranslationState translationState) {
            }
        }

        static /* synthetic */ Void lambda$baseTranslate$1(Void r0) throws Throwable {
            return r0;
        }

        static /* synthetic */ Void lambda$restoreOriginalPage$3(Void r0) throws Throwable {
            return r0;
        }

        public SessionTranslation(GeckoSession geckoSession) {
            this.mSession = geckoSession;
            this.mHandler = new Handler(geckoSession);
        }

        public Handler getHandler() {
            return this.mHandler;
        }

        public GeckoResult<Void> translate(final String str, final String str2, TranslationOptions translationOptions) {
            if (translationOptions != null && !translationOptions.downloadModel) {
                final GeckoResult<Void> geckoResult = new GeckoResult<>();
                RuntimeTranslation.checkPairDownloadSize(str, str2).then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$$ExternalSyntheticLambda4
                    @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                    public final GeckoResult onValue(Object obj) {
                        return this.f$0.lambda$translate$0(geckoResult, str, str2, (Long) obj);
                    }
                });
                return geckoResult;
            }
            return baseTranslate(str, str2);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ GeckoResult lambda$translate$0(GeckoResult geckoResult, String str, String str2, Long l) throws Throwable {
            if (l.longValue() > 0) {
                geckoResult.completeExceptionally(new TranslationsException(-11));
                return null;
            }
            geckoResult.completeFrom(baseTranslate(str, str2));
            return null;
        }

        public GeckoResult<Void> translate(TranslationPair translationPair, TranslationOptions translationOptions) {
            return translate(translationPair.fromLanguage, translationPair.toLanguage, translationOptions);
        }

        private GeckoResult<Void> baseTranslate(String str, String str2) {
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putString("sourceLanguage", str);
            geckoBundle.putString("targetLanguage", str2);
            return this.mSession.getEventDispatcher().queryVoid(TRANSLATE_EVENT, geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$$ExternalSyntheticLambda2
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.SessionTranslation.lambda$baseTranslate$1((Void) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$$ExternalSyntheticLambda3
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.SessionTranslation.lambda$baseTranslate$2(th);
                }
            });
        }

        static /* synthetic */ Throwable lambda$baseTranslate$2(Throwable th) throws Throwable {
            return new TranslationsException(-3);
        }

        public GeckoResult<Void> restoreOriginalPage() {
            return this.mSession.getEventDispatcher().queryVoid(RESTORE_PAGE_EVENT).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                public final Object onValue(Object obj) {
                    return TranslationsController.SessionTranslation.lambda$restoreOriginalPage$3((Void) obj);
                }
            }, new GeckoResult.OnExceptionMapper() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.OnExceptionMapper
                public final Throwable onException(Throwable th) {
                    return TranslationsController.SessionTranslation.lambda$restoreOriginalPage$4(th);
                }
            });
        }

        static /* synthetic */ Throwable lambda$restoreOriginalPage$4(Throwable th) throws Throwable {
            return new TranslationsException(-4);
        }

        public GeckoResult<Boolean> getNeverTranslateSiteSetting() {
            return this.mSession.getEventDispatcher().queryBoolean(GET_NEVER_TRANSLATE_SITE);
        }

        public GeckoResult<Void> setNeverTranslateSiteSetting(Boolean bool) {
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putBoolean("neverTranslate", bool.booleanValue());
            return this.mSession.getEventDispatcher().queryVoid(SET_NEVER_TRANSLATE_SITE, geckoBundle);
        }

        public static class TranslationOptions {
            public final boolean downloadModel;

            protected TranslationOptions(Builder builder) {
                this.downloadModel = builder.mDownloadModel;
            }

            public static class Builder {
                boolean mDownloadModel = true;

                public Builder downloadModel(boolean z) {
                    this.mDownloadModel = z;
                    return this;
                }

                public TranslationOptions build() {
                    return new TranslationOptions(this);
                }
            }
        }

        public static class TranslationPair {
            public final String fromLanguage;
            public final String toLanguage;

            public TranslationPair(String str, String str2) {
                this.fromLanguage = str;
                this.toLanguage = str2;
            }

            public String toString() {
                return "TranslationPair {fromLanguage='" + this.fromLanguage + "', toLanguage='" + this.toLanguage + "'}";
            }

            static TranslationPair fromBundle(GeckoBundle geckoBundle) {
                if (geckoBundle == null) {
                    return null;
                }
                return new TranslationPair(geckoBundle.getString("sourceLanguage"), geckoBundle.getString("targetLanguage"));
            }
        }

        public static class DetectedLanguages {
            public final String docLangTag;
            public final Boolean isDocLangTagSupported;
            public final String userLangTag;

            public DetectedLanguages(String str, Boolean bool, String str2) {
                this.userLangTag = str;
                this.isDocLangTagSupported = bool;
                this.docLangTag = str2;
            }

            public String toString() {
                return "DetectedLanguages {userLangTag='" + this.userLangTag + "', isDocLangTagSupported=" + this.isDocLangTagSupported + ", docLangTag='" + this.docLangTag + "'}";
            }

            static DetectedLanguages fromBundle(GeckoBundle geckoBundle) {
                if (geckoBundle == null) {
                    return null;
                }
                return new DetectedLanguages(geckoBundle.getString("userLangTag"), Boolean.valueOf(geckoBundle.getBoolean("isDocLangTagSupported", false)), geckoBundle.getString("docLangTag"));
            }
        }

        public static class TranslationState {
            public final DetectedLanguages detectedLanguages;
            public final String error;
            public final Boolean hasVisibleChange;
            public final Boolean isEngineReady;
            public final TranslationPair requestedTranslationPair;

            public TranslationState(TranslationPair translationPair, String str, DetectedLanguages detectedLanguages, Boolean bool, Boolean bool2) {
                this.requestedTranslationPair = translationPair;
                this.error = str;
                this.detectedLanguages = detectedLanguages;
                this.isEngineReady = bool;
                this.hasVisibleChange = bool2;
            }

            public String toString() {
                return "TranslationState {requestedTranslationPair=" + this.requestedTranslationPair + ", error='" + this.error + "', detectedLanguages=" + this.detectedLanguages + ", isEngineReady=" + this.isEngineReady + ", hasVisibleChange=" + this.hasVisibleChange + AbstractJsonLexerKt.END_OBJ;
            }

            static TranslationState fromBundle(GeckoBundle geckoBundle) {
                if (geckoBundle == null) {
                    return null;
                }
                return new TranslationState(TranslationPair.fromBundle(geckoBundle.getBundle("requestedLanguagePair")), geckoBundle.getString("error"), DetectedLanguages.fromBundle(geckoBundle.getBundle("detectedLanguages")), Boolean.valueOf(geckoBundle.getBoolean("isEngineReady", false)), Boolean.valueOf(geckoBundle.getBoolean("hasVisibleChange", false)));
            }
        }

        static class Handler extends GeckoSessionHandler<Delegate> {
            private final GeckoSession mSession;

            private Handler(GeckoSession geckoSession) {
                super("GeckoViewTranslations", geckoSession, new String[]{SessionTranslation.ON_OFFER_EVENT, SessionTranslation.ON_STATE_CHANGE_EVENT});
                this.mSession = geckoSession;
            }

            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(final Delegate delegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                if (delegate == null) {
                    Log.w(TranslationsController.LOGTAG, "The translations session delegate is not set.");
                    return;
                }
                if (SessionTranslation.ON_OFFER_EVENT.equals(str)) {
                    delegate.onOfferTranslate(this.mSession);
                    return;
                }
                if (SessionTranslation.ON_STATE_CHANGE_EVENT.equals(str)) {
                    TranslationState translationStateFromBundle = TranslationState.fromBundle(geckoBundle.getBundle("data"));
                    delegate.onTranslationStateChange(this.mSession, translationStateFromBundle);
                    if (translationStateFromBundle == null || translationStateFromBundle.detectedLanguages == null || translationStateFromBundle.detectedLanguages.docLangTag == null || translationStateFromBundle.detectedLanguages.userLangTag == null || !translationStateFromBundle.detectedLanguages.isDocLangTagSupported.booleanValue()) {
                        return;
                    }
                    RuntimeTranslation.isTranslationsEngineSupported().then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0
                        @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                        public final GeckoResult onValue(Object obj) {
                            return this.f$0.lambda$handleMessage$0(delegate, (Boolean) obj);
                        }
                    });
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public /* synthetic */ GeckoResult lambda$handleMessage$0(Delegate delegate, Boolean bool) throws Throwable {
                if (!bool.booleanValue()) {
                    return null;
                }
                delegate.onExpectedTranslate(this.mSession);
                return null;
            }
        }
    }

    public static class Language implements Comparable<Language> {
        public final String code;
        public final String localizedDisplayName;

        public Language(String str, String str2) {
            this.code = str;
            this.localizedDisplayName = str2;
        }

        public String toString() {
            String str = this.localizedDisplayName;
            return str != null ? str : this.code;
        }

        @Override // java.lang.Comparable
        public int compareTo(Language language) {
            return this.localizedDisplayName.compareTo(language.localizedDisplayName);
        }

        public boolean equals(Object obj) {
            if (obj instanceof Language) {
                return this.code.equals(((Language) obj).code);
            }
            return false;
        }

        public int hashCode() {
            return Objects.hash(this.code);
        }

        static Language fromBundle(GeckoBundle geckoBundle) {
            if (geckoBundle == null) {
                return null;
            }
            try {
                if (!geckoBundle.getString("variant", "").isEmpty()) {
                    return null;
                }
                String string = geckoBundle.getString("langTag", "");
                if (string.equals("")) {
                    Log.w(TranslationsController.LOGTAG, "Deserialized an empty language code.");
                }
                return new Language(string, geckoBundle.getString("displayName"));
            } catch (Exception e) {
                Log.w(TranslationsController.LOGTAG, "Could not deserialize language object: " + e);
                return null;
            }
        }
    }

    public static class TranslationsException extends Exception {
        public static final int ERROR_COULD_NOT_LOAD_LANGUAGES = -5;
        public static final int ERROR_COULD_NOT_RESTORE = -4;
        public static final int ERROR_COULD_NOT_TRANSLATE = -3;
        public static final int ERROR_ENGINE_NOT_SUPPORTED = -2;
        public static final int ERROR_LANGUAGE_NOT_SUPPORTED = -6;
        public static final int ERROR_MODEL_COULD_NOT_DELETE = -8;
        public static final int ERROR_MODEL_COULD_NOT_DOWNLOAD = -9;
        public static final int ERROR_MODEL_COULD_NOT_RETRIEVE = -7;
        public static final int ERROR_MODEL_DOWNLOAD_REQUIRED = -11;
        public static final int ERROR_MODEL_LANGUAGE_REQUIRED = -10;
        public static final int ERROR_UNKNOWN = -1;
        public final int code;

        @Retention(RetentionPolicy.SOURCE)
        public @interface Code {
        }

        public TranslationsException(int i) {
            this.code = i;
        }

        @Override // java.lang.Throwable
        public String toString() {
            return "TranslationsException: " + this.code;
        }
    }
}
