package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.core.app.NotificationCompat;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.button.MaterialButton;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: ChannelListFragmentMenu.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\f\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a(\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004*\u00020\u00022\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0007\u001a\u00020\bH\u0000\u001a$\u0010\t\u001a\u00020\n*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\f2\u0006\u0010\u000e\u001a\u00020\u000fH\u0000\u001a\u001e\u0010\u0010\u001a\u00020\u0001*\u00020\u00022\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\nH\u0000\u001a\f\u0010\u0014\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0015\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0016\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0017\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0018\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u0019\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0011\u001a\u00020\u0012H\u0000\u001a\f\u0010\u001a\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u001b\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u001a\u0010\u001c\u001a\u00020\u0001*\u00020\u00022\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004H\u0000\u001a\u001a\u0010\u001d\u001a\u00020\u0001*\u00020\u00022\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u001f0\u0004H\u0000\u001a\u001c\u0010 \u001a\u00020\f*\u00020\u00022\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\fH\u0000\u001a \u0010$\u001a\b\u0012\u0004\u0012\u00020\u001f0\u0004*\u00020\u00022\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004H\u0000¨\u0006%"}, d2 = {"saveCurrentSortOrder", "", "Lcom/gunes/tv/ChannelListFragment;", "applySavedSortOrder", "", "Lcom/gunes/tv/Channel;", "channels", "categoryName", "", "handleGridKey", "", "currentPos", "", "keyCode", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "updateViewStyle", "view", "Landroid/view/View;", "isActive", "setupScrollListener", "hideMenu", "showMenu", "setupTopMenu", "toggleEditMode", "setupFocusEffect", "showCategorySelectionDialog", "filterChannels", "switchToGridMode", "switchToCategoryMode", "categories", "Lcom/gunes/tv/Category;", "calculateBestSpanCount", "context", "Landroid/content/Context;", "columnWidthDp", "groupChannelsByCategory", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragmentMenuKt {
    public static final void saveCurrentSortOrder(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (!channelListFragment.getIsGridMode() || channelListFragment.getGridChannelAdapter() == null || channelListFragment.getSelectedCategory() == null) {
            return;
        }
        ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
        Intrinsics.checkNotNull(gridChannelAdapter$app_release);
        List<Channel> channels$app_release = gridChannelAdapter$app_release.getChannels$app_release();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(channels$app_release, 10));
        Iterator<T> it = channels$app_release.iterator();
        while (it.hasNext()) {
            arrayList.add(((Channel) it.next()).getId());
        }
        ArrayList arrayList2 = arrayList;
        String json = channelListFragment.getGson().toJson(arrayList2);
        channelListFragment.getSortPrefs$app_release().edit().putString("order_" + channelListFragment.getSelectedCategory(), json).apply();
        Log.d("ChannelListFragment", "Sıralama kaydedildi: " + channelListFragment.getSelectedCategory() + " (" + arrayList2.size() + " kanal)");
    }

    public static final List<Channel> applySavedSortOrder(ChannelListFragment channelListFragment, List<Channel> channels, String categoryName) {
        Object next;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channels, "channels");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        String string = channelListFragment.getSortPrefs$app_release().getString("order_" + categoryName, null);
        if (string != null) {
            try {
                Object objFromJson = channelListFragment.getGson().fromJson(string, new TypeToken<List<? extends String>>() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$applySavedSortOrder$type$1
                }.getType());
                Intrinsics.checkNotNullExpressionValue(objFromJson, "fromJson(...)");
                ArrayList arrayList = new ArrayList();
                List<Channel> mutableList = CollectionsKt.toMutableList((Collection) channels);
                for (String str : (List) objFromJson) {
                    Iterator it = mutableList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!Intrinsics.areEqual(((Channel) next).getId(), str));
                    Channel channel = (Channel) next;
                    if (channel != null) {
                        channel.setP(arrayList.size());
                        arrayList.add(channel);
                        mutableList.remove(channel);
                    }
                }
                if (mutableList.size() > 1) {
                    CollectionsKt.sortWith(mutableList, new Comparator() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$applySavedSortOrder$$inlined$sortBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
                        }
                    });
                }
                for (Channel channel2 : mutableList) {
                    channel2.setP(arrayList.size());
                    arrayList.add(channel2);
                }
                return arrayList;
            } catch (Exception e) {
                Log.e("ChannelListFragment", "Sıralama yüklenirken hata", e);
                return CollectionsKt.sortedWith(channels, new Comparator() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$applySavedSortOrder$$inlined$sortedBy$2
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
                    }
                });
            }
        }
        return CollectionsKt.sortedWith(channels, new Comparator() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$applySavedSortOrder$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
            }
        });
    }

    public static final boolean handleGridKey(final ChannelListFragment channelListFragment, int i, int i2, KeyEvent event) {
        Channel channel;
        boolean z;
        String str;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(event, "event");
        if (event.getAction() != 0) {
            return false;
        }
        if (!channelListFragment.getIsReordering() && (i2 == 82 || i2 == 183)) {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            if (gridChannelAdapter$app_release == null || (channel = (Channel) CollectionsKt.getOrNull(gridChannelAdapter$app_release.getChannels$app_release(), i)) == null) {
                return false;
            }
            List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
            if (!(favoriteChannels$app_release instanceof Collection) || !favoriteChannels$app_release.isEmpty()) {
                Iterator<T> it = favoriteChannels$app_release.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z = false;
                        break;
                    }
                    if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                        z = true;
                        break;
                    }
                }
            } else {
                z = false;
                break;
            }
            ChannelListFragmentChannelsKt.toggleFavoriteChannel(channelListFragment, channel, !z);
            if (!z) {
                str = "\"" + channel.getName() + "\" favorilere eklendi";
            } else {
                str = "\"" + channel.getName() + "\" favorilerden çıkarıldı";
            }
            Toast.makeText(channelListFragment.requireContext(), str, 0).show();
            return true;
        }
        if (channelListFragment.getIsReordering() && channelListFragment.getIsGridMode() && channelListFragment.getGridChannelAdapter() != null) {
            RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
            Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            int spanCount = ((GridLayoutManager) layoutManager).getSpanCount();
            ChannelAdapter gridChannelAdapter$app_release2 = channelListFragment.getGridChannelAdapter();
            Intrinsics.checkNotNull(gridChannelAdapter$app_release2);
            final Ref.IntRef intRef = new Ref.IntRef();
            intRef.element = -1;
            if (i2 != 4) {
                if (i2 != 66) {
                    switch (i2) {
                        case 19:
                            intRef.element = i - spanCount;
                            break;
                        case 20:
                            intRef.element = spanCount + i;
                            break;
                        case 21:
                            intRef.element = i - 1;
                            break;
                        case 22:
                            intRef.element = i + 1;
                            break;
                    }
                    if (intRef.element >= 0 && intRef.element < gridChannelAdapter$app_release2.getItemCount()) {
                        gridChannelAdapter$app_release2.moveItem(i, intRef.element);
                        channelListFragment.setReorderPosition$app_release(intRef.element);
                        gridChannelAdapter$app_release2.setDragPosition(intRef.element);
                        channelListFragment.getBinding$app_release().categoryRecyclerView.scrollToPosition(intRef.element);
                        channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                ChannelListFragmentMenuKt.handleGridKey$lambda$1(channelListFragment, intRef);
                            }
                        });
                    }
                    return true;
                }
                ChannelListFragmentChannelsKt.stopReordering(channelListFragment);
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleGridKey$lambda$1(ChannelListFragment channelListFragment, Ref.IntRef intRef) {
        RecyclerView recyclerView;
        RecyclerView.LayoutManager layoutManager;
        View viewFindViewByPosition;
        FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
        if (fragmentChannelListBinding == null || (recyclerView = fragmentChannelListBinding.categoryRecyclerView) == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewFindViewByPosition = layoutManager.findViewByPosition(intRef.element)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    public static final void updateViewStyle(ChannelListFragment channelListFragment, View view, boolean z) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (view == null) {
            return;
        }
        Context context = view.getContext();
        AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
        Intrinsics.checkNotNull(context);
        if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT)) {
            int iCategoryActionActiveBackground = AppColors.INSTANCE.categoryActionActiveBackground(context);
            int iCategoryActionInactiveBackground = AppColors.INSTANCE.categoryActionInactiveBackground(context);
            int iCategoryActionText = AppColors.INSTANCE.categoryActionText(context);
            if (!z) {
                iCategoryActionActiveBackground = iCategoryActionInactiveBackground;
            }
            view.setBackgroundTintList(ColorStateList.valueOf(iCategoryActionActiveBackground));
            if (view instanceof MaterialButton) {
                MaterialButton materialButton = (MaterialButton) view;
                materialButton.setTextColor(iCategoryActionText);
                materialButton.setIconTint(ColorStateList.valueOf(iCategoryActionText));
            }
            if (view instanceof ImageButton) {
                ((ImageButton) view).setImageTintList(ColorStateList.valueOf(iCategoryActionText));
                return;
            }
            return;
        }
        int iAccent = AppColors.INSTANCE.accent(context);
        view.setBackgroundTintList(ColorStateList.valueOf(z ? iAccent : AppColors.INSTANCE.surface(context)));
        if (view instanceof MaterialButton) {
            MaterialButton materialButton2 = (MaterialButton) view;
            if (!z) {
                iAccent = AppColors.INSTANCE.text(context);
            }
            materialButton2.setStrokeColor(ColorStateList.valueOf(iAccent));
        }
    }

    public static final void setupScrollListener(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.getBinding$app_release().categoryRecyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt.setupScrollListener.1
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int dx, int dy) {
                Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                super.onScrolled(recyclerView, dx, dy);
                RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
                LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
                int iFindFirstVisibleItemPosition = linearLayoutManager != null ? linearLayoutManager.findFirstVisibleItemPosition() : 0;
                int iComputeVerticalScrollOffset = recyclerView.computeVerticalScrollOffset();
                int iFindLastVisibleItemPosition = linearLayoutManager != null ? linearLayoutManager.findLastVisibleItemPosition() : 0;
                int itemCount = channelListFragment.getCategoryAdapter$app_release().getItemCount();
                if (!channelListFragment.getIsGridMode() && itemCount > 0 && iFindLastVisibleItemPosition >= itemCount - 3 && channelListFragment.getCategoryAdapter$app_release().hasMoreCategoryPages()) {
                    channelListFragment.getCategoryAdapter$app_release().loadNextCategoryPage();
                }
                if ((iFindFirstVisibleItemPosition == 0 || dy < -10 || iComputeVerticalScrollOffset == 0) && !channelListFragment.getIsMenuVisible()) {
                    ChannelListFragmentMenuKt.showMenu(channelListFragment);
                } else if ((iFindFirstVisibleItemPosition > 0 || dy > 10) && channelListFragment.getIsMenuVisible()) {
                    ChannelListFragmentMenuKt.hideMenu(channelListFragment);
                }
            }
        });
    }

    public static final void hideMenu(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.getBinding$app_release().topMenuContainer.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragmentMenuKt.hideMenu$lambda$0(channelListFragment);
            }
        });
        channelListFragment.setMenuVisible$app_release(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideMenu$lambda$0(ChannelListFragment channelListFragment) {
        HorizontalScrollView horizontalScrollView;
        FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
        if (fragmentChannelListBinding == null || (horizontalScrollView = fragmentChannelListBinding.topMenuContainer) == null) {
            return;
        }
        horizontalScrollView.animate().translationY((-horizontalScrollView.getHeight()) - 60.0f).alpha(0.0f).setInterpolator(new DecelerateInterpolator()).setDuration(300L).start();
    }

    public static final void showMenu(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.getBinding$app_release().topMenuContainer.animate().translationY(0.0f).alpha(1.0f).setInterpolator(new DecelerateInterpolator()).setDuration(300L).start();
        channelListFragment.setMenuVisible$app_release(true);
    }

    public static final void setupTopMenu(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.getBinding$app_release().btnGridBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentMenuKt.setupTopMenu$lambda$0(channelListFragment, view);
            }
        });
        channelListFragment.getBinding$app_release().btnOpenSearch.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentMenuKt.setupTopMenu$lambda$1(channelListFragment, channelListFragment, view);
            }
        });
        channelListFragment.getBinding$app_release().btnCategoryFilter.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentMenuKt.showCategorySelectionDialog(channelListFragment);
            }
        });
        channelListFragment.getBinding$app_release().btnSort.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentMenuKt.toggleEditMode(channelListFragment);
            }
        });
        ImageButton btnOpenSearch = channelListFragment.getBinding$app_release().btnOpenSearch;
        Intrinsics.checkNotNullExpressionValue(btnOpenSearch, "btnOpenSearch");
        setupFocusEffect(channelListFragment, btnOpenSearch);
        MaterialButton btnCategoryFilter = channelListFragment.getBinding$app_release().btnCategoryFilter;
        Intrinsics.checkNotNullExpressionValue(btnCategoryFilter, "btnCategoryFilter");
        setupFocusEffect(channelListFragment, btnCategoryFilter);
        MaterialButton btnSort = channelListFragment.getBinding$app_release().btnSort;
        Intrinsics.checkNotNullExpressionValue(btnSort, "btnSort");
        setupFocusEffect(channelListFragment, btnSort);
        updateViewStyle(channelListFragment, channelListFragment.getBinding$app_release().btnCategoryFilter, false);
        updateViewStyle(channelListFragment, channelListFragment.getBinding$app_release().btnSort, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopMenu$lambda$0(final ChannelListFragment channelListFragment, View view) {
        if (channelListFragment.getIsEditMode()) {
            toggleEditMode(channelListFragment);
        } else {
            ChannelListFragmentChannelsKt.persistVisibleGridOrder(channelListFragment);
        }
        channelListFragment.setSelectedCategory$app_release(null);
        channelListFragment.getBinding$app_release().btnCategoryFilter.setText(channelListFragment.getString(R.string.ui_categories));
        filterChannels(channelListFragment);
        channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragmentMenuKt.setupTopMenu$lambda$0$0(channelListFragment);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopMenu$lambda$0$0(ChannelListFragment channelListFragment) {
        RecyclerView recyclerView;
        View view;
        FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
        if (fragmentChannelListBinding == null || (recyclerView = fragmentChannelListBinding.categoryRecyclerView) == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager != null) {
            layoutManager.scrollToPosition(0);
        }
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopMenu$lambda$1(ChannelListFragment channelListFragment, ChannelListFragment channelListFragment2, View view) {
        channelListFragment.getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(channelListFragment2).add(R.id.main_content, ChannelSearchFragment.Companion.newInstance$default(ChannelSearchFragment.INSTANCE, "live", channelListFragment.getSelectedCategory(), false, 4, null)).addToBackStack(null).commit();
    }

    public static final void toggleEditMode(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (!channelListFragment.getIsGridMode() || channelListFragment.getGridChannelAdapter() == null) {
            Toast.makeText(channelListFragment.getContext(), channelListFragment.getString(R.string.toast_select_category_to_edit), 0).show();
            return;
        }
        channelListFragment.setEditMode$app_release(!channelListFragment.getIsEditMode());
        if (channelListFragment.getIsEditMode()) {
            channelListFragment.getBinding$app_release().btnSort.setText(channelListFragment.getString(R.string.ui_done));
            channelListFragment.getBinding$app_release().btnSort.setIconResource(R.drawable.ic_check);
            Toast.makeText(channelListFragment.getContext(), channelListFragment.getString(R.string.toast_edit_mode_channel_instruction), 1).show();
        } else {
            ChannelListFragmentChannelsKt.persistVisibleGridOrder(channelListFragment);
            channelListFragment.getBinding$app_release().btnSort.setText(channelListFragment.getString(R.string.ui_d_zenle));
            channelListFragment.getBinding$app_release().btnSort.setIconResource(R.drawable.ic_sort);
            ChannelListFragmentChannelsKt.stopReordering(channelListFragment);
            Toast.makeText(channelListFragment.getContext(), channelListFragment.getString(R.string.toast_sort_saved), 0).show();
        }
        updateViewStyle(channelListFragment, channelListFragment.getBinding$app_release().btnSort, channelListFragment.getIsEditMode());
    }

    public static final void setupFocusEffect(final ChannelListFragment channelListFragment, View view) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda4
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                ChannelListFragmentMenuKt.setupFocusEffect$lambda$0(channelListFragment, view2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFocusEffect$lambda$0(ChannelListFragment channelListFragment, View view, boolean z) {
        updateViewStyle(channelListFragment, view, ((view.getId() == R.id.btn_sort) && channelListFragment.getIsEditMode()) ? true : (!(view.getId() == R.id.btn_category_filter) || channelListFragment.getSelectedCategory() == null) ? z : true);
        if (z) {
            if (!channelListFragment.getIsMenuVisible()) {
                showMenu(channelListFragment);
            }
            view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
            return;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
    }

    public static final void showCategorySelectionDialog(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        List<String> allCategories$app_release = channelListFragment.getAllCategories$app_release();
        if (allCategories$app_release.isEmpty()) {
            return;
        }
        final String string = channelListFragment.getString(R.string.ui_show_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        ArrayList arrayList = new ArrayList();
        for (Object obj : allCategories$app_release) {
            String str = (String) obj;
            if (!Intrinsics.areEqual(str, string) && !Intrinsics.areEqual(str, "Tümünü Göster")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        CategoryPreferenceManager prefsManager$app_release = channelListFragment.getPrefsManager$app_release();
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release == null) {
            providerId$app_release = "";
        }
        List mutableList = CollectionsKt.toMutableList((Collection) prefsManager$app_release.sortCategories(arrayList2, providerId$app_release, "live_channel"));
        mutableList.add(0, string);
        View viewInflate = LayoutInflater.from(channelListFragment.requireContext()).inflate(R.layout.dialog_category_sort, (ViewGroup) null);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.recycler_categories);
        Button button = (Button) viewInflate.findViewById(R.id.btn_close_dialog);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(channelListFragment.requireContext()).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        final ItemTouchHelper itemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.SimpleCallback() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$showCategorySelectionDialog$touchHelper$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder vh, int direction) {
                Intrinsics.checkNotNullParameter(vh, "vh");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder vh, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                Intrinsics.checkNotNullParameter(target, "target");
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    return categorySortAdapter.onItemMove(vh.getBindingAdapterPosition(), target.getBindingAdapterPosition());
                }
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView rv, RecyclerView.ViewHolder vh) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                super.clearView(rv, vh);
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    categorySortAdapter.stopSelection();
                }
            }
        });
        CategorySortAdapter categorySortAdapter = new CategorySortAdapter(mutableList, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return ChannelListFragmentMenuKt.showCategorySelectionDialog$lambda$1(channelListFragment, string, channelListFragment, alertDialogCreate, (String) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return ChannelListFragmentMenuKt.showCategorySelectionDialog$lambda$2(channelListFragment, string, (List) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return ChannelListFragmentMenuKt.showCategorySelectionDialog$lambda$3(itemTouchHelper, (RecyclerView.ViewHolder) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return ChannelListFragmentMenuKt.showCategorySelectionDialog$lambda$4(recyclerView, ((Integer) obj2).intValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(channelListFragment.getContext()));
        recyclerView.setAdapter(categorySortAdapter);
        recyclerView.setItemAnimator(null);
        itemTouchHelper.attachToRecyclerView(recyclerView);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$1(ChannelListFragment channelListFragment, String str, ChannelListFragment channelListFragment2, AlertDialog alertDialog, String selected) {
        Intrinsics.checkNotNullParameter(selected, "selected");
        if (channelListFragment.getIsEditMode()) {
            toggleEditMode(channelListFragment);
        } else {
            ChannelListFragmentChannelsKt.persistVisibleGridOrder(channelListFragment);
        }
        if (Intrinsics.areEqual(selected, str) || Intrinsics.areEqual(selected, "Tümünü Göster")) {
            channelListFragment.setSelectedCategory$app_release(null);
            channelListFragment.getBinding$app_release().btnCategoryFilter.setText(channelListFragment2.getString(R.string.ui_categories));
        } else {
            channelListFragment.setSelectedCategory$app_release(selected);
            channelListFragment.getBinding$app_release().btnCategoryFilter.setText(selected);
        }
        filterChannels(channelListFragment2);
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$2(ChannelListFragment channelListFragment, String str, List newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        ArrayList arrayList = new ArrayList();
        for (Object obj : newList) {
            String str2 = (String) obj;
            if (!Intrinsics.areEqual(str2, str) && !Intrinsics.areEqual(str2, "Tümünü Göster")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        CategoryPreferenceManager prefsManager$app_release = channelListFragment.getPrefsManager$app_release();
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release == null) {
            providerId$app_release = "";
        }
        prefsManager$app_release.saveCategoryOrder(arrayList2, providerId$app_release, "live_channel");
        if (channelListFragment.getSelectedCategory() == null) {
            filterChannels(channelListFragment);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$3(ItemTouchHelper itemTouchHelper, RecyclerView.ViewHolder vh) {
        Intrinsics.checkNotNullParameter(vh, "vh");
        itemTouchHelper.startDrag(vh);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$4(final RecyclerView recyclerView, final int i) {
        recyclerView.scrollToPosition(i);
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragmentMenuKt.showCategorySelectionDialog$lambda$4$0(recyclerView, i);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCategorySelectionDialog$lambda$4$0(RecyclerView recyclerView, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    public static final void filterChannels(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        try {
            ArrayList allChannels$app_release = channelListFragment.getAllChannels$app_release();
            final String selectedCategory$app_release = channelListFragment.getSelectedCategory();
            if (selectedCategory$app_release == null || !Intrinsics.areEqual(selectedCategory$app_release, channelListFragment.getAuthorizedHiddenCategoryName())) {
                channelListFragment.setAuthorizedHiddenCategoryName$app_release(null);
            }
            String providerId$app_release = channelListFragment.getProviderId();
            if (selectedCategory$app_release != null && providerId$app_release != null && channelListFragment.getPrefsManager$app_release().isHidden(selectedCategory$app_release, providerId$app_release, "live_channel") && !Intrinsics.areEqual(channelListFragment.getAuthorizedHiddenCategoryName(), selectedCategory$app_release)) {
                HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(channelListFragment, new Function0() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda3
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return ChannelListFragmentMenuKt.filterChannels$lambda$0(channelListFragment, selectedCategory$app_release);
                    }
                });
                return;
            }
            if (channelListFragment.getSelectedCountry() != null) {
                ArrayList arrayList = new ArrayList();
                for (Object obj : allChannels$app_release) {
                    String country = ((Channel) obj).getCountry();
                    if (country == null || StringsKt.isBlank(country)) {
                        country = null;
                    }
                    if (Intrinsics.areEqual(country, channelListFragment.getSelectedCountry())) {
                        arrayList.add(obj);
                    }
                }
                allChannels$app_release = arrayList;
            }
            boolean z = true;
            if (channelListFragment.getSelectedCategory() == null) {
                List<Category> listGroupChannelsByCategory = groupChannelsByCategory(channelListFragment, allChannels$app_release);
                ArrayList arrayList2 = new ArrayList();
                if (!channelListFragment.getFavoriteChannels$app_release().isEmpty()) {
                    String string = channelListFragment.getString(R.string.category_favorite_channels);
                    Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                    arrayList2.add(new Category(string, CollectionsKt.toList(channelListFragment.getFavoriteChannels$app_release())));
                }
                arrayList2.addAll(listGroupChannelsByCategory);
                CategoryAdapter categoryAdapter$app_release = channelListFragment.getCategoryAdapter$app_release();
                CategoryPreferenceManager prefsManager$app_release = channelListFragment.getPrefsManager$app_release();
                String providerId$app_release2 = channelListFragment.getProviderId();
                if (providerId$app_release2 == null) {
                    providerId$app_release2 = "";
                }
                categoryAdapter$app_release.setHiddenCategories(prefsManager$app_release.getHiddenCategories(providerId$app_release2, "live_channel"));
                switchToCategoryMode(channelListFragment, arrayList2);
            } else {
                ArrayList arrayList3 = new ArrayList();
                for (Object obj2 : allChannels$app_release) {
                    Channel channel = (Channel) obj2;
                    String category = channel.getCategory();
                    if (category == null && (category = channel.getCountry()) == null) {
                        category = "Diğer";
                    }
                    if (Intrinsics.areEqual(category, channelListFragment.getSelectedCategory())) {
                        arrayList3.add(obj2);
                    }
                }
                ArrayList arrayList4 = arrayList3;
                if (ChannelListFragmentChannelsKt.isFavoriteCategorySelected$default(channelListFragment, null, 1, null) && !channelListFragment.getFavoriteChannels$app_release().isEmpty()) {
                    switchToGridMode(channelListFragment, channelListFragment.getFavoriteChannels$app_release());
                } else {
                    String selectedCategory$app_release2 = channelListFragment.getSelectedCategory();
                    Intrinsics.checkNotNull(selectedCategory$app_release2);
                    switchToGridMode(channelListFragment, applySavedSortOrder(channelListFragment, arrayList4, selectedCategory$app_release2));
                }
            }
            MaterialButton materialButton = channelListFragment.getBinding$app_release().btnCategoryFilter;
            if (channelListFragment.getSelectedCategory() == null) {
                z = false;
            }
            updateViewStyle(channelListFragment, materialButton, z);
            if (channelListFragment.getSelectedCategory() == null && channelListFragment.getIsEditMode() && !channelListFragment.getIsGridMode()) {
                channelListFragment.setEditMode$app_release(false);
                channelListFragment.getBinding$app_release().btnSort.setText(channelListFragment.getString(R.string.ui_d_zenle));
                channelListFragment.getBinding$app_release().btnSort.setIconResource(R.drawable.ic_sort);
                updateViewStyle(channelListFragment, channelListFragment.getBinding$app_release().btnSort, false);
            }
        } catch (Exception e) {
            Log.e("ChannelListFragment", "Kanal filtreleme hatası", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit filterChannels$lambda$0(ChannelListFragment channelListFragment, String str) {
        channelListFragment.setAuthorizedHiddenCategoryName$app_release(str);
        filterChannels(channelListFragment);
        return Unit.INSTANCE;
    }

    public static final void switchToGridMode(final ChannelListFragment channelListFragment, List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channels, "channels");
        if (channelListFragment.get_binding() == null || !channelListFragment.isAdded()) {
            return;
        }
        Context contextRequireContext = channelListFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iCalculateBestSpanCount = calculateBestSpanCount(channelListFragment, contextRequireContext, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
        channelListFragment.getBinding$app_release().categoryRecyclerView.setLayoutManager(new GridLayoutManager(channelListFragment.getContext(), iCalculateBestSpanCount));
        ChannelListFragment.GridSpacingItemDecoration gridItemDecoration$app_release = channelListFragment.getGridItemDecoration();
        if (gridItemDecoration$app_release != null) {
            try {
                channelListFragment.getBinding$app_release().categoryRecyclerView.removeItemDecoration(gridItemDecoration$app_release);
            } catch (Exception unused) {
            }
        }
        channelListFragment.setGridItemDecoration$app_release(new ChannelListFragment.GridSpacingItemDecoration(iCalculateBestSpanCount, 8, true));
        RecyclerView recyclerView = channelListFragment.getBinding$app_release().categoryRecyclerView;
        ChannelListFragment.GridSpacingItemDecoration gridItemDecoration$app_release2 = channelListFragment.getGridItemDecoration();
        Intrinsics.checkNotNull(gridItemDecoration$app_release2);
        recyclerView.addItemDecoration(gridItemDecoration$app_release2);
        if (channelListFragment.getGridChannelAdapter() == null) {
            channelListFragment.setGridChannelAdapter$app_release(new ChannelAdapter(CollectionsKt.toMutableList((Collection) channels), new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda6
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return ChannelListFragmentMenuKt.switchToGridMode$lambda$1(channelListFragment, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return ChannelListFragmentMenuKt.switchToGridMode$lambda$2(channelListFragment, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return ChannelListFragmentMenuKt.switchToGridMode$lambda$3(channelListFragment, (Channel) obj);
                }
            }, false, new Function3() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda9
                @Override // kotlin.jvm.functions.Function3
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    return Boolean.valueOf(ChannelListFragmentMenuKt.switchToGridMode$lambda$4(channelListFragment, ((Integer) obj).intValue(), ((Integer) obj2).intValue(), (KeyEvent) obj3));
                }
            }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$$ExternalSyntheticLambda10
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return ChannelListFragmentMenuKt.switchToGridMode$lambda$5(channelListFragment, (Channel) obj);
                }
            }, 16, null));
        } else {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            if (gridChannelAdapter$app_release != null) {
                List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(favoriteChannels$app_release, 10));
                Iterator<T> it = favoriteChannels$app_release.iterator();
                while (it.hasNext()) {
                    arrayList.add(((Channel) it.next()).getId());
                }
                gridChannelAdapter$app_release.updateChannels(channels, CollectionsKt.toSet(arrayList));
            }
        }
        channelListFragment.getBinding$app_release().categoryRecyclerView.setAdapter(channelListFragment.getGridChannelAdapter());
        ItemTouchHelper.Callback callback = new ItemTouchHelper.Callback() { // from class: com.gunes.tv.ChannelListFragmentMenuKt$switchToGridMode$callback$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public int getMovementFlags(RecyclerView rv, RecyclerView.ViewHolder vh) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                return ItemTouchHelper.Callback.makeMovementFlags(15, 0);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSelectedChanged(RecyclerView.ViewHolder viewHolder, int actionState) {
                super.onSelectedChanged(viewHolder, actionState);
                if (actionState != 2 || viewHolder == null) {
                    return;
                }
                ChannelAdapter gridChannelAdapter = channelListFragment.getGridChannelAdapter();
                if (gridChannelAdapter != null) {
                    gridChannelAdapter.setDragPosition(viewHolder.getBindingAdapterPosition());
                }
                viewHolder.itemView.animate().scaleX(1.15f).scaleY(1.15f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(0.9f);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder vh, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                Intrinsics.checkNotNullParameter(target, "target");
                ChannelAdapter gridChannelAdapter = channelListFragment.getGridChannelAdapter();
                if (gridChannelAdapter == null) {
                    return true;
                }
                gridChannelAdapter.moveItem(vh.getBindingAdapterPosition(), target.getBindingAdapterPosition());
                return true;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return channelListFragment.getIsEditMode();
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(recyclerView2, viewHolder);
                ChannelAdapter gridChannelAdapter = channelListFragment.getGridChannelAdapter();
                if (gridChannelAdapter != null) {
                    gridChannelAdapter.setDragPosition(-1);
                }
                viewHolder.itemView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(1.0f);
                if (channelListFragment.getIsEditMode()) {
                    ChannelListFragmentChannelsKt.persistVisibleGridOrder(channelListFragment);
                }
            }
        };
        ItemTouchHelper itemTouchHelper$app_release = channelListFragment.getItemTouchHelper();
        if (itemTouchHelper$app_release != null) {
            itemTouchHelper$app_release.attachToRecyclerView(null);
        }
        channelListFragment.setItemTouchHelper$app_release(new ItemTouchHelper(callback));
        ItemTouchHelper itemTouchHelper$app_release2 = channelListFragment.getItemTouchHelper();
        if (itemTouchHelper$app_release2 != null) {
            itemTouchHelper$app_release2.attachToRecyclerView(channelListFragment.getBinding$app_release().categoryRecyclerView);
        }
        channelListFragment.setGridMode$app_release(true);
        channelListFragment.getBinding$app_release().btnGridBack.setVisibility(0);
        channelListFragment.getBinding$app_release().categoryRecyclerView.requestLayout();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$1(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        ChannelListFragmentChannelsKt.handleChannelClick(channelListFragment, ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$2(ChannelListFragment channelListFragment, Channel ch, boolean z) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        ChannelListFragmentChannelsKt.toggleFavoriteChannel(channelListFragment, ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$3(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        ChannelListFragmentChannelsKt.handleChannelLongClick(channelListFragment, ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean switchToGridMode$lambda$4(ChannelListFragment channelListFragment, int i, int i2, KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        return handleGridKey(channelListFragment, i, i2, event);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$5(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        ChannelListFragmentPreviewKt.setupLivePreview(channelListFragment, ch, 350L);
        return Unit.INSTANCE;
    }

    public static final void switchToCategoryMode(ChannelListFragment channelListFragment, List<Category> categories) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(categories, "categories");
        RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        if (channelListFragment.getIsGridMode() || !(layoutManager instanceof LinearLayoutManager) || !Intrinsics.areEqual(channelListFragment.getBinding$app_release().categoryRecyclerView.getAdapter(), channelListFragment.getCategoryAdapter$app_release())) {
            channelListFragment.getBinding$app_release().categoryRecyclerView.setLayoutManager(new LinearLayoutManager(channelListFragment.getContext()));
            channelListFragment.getBinding$app_release().categoryRecyclerView.setAdapter(channelListFragment.getCategoryAdapter$app_release());
            ChannelListFragment.GridSpacingItemDecoration gridItemDecoration$app_release = channelListFragment.getGridItemDecoration();
            if (gridItemDecoration$app_release != null) {
                try {
                    channelListFragment.getBinding$app_release().categoryRecyclerView.removeItemDecoration(gridItemDecoration$app_release);
                } catch (Exception unused) {
                }
                channelListFragment.setGridItemDecoration$app_release(null);
            }
            ItemTouchHelper itemTouchHelper$app_release = channelListFragment.getItemTouchHelper();
            if (itemTouchHelper$app_release != null) {
                itemTouchHelper$app_release.attachToRecyclerView(null);
            }
            channelListFragment.setGridMode$app_release(false);
            channelListFragment.getBinding$app_release().btnGridBack.setVisibility(8);
            channelListFragment.getBinding$app_release().categoryRecyclerView.requestLayout();
        }
        if (channelListFragment.isCategoryAdapterInitialized$app_release()) {
            CategoryAdapter categoryAdapter$app_release = channelListFragment.getCategoryAdapter$app_release();
            List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(favoriteChannels$app_release, 10));
            Iterator<T> it = favoriteChannels$app_release.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            categoryAdapter$app_release.submitPagedCategories(categories, CollectionsKt.toSet(arrayList));
        }
    }

    public static final int calculateBestSpanCount(ChannelListFragment channelListFragment, Context context, int i) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(context, "context");
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int i2 = (int) ((displayMetrics.widthPixels / displayMetrics.density) / i);
        if (i2 < 2) {
            return 2;
        }
        return i2;
    }

    public static final List<Category> groupChannelsByCategory(ChannelListFragment channelListFragment, List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channels, "channels");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : channels) {
            Channel channel = (Channel) obj;
            String category = channel.getCategory();
            if (category == null && (category = channel.getCountry()) == null) {
                category = "Diğer";
            }
            Object obj2 = linkedHashMap.get(category);
            if (obj2 == null) {
                obj2 = (List) new ArrayList();
                linkedHashMap.put(category, obj2);
            }
            ((List) obj2).add(obj);
        }
        List<String> list = CollectionsKt.toList(linkedHashMap.keySet());
        CategoryPreferenceManager prefsManager$app_release = channelListFragment.getPrefsManager$app_release();
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release == null) {
            providerId$app_release = "";
        }
        List<String> listSortCategories = prefsManager$app_release.sortCategories(list, providerId$app_release, "live_channel");
        ArrayList arrayList = new ArrayList();
        for (String str : listSortCategories) {
            List list2 = (List) linkedHashMap.get(str);
            Category category2 = list2 != null ? new Category(str, applySavedSortOrder(channelListFragment, list2, str)) : null;
            if (category2 != null) {
                arrayList.add(category2);
            }
        }
        return arrayList;
    }
}
