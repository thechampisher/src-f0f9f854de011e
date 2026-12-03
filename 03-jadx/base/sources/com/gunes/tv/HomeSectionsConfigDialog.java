package com.gunes.tv;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageButton;
import android.widget.Toast;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.FragmentActivity;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.button.MaterialButton;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: HomeSectionsConfigDialog.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u0011\u001a\u00020\f2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J&\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\u001a\u0010\u001a\u001a\u00020\f2\u0006\u0010\u001b\u001a\u00020\u00152\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\b\u0010\u001c\u001a\u00020\fH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/HomeSectionsConfigDialog;", "Landroidx/fragment/app/DialogFragment;", "<init>", "()V", "prefManager", "Lcom/gunes/tv/HomeSectionsPreferenceManager;", "adapter", "Lcom/gunes/tv/HomeSectionsConfigAdapter;", "itemTouchHelper", "Landroidx/recyclerview/widget/ItemTouchHelper;", "onSectionsUpdated", "Lkotlin/Function0;", "", "getOnSectionsUpdated", "()Lkotlin/jvm/functions/Function0;", "setOnSectionsUpdated", "(Lkotlin/jvm/functions/Function0;)V", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onStart", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HomeSectionsConfigDialog extends DialogFragment {
    public static final int $stable = 8;
    private HomeSectionsConfigAdapter adapter;
    private ItemTouchHelper itemTouchHelper;
    private Function0<Unit> onSectionsUpdated;
    private HomeSectionsPreferenceManager prefManager;

    public final Function0<Unit> getOnSectionsUpdated() {
        return this.onSectionsUpdated;
    }

    public final void setOnSectionsUpdated(Function0<Unit> function0) {
        this.onSectionsUpdated = function0;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setStyle(1, R.style.AppTheme);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.dialog_home_sections_config, container, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        this.prefManager = HomeSectionsPreferenceManager.INSTANCE.getInstance(contextRequireContext);
        final RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.rv_home_sections);
        ImageButton imageButton = (ImageButton) view.findViewById(R.id.btn_close_top);
        MaterialButton materialButton = (MaterialButton) view.findViewById(R.id.btn_sections_reset);
        MaterialButton materialButton2 = (MaterialButton) view.findViewById(R.id.btn_sections_cancel);
        MaterialButton materialButton3 = (MaterialButton) view.findViewById(R.id.btn_sections_save);
        HomeSectionsPreferenceManager homeSectionsPreferenceManager = this.prefManager;
        HomeSectionsConfigAdapter homeSectionsConfigAdapter = null;
        if (homeSectionsPreferenceManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("prefManager");
            homeSectionsPreferenceManager = null;
        }
        List mutableList = CollectionsKt.toMutableList((Collection) homeSectionsPreferenceManager.getSections());
        HomeSectionsPreferenceManager homeSectionsPreferenceManager2 = this.prefManager;
        if (homeSectionsPreferenceManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("prefManager");
            homeSectionsPreferenceManager2 = null;
        }
        this.adapter = new HomeSectionsConfigAdapter(mutableList, homeSectionsPreferenceManager2, new Function1() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeSectionsConfigDialog.onViewCreated$lambda$0(this.f$0, (RecyclerView.ViewHolder) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeSectionsConfigDialog.onViewCreated$lambda$1(recyclerView, ((Integer) obj).intValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(contextRequireContext));
        HomeSectionsConfigAdapter homeSectionsConfigAdapter2 = this.adapter;
        if (homeSectionsConfigAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adapter");
        } else {
            homeSectionsConfigAdapter = homeSectionsConfigAdapter2;
        }
        recyclerView.setAdapter(homeSectionsConfigAdapter);
        ItemTouchHelper itemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.SimpleCallback() { // from class: com.gunes.tv.HomeSectionsConfigDialog.onViewCreated.3
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            {
                super(3, 0);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                Intrinsics.checkNotNullParameter(target, "target");
                int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
                int bindingAdapterPosition2 = target.getBindingAdapterPosition();
                if (bindingAdapterPosition == -1 || bindingAdapterPosition2 == -1) {
                    return false;
                }
                HomeSectionsConfigAdapter homeSectionsConfigAdapter3 = HomeSectionsConfigDialog.this.adapter;
                if (homeSectionsConfigAdapter3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("adapter");
                    homeSectionsConfigAdapter3 = null;
                }
                homeSectionsConfigAdapter3.moveItem(bindingAdapterPosition, bindingAdapterPosition2);
                return true;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(recyclerView2, viewHolder);
                HomeSectionsConfigAdapter homeSectionsConfigAdapter3 = HomeSectionsConfigDialog.this.adapter;
                if (homeSectionsConfigAdapter3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("adapter");
                    homeSectionsConfigAdapter3 = null;
                }
                homeSectionsConfigAdapter3.stopSelection();
            }
        });
        itemTouchHelper.attachToRecyclerView(recyclerView);
        this.itemTouchHelper = itemTouchHelper;
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.dismiss();
            }
        });
        materialButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.dismiss();
            }
        });
        materialButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeSectionsConfigDialog.onViewCreated$lambda$5(this.f$0, contextRequireContext, view2);
            }
        });
        materialButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeSectionsConfigDialog.onViewCreated$lambda$6(this.f$0, contextRequireContext, view2);
            }
        });
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                HomeSectionsConfigDialog.onViewCreated$lambda$7(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onViewCreated$lambda$0(HomeSectionsConfigDialog homeSectionsConfigDialog, RecyclerView.ViewHolder viewHolder) {
        Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
        ItemTouchHelper itemTouchHelper = homeSectionsConfigDialog.itemTouchHelper;
        if (itemTouchHelper != null) {
            itemTouchHelper.startDrag(viewHolder);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onViewCreated$lambda$1(final RecyclerView recyclerView, final int i) {
        recyclerView.scrollToPosition(i);
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeSectionsConfigDialog$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                HomeSectionsConfigDialog.onViewCreated$lambda$1$0(recyclerView, i);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$1$0(RecyclerView recyclerView, int i) {
        View viewFindViewByPosition;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (viewFindViewByPosition = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
            viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(i) : null;
        }
        if (viewFindViewByPosition != null) {
            viewFindViewByPosition.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$5(HomeSectionsConfigDialog homeSectionsConfigDialog, Context context, View view) {
        HomeSectionsPreferenceManager homeSectionsPreferenceManager = homeSectionsConfigDialog.prefManager;
        HomeSectionsConfigAdapter homeSectionsConfigAdapter = null;
        if (homeSectionsPreferenceManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("prefManager");
            homeSectionsPreferenceManager = null;
        }
        List<HomeSectionConfig> listResetToDefault = homeSectionsPreferenceManager.resetToDefault();
        HomeSectionsConfigAdapter homeSectionsConfigAdapter2 = homeSectionsConfigDialog.adapter;
        if (homeSectionsConfigAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adapter");
        } else {
            homeSectionsConfigAdapter = homeSectionsConfigAdapter2;
        }
        homeSectionsConfigAdapter.updateItems(listResetToDefault);
        Toast.makeText(context, R.string.toast_home_sections_reset, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$6(HomeSectionsConfigDialog homeSectionsConfigDialog, Context context, View view) {
        HomeSectionsConfigAdapter homeSectionsConfigAdapter = homeSectionsConfigDialog.adapter;
        if (homeSectionsConfigAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adapter");
            homeSectionsConfigAdapter = null;
        }
        List<HomeSectionConfig> items = homeSectionsConfigAdapter.getItems();
        HomeSectionsPreferenceManager homeSectionsPreferenceManager = homeSectionsConfigDialog.prefManager;
        if (homeSectionsPreferenceManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("prefManager");
            homeSectionsPreferenceManager = null;
        }
        homeSectionsPreferenceManager.saveSections(items);
        Toast.makeText(context, R.string.toast_home_sections_saved, 0).show();
        Function0<Unit> function0 = homeSectionsConfigDialog.onSectionsUpdated;
        if (function0 != null) {
            function0.invoke();
        }
        FragmentActivity activity = homeSectionsConfigDialog.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.reloadHomeSections();
        }
        homeSectionsConfigDialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$7(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        Window window;
        super.onStart();
        Dialog dialog = getDialog();
        if (dialog == null || (window = dialog.getWindow()) == null) {
            return;
        }
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        window.setLayout(RangesKt.coerceIn((int) (((double) displayMetrics.widthPixels) * 0.7d), (int) (360 * displayMetrics.density), (int) (640 * displayMetrics.density)), -2);
        window.setBackgroundDrawable(new ColorDrawable(0));
    }
}
