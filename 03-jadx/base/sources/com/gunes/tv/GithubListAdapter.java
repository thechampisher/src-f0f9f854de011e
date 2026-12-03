package com.gunes.tv;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GithubListAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u000b\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u0018\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cB=\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\n¢\u0006\u0004\b\u000e\u0010\u000fJ\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000bH\u0016J\u0018\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u000bH\u0016J\b\u0010\u001b\u001a\u00020\u000bH\u0016R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/GithubListAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/GithubListAdapter$ViewHolder;", "lists", "", "Lcom/gunes/tv/GithubListInfo;", "existingProviders", "", "Lcom/gunes/tv/Provider;", "onItemClick", "Lkotlin/Function2;", "", "", "", "<init>", "(Ljava/util/List;Ljava/util/List;Lkotlin/jvm/functions/Function2;)V", "checkedState", "", "getCheckedState", "()[Z", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "getItemCount", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GithubListAdapter extends RecyclerView.Adapter<ViewHolder> {
    public static final int $stable = 8;
    private final boolean[] checkedState;
    private final List<Provider> existingProviders;
    private final List<GithubListInfo> lists;
    private final Function2<Integer, Boolean, Unit> onItemClick;

    /* JADX WARN: Multi-variable type inference failed */
    public GithubListAdapter(List<GithubListInfo> lists, List<Provider> existingProviders, Function2<? super Integer, ? super Boolean, Unit> onItemClick) {
        Intrinsics.checkNotNullParameter(lists, "lists");
        Intrinsics.checkNotNullParameter(existingProviders, "existingProviders");
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        this.lists = lists;
        this.existingProviders = existingProviders;
        this.onItemClick = onItemClick;
        this.checkedState = new boolean[lists.size()];
    }

    public final boolean[] getCheckedState() {
        return this.checkedState;
    }

    /* JADX INFO: compiled from: GithubListAdapter.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0011\u0010\f\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\tR\u0011\u0010\u000e\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\tR\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\u0015¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\u0018\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001a¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/GithubListAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Landroid/view/View;)V", "tvName", "Landroid/widget/TextView;", "getTvName", "()Landroid/widget/TextView;", "tvDesc", "getTvDesc", "tvBadge", "getTvBadge", "tvType", "getTvType", "ivPoster", "Landroid/widget/ImageView;", "getIvPoster", "()Landroid/widget/ImageView;", "checkBox", "Landroid/widget/CheckBox;", "getCheckBox", "()Landroid/widget/CheckBox;", "root", "getRoot", "()Landroid/view/View;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        public static final int $stable = 8;
        private final CheckBox checkBox;
        private final ImageView ivPoster;
        private final View root;
        private final TextView tvBadge;
        private final TextView tvDesc;
        private final TextView tvName;
        private final TextView tvType;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View view) {
            super(view);
            Intrinsics.checkNotNullParameter(view, "view");
            View viewFindViewById = view.findViewById(R.id.tvListName);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.tvName = (TextView) viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.tvListDescription);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.tvDesc = (TextView) viewFindViewById2;
            View viewFindViewById3 = view.findViewById(R.id.tvStatusBadge);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.tvBadge = (TextView) viewFindViewById3;
            View viewFindViewById4 = view.findViewById(R.id.tvTypeBadge);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.tvType = (TextView) viewFindViewById4;
            View viewFindViewById5 = view.findViewById(R.id.ivTypePoster);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
            this.ivPoster = (ImageView) viewFindViewById5;
            View viewFindViewById6 = view.findViewById(R.id.cbSelect);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
            this.checkBox = (CheckBox) viewFindViewById6;
            this.root = view;
        }

        public final TextView getTvName() {
            return this.tvName;
        }

        public final TextView getTvDesc() {
            return this.tvDesc;
        }

        public final TextView getTvBadge() {
            return this.tvBadge;
        }

        public final TextView getTvType() {
            return this.tvType;
        }

        public final ImageView getIvPoster() {
            return this.ivPoster;
        }

        public final CheckBox getCheckBox() {
            return this.checkBox;
        }

        public final View getRoot() {
            return this.root;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_github_list, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new ViewHolder(viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder holder, final int position) {
        Object objValueOf;
        Intrinsics.checkNotNullParameter(holder, "holder");
        GithubListInfo githubListInfo = this.lists.get(position);
        holder.getTvName().setText(githubListInfo.getName());
        TextView tvDesc = holder.getTvDesc();
        String description = githubListInfo.getDescription();
        tvDesc.setText((description == null || description.length() == 0) ? githubListInfo.getUrl() : githubListInfo.getDescription());
        String poster = githubListInfo.getPoster();
        if (poster == null || StringsKt.isBlank(poster)) {
            objValueOf = (StringsKt.contains((CharSequence) githubListInfo.getName(), (CharSequence) "ulusal", true) || StringsKt.contains((CharSequence) githubListInfo.getUrl(), (CharSequence) "channels_turkey", true)) ? Integer.valueOf(R.drawable.poster_kanallar_concept) : null;
        } else {
            objValueOf = githubListInfo.getPoster();
        }
        if (objValueOf != null) {
            holder.getIvPoster().setVisibility(0);
            holder.getTvType().setVisibility(8);
            Intrinsics.checkNotNull(Glide.with(holder.itemView.getContext()).load(objValueOf).fitCenter().into(holder.getIvPoster()));
        } else {
            holder.getIvPoster().setVisibility(8);
            holder.getTvType().setVisibility(0);
            TextView tvType = holder.getTvType();
            String kaynak = githubListInfo.getKaynak();
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String upperCase = kaynak.toUpperCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            tvType.setText(upperCase);
            Glide.with(holder.itemView.getContext()).clear(holder.getIvPoster());
        }
        List<Provider> list = this.existingProviders;
        if ((list instanceof Collection) && list.isEmpty()) {
            holder.getTvBadge().setVisibility(8);
        } else {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(((Provider) it.next()).getName(), githubListInfo.getName())) {
                    holder.getTvBadge().setVisibility(0);
                    TextView tvBadge = holder.getTvBadge();
                    String string = holder.itemView.getContext().getString(R.string.common_update);
                    Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                    String upperCase2 = string.toUpperCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
                    tvBadge.setText(upperCase2);
                    TextView tvBadge2 = holder.getTvBadge();
                    AppColors appColors = AppColors.INSTANCE;
                    Context context = holder.itemView.getContext();
                    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
                    tvBadge2.setBackgroundColor(appColors.success(context));
                }
            }
            holder.getTvBadge().setVisibility(8);
        }
        holder.getCheckBox().setChecked(this.checkedState[position]);
        holder.getRoot().setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GithubListAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GithubListAdapter.onBindViewHolder$lambda$1(this.f$0, position, holder, view);
            }
        });
        holder.getRoot().setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GithubListAdapter$$ExternalSyntheticLambda2
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GithubListAdapter.onBindViewHolder$lambda$2(view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(GithubListAdapter githubListAdapter, int i, final ViewHolder viewHolder, View view) {
        boolean[] zArr = githubListAdapter.checkedState;
        boolean z = !zArr[i];
        zArr[i] = z;
        viewHolder.getCheckBox().setChecked(z);
        githubListAdapter.onItemClick.invoke(Integer.valueOf(i), Boolean.valueOf(z));
        viewHolder.getRoot().animate().scaleX(0.98f).scaleY(0.98f).setDuration(50L).withEndAction(new Runnable() { // from class: com.gunes.tv.GithubListAdapter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GithubListAdapter.onBindViewHolder$lambda$1$0(viewHolder);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1$0(ViewHolder viewHolder) {
        viewHolder.getRoot().animate().scaleX(1.0f).scaleY(1.0f).setDuration(50L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2(View view, boolean z) {
        if (z) {
            view.setBackgroundResource(R.drawable.channel_card_selector);
            view.animate().scaleX(1.02f).scaleY(1.02f).setDuration(150L).start();
        } else {
            view.setBackgroundResource(R.drawable.channel_card_selector);
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.lists.size();
    }
}
