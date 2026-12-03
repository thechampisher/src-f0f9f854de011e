package com.gunes.tv;

import android.view.KeyEvent;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VodSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0007"}, d2 = {"com/gunes/tv/VodSearchFragment$setupResultsRecyclerView$3$1", "Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;", "onChildViewAttachedToWindow", "", "view", "Landroid/view/View;", "onChildViewDetachedFromWindow", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodSearchFragment$setupResultsRecyclerView$3$1 implements RecyclerView.OnChildAttachStateChangeListener {
    final /* synthetic */ int $spanCount;
    final /* synthetic */ RecyclerView $this_apply;
    final /* synthetic */ VodSearchFragment this$0;

    VodSearchFragment$setupResultsRecyclerView$3$1(RecyclerView recyclerView, int i, VodSearchFragment vodSearchFragment) {
        this.$this_apply = recyclerView;
        this.$spanCount = i;
        this.this$0 = vodSearchFragment;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener
    public void onChildViewAttachedToWindow(View view) {
        Intrinsics.checkNotNullParameter(view, "view");
        final RecyclerView recyclerView = this.$this_apply;
        final int i = this.$spanCount;
        final VodSearchFragment vodSearchFragment = this.this$0;
        view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$setupResultsRecyclerView$3$1$$ExternalSyntheticLambda0
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i2, KeyEvent keyEvent) {
                return VodSearchFragment$setupResultsRecyclerView$3$1.onChildViewAttachedToWindow$lambda$0(recyclerView, i, vodSearchFragment, view2, i2, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onChildViewAttachedToWindow$lambda$0(RecyclerView recyclerView, int i, VodSearchFragment vodSearchFragment, View view, int i2, KeyEvent keyEvent) {
        int childAdapterPosition;
        int i3 = 0;
        if (keyEvent.getAction() != 0 || i2 != 19 || (childAdapterPosition = recyclerView.getChildAdapterPosition(view)) < 0 || childAdapterPosition >= i) {
            return false;
        }
        if (vodSearchFragment.getBinding().layoutHistory.getVisibility() != 0 || vodSearchFragment.getBinding().chipGroupHistory.getChildCount() <= 0) {
            if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() != 0) {
                vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
                return true;
            }
            Iterator it = vodSearchFragment.keyboardKeys.iterator();
            while (true) {
                if (!it.hasNext()) {
                    i3 = -1;
                    break;
                }
                if (((VodSearchFragment.KeyModel) it.next()).getType() == VodSearchFragment.KeyType.SPACE) {
                    break;
                }
                i3++;
            }
            Integer numValueOf = Integer.valueOf(i3);
            if (numValueOf.intValue() < 0) {
                numValueOf = null;
            }
            int iIntValue = numValueOf != null ? numValueOf.intValue() : vodSearchFragment.keyboardKeys.size() - 1;
            RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
            View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(iIntValue) : null;
            if (viewFindViewByPosition == null) {
                vodSearchFragment.focusFirstKeyboardKey();
            } else {
                viewFindViewByPosition.requestFocus();
            }
            return true;
        }
        View childAt = vodSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener
    public void onChildViewDetachedFromWindow(View view) {
        Intrinsics.checkNotNullParameter(view, "view");
        view.setOnKeyListener(null);
    }
}
