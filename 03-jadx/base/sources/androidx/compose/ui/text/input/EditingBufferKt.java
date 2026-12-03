package androidx.compose.ui.text.input;

import androidx.compose.ui.text.TextRange;
import androidx.compose.ui.text.TextRangeKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import kotlin.Metadata;

/* JADX INFO: compiled from: EditingBuffer.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\u001f\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0000¢\u0006\u0004\b\u0004\u0010\u0005¨\u0006\u0006"}, d2 = {"updateRangeAfterDelete", "Landroidx/compose/ui/text/TextRange;", TypedValues.AttributesType.S_TARGET, "deleted", "updateRangeAfterDelete-pWDy79M", "(JJ)J", "ui-text"}, k = 2, mv = {2, 1, 0}, xi = 48)
public final class EditingBufferKt {
    /* JADX INFO: renamed from: updateRangeAfterDelete-pWDy79M, reason: not valid java name */
    public static final long m8558updateRangeAfterDeletepWDy79M(long j, long j2) {
        int iM8386getLengthimpl;
        int iM8388getMinimpl = TextRange.m8388getMinimpl(j);
        int iM8387getMaximpl = TextRange.m8387getMaximpl(j);
        if (TextRange.m8392intersects5zctL8(j2, j)) {
            if (TextRange.m8380contains5zctL8(j2, j)) {
                iM8388getMinimpl = TextRange.m8388getMinimpl(j2);
                iM8387getMaximpl = iM8388getMinimpl;
            } else {
                if (TextRange.m8380contains5zctL8(j, j2)) {
                    iM8386getLengthimpl = TextRange.m8386getLengthimpl(j2);
                } else if (TextRange.m8381containsimpl(j2, iM8388getMinimpl)) {
                    iM8388getMinimpl = TextRange.m8388getMinimpl(j2);
                    iM8386getLengthimpl = TextRange.m8386getLengthimpl(j2);
                } else {
                    iM8387getMaximpl = TextRange.m8388getMinimpl(j2);
                }
                iM8387getMaximpl -= iM8386getLengthimpl;
            }
        } else if (iM8387getMaximpl > TextRange.m8388getMinimpl(j2)) {
            iM8388getMinimpl -= TextRange.m8386getLengthimpl(j2);
            iM8386getLengthimpl = TextRange.m8386getLengthimpl(j2);
            iM8387getMaximpl -= iM8386getLengthimpl;
        }
        return TextRangeKt.TextRange(iM8388getMinimpl, iM8387getMaximpl);
    }
}
