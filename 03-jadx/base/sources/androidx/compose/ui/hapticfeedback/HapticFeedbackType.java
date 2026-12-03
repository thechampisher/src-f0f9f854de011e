package androidx.compose.ui.hapticfeedback;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmInline;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: HapticFeedbackType.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087@\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000f\u0010\u0006\u001a\u00020\u0007H\u0016¢\u0006\u0004\b\b\u0010\tJ\u0014\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0083\u0004J\n\u0010\r\u001a\u00020\u0003HÖ\u0081\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0080\u0004¢\u0006\u0002\n\u0000\u0088\u0001\u0002\u0092\u0001\u00020\u0003¨\u0006\u000f"}, d2 = {"Landroidx/compose/ui/hapticfeedback/HapticFeedbackType;", "", "value", "", "constructor-impl", "(I)I", "toString", "", "toString-impl", "(I)Ljava/lang/String;", "equals", "", "other", "hashCode", "Companion", "ui"}, k = 1, mv = {2, 1, 0}, xi = 48)
@JvmInline
public final class HapticFeedbackType {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final int value;

    /* JADX INFO: renamed from: box-impl, reason: not valid java name */
    public static final /* synthetic */ HapticFeedbackType m6840boximpl(int i) {
        return new HapticFeedbackType(i);
    }

    /* JADX INFO: renamed from: constructor-impl, reason: not valid java name */
    public static int m6841constructorimpl(int i) {
        return i;
    }

    /* JADX INFO: renamed from: equals-impl, reason: not valid java name */
    public static boolean m6842equalsimpl(int i, Object obj) {
        return (obj instanceof HapticFeedbackType) && i == ((HapticFeedbackType) obj).getValue();
    }

    /* JADX INFO: renamed from: equals-impl0, reason: not valid java name */
    public static final boolean m6843equalsimpl0(int i, int i2) {
        return i == i2;
    }

    /* JADX INFO: renamed from: hashCode-impl, reason: not valid java name */
    public static int m6844hashCodeimpl(int i) {
        return Integer.hashCode(i);
    }

    public boolean equals(Object other) {
        return m6842equalsimpl(this.value, other);
    }

    public int hashCode() {
        return m6844hashCodeimpl(this.value);
    }

    /* JADX INFO: renamed from: unbox-impl, reason: not valid java name and from getter */
    public final /* synthetic */ int getValue() {
        return this.value;
    }

    private /* synthetic */ HapticFeedbackType(int i) {
        this.value = i;
    }

    public String toString() {
        return m6845toStringimpl(this.value);
    }

    /* JADX INFO: renamed from: toString-impl, reason: not valid java name */
    public static String m6845toStringimpl(int i) {
        Companion companion = INSTANCE;
        if (m6843equalsimpl0(i, companion.m6847getConfirm5zf0vsI())) {
            return "Confirm";
        }
        if (m6843equalsimpl0(i, companion.m6848getContextClick5zf0vsI())) {
            return "ContextClick";
        }
        if (m6843equalsimpl0(i, companion.m6849getGestureEnd5zf0vsI())) {
            return "GestureEnd";
        }
        if (m6843equalsimpl0(i, companion.m6850getGestureThresholdActivate5zf0vsI())) {
            return "GestureThresholdActivate";
        }
        if (m6843equalsimpl0(i, companion.m6851getKeyboardTap5zf0vsI())) {
            return "KeyboardTap";
        }
        if (m6843equalsimpl0(i, companion.m6852getLongPress5zf0vsI())) {
            return "LongPress";
        }
        if (m6843equalsimpl0(i, companion.m6853getReject5zf0vsI())) {
            return "Reject";
        }
        if (m6843equalsimpl0(i, companion.m6854getSegmentFrequentTick5zf0vsI())) {
            return "SegmentFrequentTick";
        }
        if (m6843equalsimpl0(i, companion.m6855getSegmentTick5zf0vsI())) {
            return "SegmentTick";
        }
        if (m6843equalsimpl0(i, companion.m6856getTextHandleMove5zf0vsI())) {
            return "TextHandleMove";
        }
        if (m6843equalsimpl0(i, companion.m6857getToggleOff5zf0vsI())) {
            return "ToggleOff";
        }
        if (m6843equalsimpl0(i, companion.m6858getToggleOn5zf0vsI())) {
            return "ToggleOn";
        }
        return m6843equalsimpl0(i, companion.m6859getVirtualKey5zf0vsI()) ? "VirtualKey" : "Invalid";
    }

    /* JADX INFO: compiled from: HapticFeedbackType.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0010 \n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00050!R\u0011\u0010\u0004\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\b\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\t\u0010\u0007R\u0011\u0010\n\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u000b\u0010\u0007R\u0011\u0010\f\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\r\u0010\u0007R\u0011\u0010\u000e\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0007R\u0011\u0010\u0010\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0007R\u0011\u0010\u0012\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0013\u0010\u0007R\u0011\u0010\u0014\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0015\u0010\u0007R\u0011\u0010\u0016\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0007R\u0011\u0010\u0018\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u0007R\u0011\u0010\u001a\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u0007R\u0011\u0010\u001c\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u0007R\u0011\u0010\u001e\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u001f\u0010\u0007¨\u0006\""}, d2 = {"Landroidx/compose/ui/hapticfeedback/HapticFeedbackType$Companion;", "", "<init>", "()V", "Confirm", "Landroidx/compose/ui/hapticfeedback/HapticFeedbackType;", "getConfirm-5zf0vsI", "()I", "ContextClick", "getContextClick-5zf0vsI", "GestureEnd", "getGestureEnd-5zf0vsI", "GestureThresholdActivate", "getGestureThresholdActivate-5zf0vsI", "KeyboardTap", "getKeyboardTap-5zf0vsI", "LongPress", "getLongPress-5zf0vsI", "Reject", "getReject-5zf0vsI", "SegmentFrequentTick", "getSegmentFrequentTick-5zf0vsI", "SegmentTick", "getSegmentTick-5zf0vsI", "TextHandleMove", "getTextHandleMove-5zf0vsI", "ToggleOff", "getToggleOff-5zf0vsI", "ToggleOn", "getToggleOn-5zf0vsI", "VirtualKey", "getVirtualKey-5zf0vsI", "values", "", "ui"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: renamed from: getConfirm-5zf0vsI, reason: not valid java name */
        public final int m6847getConfirm5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6860getConfirm5zf0vsI();
        }

        /* JADX INFO: renamed from: getContextClick-5zf0vsI, reason: not valid java name */
        public final int m6848getContextClick5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6861getContextClick5zf0vsI();
        }

        /* JADX INFO: renamed from: getGestureEnd-5zf0vsI, reason: not valid java name */
        public final int m6849getGestureEnd5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6862getGestureEnd5zf0vsI();
        }

        /* JADX INFO: renamed from: getGestureThresholdActivate-5zf0vsI, reason: not valid java name */
        public final int m6850getGestureThresholdActivate5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6863getGestureThresholdActivate5zf0vsI();
        }

        /* JADX INFO: renamed from: getKeyboardTap-5zf0vsI, reason: not valid java name */
        public final int m6851getKeyboardTap5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6864getKeyboardTap5zf0vsI();
        }

        /* JADX INFO: renamed from: getLongPress-5zf0vsI, reason: not valid java name */
        public final int m6852getLongPress5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6865getLongPress5zf0vsI();
        }

        /* JADX INFO: renamed from: getReject-5zf0vsI, reason: not valid java name */
        public final int m6853getReject5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6866getReject5zf0vsI();
        }

        /* JADX INFO: renamed from: getSegmentFrequentTick-5zf0vsI, reason: not valid java name */
        public final int m6854getSegmentFrequentTick5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6867getSegmentFrequentTick5zf0vsI();
        }

        /* JADX INFO: renamed from: getSegmentTick-5zf0vsI, reason: not valid java name */
        public final int m6855getSegmentTick5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6868getSegmentTick5zf0vsI();
        }

        /* JADX INFO: renamed from: getTextHandleMove-5zf0vsI, reason: not valid java name */
        public final int m6856getTextHandleMove5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6869getTextHandleMove5zf0vsI();
        }

        /* JADX INFO: renamed from: getToggleOff-5zf0vsI, reason: not valid java name */
        public final int m6857getToggleOff5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6870getToggleOff5zf0vsI();
        }

        /* JADX INFO: renamed from: getToggleOn-5zf0vsI, reason: not valid java name */
        public final int m6858getToggleOn5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6871getToggleOn5zf0vsI();
        }

        /* JADX INFO: renamed from: getVirtualKey-5zf0vsI, reason: not valid java name */
        public final int m6859getVirtualKey5zf0vsI() {
            return PlatformHapticFeedbackType.INSTANCE.m6872getVirtualKey5zf0vsI();
        }

        public final List<HapticFeedbackType> values() {
            return CollectionsKt.listOf((Object[]) new HapticFeedbackType[]{HapticFeedbackType.m6840boximpl(m6847getConfirm5zf0vsI()), HapticFeedbackType.m6840boximpl(m6848getContextClick5zf0vsI()), HapticFeedbackType.m6840boximpl(m6849getGestureEnd5zf0vsI()), HapticFeedbackType.m6840boximpl(m6850getGestureThresholdActivate5zf0vsI()), HapticFeedbackType.m6840boximpl(m6851getKeyboardTap5zf0vsI()), HapticFeedbackType.m6840boximpl(m6852getLongPress5zf0vsI()), HapticFeedbackType.m6840boximpl(m6853getReject5zf0vsI()), HapticFeedbackType.m6840boximpl(m6854getSegmentFrequentTick5zf0vsI()), HapticFeedbackType.m6840boximpl(m6855getSegmentTick5zf0vsI()), HapticFeedbackType.m6840boximpl(m6856getTextHandleMove5zf0vsI()), HapticFeedbackType.m6840boximpl(m6857getToggleOff5zf0vsI()), HapticFeedbackType.m6840boximpl(m6858getToggleOn5zf0vsI()), HapticFeedbackType.m6840boximpl(m6859getVirtualKey5zf0vsI())});
        }
    }
}
