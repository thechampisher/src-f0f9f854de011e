package com.gunes.tv;

import android.os.Bundle;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: AddRadioListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\b\u0007\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0006¨\u0006\b"}, d2 = {"Lcom/gunes/tv/AddRadioListFragment;", "Lcom/gunes/tv/AddChannelListFragment;", "<init>", "()V", "isRadioMode", "", "()Z", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AddRadioListFragment extends AddChannelListFragment {
    private static final String ARG_EDIT_INDEX = "edit_index";
    private static final String ARG_RADIO_MODE = "is_radio_mode";

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    @Override // com.gunes.tv.AddChannelListFragment
    public boolean isRadioMode() {
        return true;
    }

    /* JADX INFO: compiled from: AddRadioListFragment.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\nR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000b"}, d2 = {"Lcom/gunes/tv/AddRadioListFragment$Companion;", "", "<init>", "()V", "ARG_EDIT_INDEX", "", "ARG_RADIO_MODE", "newInstance", "Lcom/gunes/tv/AddRadioListFragment;", "editIndex", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ AddRadioListFragment newInstance$default(Companion companion, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = -1;
            }
            return companion.newInstance(i);
        }

        public final AddRadioListFragment newInstance(int editIndex) {
            AddRadioListFragment addRadioListFragment = new AddRadioListFragment();
            Bundle bundle = new Bundle();
            bundle.putInt(AddRadioListFragment.ARG_EDIT_INDEX, editIndex);
            bundle.putBoolean(AddRadioListFragment.ARG_RADIO_MODE, true);
            addRadioListFragment.setArguments(bundle);
            return addRadioListFragment;
        }
    }
}
