package com.gunes.tv;

import android.view.KeyEvent;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ChannelSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0007"}, d2 = {"com/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1", "Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;", "onChildViewAttachedToWindow", "", "view", "Landroid/view/View;", "onChildViewDetachedFromWindow", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelSearchFragment$setupResultsRecyclerView$4$1 implements RecyclerView.OnChildAttachStateChangeListener {
    final /* synthetic */ int $spanCount;
    final /* synthetic */ RecyclerView $this_apply;
    final /* synthetic */ ChannelSearchFragment this$0;

    ChannelSearchFragment$setupResultsRecyclerView$4$1(RecyclerView recyclerView, int i, ChannelSearchFragment channelSearchFragment) {
        this.$this_apply = recyclerView;
        this.$spanCount = i;
        this.this$0 = channelSearchFragment;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener
    public void onChildViewAttachedToWindow(View view) {
        Intrinsics.checkNotNullParameter(view, "view");
        final RecyclerView recyclerView = this.$this_apply;
        final int i = this.$spanCount;
        final ChannelSearchFragment channelSearchFragment = this.this$0;
        view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i2, KeyEvent keyEvent) {
                return ChannelSearchFragment$setupResultsRecyclerView$4$1.onChildViewAttachedToWindow$lambda$0(recyclerView, i, channelSearchFragment, view2, i2, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onChildViewAttachedToWindow$lambda$0(RecyclerView recyclerView, int i, ChannelSearchFragment channelSearchFragment, View view, int i2, KeyEvent keyEvent) {
        int childAdapterPosition;
        int i3 = 0;
        if (keyEvent.getAction() != 0 || i2 != 19 || (childAdapterPosition = recyclerView.getChildAdapterPosition(view)) < 0 || childAdapterPosition >= i) {
            return false;
        }
        if (channelSearchFragment.getBinding().layoutHistory.getVisibility() != 0 || channelSearchFragment.getBinding().chipGroupHistory.getChildCount() <= 0) {
            if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() != 0) {
                channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
                return true;
            }
            Iterator it = channelSearchFragment.keyboardKeys.iterator();
            while (true) {
                if (!it.hasNext()) {
                    i3 = -1;
                    break;
                }
                if (((ChannelSearchFragment.KeyModel) it.next()).getType() == ChannelSearchFragment.KeyType.SPACE) {
                    break;
                }
                i3++;
            }
            Integer numValueOf = Integer.valueOf(i3);
            if (numValueOf.intValue() < 0) {
                numValueOf = null;
            }
            int iIntValue = numValueOf != null ? numValueOf.intValue() : channelSearchFragment.keyboardKeys.size() - 1;
            RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
            View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(iIntValue) : null;
            if (viewFindViewByPosition == null) {
                channelSearchFragment.focusFirstKeyboardKey();
            } else {
                viewFindViewByPosition.requestFocus();
            }
            return true;
        }
        View childAt = channelSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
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
