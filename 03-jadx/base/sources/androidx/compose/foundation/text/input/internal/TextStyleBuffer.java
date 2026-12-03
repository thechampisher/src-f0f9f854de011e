package androidx.compose.foundation.text.input.internal;

import androidx.collection.MutableIntList;
import androidx.compose.ui.text.AnnotatedString;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: TextStyleBuffer.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0002\n\u0002\b\f\b\u0001\u0018\u0000*\u0004\b\u0000\u0010\u00012\u00020\u0002B\u0019\u0012\u0010\b\u0002\u0010\u0003\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0000¢\u0006\u0004\b\u0004\u0010\u0005J#\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00028\u00002\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\t¢\u0006\u0002\u0010\u0018J\"\u0010\u0019\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00000\u001b0\u001a2\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\tJ\u0012\u0010\u001c\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00000\u001b0\u001aJ#\u0010\u001d\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00028\u00002\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\t¢\u0006\u0002\u0010\u0018J\u001e\u0010\u001e\u001a\u00020\u00142\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\t2\u0006\u0010\u001f\u001a\u00020\tJ\u0010\u0010 \u001a\u00020\t2\u0006\u0010!\u001a\u00020\tH\u0002J\u0010\u0010\"\u001a\u00020\t2\u0006\u0010!\u001a\u00020\tH\u0002J\u0018\u0010#\u001a\u00020$2\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\tH\u0002J\u0010\u0010%\u001a\u00020$2\u0006\u0010&\u001a\u00020\tH\u0002J\u0010\u0010'\u001a\u00020$2\u0006\u0010&\u001a\u00020\tH\u0002J\u0010\u0010(\u001a\u00020$2\u0006\u0010&\u001a\u00020\tH\u0002J\u0010\u0010)\u001a\u00020$2\u0006\u0010&\u001a\u00020\tH\u0002J\u0010\u0010*\u001a\u00020$2\u0006\u0010+\u001a\u00020\tH\u0002J\u0006\u0010,\u001a\u00020$J\u0013\u0010-\u001a\u00020\u00142\b\u0010.\u001a\u0004\u0018\u00010\u0002H\u0096\u0002J\b\u0010/\u001a\u00020\tH\u0016R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00028\u00000\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001a\u0010\u000e\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u000b\"\u0004\b\u0010\u0010\rR\u0014\u0010\u0011\u001a\u00020\t8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0012\u0010\u000b¨\u00060"}, d2 = {"Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;", "T", "", "source", "<init>", "(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)V", "intervalTree", "Landroidx/compose/foundation/text/input/internal/IntIntervalTree;", "gapStart", "", "getGapStart", "()I", "setGapStart", "(I)V", "gapEnd", "getGapEnd", "setGapEnd", "gapLength", "getGapLength", "addStyle", "", "style", "start", "end", "(Ljava/lang/Object;II)Z", "getStyles", "", "Landroidx/compose/ui/text/AnnotatedString$Range;", "getAllStyles", "removeStyle", "replaceText", "newLength", "originalIndexToGapBuffer", FirebaseAnalytics.Param.INDEX, "gapBufferToOriginalIndex", "deleteText", "", "moveGapLeft", "count", "moveGapRight", "deleteBeforeGap", "deleteAfterGap", "enlargeGapIfNeeded", "requiredSize", "clear", "equals", "other", "hashCode", "foundation"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class TextStyleBuffer<T> {
    public static final int $stable = 8;
    private int gapEnd;
    private int gapStart;
    private final IntIntervalTree<T> intervalTree;

    /* JADX WARN: Multi-variable type inference failed */
    public TextStyleBuffer() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    public TextStyleBuffer(TextStyleBuffer<T> textStyleBuffer) {
        this.intervalTree = textStyleBuffer != null ? new IntIntervalTree<>(textStyleBuffer.intervalTree) : new IntIntervalTree<>(null, 1, null);
        if (textStyleBuffer != null) {
            this.gapStart = textStyleBuffer.gapStart;
            this.gapEnd = textStyleBuffer.gapEnd;
        } else {
            this.gapStart = 0;
            this.gapEnd = 1000;
        }
    }

    public /* synthetic */ TextStyleBuffer(TextStyleBuffer textStyleBuffer, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : textStyleBuffer);
    }

    public final int getGapStart() {
        return this.gapStart;
    }

    public final void setGapStart(int i) {
        this.gapStart = i;
    }

    public final int getGapEnd() {
        return this.gapEnd;
    }

    public final void setGapEnd(int i) {
        this.gapEnd = i;
    }

    private final int getGapLength() {
        return this.gapEnd - this.gapStart;
    }

    public final boolean addStyle(T style, int start, int end) {
        return this.intervalTree.addInterval(style, originalIndexToGapBuffer(start), originalIndexToGapBuffer(end));
    }

    public final List<AnnotatedString.Range<T>> getStyles(int start, int end) {
        if (start > end) {
            return CollectionsKt.emptyList();
        }
        int iOriginalIndexToGapBuffer = originalIndexToGapBuffer(start);
        int iOriginalIndexToGapBuffer2 = originalIndexToGapBuffer(end);
        final ArrayList arrayList = new ArrayList();
        this.intervalTree.forEachIntervalInRange(iOriginalIndexToGapBuffer, iOriginalIndexToGapBuffer2, new Function3() { // from class: androidx.compose.foundation.text.input.internal.TextStyleBuffer$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function3
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                return TextStyleBuffer.getStyles$lambda$0(arrayList, this, obj, ((Integer) obj2).intValue(), ((Integer) obj3).intValue());
            }
        });
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getStyles$lambda$0(List list, TextStyleBuffer textStyleBuffer, Object obj, int i, int i2) {
        list.add(new AnnotatedString.Range(obj, textStyleBuffer.gapBufferToOriginalIndex(i), textStyleBuffer.gapBufferToOriginalIndex(i2)));
        return Unit.INSTANCE;
    }

    public final List<AnnotatedString.Range<T>> getAllStyles() {
        final ArrayList arrayList = new ArrayList();
        this.intervalTree.forAllIntervals(new Function3() { // from class: androidx.compose.foundation.text.input.internal.TextStyleBuffer$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function3
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                return TextStyleBuffer.getAllStyles$lambda$0(arrayList, this, obj, ((Integer) obj2).intValue(), ((Integer) obj3).intValue());
            }
        });
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getAllStyles$lambda$0(List list, TextStyleBuffer textStyleBuffer, Object obj, int i, int i2) {
        list.add(new AnnotatedString.Range(obj, textStyleBuffer.gapBufferToOriginalIndex(i), textStyleBuffer.gapBufferToOriginalIndex(i2)));
        return Unit.INSTANCE;
    }

    public final boolean removeStyle(T style, int start, int end) {
        return this.intervalTree.removeInterval(style, originalIndexToGapBuffer(start), originalIndexToGapBuffer(end));
    }

    public final boolean replaceText(int start, int end, int newLength) {
        if (this.intervalTree.isEmpty()) {
            return false;
        }
        enlargeGapIfNeeded(newLength - (end - start));
        deleteText(start, end);
        this.gapStart += newLength;
        return true;
    }

    private final int originalIndexToGapBuffer(int index) {
        return index < this.gapStart ? index : index + getGapLength();
    }

    private final int gapBufferToOriginalIndex(int index) {
        return index < this.gapStart ? index : index - getGapLength();
    }

    private final void deleteText(int start, int end) {
        int i = this.gapStart;
        if (start < i && end <= i) {
            moveGapLeft(i - end);
            deleteBeforeGap(end - start);
        } else if (start < i && end >= i) {
            deleteBeforeGap(i - start);
            deleteAfterGap(end - i);
        } else {
            moveGapRight(start - i);
            deleteAfterGap(end - start);
        }
    }

    private final void moveGapLeft(int count) {
        if (count == 0) {
            return;
        }
        IntIntervalTree<T> intIntervalTree = this.intervalTree;
        int i = this.gapStart;
        int i2 = i - count;
        MutableIntList tempArray = intIntervalTree.getTempArray();
        if (!Node.m2088equalsimpl0(intIntervalTree.getRoot(), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.getRoot()) >= i2 && intIntervalTree.m2063getMin330cO7A(intIntervalTree.getRoot()) <= i) {
            int root = intIntervalTree.getRoot();
            loop0: while (true) {
                char c = 0;
                while (true) {
                    if (Node.m2088equalsimpl0(root, intIntervalTree.getTerminator())) {
                        break loop0;
                    }
                    if (c == 0) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2061getLeftbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2061getLeftbLpG9ms(root)) >= i2) {
                            root = intIntervalTree.m2061getLeftbLpG9ms(root);
                            break;
                        }
                        c = 1;
                    } else if (c == 1) {
                        int iM2086constructorimpl = Node.m2086constructorimpl(root);
                        int iM2067getStart330cO7A = intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl);
                        int i3 = this.gapStart;
                        int i4 = i3 - count;
                        if (iM2067getStart330cO7A < i3 && i4 <= iM2067getStart330cO7A) {
                            iM2067getStart330cO7A += getGapLength();
                        }
                        intIntervalTree.m2081setStart9hnwElY(iM2086constructorimpl, iM2067getStart330cO7A);
                        int iM2060getEnd330cO7A = intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl);
                        int i5 = this.gapStart;
                        int i6 = i5 - count;
                        if (iM2060getEnd330cO7A < i5 && i6 <= iM2060getEnd330cO7A) {
                            iM2060getEnd330cO7A += getGapLength();
                        }
                        intIntervalTree.m2074setEnd9hnwElY(iM2086constructorimpl, iM2060getEnd330cO7A);
                        int iM2063getMin330cO7A = intIntervalTree.m2063getMin330cO7A(iM2086constructorimpl);
                        int i7 = this.gapStart;
                        int i8 = i7 - count;
                        if (iM2063getMin330cO7A < i7 && i8 <= iM2063getMin330cO7A) {
                            iM2063getMin330cO7A += getGapLength();
                        }
                        intIntervalTree.m2077setMin9hnwElY(iM2086constructorimpl, iM2063getMin330cO7A);
                        int iM2062getMax330cO7A = intIntervalTree.m2062getMax330cO7A(iM2086constructorimpl);
                        int i9 = this.gapStart;
                        int i10 = i9 - count;
                        if (iM2062getMax330cO7A < i9 && i10 <= iM2062getMax330cO7A) {
                            iM2062getMax330cO7A += getGapLength();
                        }
                        intIntervalTree.m2076setMax9hnwElY(iM2086constructorimpl, iM2062getMax330cO7A);
                        if (intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl) <= intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl)) {
                            intIntervalTree.m2058addZlWbn38(tempArray, iM2086constructorimpl);
                        }
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2065getRightbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) >= i2 && intIntervalTree.m2063getMin330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) <= i) {
                            root = intIntervalTree.m2065getRightbLpG9ms(root);
                            break;
                        }
                        c = 2;
                    } else if (c == 2) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2064getParentbLpG9ms(root), intIntervalTree.getTerminator())) {
                            c = Node.m2088equalsimpl0(root, intIntervalTree.m2061getLeftbLpG9ms(intIntervalTree.m2064getParentbLpG9ms(root))) ? (char) 1 : (char) 2;
                        }
                        root = intIntervalTree.m2064getParentbLpG9ms(root);
                    }
                }
            }
        }
        MutableIntList mutableIntList = tempArray;
        int[] iArr = mutableIntList.content;
        int i11 = mutableIntList._size;
        for (int i12 = 0; i12 < i11; i12++) {
            intIntervalTree.m2052removeNode9hnwElY(Node.m2086constructorimpl(iArr[i12]), false);
        }
        tempArray.clear();
        intIntervalTree.cleanDeletedNodesIfNeeded();
        this.gapStart -= count;
        this.gapEnd -= count;
    }

    private final void moveGapRight(int count) {
        if (count == 0) {
            return;
        }
        IntIntervalTree<T> intIntervalTree = this.intervalTree;
        int i = this.gapEnd;
        int i2 = i + count;
        MutableIntList tempArray = intIntervalTree.getTempArray();
        if (!Node.m2088equalsimpl0(intIntervalTree.getRoot(), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.getRoot()) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.getRoot()) <= i2) {
            int root = intIntervalTree.getRoot();
            loop0: while (true) {
                char c = 0;
                while (true) {
                    if (Node.m2088equalsimpl0(root, intIntervalTree.getTerminator())) {
                        break loop0;
                    }
                    if (c == 0) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2061getLeftbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2061getLeftbLpG9ms(root)) >= i) {
                            root = intIntervalTree.m2061getLeftbLpG9ms(root);
                            break;
                        }
                        c = 1;
                    } else if (c == 1) {
                        int iM2086constructorimpl = Node.m2086constructorimpl(root);
                        int iM2067getStart330cO7A = intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl);
                        int i3 = this.gapEnd;
                        if (iM2067getStart330cO7A < i3 + count && i3 <= iM2067getStart330cO7A) {
                            iM2067getStart330cO7A -= getGapLength();
                        }
                        intIntervalTree.m2081setStart9hnwElY(iM2086constructorimpl, iM2067getStart330cO7A);
                        int iM2060getEnd330cO7A = intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl);
                        int i4 = this.gapEnd;
                        if (iM2060getEnd330cO7A < i4 + count && i4 <= iM2060getEnd330cO7A) {
                            iM2060getEnd330cO7A -= getGapLength();
                        }
                        intIntervalTree.m2074setEnd9hnwElY(iM2086constructorimpl, iM2060getEnd330cO7A);
                        int iM2063getMin330cO7A = intIntervalTree.m2063getMin330cO7A(iM2086constructorimpl);
                        int i5 = this.gapEnd;
                        if (iM2063getMin330cO7A < i5 + count && i5 <= iM2063getMin330cO7A) {
                            iM2063getMin330cO7A -= getGapLength();
                        }
                        intIntervalTree.m2077setMin9hnwElY(iM2086constructorimpl, iM2063getMin330cO7A);
                        int iM2062getMax330cO7A = intIntervalTree.m2062getMax330cO7A(iM2086constructorimpl);
                        int i6 = this.gapEnd;
                        if (iM2062getMax330cO7A < i6 + count && i6 <= iM2062getMax330cO7A) {
                            iM2062getMax330cO7A -= getGapLength();
                        }
                        intIntervalTree.m2076setMax9hnwElY(iM2086constructorimpl, iM2062getMax330cO7A);
                        if (intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl) <= intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl)) {
                            intIntervalTree.m2058addZlWbn38(tempArray, iM2086constructorimpl);
                        }
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2065getRightbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) <= i2) {
                            root = intIntervalTree.m2065getRightbLpG9ms(root);
                            break;
                        }
                        c = 2;
                    } else if (c == 2) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2064getParentbLpG9ms(root), intIntervalTree.getTerminator())) {
                            c = Node.m2088equalsimpl0(root, intIntervalTree.m2061getLeftbLpG9ms(intIntervalTree.m2064getParentbLpG9ms(root))) ? (char) 1 : (char) 2;
                        }
                        root = intIntervalTree.m2064getParentbLpG9ms(root);
                    }
                }
            }
        }
        MutableIntList mutableIntList = tempArray;
        int[] iArr = mutableIntList.content;
        int i7 = mutableIntList._size;
        for (int i8 = 0; i8 < i7; i8++) {
            intIntervalTree.m2052removeNode9hnwElY(Node.m2086constructorimpl(iArr[i8]), false);
        }
        tempArray.clear();
        intIntervalTree.cleanDeletedNodesIfNeeded();
        this.gapStart += count;
        this.gapEnd += count;
    }

    private final void deleteBeforeGap(int count) {
        if (count == 0) {
            return;
        }
        int i = this.gapStart;
        int i2 = i - count;
        IntIntervalTree<T> intIntervalTree = this.intervalTree;
        MutableIntList tempArray = intIntervalTree.getTempArray();
        if (!Node.m2088equalsimpl0(intIntervalTree.getRoot(), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.getRoot()) >= i2 && intIntervalTree.m2063getMin330cO7A(intIntervalTree.getRoot()) <= i) {
            int root = intIntervalTree.getRoot();
            loop0: while (true) {
                char c = 0;
                while (true) {
                    if (Node.m2088equalsimpl0(root, intIntervalTree.getTerminator())) {
                        break loop0;
                    }
                    if (c == 0) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2061getLeftbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2061getLeftbLpG9ms(root)) >= i2) {
                            root = intIntervalTree.m2061getLeftbLpG9ms(root);
                            break;
                        }
                        c = 1;
                    } else if (c == 1) {
                        int iM2086constructorimpl = Node.m2086constructorimpl(root);
                        int iM2067getStart330cO7A = intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl);
                        if (i2 <= iM2067getStart330cO7A && iM2067getStart330cO7A < this.gapStart) {
                            iM2067getStart330cO7A = this.gapEnd;
                        }
                        intIntervalTree.m2081setStart9hnwElY(iM2086constructorimpl, iM2067getStart330cO7A);
                        int iM2060getEnd330cO7A = intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl);
                        if (i2 <= iM2060getEnd330cO7A && iM2060getEnd330cO7A < this.gapStart) {
                            iM2060getEnd330cO7A = this.gapEnd;
                        }
                        intIntervalTree.m2074setEnd9hnwElY(iM2086constructorimpl, iM2060getEnd330cO7A);
                        int iM2063getMin330cO7A = intIntervalTree.m2063getMin330cO7A(iM2086constructorimpl);
                        if (i2 <= iM2063getMin330cO7A && iM2063getMin330cO7A < this.gapStart) {
                            iM2063getMin330cO7A = this.gapEnd;
                        }
                        intIntervalTree.m2077setMin9hnwElY(iM2086constructorimpl, iM2063getMin330cO7A);
                        int iM2062getMax330cO7A = intIntervalTree.m2062getMax330cO7A(iM2086constructorimpl);
                        if (i2 <= iM2062getMax330cO7A && iM2062getMax330cO7A < this.gapStart) {
                            iM2062getMax330cO7A = this.gapEnd;
                        }
                        intIntervalTree.m2076setMax9hnwElY(iM2086constructorimpl, iM2062getMax330cO7A);
                        if (intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl) <= intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl)) {
                            intIntervalTree.m2058addZlWbn38(tempArray, iM2086constructorimpl);
                        }
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2065getRightbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) >= i2 && intIntervalTree.m2063getMin330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) <= i) {
                            root = intIntervalTree.m2065getRightbLpG9ms(root);
                            break;
                        }
                        c = 2;
                    } else if (c == 2) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2064getParentbLpG9ms(root), intIntervalTree.getTerminator())) {
                            c = Node.m2088equalsimpl0(root, intIntervalTree.m2061getLeftbLpG9ms(intIntervalTree.m2064getParentbLpG9ms(root))) ? (char) 1 : (char) 2;
                        }
                        root = intIntervalTree.m2064getParentbLpG9ms(root);
                    }
                }
            }
        }
        MutableIntList mutableIntList = tempArray;
        int[] iArr = mutableIntList.content;
        int i3 = mutableIntList._size;
        for (int i4 = 0; i4 < i3; i4++) {
            intIntervalTree.m2052removeNode9hnwElY(Node.m2086constructorimpl(iArr[i4]), false);
        }
        tempArray.clear();
        intIntervalTree.cleanDeletedNodesIfNeeded();
        this.gapStart -= count;
    }

    private final void deleteAfterGap(int count) {
        if (count == 0) {
            return;
        }
        IntIntervalTree<T> intIntervalTree = this.intervalTree;
        int i = this.gapEnd;
        int i2 = i + count;
        MutableIntList tempArray = intIntervalTree.getTempArray();
        if (!Node.m2088equalsimpl0(intIntervalTree.getRoot(), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.getRoot()) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.getRoot()) <= i2) {
            int root = intIntervalTree.getRoot();
            loop0: while (true) {
                char c = 0;
                while (true) {
                    if (Node.m2088equalsimpl0(root, intIntervalTree.getTerminator())) {
                        break loop0;
                    }
                    if (c == 0) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2061getLeftbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2061getLeftbLpG9ms(root)) >= i) {
                            root = intIntervalTree.m2061getLeftbLpG9ms(root);
                            break;
                        }
                        c = 1;
                    } else if (c == 1) {
                        int iM2086constructorimpl = Node.m2086constructorimpl(root);
                        int iM2067getStart330cO7A = intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl);
                        int i3 = this.gapEnd;
                        if (iM2067getStart330cO7A < i3 + count && i3 <= iM2067getStart330cO7A) {
                            iM2067getStart330cO7A = i3 + count;
                        }
                        intIntervalTree.m2081setStart9hnwElY(iM2086constructorimpl, iM2067getStart330cO7A);
                        int iM2060getEnd330cO7A = intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl);
                        int i4 = this.gapEnd;
                        if (iM2060getEnd330cO7A < i4 + count && i4 <= iM2060getEnd330cO7A) {
                            iM2060getEnd330cO7A = i4 + count;
                        }
                        intIntervalTree.m2074setEnd9hnwElY(iM2086constructorimpl, iM2060getEnd330cO7A);
                        int iM2063getMin330cO7A = intIntervalTree.m2063getMin330cO7A(iM2086constructorimpl);
                        int i5 = this.gapEnd;
                        if (iM2063getMin330cO7A < i5 + count && i5 <= iM2063getMin330cO7A) {
                            iM2063getMin330cO7A = i5 + count;
                        }
                        intIntervalTree.m2077setMin9hnwElY(iM2086constructorimpl, iM2063getMin330cO7A);
                        int iM2062getMax330cO7A = intIntervalTree.m2062getMax330cO7A(iM2086constructorimpl);
                        int i6 = this.gapEnd;
                        if (iM2062getMax330cO7A < i6 + count && i6 <= iM2062getMax330cO7A) {
                            iM2062getMax330cO7A = i6 + count;
                        }
                        intIntervalTree.m2076setMax9hnwElY(iM2086constructorimpl, iM2062getMax330cO7A);
                        if (intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl) <= intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl)) {
                            intIntervalTree.m2058addZlWbn38(tempArray, iM2086constructorimpl);
                        }
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2065getRightbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) <= i2) {
                            root = intIntervalTree.m2065getRightbLpG9ms(root);
                            break;
                        }
                        c = 2;
                    } else if (c == 2) {
                        if (!Node.m2088equalsimpl0(intIntervalTree.m2064getParentbLpG9ms(root), intIntervalTree.getTerminator())) {
                            c = Node.m2088equalsimpl0(root, intIntervalTree.m2061getLeftbLpG9ms(intIntervalTree.m2064getParentbLpG9ms(root))) ? (char) 1 : (char) 2;
                        }
                        root = intIntervalTree.m2064getParentbLpG9ms(root);
                    }
                }
            }
        }
        MutableIntList mutableIntList = tempArray;
        int[] iArr = mutableIntList.content;
        int i7 = mutableIntList._size;
        for (int i8 = 0; i8 < i7; i8++) {
            intIntervalTree.m2052removeNode9hnwElY(Node.m2086constructorimpl(iArr[i8]), false);
        }
        tempArray.clear();
        intIntervalTree.cleanDeletedNodesIfNeeded();
        this.gapEnd += count;
    }

    private final void enlargeGapIfNeeded(int requiredSize) {
        if (!this.intervalTree.isEmpty() && getGapLength() < requiredSize) {
            int gapLength = (getGapLength() - requiredSize) + 1000;
            IntIntervalTree<T> intIntervalTree = this.intervalTree;
            int i = this.gapStart;
            MutableIntList tempArray = intIntervalTree.getTempArray();
            if (!Node.m2088equalsimpl0(intIntervalTree.getRoot(), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.getRoot()) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.getRoot()) <= Integer.MAX_VALUE) {
                int root = intIntervalTree.getRoot();
                loop0: while (true) {
                    char c = 0;
                    while (true) {
                        if (Node.m2088equalsimpl0(root, intIntervalTree.getTerminator())) {
                            break loop0;
                        }
                        if (c == 0) {
                            if (!Node.m2088equalsimpl0(intIntervalTree.m2061getLeftbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2061getLeftbLpG9ms(root)) >= i) {
                                root = intIntervalTree.m2061getLeftbLpG9ms(root);
                                break;
                            }
                            c = 1;
                        } else if (c == 1) {
                            int iM2086constructorimpl = Node.m2086constructorimpl(root);
                            int iM2067getStart330cO7A = intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl);
                            if (iM2067getStart330cO7A >= this.gapStart) {
                                iM2067getStart330cO7A += gapLength;
                            }
                            intIntervalTree.m2081setStart9hnwElY(iM2086constructorimpl, iM2067getStart330cO7A);
                            int iM2060getEnd330cO7A = intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl);
                            if (iM2060getEnd330cO7A >= this.gapStart) {
                                iM2060getEnd330cO7A += gapLength;
                            }
                            intIntervalTree.m2074setEnd9hnwElY(iM2086constructorimpl, iM2060getEnd330cO7A);
                            int iM2063getMin330cO7A = intIntervalTree.m2063getMin330cO7A(iM2086constructorimpl);
                            if (iM2063getMin330cO7A >= this.gapStart) {
                                iM2063getMin330cO7A += gapLength;
                            }
                            intIntervalTree.m2077setMin9hnwElY(iM2086constructorimpl, iM2063getMin330cO7A);
                            int iM2062getMax330cO7A = intIntervalTree.m2062getMax330cO7A(iM2086constructorimpl);
                            if (iM2062getMax330cO7A >= this.gapStart) {
                                iM2062getMax330cO7A += gapLength;
                            }
                            intIntervalTree.m2076setMax9hnwElY(iM2086constructorimpl, iM2062getMax330cO7A);
                            if (intIntervalTree.m2060getEnd330cO7A(iM2086constructorimpl) <= intIntervalTree.m2067getStart330cO7A(iM2086constructorimpl)) {
                                intIntervalTree.m2058addZlWbn38(tempArray, iM2086constructorimpl);
                            }
                            if (!Node.m2088equalsimpl0(intIntervalTree.m2065getRightbLpG9ms(root), intIntervalTree.getTerminator()) && intIntervalTree.m2062getMax330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) >= i && intIntervalTree.m2063getMin330cO7A(intIntervalTree.m2065getRightbLpG9ms(root)) <= Integer.MAX_VALUE) {
                                root = intIntervalTree.m2065getRightbLpG9ms(root);
                                break;
                            }
                            c = 2;
                        } else if (c == 2) {
                            if (!Node.m2088equalsimpl0(intIntervalTree.m2064getParentbLpG9ms(root), intIntervalTree.getTerminator())) {
                                c = Node.m2088equalsimpl0(root, intIntervalTree.m2061getLeftbLpG9ms(intIntervalTree.m2064getParentbLpG9ms(root))) ? (char) 1 : (char) 2;
                            }
                            root = intIntervalTree.m2064getParentbLpG9ms(root);
                        }
                    }
                }
            }
            MutableIntList mutableIntList = tempArray;
            int[] iArr = mutableIntList.content;
            int i2 = mutableIntList._size;
            for (int i3 = 0; i3 < i2; i3++) {
                intIntervalTree.m2052removeNode9hnwElY(Node.m2086constructorimpl(iArr[i3]), false);
            }
            tempArray.clear();
            intIntervalTree.cleanDeletedNodesIfNeeded();
            this.gapEnd += gapLength;
        }
    }

    public final void clear() {
        this.intervalTree.clear();
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (other instanceof TextStyleBuffer) {
            return Intrinsics.areEqual(this.intervalTree, ((TextStyleBuffer) other).intervalTree);
        }
        return false;
    }

    public int hashCode() {
        return this.intervalTree.hashCode();
    }
}
