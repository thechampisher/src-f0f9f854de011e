package com.gunes.tv;

import kotlin.Metadata;

/* JADX INFO: compiled from: RemoteLongPressHandler.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\b\bÂ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\u0005J\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u000e\u001a\u00020\b2\u0006\u0010\u000b\u001a\u00020\u0005J\u0006\u0010\u000f\u001a\u00020\bJ\u0006\u0010\u0010\u001a\u00020\nJ\b\u0010\u0011\u001a\u00020\bH\u0002R\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/ConsistentLongClickState;", "", "<init>", "()V", "activeRemoteKeyCode", "", "Ljava/lang/Integer;", "longClickHandledForActiveRemoteKey", "", "onRemoteKeyDown", "", "keyCode", "repeatCount", "onRemoteKeyUp", "claimForRemoteLongClick", "claimForFrameworkLongClick", "reset", "claimForActiveRemoteKey", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final class ConsistentLongClickState {
    public static final ConsistentLongClickState INSTANCE = new ConsistentLongClickState();
    private static Integer activeRemoteKeyCode;
    private static boolean longClickHandledForActiveRemoteKey;

    private ConsistentLongClickState() {
    }

    public final void onRemoteKeyDown(int keyCode, int repeatCount) {
        Integer num = activeRemoteKeyCode;
        if (num == null || num.intValue() != keyCode || repeatCount == 0) {
            activeRemoteKeyCode = Integer.valueOf(keyCode);
            longClickHandledForActiveRemoteKey = false;
        }
    }

    public final void onRemoteKeyUp(int keyCode) {
        Integer num = activeRemoteKeyCode;
        if (num != null && num.intValue() == keyCode) {
            reset();
        }
    }

    public final boolean claimForRemoteLongClick(int keyCode) {
        Integer num = activeRemoteKeyCode;
        if (num != null && num.intValue() == keyCode) {
            return claimForActiveRemoteKey();
        }
        return true;
    }

    public final boolean claimForFrameworkLongClick() {
        if (activeRemoteKeyCode != null) {
            return claimForActiveRemoteKey();
        }
        return true;
    }

    public final void reset() {
        activeRemoteKeyCode = null;
        longClickHandledForActiveRemoteKey = false;
    }

    private final boolean claimForActiveRemoteKey() {
        if (longClickHandledForActiveRemoteKey) {
            return false;
        }
        longClickHandledForActiveRemoteKey = true;
        return true;
    }
}
