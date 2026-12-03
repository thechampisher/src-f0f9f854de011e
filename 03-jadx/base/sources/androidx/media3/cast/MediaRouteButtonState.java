package androidx.media3.cast;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotStateKt__SnapshotStateKt;
import kotlin.Metadata;

/* JADX INFO: compiled from: MediaRouteButtonState.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0007\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R+\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u00058F@@X\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\n\u0010\u000b\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\t¨\u0006\f"}, d2 = {"Landroidx/media3/cast/MediaRouteButtonState;", "", "<init>", "()V", "<set-?>", "", "isPickerVisible", "()Z", "setPickerVisible$lib_cast", "(Z)V", "isPickerVisible$delegate", "Landroidx/compose/runtime/MutableState;", "lib-cast"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MediaRouteButtonState {
    public static final int $stable = 0;

    /* JADX INFO: renamed from: isPickerVisible$delegate, reason: from kotlin metadata */
    private final MutableState isPickerVisible = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);

    /* JADX WARN: Multi-variable type inference failed */
    public final boolean isPickerVisible() {
        return ((Boolean) this.isPickerVisible.getValue()).booleanValue();
    }

    public final void setPickerVisible$lib_cast(boolean z) {
        this.isPickerVisible.setValue(Boolean.valueOf(z));
    }
}
