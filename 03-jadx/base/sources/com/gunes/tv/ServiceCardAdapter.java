package com.gunes.tv;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.gunes.tv.databinding.ItemProviderBinding;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: LiveTvFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\f\b\u0007\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\"Bi\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0016\b\u0002\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\f\u0018\u00010\u0007¢\u0006\u0004\b\r\u0010\u000eJ\u0006\u0010\u0011\u001a\u00020\fJ\u0006\u0010\u0012\u001a\u00020\fJ\u0018\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016J\u0018\u0010\u0018\u001a\u00020\b2\u0006\u0010\u0019\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u0017H\u0017J\u000e\u0010\u001b\u001a\u00020\b2\u0006\u0010\u001c\u001a\u00020\u0005J\u000e\u0010\u001d\u001a\u00020\b2\u0006\u0010\u001c\u001a\u00020\u0005J\u000e\u0010\u001e\u001a\u00020\b2\u0006\u0010\u001f\u001a\u00020\fJ\u000e\u0010 \u001a\u00020\b2\u0006\u0010\u001f\u001a\u00020\fJ\b\u0010!\u001a\u00020\u0017H\u0016R\u0017\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\f\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"Lcom/gunes/tv/ServiceCardAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;", "services", "", "Lcom/gunes/tv/Service;", "onClickListener", "Lkotlin/Function1;", "", "onRemoveClickListener", "onEditClickListener", "onLongClick", "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "getServices", "()Ljava/util/List;", "isRemoveMode", "isEditMode", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "addItem", NotificationCompat.CATEGORY_SERVICE, "removeItem", "toggleRemoveMode", "enabled", "toggleEditMode", "getItemCount", "ServiceCardViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ServiceCardAdapter extends RecyclerView.Adapter<ServiceCardViewHolder> {
    public static final int $stable = 8;
    private boolean isEditMode;
    private boolean isRemoveMode;
    private final Function1<Service, Unit> onClickListener;
    private final Function1<Service, Unit> onEditClickListener;
    private final Function1<Service, Boolean> onLongClick;
    private final Function1<Service, Unit> onRemoveClickListener;
    private final List<Service> services;

    /* JADX WARN: Multi-variable type inference failed */
    public ServiceCardAdapter(List<Service> services, Function1<? super Service, Unit> onClickListener, Function1<? super Service, Unit> onRemoveClickListener, Function1<? super Service, Unit> onEditClickListener, Function1<? super Service, Boolean> function1) {
        Intrinsics.checkNotNullParameter(services, "services");
        Intrinsics.checkNotNullParameter(onClickListener, "onClickListener");
        Intrinsics.checkNotNullParameter(onRemoveClickListener, "onRemoveClickListener");
        Intrinsics.checkNotNullParameter(onEditClickListener, "onEditClickListener");
        this.services = services;
        this.onClickListener = onClickListener;
        this.onRemoveClickListener = onRemoveClickListener;
        this.onEditClickListener = onEditClickListener;
        this.onLongClick = function1;
    }

    public /* synthetic */ ServiceCardAdapter(List list, Function1 function1, Function1 function2, Function1 function3, Function1 function4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, function1, function2, function3, (i & 16) != 0 ? null : function4);
    }

    public final List<Service> getServices() {
        return this.services;
    }

    /* JADX INFO: renamed from: isRemoveMode, reason: from getter */
    public final boolean getIsRemoveMode() {
        return this.isRemoveMode;
    }

    /* JADX INFO: renamed from: isEditMode, reason: from getter */
    public final boolean getIsEditMode() {
        return this.isEditMode;
    }

    /* JADX INFO: compiled from: LiveTvFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000bR\u0011\u0010\u0012\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemProviderBinding;", "<init>", "(Lcom/gunes/tv/databinding/ItemProviderBinding;)V", "getBinding", "()Lcom/gunes/tv/databinding/ItemProviderBinding;", "nameTextView", "Landroid/widget/TextView;", "getNameTextView", "()Landroid/widget/TextView;", "removeButton", "Landroid/widget/ImageView;", "getRemoveButton", "()Landroid/widget/ImageView;", "metaTextView", "getMetaTextView", "badgeTextView", "getBadgeTextView", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class ServiceCardViewHolder extends RecyclerView.ViewHolder {
        public static final int $stable = 8;
        private final TextView badgeTextView;
        private final ItemProviderBinding binding;
        private final TextView metaTextView;
        private final TextView nameTextView;
        private final ImageView removeButton;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ServiceCardViewHolder(ItemProviderBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.binding = binding;
            TextView tvProviderName = binding.tvProviderName;
            Intrinsics.checkNotNullExpressionValue(tvProviderName, "tvProviderName");
            this.nameTextView = tvProviderName;
            ImageView ivRemoveProvider = binding.ivRemoveProvider;
            Intrinsics.checkNotNullExpressionValue(ivRemoveProvider, "ivRemoveProvider");
            this.removeButton = ivRemoveProvider;
            TextView tvProviderMeta = binding.tvProviderMeta;
            Intrinsics.checkNotNullExpressionValue(tvProviderMeta, "tvProviderMeta");
            this.metaTextView = tvProviderMeta;
            TextView tvProviderBadge = binding.tvProviderBadge;
            Intrinsics.checkNotNullExpressionValue(tvProviderBadge, "tvProviderBadge");
            this.badgeTextView = tvProviderBadge;
        }

        public final ItemProviderBinding getBinding() {
            return this.binding;
        }

        public final TextView getNameTextView() {
            return this.nameTextView;
        }

        public final ImageView getRemoveButton() {
            return this.removeButton;
        }

        public final TextView getMetaTextView() {
            return this.metaTextView;
        }

        public final TextView getBadgeTextView() {
            return this.badgeTextView;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ServiceCardViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemProviderBinding itemProviderBindingInflate = ItemProviderBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemProviderBindingInflate, "inflate(...)");
        return new ServiceCardViewHolder(itemProviderBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ServiceCardViewHolder holder, int position) {
        Object objValueOf;
        Intrinsics.checkNotNullParameter(holder, "holder");
        final Service service = this.services.get(position);
        View childAt = holder.getBinding().getRoot().getChildAt(0);
        holder.getNameTextView().setText(service.getName());
        holder.getRemoveButton().setVisibility(this.isRemoveMode ? 0 : 8);
        String posterUrl = service.getPosterUrl();
        if (posterUrl == null || StringsKt.isBlank(posterUrl)) {
            objValueOf = StringsKt.equals(service.getName(), "Tr Ulusal", true) ? Integer.valueOf(R.drawable.poster_kanallar_concept) : null;
        } else {
            objValueOf = service.getPosterUrl();
        }
        String metaText = service.getMetaText();
        if (metaText == null) {
            metaText = "";
        }
        if (objValueOf != null) {
            holder.getBinding().cvProviderPoster.setVisibility(0);
            holder.getNameTextView().setVisibility(8);
            String str = metaText;
            holder.getMetaTextView().setText(str);
            holder.getMetaTextView().setVisibility(StringsKt.isBlank(str) ? 8 : 0);
            holder.getMetaTextView().setGravity(17);
            holder.getMetaTextView().setTextAlignment(4);
            Intrinsics.checkNotNull(Glide.with(holder.itemView.getContext()).load(objValueOf).fitCenter().into(holder.getBinding().ivProviderPoster));
        } else {
            holder.getBinding().cvProviderPoster.setVisibility(8);
            holder.getNameTextView().setVisibility(0);
            holder.getNameTextView().setGravity(17);
            holder.getNameTextView().setTextAlignment(4);
            holder.getNameTextView().setMaxLines(2);
            holder.getNameTextView().setTextSize(15.0f);
            String str2 = metaText;
            holder.getMetaTextView().setText(str2);
            holder.getMetaTextView().setVisibility(StringsKt.isBlank(str2) ? 8 : 0);
            holder.getMetaTextView().setGravity(17);
            holder.getMetaTextView().setTextAlignment(4);
            Glide.with(holder.itemView.getContext()).clear(holder.getBinding().ivProviderPoster);
        }
        String badgeText = service.getBadgeText();
        if (badgeText == null || StringsKt.isBlank(badgeText)) {
            holder.getBadgeTextView().setVisibility(8);
            holder.getBadgeTextView().setText("");
        } else {
            holder.getBadgeTextView().setVisibility(0);
            holder.getBadgeTextView().setText(badgeText);
        }
        holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ServiceCardAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServiceCardAdapter.onBindViewHolder$lambda$0(this.f$0, service, view);
            }
        });
        holder.getRemoveButton().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ServiceCardAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServiceCardAdapter.onBindViewHolder$lambda$1(this.f$0, service, view);
            }
        });
        if (this.onLongClick != null) {
            View itemView = holder.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.ServiceCardAdapter$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(ServiceCardAdapter.onBindViewHolder$lambda$2(this.f$0, service, (View) obj));
                }
            });
            View itemView2 = holder.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView2, "itemView");
            RemoteLongPressHandlerKt.enableRemoteLongClickFallback$default(itemView2, null, new Function0() { // from class: com.gunes.tv.ServiceCardAdapter$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return ServiceCardAdapter.onBindViewHolder$lambda$3(this.f$0, service);
                }
            }, 1, null);
        } else {
            View itemView3 = holder.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView3, "itemView");
            RemoteLongPressHandlerKt.clearConsistentLongClickListener(itemView3);
        }
        holder.itemView.setAlpha(this.isEditMode ? 0.8f : 1.0f);
        View itemView4 = holder.itemView;
        Intrinsics.checkNotNullExpressionValue(itemView4, "itemView");
        View itemView5 = holder.itemView;
        Intrinsics.checkNotNullExpressionValue(itemView5, "itemView");
        Intrinsics.checkNotNull(childAt);
        View itemView6 = holder.itemView;
        Intrinsics.checkNotNullExpressionValue(itemView6, "itemView");
        ViewExtensionsKt.setupCardFocusPulse$default(itemView4, itemView5, childAt, itemView6, 1.03f, 14.0f, null, 32, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$0(ServiceCardAdapter serviceCardAdapter, Service service, View view) {
        if (serviceCardAdapter.isRemoveMode) {
            serviceCardAdapter.onRemoveClickListener.invoke(service);
        } else if (serviceCardAdapter.isEditMode) {
            serviceCardAdapter.onEditClickListener.invoke(service);
        } else {
            serviceCardAdapter.onClickListener.invoke(service);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(ServiceCardAdapter serviceCardAdapter, Service service, View view) {
        serviceCardAdapter.onRemoveClickListener.invoke(service);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$2(ServiceCardAdapter serviceCardAdapter, Service service, View it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return serviceCardAdapter.onLongClick.invoke(service).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onBindViewHolder$lambda$3(ServiceCardAdapter serviceCardAdapter, Service service) {
        serviceCardAdapter.onLongClick.invoke(service);
        return Unit.INSTANCE;
    }

    public final void addItem(Service service) {
        Intrinsics.checkNotNullParameter(service, "service");
        this.services.add(0, service);
        notifyItemInserted(0);
    }

    public final void removeItem(Service service) {
        Intrinsics.checkNotNullParameter(service, "service");
        int iIndexOf = this.services.indexOf(service);
        if (iIndexOf != -1) {
            this.services.remove(iIndexOf);
            notifyItemRemoved(iIndexOf);
        }
    }

    public final void toggleRemoveMode(boolean enabled) {
        this.isRemoveMode = enabled;
        if (enabled) {
            this.isEditMode = false;
        }
        notifyDataSetChanged();
    }

    public final void toggleEditMode(boolean enabled) {
        this.isEditMode = enabled;
        if (enabled) {
            this.isRemoveMode = false;
        }
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.services.size();
    }
}
