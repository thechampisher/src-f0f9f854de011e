package org.mozilla.geckoview;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes8.dex */
public interface ExperimentDelegate {
    default GeckoResult<JSONObject> onGetExperimentFeature(String str) {
        GeckoResult<JSONObject> geckoResult = new GeckoResult<>();
        geckoResult.completeExceptionally(new ExperimentException(-4));
        return geckoResult;
    }

    default GeckoResult<Void> onRecordExposureEvent(String str) {
        GeckoResult<Void> geckoResult = new GeckoResult<>();
        geckoResult.completeExceptionally(new ExperimentException(-4));
        return geckoResult;
    }

    default GeckoResult<Void> onRecordExperimentExposureEvent(String str, String str2) {
        GeckoResult<Void> geckoResult = new GeckoResult<>();
        geckoResult.completeExceptionally(new ExperimentException(-4));
        return geckoResult;
    }

    default GeckoResult<Void> onRecordMalformedConfigurationEvent(String str, String str2) {
        GeckoResult<Void> geckoResult = new GeckoResult<>();
        geckoResult.completeExceptionally(new ExperimentException(-4));
        return geckoResult;
    }

    public static class ExperimentException extends Exception {
        public static final int ERROR_EXPERIMENT_DELEGATE_NOT_IMPLEMENTED = -4;
        public static final int ERROR_EXPERIMENT_SLUG_NOT_FOUND = -3;
        public static final int ERROR_FEATURE_NOT_FOUND = -2;
        public static final int ERROR_UNKNOWN = -1;
        public final int code;

        @Retention(RetentionPolicy.SOURCE)
        public @interface Codes {
        }

        public ExperimentException(int i) {
            this.code = i;
        }

        @Override // java.lang.Throwable
        public String toString() {
            return "ExperimentException: " + this.code;
        }
    }
}
