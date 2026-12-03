package androidx.media3.cast;

import android.content.Context;
import android.os.Build;
import com.google.android.gms.cast.framework.CastOptions;

/* JADX INFO: loaded from: classes6.dex */
public final class CastParams {
    static final int SDK_VERSION_MIN_SHOW_OUTPUT_SWITCHER_IN_APP = 37;
    private final String receiverApplicationId;
    private final Boolean remoteToLocalEnabled;
    private final Boolean showSystemOutputSwitcherOnCastButtonClick;
    static int sdkVersionForTesting = Build.VERSION.SDK_INT;
    public static final CastParams DEFAULT = new Builder().build();

    public static final class Builder {
        String receiverApplicationId;
        Boolean remoteToLocalEnabled;
        Boolean showSystemOutputSwitcherOnCastButtonClick;

        public Builder setReceiverApplicationId(String str) {
            this.receiverApplicationId = str;
            return this;
        }

        public Builder setRemoteToLocalEnabled(boolean z) {
            this.remoteToLocalEnabled = Boolean.valueOf(z);
            return this;
        }

        public Builder setShowSystemOutputSwitcherOnCastButtonClick(boolean z) {
            this.showSystemOutputSwitcherOnCastButtonClick = Boolean.valueOf(z);
            return this;
        }

        public CastParams build() {
            return new CastParams(this);
        }
    }

    private CastParams(Builder builder) {
        this.receiverApplicationId = builder.receiverApplicationId;
        this.remoteToLocalEnabled = builder.remoteToLocalEnabled;
        this.showSystemOutputSwitcherOnCastButtonClick = builder.showSystemOutputSwitcherOnCastButtonClick;
    }

    public String getReceiverApplicationId() {
        return this.receiverApplicationId;
    }

    public Boolean getRemoteToLocalEnabled() {
        return this.remoteToLocalEnabled;
    }

    public Boolean getShowSystemOutputSwitcherOnCastButtonClick() {
        return this.showSystemOutputSwitcherOnCastButtonClick;
    }

    CastOptions.Modifier toCastOptionsModifier(Context context) {
        boolean zBooleanValue;
        CastOptions.Modifier.Builder builder = new CastOptions.Modifier.Builder();
        String str = this.receiverApplicationId;
        if (str != null) {
            builder.setReceiverApplicationId(str);
        }
        Boolean bool = this.remoteToLocalEnabled;
        if (bool != null) {
            builder.setRemoteToLocalEnabled(bool);
        }
        if (sdkVersionForTesting >= 37) {
            int i = context != null ? context.getApplicationInfo().targetSdkVersion : -1;
            Boolean bool2 = this.showSystemOutputSwitcherOnCastButtonClick;
            if (bool2 != null) {
                zBooleanValue = bool2.booleanValue();
            } else {
                zBooleanValue = i >= 37;
            }
            builder.setShowSystemOutputSwitcherOnCastIconClick(Boolean.valueOf(zBooleanValue));
        }
        return builder.build();
    }
}
