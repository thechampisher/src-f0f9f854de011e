package com.gunes.tv;

import android.content.Context;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Collections;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CategorySortAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0011\b\u0007\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001+Bs\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\n\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0016\b\u0002\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u0012\u0016\b\u0002\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007¢\u0006\u0004\b\u000f\u0010\u0010J\u0010\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\u000eH\u0016J\u001c\u0010\u0019\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0016J\u0014\u0010\u001d\u001a\u00020\b2\n\u0010\u001e\u001a\u00060\u0002R\u00020\u0000H\u0016J\u001c\u0010\u001f\u001a\u00020\b2\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u000eH\u0016J\u001c\u0010 \u001a\u00020\b2\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010!\u001a\u00020\u0013H\u0002J\u001c\u0010\"\u001a\u00020\b2\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0006\u0010#\u001a\u00020\bJ\u0018\u0010$\u001a\u00020\b2\u0006\u0010%\u001a\u00020\u000e2\u0006\u0010&\u001a\u00020\u000eH\u0002J\b\u0010'\u001a\u00020\u000eH\u0016J\u0016\u0010(\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u000e2\u0006\u0010*\u001a\u00020\u000eR\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\n\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0016¨\u0006,"}, d2 = {"Lcom/gunes/tv/CategorySortAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/CategorySortAdapter$ViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "", "onItemClick", "Lkotlin/Function1;", "", "onOrderChanged", "", "onStartDrag", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onScrollRequest", "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "selectedPosition", "isTvRemoteInput", "", "suppressNextClickItemId", "", "Ljava/lang/Long;", "getItemId", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onViewRecycled", "holder", "onBindViewHolder", "updateViewStyle", "isSelected", "startSelection", "stopSelection", "moveItemManually", "fromPos", "toPos", "getItemCount", "onItemMove", "from", TypedValues.TransitionType.S_TO, "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CategorySortAdapter extends RecyclerView.Adapter<ViewHolder> {
    public static final int $stable = 8;
    private boolean isTvRemoteInput;
    private List<String> items;
    private final Function1<String, Unit> onItemClick;
    private final Function1<List<String>, Unit> onOrderChanged;
    private final Function1<Integer, Unit> onScrollRequest;
    private final Function1<RecyclerView.ViewHolder, Unit> onStartDrag;
    private int selectedPosition;
    private Long suppressNextClickItemId;

    /* JADX WARN: Multi-variable type inference failed */
    public CategorySortAdapter(List<String> items, Function1<? super String, Unit> onItemClick, Function1<? super List<String>, Unit> onOrderChanged, Function1<? super RecyclerView.ViewHolder, Unit> function1, Function1<? super Integer, Unit> function2) {
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        Intrinsics.checkNotNullParameter(onOrderChanged, "onOrderChanged");
        this.items = items;
        this.onItemClick = onItemClick;
        this.onOrderChanged = onOrderChanged;
        this.onStartDrag = function1;
        this.onScrollRequest = function2;
        this.selectedPosition = -1;
        setHasStableIds(true);
    }

    public /* synthetic */ CategorySortAdapter(List list, Function1 function1, Function1 function2, Function1 function3, Function1 function4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, function1, function2, (i & 8) != 0 ? null : function3, (i & 16) != 0 ? null : function4);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public long getItemId(int position) {
        return this.items.get(position).hashCode();
    }

    /* JADX INFO: compiled from: CategorySortAdapter.kt */
    @Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/CategorySortAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)V", "tvName", "Landroid/widget/TextView;", "getTvName", "()Landroid/widget/TextView;", "ivDrag", "Landroid/widget/ImageView;", "getIvDrag", "()Landroid/widget/ImageView;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "cancelRemoteLongPress", "", "handleRemoteLongPress", "", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class ViewHolder extends RecyclerView.ViewHolder {
        private final ImageView ivDrag;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ CategorySortAdapter this$0;
        private final TextView tvName;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(CategorySortAdapter categorySortAdapter, View view) {
            super(view);
            Intrinsics.checkNotNullParameter(view, "view");
            this.this$0 = categorySortAdapter;
            View viewFindViewById = view.findViewById(R.id.tv_category_name);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.tvName = (TextView) viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.iv_drag_handle);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.ivDrag = (ImageView) viewFindViewById2;
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(view, null, null, 3, null);
        }

        public final TextView getTvName() {
            return this.tvName;
        }

        public final ImageView getIvDrag() {
            return this.ivDrag;
        }

        public final void cancelRemoteLongPress() {
            this.remoteLongPressHandler.cancel();
        }

        public final boolean handleRemoteLongPress(int keyCode, KeyEvent event) {
            Intrinsics.checkNotNullParameter(event, "event");
            return this.remoteLongPressHandler.handle(keyCode, event);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_category_sort, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new ViewHolder(this, viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.cancelRemoteLongPress();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        final String str = this.items.get(position);
        holder.cancelRemoteLongPress();
        holder.getTvName().setText(str);
        updateViewStyle(holder, position == this.selectedPosition);
        holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.CategorySortAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CategorySortAdapter.onBindViewHolder$lambda$0(this.f$0, holder, str, view);
            }
        });
        View itemView = holder.itemView;
        Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
        RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.CategorySortAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(CategorySortAdapter.onBindViewHolder$lambda$1(holder, this, (View) obj));
            }
        });
        holder.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.CategorySortAdapter$$ExternalSyntheticLambda2
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return CategorySortAdapter.onBindViewHolder$lambda$2(holder, this, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$0(CategorySortAdapter categorySortAdapter, ViewHolder viewHolder, String str, View view) {
        Long l = categorySortAdapter.suppressNextClickItemId;
        long itemId = viewHolder.getItemId();
        if (l != null && l.longValue() == itemId) {
            categorySortAdapter.suppressNextClickItemId = null;
        } else if (categorySortAdapter.selectedPosition != -1) {
            categorySortAdapter.stopSelection();
        } else {
            categorySortAdapter.onItemClick.invoke(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$1(ViewHolder viewHolder, CategorySortAdapter categorySortAdapter, View it) {
        Function1<RecyclerView.ViewHolder, Unit> function1;
        Intrinsics.checkNotNullParameter(it, "it");
        if (viewHolder.getBindingAdapterPosition() <= 0 || categorySortAdapter.selectedPosition != -1) {
            return false;
        }
        categorySortAdapter.startSelection(viewHolder, viewHolder.getBindingAdapterPosition());
        if (categorySortAdapter.isTvRemoteInput || (function1 = categorySortAdapter.onStartDrag) == null) {
            return true;
        }
        function1.invoke(viewHolder);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$2(ViewHolder viewHolder, final CategorySortAdapter categorySortAdapter, View view, int i, KeyEvent keyEvent) {
        int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
        if (keyEvent.getAction() == 0) {
            categorySortAdapter.isTvRemoteInput = true;
        } else if (keyEvent.getAction() == 1) {
            viewHolder.itemView.postDelayed(new Runnable() { // from class: com.gunes.tv.CategorySortAdapter$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.isTvRemoteInput = false;
                }
            }, 200L);
        }
        if (categorySortAdapter.selectedPosition == -1) {
            Intrinsics.checkNotNull(keyEvent);
            if (viewHolder.handleRemoteLongPress(i, keyEvent)) {
                return true;
            }
        }
        int i2 = categorySortAdapter.selectedPosition;
        if (i2 == -1 || bindingAdapterPosition != i2 || keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 4 || i == 111) {
            categorySortAdapter.stopSelection();
            return true;
        }
        if (i == 19) {
            if (bindingAdapterPosition > 1) {
                categorySortAdapter.moveItemManually(bindingAdapterPosition, bindingAdapterPosition - 1);
            }
            return true;
        }
        if (i != 20) {
            return false;
        }
        if (bindingAdapterPosition < categorySortAdapter.items.size() - 1) {
            categorySortAdapter.moveItemManually(bindingAdapterPosition, bindingAdapterPosition + 1);
        }
        return true;
    }

    private final void updateViewStyle(ViewHolder holder, boolean isSelected) {
        Context context = holder.itemView.getContext();
        AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
        Intrinsics.checkNotNull(context);
        if (!appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG) && !AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG) && !AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT)) {
            if (isSelected) {
                holder.itemView.setBackgroundColor(AppColors.INSTANCE.success(context));
                holder.getTvName().setTextColor(AppColors.INSTANCE.text(context));
                holder.getIvDrag().setColorFilter(AppColors.INSTANCE.text(context));
                holder.itemView.setScaleX(1.08f);
                holder.itemView.setScaleY(1.08f);
                return;
            }
            holder.itemView.setBackground(ContextCompat.getDrawable(context, android.R.drawable.list_selector_background));
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.textColor, typedValue, true);
            holder.getTvName().setTextColor(typedValue.data);
            holder.getIvDrag().setColorFilter(typedValue.data);
            holder.itemView.setScaleX(1.0f);
            holder.itemView.setScaleY(1.0f);
            return;
        }
        int iCategoryActionActiveBackground = AppColors.INSTANCE.categoryActionActiveBackground(context);
        int iCategoryActionInactiveBackground = AppColors.INSTANCE.categoryActionInactiveBackground(context);
        int iCategoryActionText = AppColors.INSTANCE.categoryActionText(context);
        View view = holder.itemView;
        if (!isSelected) {
            iCategoryActionActiveBackground = iCategoryActionInactiveBackground;
        }
        view.setBackgroundColor(iCategoryActionActiveBackground);
        holder.getTvName().setTextColor(iCategoryActionText);
        holder.getIvDrag().setColorFilter(iCategoryActionText);
        if (isSelected) {
            holder.itemView.setScaleX(1.08f);
            holder.itemView.setScaleY(1.08f);
        } else {
            holder.itemView.setScaleX(1.0f);
            holder.itemView.setScaleY(1.0f);
        }
    }

    private final void startSelection(ViewHolder holder, int position) {
        this.selectedPosition = position;
        this.suppressNextClickItemId = Long.valueOf(holder.getItemId());
        updateViewStyle(holder, true);
        Function1<Integer, Unit> function1 = this.onScrollRequest;
        if (function1 != null) {
            function1.invoke(Integer.valueOf(position));
        }
    }

    public final void stopSelection() {
        int i = this.selectedPosition;
        this.selectedPosition = -1;
        this.suppressNextClickItemId = null;
        if (i != -1) {
            notifyItemChanged(i);
        }
        this.onOrderChanged.invoke(this.items);
    }

    private final void moveItemManually(int fromPos, int toPos) {
        Collections.swap(this.items, fromPos, toPos);
        this.selectedPosition = toPos;
        notifyItemMoved(fromPos, toPos);
        Function1<Integer, Unit> function1 = this.onScrollRequest;
        if (function1 != null) {
            function1.invoke(Integer.valueOf(toPos));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    public final boolean onItemMove(int from, int to) {
        if (to == 0 || from == 0) {
            return false;
        }
        Collections.swap(this.items, from, to);
        this.selectedPosition = to;
        notifyItemMoved(from, to);
        return true;
    }
}
