package com.gunes.tv;

import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\b\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\b\u0010\u000b\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u0006H\u0016J>\u0010\u000e\u001a\u00020\u00032\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u00102&\u0010\u0012\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0013j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u0001`\u0014H'¨\u0006\u0015À\u0006\u0003"}, d2 = {"Lcom/gunes/tv/IListFragment;", "", "showLoading", "", "showError", "message", "", "showRefreshIndicator", "show", "", "updateEpgUrl", "epgUrl", "triggerEpgRefreshIfPossible", "reason", "updateChannels", "channels", "", "Lcom/gunes/tv/Channel;", "headers", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface IListFragment {
    void showError(String message);

    void showLoading();

    default void showRefreshIndicator(boolean show) {
    }

    default void triggerEpgRefreshIfPossible(String reason) {
        Intrinsics.checkNotNullParameter(reason, "reason");
    }

    void updateChannels(List<Channel> channels, HashMap<String, String> headers);

    default void updateEpgUrl(String epgUrl) {
    }

    /* JADX INFO: compiled from: IListFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final class DefaultImpls {
        @Deprecated
        public static void showRefreshIndicator(IListFragment iListFragment, boolean z) {
            IListFragment.super.showRefreshIndicator(z);
        }

        @Deprecated
        public static void updateEpgUrl(IListFragment iListFragment, String str) {
            IListFragment.super.updateEpgUrl(str);
        }

        @Deprecated
        public static void triggerEpgRefreshIfPossible(IListFragment iListFragment, String reason) {
            Intrinsics.checkNotNullParameter(reason, "reason");
            IListFragment.super.triggerEpgRefreshIfPossible(reason);
        }
    }

    static /* synthetic */ void triggerEpgRefreshIfPossible$default(IListFragment iListFragment, String str, int i, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: triggerEpgRefreshIfPossible");
        }
        if ((i & 1) != 0) {
            str = PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL;
        }
        iListFragment.triggerEpgRefreshIfPossible(str);
    }
}
