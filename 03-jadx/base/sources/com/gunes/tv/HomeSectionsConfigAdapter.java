package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.GradientDrawable;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.checkbox.MaterialCheckBox;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HomeSectionsConfigAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\r\b\u0007\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001+BM\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0016\b\u0002\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\t\u0012\u0016\b\u0002\u0010\f\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000b\u0018\u00010\t¢\u0006\u0004\b\u000e\u0010\u000fJ\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00050\u0017J\u0014\u0010\u0018\u001a\u00020\u000b2\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00050\u0017J\u0010\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\rH\u0016J\b\u0010\u001c\u001a\u00020\rH\u0016J\u001c\u0010\u001d\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\rH\u0016J\u0014\u0010!\u001a\u00020\u000b2\n\u0010\"\u001a\u00060\u0002R\u00020\u0000H\u0016J\u001c\u0010#\u001a\u00020\u000b2\n\u0010\"\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001b\u001a\u00020\rH\u0016J\u001c\u0010$\u001a\u00020\u000b2\n\u0010\"\u001a\u00060\u0002R\u00020\u00002\u0006\u0010%\u001a\u00020\u0012H\u0002J\u001c\u0010&\u001a\u00020\u000b2\n\u0010\"\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001b\u001a\u00020\rH\u0002J\u0006\u0010'\u001a\u00020\u000bJ\u0016\u0010(\u001a\u00020\u000b2\u0006\u0010)\u001a\u00020\r2\u0006\u0010*\u001a\u00020\rR\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\f\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000b\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0015¨\u0006,"}, d2 = {"Lcom/gunes/tv/HomeSectionsConfigAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/HomeSectionConfig;", "prefManager", "Lcom/gunes/tv/HomeSectionsPreferenceManager;", "onStartDrag", "Lkotlin/Function1;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "", "onScrollRequest", "", "<init>", "(Ljava/util/List;Lcom/gunes/tv/HomeSectionsPreferenceManager;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "selectedPosition", "isTvRemoteInput", "", "suppressNextClickItemId", "", "Ljava/lang/Long;", "getItems", "", "updateItems", "newItems", "getItemId", "position", "getItemCount", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onViewRecycled", "holder", "onBindViewHolder", "updateViewStyle", "isSelected", "startSelection", "stopSelection", "moveItem", "fromPos", "toPos", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HomeSectionsConfigAdapter extends RecyclerView.Adapter<ViewHolder> {
    public static final int $stable = 8;
    private boolean isTvRemoteInput;
    private List<HomeSectionConfig> items;
    private final Function1<Integer, Unit> onScrollRequest;
    private final Function1<RecyclerView.ViewHolder, Unit> onStartDrag;
    private final HomeSectionsPreferenceManager prefManager;
    private int selectedPosition;
    private Long suppressNextClickItemId;

    /* JADX WARN: Multi-variable type inference failed */
    public HomeSectionsConfigAdapter(List<HomeSectionConfig> items, HomeSectionsPreferenceManager prefManager, Function1<? super RecyclerView.ViewHolder, Unit> function1, Function1<? super Integer, Unit> function2) {
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(prefManager, "prefManager");
        this.items = items;
        this.prefManager = prefManager;
        this.onStartDrag = function1;
        this.onScrollRequest = function2;
        this.selectedPosition = -1;
        setHasStableIds(true);
    }

    public /* synthetic */ HomeSectionsConfigAdapter(List list, HomeSectionsPreferenceManager homeSectionsPreferenceManager, Function1 function1, Function1 function2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, homeSectionsPreferenceManager, (i & 4) != 0 ? null : function1, (i & 8) != 0 ? null : function2);
    }

    public final List<HomeSectionConfig> getItems() {
        return CollectionsKt.toList(this.items);
    }

    public final void updateItems(List<HomeSectionConfig> newItems) {
        Intrinsics.checkNotNullParameter(newItems, "newItems");
        this.items = CollectionsKt.toMutableList((Collection) newItems);
        this.selectedPosition = -1;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public long getItemId(int position) {
        return this.items.get(position).getId().hashCode();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    /* JADX INFO: compiled from: HomeSectionsConfigAdapter.kt */
    @Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010\u0019\u001a\u00020\u001aJ\u0016\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\r\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u000f\u001a\u00020\u0010¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0013\u001a\u00020\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/HomeSectionsConfigAdapter;Landroid/view/View;)V", "root", "getRoot", "()Landroid/view/View;", "ivDrag", "Landroid/widget/ImageView;", "getIvDrag", "()Landroid/widget/ImageView;", "ivIcon", "getIvIcon", "tvTitle", "Landroid/widget/TextView;", "getTvTitle", "()Landroid/widget/TextView;", "cbEnabled", "Lcom/google/android/material/checkbox/MaterialCheckBox;", "getCbEnabled", "()Lcom/google/android/material/checkbox/MaterialCheckBox;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "cancelRemoteLongPress", "", "handleRemoteLongPress", "", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class ViewHolder extends RecyclerView.ViewHolder {
        private final MaterialCheckBox cbEnabled;
        private final ImageView ivDrag;
        private final ImageView ivIcon;
        private final RemoteLongPressHandler remoteLongPressHandler;
        private final View root;
        final /* synthetic */ HomeSectionsConfigAdapter this$0;
        private final TextView tvTitle;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(HomeSectionsConfigAdapter homeSectionsConfigAdapter, View view) {
            super(view);
            Intrinsics.checkNotNullParameter(view, "view");
            this.this$0 = homeSectionsConfigAdapter;
            View viewFindViewById = view.findViewById(R.id.sort_item_root);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.root = viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.iv_drag_handle);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.ivDrag = (ImageView) viewFindViewById2;
            View viewFindViewById3 = view.findViewById(R.id.iv_section_icon);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.ivIcon = (ImageView) viewFindViewById3;
            View viewFindViewById4 = view.findViewById(R.id.tv_section_title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.tvTitle = (TextView) viewFindViewById4;
            View viewFindViewById5 = view.findViewById(R.id.cb_section_enabled);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
            this.cbEnabled = (MaterialCheckBox) viewFindViewById5;
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(view, null, null, 3, null);
        }

        public final View getRoot() {
            return this.root;
        }

        public final ImageView getIvDrag() {
            return this.ivDrag;
        }

        public final ImageView getIvIcon() {
            return this.ivIcon;
        }

        public final TextView getTvTitle() {
            return this.tvTitle;
        }

        public final MaterialCheckBox getCbEnabled() {
            return this.cbEnabled;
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
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_home_section_sort, parent, false);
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
        HomeSectionConfig homeSectionConfig = this.items.get(position);
        holder.cancelRemoteLongPress();
        holder.getTvTitle().setText(this.prefManager.getTitleResId(homeSectionConfig.getId()));
        holder.getIvIcon().setImageResource(this.prefManager.getIconResId(homeSectionConfig.getId()));
        holder.getCbEnabled().setChecked(homeSectionConfig.isEnabled());
        updateViewStyle(holder, position == this.selectedPosition);
        holder.getIvDrag().setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.HomeSectionsConfigAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return HomeSectionsConfigAdapter.onBindViewHolder$lambda$0(this.f$0, holder, view, motionEvent);
            }
        });
        holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeSectionsConfigAdapter$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HomeSectionsConfigAdapter.onBindViewHolder$lambda$1(this.f$0, holder, view);
            }
        });
        View itemView = holder.itemView;
        Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
        RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.HomeSectionsConfigAdapter$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(HomeSectionsConfigAdapter.onBindViewHolder$lambda$2(holder, this, (View) obj));
            }
        });
        holder.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeSectionsConfigAdapter$$ExternalSyntheticLambda4
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return HomeSectionsConfigAdapter.onBindViewHolder$lambda$3(holder, this, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$0(HomeSectionsConfigAdapter homeSectionsConfigAdapter, ViewHolder viewHolder, View view, MotionEvent motionEvent) {
        Function1<RecyclerView.ViewHolder, Unit> function1;
        if (motionEvent.getActionMasked() != 0 || (function1 = homeSectionsConfigAdapter.onStartDrag) == null) {
            return false;
        }
        function1.invoke(viewHolder);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(HomeSectionsConfigAdapter homeSectionsConfigAdapter, ViewHolder viewHolder, View view) {
        Long l = homeSectionsConfigAdapter.suppressNextClickItemId;
        long itemId = viewHolder.getItemId();
        if (l != null && l.longValue() == itemId) {
            homeSectionsConfigAdapter.suppressNextClickItemId = null;
            return;
        }
        if (homeSectionsConfigAdapter.selectedPosition != -1) {
            homeSectionsConfigAdapter.stopSelection();
            return;
        }
        int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
        if (bindingAdapterPosition != -1) {
            HomeSectionConfig homeSectionConfig = homeSectionsConfigAdapter.items.get(bindingAdapterPosition);
            homeSectionConfig.setEnabled(!homeSectionConfig.isEnabled());
            viewHolder.getCbEnabled().setChecked(homeSectionConfig.isEnabled());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$2(ViewHolder viewHolder, HomeSectionsConfigAdapter homeSectionsConfigAdapter, View it) {
        Function1<RecyclerView.ViewHolder, Unit> function1;
        Intrinsics.checkNotNullParameter(it, "it");
        int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
        if (bindingAdapterPosition == -1 || homeSectionsConfigAdapter.selectedPosition != -1) {
            return false;
        }
        homeSectionsConfigAdapter.startSelection(viewHolder, bindingAdapterPosition);
        if (homeSectionsConfigAdapter.isTvRemoteInput || (function1 = homeSectionsConfigAdapter.onStartDrag) == null) {
            return true;
        }
        function1.invoke(viewHolder);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$3(ViewHolder viewHolder, final HomeSectionsConfigAdapter homeSectionsConfigAdapter, View view, int i, KeyEvent keyEvent) {
        int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
        if (keyEvent.getAction() == 0) {
            homeSectionsConfigAdapter.isTvRemoteInput = true;
        } else if (keyEvent.getAction() == 1) {
            viewHolder.itemView.postDelayed(new Runnable() { // from class: com.gunes.tv.HomeSectionsConfigAdapter$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.isTvRemoteInput = false;
                }
            }, 200L);
        }
        if (homeSectionsConfigAdapter.selectedPosition == -1) {
            Intrinsics.checkNotNull(keyEvent);
            if (viewHolder.handleRemoteLongPress(i, keyEvent)) {
                return true;
            }
        }
        int i2 = homeSectionsConfigAdapter.selectedPosition;
        if (i2 == -1 || bindingAdapterPosition != i2 || keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 4 && i != 111) {
            switch (i) {
                case 19:
                    if (bindingAdapterPosition > 0) {
                        homeSectionsConfigAdapter.moveItem(bindingAdapterPosition, bindingAdapterPosition - 1);
                    }
                    return true;
                case 20:
                    if (bindingAdapterPosition < homeSectionsConfigAdapter.items.size() - 1) {
                        homeSectionsConfigAdapter.moveItem(bindingAdapterPosition, bindingAdapterPosition + 1);
                    }
                    return true;
                case 21:
                case 22:
                    return true;
                default:
                    return false;
            }
        }
        homeSectionsConfigAdapter.stopSelection();
        return true;
    }

    private final void updateViewStyle(ViewHolder holder, boolean isSelected) {
        Context context = holder.itemView.getContext();
        if (isSelected) {
            AppColors appColors = AppColors.INSTANCE;
            Intrinsics.checkNotNull(context);
            int iSuccess = appColors.success(context);
            float f = context.getResources().getDisplayMetrics().density;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(0);
            gradientDrawable.setColor(iSuccess);
            gradientDrawable.setCornerRadius(14.0f * f);
            gradientDrawable.setStroke((int) (2.0f * f), -1);
            holder.itemView.setBackground(gradientDrawable);
            holder.getTvTitle().setTextColor(-1);
            holder.getIvDrag().setColorFilter(-1);
            holder.getIvIcon().setColorFilter(-1);
            holder.getCbEnabled().setButtonTintList(ColorStateList.valueOf(-1));
            holder.itemView.setScaleX(1.06f);
            holder.itemView.setScaleY(1.06f);
            holder.itemView.setElevation(f * 8.0f);
            return;
        }
        holder.itemView.setBackground(ContextCompat.getDrawable(context, R.drawable.channel_card_selector));
        TextView tvTitle = holder.getTvTitle();
        AppColors appColors2 = AppColors.INSTANCE;
        Intrinsics.checkNotNull(context);
        tvTitle.setTextColor(appColors2.text(context));
        holder.getIvDrag().setColorFilter(AppColors.INSTANCE.text(context));
        holder.getIvIcon().setColorFilter(AppColors.INSTANCE.accent(context));
        holder.getCbEnabled().setButtonTintList(ColorStateList.valueOf(AppColors.INSTANCE.accent(context)));
        holder.itemView.setScaleX(1.0f);
        holder.itemView.setScaleY(1.0f);
        holder.itemView.setElevation(0.0f);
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
            Function1<Integer, Unit> function1 = this.onScrollRequest;
            if (function1 != null) {
                function1.invoke(Integer.valueOf(i));
            }
        }
    }

    public final void moveItem(int fromPos, int toPos) {
        Collections.swap(this.items, fromPos, toPos);
        this.selectedPosition = toPos;
        notifyItemMoved(fromPos, toPos);
        Function1<Integer, Unit> function1 = this.onScrollRequest;
        if (function1 != null) {
            function1.invoke(Integer.valueOf(toPos));
        }
    }
}
