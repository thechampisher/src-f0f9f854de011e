package com.gunes.tv;

import android.content.SharedPreferences;
import android.os.Parcelable;
import android.view.View;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.ItemCategoryBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.TypeIntrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ChannelListFragmentChannels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0010!\n\u0002\b\u0005\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u001a\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u001a\u000e\u0010\b\u001a\u0004\u0018\u00010\t*\u00020\u0002H\u0002\u001a\u001c\u0010\n\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u001a\u0014\u0010\f\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\f\u0010\r\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u000e\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\f\u0010\u000f\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0012\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00040\u0006*\u00020\u0002H\u0000\u001a\u0018\u0010\u0011\u001a\u00020\u0012*\u00020\u00022\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0000\u001a\f\u0010\u0015\u001a\u00020\u0012*\u00020\u0002H\u0000\u001a\f\u0010\u0016\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0017\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0018\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u001c\u0010\u0019\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u0012H\u0000\u001a\f\u0010\u001b\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u001c\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\u001a\u0010\u001d\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u001e\u001a\u00020\u0014H\u0000\u001a*\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00040 2\f\u0010!\u001a\b\u0012\u0004\u0012\u00020\u00040\u00062\f\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u00040\u0006H\u0000\u001a\u0014\u0010#\u001a\u00020\u0001*\u00020\u00022\u0006\u0010$\u001a\u00020\u0014H\u0000¨\u0006%"}, d2 = {"handleChannelLongClick", "", "Lcom/gunes/tv/ChannelListFragment;", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "managedUserListChannelActions", "", "Lcom/gunes/tv/ChannelActionMenuExtra;", "currentManagedUserM3uProvider", "Lcom/gunes/tv/Provider$M3u8;", "removeChannelFromManagedUserList", "provider", "startReordering", "stopReordering", "handleChannelClick", "setupCategoryAdapter", "loadFavoriteChannels", "isFavoriteCategorySelected", "", "categoryName", "", "persistVisibleGridOrder", "saveFavoriteChannels", "saveHorizontalScrollPositions", "restoreHorizontalScrollPositions", "toggleFavoriteChannel", "isFavorite", "updateFavoriteChannels", "saveRecentlyWatchedChannel", "isFavoriteCategoryName", "favoriteCategoryTitle", "orderFavoriteChannelsForProvider", "", "globalFavorites", "providerChannels", "findAndFocusChannel", "channelId", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragmentChannelsKt {
    public static final void handleChannelLongClick(final ChannelListFragment channelListFragment, final Channel channel) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (channelListFragment.getIsEditMode()) {
            return;
        }
        List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
        boolean z = false;
        if (!(favoriteChannels$app_release instanceof Collection) || !favoriteChannels$app_release.isEmpty()) {
            Iterator<T> it = favoriteChannels$app_release.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                    z = true;
                    break;
                }
            }
        }
        ChannelActionMenuKt.showLiveChannelActionMenu(channelListFragment, channel, "tv", channelListFragment.getProviderId(), z, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.handleChannelLongClick$lambda$1(channelListFragment, channel, ((Boolean) obj).booleanValue());
            }
        }, managedUserListChannelActions(channelListFragment, channel));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit handleChannelLongClick$lambda$1(ChannelListFragment channelListFragment, Channel channel, boolean z) {
        toggleFavoriteChannel(channelListFragment, channel, z);
        return Unit.INSTANCE;
    }

    private static final List<ChannelActionMenuExtra> managedUserListChannelActions(final ChannelListFragment channelListFragment, final Channel channel) {
        final Provider.M3u8 m3u8CurrentManagedUserM3uProvider = currentManagedUserM3uProvider(channelListFragment);
        if (m3u8CurrentManagedUserM3uProvider == null) {
            return CollectionsKt.emptyList();
        }
        String string = channelListFragment.getString(R.string.channel_action_remove_from_user_list);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return CollectionsKt.listOf(new ChannelActionMenuExtra(string, new Function0() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelListFragmentChannelsKt.managedUserListChannelActions$lambda$0(channelListFragment, m3u8CurrentManagedUserM3uProvider, channel);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit managedUserListChannelActions$lambda$0(ChannelListFragment channelListFragment, Provider.M3u8 m3u8, Channel channel) {
        removeChannelFromManagedUserList(channelListFragment, m3u8, channel);
        return Unit.INSTANCE;
    }

    private static final Provider.M3u8 currentManagedUserM3uProvider(ChannelListFragment channelListFragment) {
        String providerId$app_release;
        Object next;
        FragmentActivity activity = channelListFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (providerId$app_release = channelListFragment.getProviderId()) == null) {
            return null;
        }
        List<Provider> providers = mainActivity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.M3u8) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((Provider.M3u8) next).getId(), providerId$app_release));
        Provider.M3u8 m3u8 = (Provider.M3u8) next;
        if (m3u8 != null && UserM3uListManagerKt.isManagedUserM3uProvider(mainActivity, m3u8)) {
            return m3u8;
        }
        return null;
    }

    private static final void removeChannelFromManagedUserList(ChannelListFragment channelListFragment, Provider.M3u8 m3u8, Channel channel) {
        FragmentActivity activity = channelListFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        LifecycleOwner viewLifecycleOwner = channelListFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(mainActivity, m3u8, channel, channelListFragment, channelListFragment, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragmentChannels.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentChannelsKt$removeChannelFromManagedUserList$1", f = "ChannelListFragmentChannels.kt", i = {0}, l = {72}, m = "invokeSuspend", n = {"result"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ ChannelListFragment $fragment;
        final /* synthetic */ MainActivity $mainActivity;
        final /* synthetic */ Provider.M3u8 $provider;
        final /* synthetic */ ChannelListFragment $this_removeChannelFromManagedUserList;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, Provider.M3u8 m3u8, Channel channel, ChannelListFragment channelListFragment, ChannelListFragment channelListFragment2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$mainActivity = mainActivity;
            this.$provider = m3u8;
            this.$channel = channel;
            this.$this_removeChannelFromManagedUserList = channelListFragment;
            this.$fragment = channelListFragment2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$mainActivity, this.$provider, this.$channel, this.$this_removeChannelFromManagedUserList, this.$fragment, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                RemoveChannelFromManagedUserM3uListResult removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList = UserM3uListManagerKt.removeChannelFromManagedUserM3uList(this.$mainActivity, this.$provider.getId(), this.$channel);
                if (removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList != null && removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList.getRemoved()) {
                    Toast.makeText(this.$this_removeChannelFromManagedUserList.requireContext(), this.$this_removeChannelFromManagedUserList.getString(R.string.toast_channel_removed_from_user_list, this.$channel.getName(), removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList.getListName()), 0).show();
                    this.L$0 = SpillingKt.nullOutSpilledVariable(removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList);
                    this.label = 1;
                    if (MainActivityChannelFetchKt.invalidateLiveChannelCache(this.$mainActivity, this.$provider.getId(), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    Toast.makeText(this.$this_removeChannelFromManagedUserList.requireContext(), this.$this_removeChannelFromManagedUserList.getString(R.string.toast_channel_remove_from_user_list_failed, this.$provider.getName()), 0).show();
                }
                return Unit.INSTANCE;
            }
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            if (this.$fragment.isAdded() && Intrinsics.areEqual(this.$fragment.getProviderId(), this.$provider.getId())) {
                MainActivityChannelFetchKt.fetchChannels(this.$mainActivity, this.$provider);
            }
            return Unit.INSTANCE;
        }
    }

    public static final void startReordering(final ChannelListFragment channelListFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (channelListFragment.getIsReordering()) {
            return;
        }
        ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
        Intrinsics.checkNotNull(gridChannelAdapter$app_release);
        Iterator<Channel> it = gridChannelAdapter$app_release.getChannels$app_release().iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        channelListFragment.setReorderPosition$app_release(i);
        if (channelListFragment.getReorderPosition() != -1) {
            channelListFragment.setReordering$app_release(true);
            ChannelAdapter gridChannelAdapter$app_release2 = channelListFragment.getGridChannelAdapter();
            Intrinsics.checkNotNull(gridChannelAdapter$app_release2);
            gridChannelAdapter$app_release2.setDragPosition(channelListFragment.getReorderPosition());
            ChannelAdapter gridChannelAdapter$app_release3 = channelListFragment.getGridChannelAdapter();
            Intrinsics.checkNotNull(gridChannelAdapter$app_release3);
            gridChannelAdapter$app_release3.notifyItemChanged(channelListFragment.getReorderPosition());
            channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelListFragmentChannelsKt.startReordering$lambda$1(channelListFragment);
                }
            });
            if (channelListFragment.getIsEditMode()) {
                return;
            }
            Toast.makeText(channelListFragment.getContext(), channelListFragment.getString(R.string.toast_reorder_use_direction_keys), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startReordering$lambda$1(ChannelListFragment channelListFragment) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(channelListFragment.getReorderPosition())) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    public static final void stopReordering(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (!channelListFragment.getIsReordering() || channelListFragment.getGridChannelAdapter() == null) {
            return;
        }
        channelListFragment.setReordering$app_release(false);
        ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
        Intrinsics.checkNotNull(gridChannelAdapter$app_release);
        int dragPosition = gridChannelAdapter$app_release.getDragPosition();
        ChannelAdapter gridChannelAdapter$app_release2 = channelListFragment.getGridChannelAdapter();
        Intrinsics.checkNotNull(gridChannelAdapter$app_release2);
        gridChannelAdapter$app_release2.setDragPosition(-1);
        if (dragPosition != -1) {
            ChannelAdapter gridChannelAdapter$app_release3 = channelListFragment.getGridChannelAdapter();
            Intrinsics.checkNotNull(gridChannelAdapter$app_release3);
            gridChannelAdapter$app_release3.notifyItemChanged(dragPosition);
        }
        if (persistVisibleGridOrder(channelListFragment)) {
            Toast.makeText(channelListFragment.getContext(), channelListFragment.getString(R.string.toast_favorite_sort_updated), 0).show();
        }
    }

    public static final void handleChannelClick(ChannelListFragment channelListFragment, Channel channel) {
        Object next;
        List<Channel> allChannels$app_release;
        Object next2;
        String youtube_channel_id;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (channelListFragment.getIsReordering()) {
            stopReordering(channelListFragment);
            return;
        }
        if (channelListFragment.getIsEditMode()) {
            startReordering(channelListFragment, channel);
            return;
        }
        FragmentActivity activity = channelListFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        saveRecentlyWatchedChannel(channelListFragment, channel);
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        if (channelListFragment.getIsGridMode() && channelListFragment.getGridChannelAdapter() != null) {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            Intrinsics.checkNotNull(gridChannelAdapter$app_release);
            allChannels$app_release = gridChannelAdapter$app_release.getChannels$app_release();
        } else {
            Iterator<T> it = channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().iterator();
            loop1: while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                Category category = (Category) next;
                if (!Intrinsics.areEqual(category.getName(), channelListFragment.getString(R.string.category_favorite_channels))) {
                    List<Channel> channels = category.getChannels();
                    if (!(channels instanceof Collection) || !channels.isEmpty()) {
                        Iterator<T> it2 = channels.iterator();
                        while (it2.hasNext()) {
                            if (Intrinsics.areEqual(((Channel) it2.next()).getId(), channel.getId())) {
                                break loop1;
                            }
                        }
                    }
                }
            }
            Category category2 = (Category) next;
            if (category2 == null) {
                Iterator<T> it3 = channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().iterator();
                loop3: while (true) {
                    if (!it3.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it3.next();
                    List<Channel> channels2 = ((Category) next2).getChannels();
                    if (!(channels2 instanceof Collection) || !channels2.isEmpty()) {
                        Iterator<T> it4 = channels2.iterator();
                        while (it4.hasNext()) {
                            if (Intrinsics.areEqual(((Channel) it4.next()).getId(), channel.getId())) {
                                break loop3;
                            }
                        }
                    }
                }
                category2 = (Category) next2;
            }
            if (category2 == null || (allChannels$app_release = category2.getChannels()) == null) {
                allChannels$app_release = channelListFragment.getAllChannels$app_release();
            }
        }
        Iterator<Channel> it5 = allChannels$app_release.iterator();
        int i = 0;
        while (true) {
            if (!it5.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it5.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        channelListFragment.getPlayerViewModel$app_release().load(new ChannelGenerator(new ArrayList(allChannels$app_release), numValueOf != null ? numValueOf.intValue() : 0), channelListFragment.getCustomHeaders$app_release(), false, channelListFragment.getProviderId());
        channelListFragment.getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(channelListFragment).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    public static final void setupCategoryAdapter(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.setCategoryAdapter$app_release(new CategoryAdapter(new ArrayList(), channelListFragment.getCategoryScrollStates$app_release(), new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$0(channelListFragment, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$1(channelListFragment, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$2(channelListFragment, (Channel) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$3(channelListFragment, channelListFragment, (String) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$4(channelListFragment, channelListFragment, (String) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$5(channelListFragment, (Channel) obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$0(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        handleChannelClick(channelListFragment, ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$1(ChannelListFragment channelListFragment, Channel ch, boolean z) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        toggleFavoriteChannel(channelListFragment, ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$2(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        handleChannelLongClick(channelListFragment, ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$3(ChannelListFragment channelListFragment, final ChannelListFragment channelListFragment2, final String catName) {
        Intrinsics.checkNotNullParameter(catName, "catName");
        final Function0 function0 = new Function0() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$3$0(channelListFragment2, catName);
            }
        };
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release != null && channelListFragment.getPrefsManager$app_release().isHidden(catName, providerId$app_release, "live_channel")) {
            HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(channelListFragment2, new Function0() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$3$1(channelListFragment2, catName, function0);
                }
            });
        } else {
            function0.invoke();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$3$0(ChannelListFragment channelListFragment, String str) {
        channelListFragment.setSelectedCategory$app_release(str);
        channelListFragment.getBinding$app_release().btnCategoryFilter.setText(str);
        ChannelListFragmentMenuKt.filterChannels(channelListFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$3$1(ChannelListFragment channelListFragment, String str, Function0 function0) {
        channelListFragment.setAuthorizedHiddenCategoryName$app_release(str);
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$4(ChannelListFragment channelListFragment, final ChannelListFragment channelListFragment2, final String categoryName) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(channelListFragment, new Function0() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelListFragmentChannelsKt.setupCategoryAdapter$lambda$4$0(channelListFragment2, categoryName);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$4$0(ChannelListFragment channelListFragment, String str) {
        String string;
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release == null) {
            return Unit.INSTANCE;
        }
        if (channelListFragment.getPrefsManager$app_release().toggleHidden(str, providerId$app_release, "live_channel")) {
            string = channelListFragment.getString(R.string.toast_category_hidden_format, str);
        } else {
            string = channelListFragment.getString(R.string.toast_category_shown_format, str);
        }
        Intrinsics.checkNotNull(string);
        Toast.makeText(channelListFragment.requireContext(), string, 0).show();
        channelListFragment.getCategoryAdapter$app_release().updateHiddenCategories(channelListFragment.getPrefsManager$app_release().getHiddenCategories(providerId$app_release, "live_channel"), str, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$5(ChannelListFragment channelListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        ChannelListFragmentPreviewKt.setupLivePreview(channelListFragment, ch, 350L);
        return Unit.INSTANCE;
    }

    public static final List<Channel> loadFavoriteChannels(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        String string = channelListFragment.requireContext().getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
        ArrayList arrayList = new ArrayList();
        if (string != null) {
            try {
                List list = (List) channelListFragment.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$loadFavoriteChannels$type$1
                }.getType());
                if (list != null) {
                    arrayList.addAll(list);
                }
            } catch (Exception unused) {
            }
        }
        channelListFragment.setFavoriteChannels$app_release(arrayList);
        return channelListFragment.getFavoriteChannels$app_release();
    }

    public static /* synthetic */ boolean isFavoriteCategorySelected$default(ChannelListFragment channelListFragment, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = channelListFragment.getSelectedCategory();
        }
        return isFavoriteCategorySelected(channelListFragment, str);
    }

    public static final boolean isFavoriteCategorySelected(ChannelListFragment channelListFragment, String str) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        String string = channelListFragment.getString(R.string.category_favorite_channels);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return isFavoriteCategoryName(str, string);
    }

    public static final boolean persistVisibleGridOrder(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (!channelListFragment.getIsGridMode() || channelListFragment.getGridChannelAdapter() == null || channelListFragment.getSelectedCategory() == null) {
            return false;
        }
        ChannelListFragmentMenuKt.saveCurrentSortOrder(channelListFragment);
        if (!isFavoriteCategorySelected$default(channelListFragment, null, 1, null)) {
            return false;
        }
        channelListFragment.getFavoriteChannels$app_release().clear();
        List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
        ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
        Intrinsics.checkNotNull(gridChannelAdapter$app_release);
        favoriteChannels$app_release.addAll(gridChannelAdapter$app_release.getChannels$app_release());
        saveFavoriteChannels(channelListFragment);
        return true;
    }

    public static final void saveFavoriteChannels(ChannelListFragment channelListFragment) {
        ArrayList arrayList;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        SharedPreferences sharedPreferences = channelListFragment.requireContext().getSharedPreferences("favorites", 0);
        String string = sharedPreferences.getString("global_tv_favorites", null);
        if (string != null) {
            try {
                List list = (List) channelListFragment.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$saveFavoriteChannels$globalList$type$1
                }.getType());
                if (list == null || (arrayList = CollectionsKt.toMutableList((Collection) list)) == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        List<Channel> allChannels$app_release = channelListFragment.getAllChannels$app_release();
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(allChannels$app_release, 10));
        Iterator<T> it = allChannels$app_release.iterator();
        while (it.hasNext()) {
            arrayList2.add(((Channel) it.next()).getId());
        }
        final Set set = CollectionsKt.toSet(arrayList2);
        CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(ChannelListFragmentChannelsKt.saveFavoriteChannels$lambda$1(set, (Channel) obj));
            }
        });
        arrayList.addAll(0, channelListFragment.getFavoriteChannels$app_release());
        sharedPreferences.edit().putString("global_tv_favorites", channelListFragment.getGson().toJson(arrayList)).apply();
        FragmentActivity activity = channelListFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveFavoriteChannels$lambda$1(Set set, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return set.contains(it.getId());
    }

    public static final void saveHorizontalScrollPositions(ChannelListFragment channelListFragment) {
        RecyclerView.LayoutManager layoutManager;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (channelListFragment.getIsGridMode() || channelListFragment.get_binding() == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager2 = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager2 instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager2 : null;
        if (linearLayoutManager == null) {
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1 || iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
            return;
        }
        while (true) {
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
            CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (categoryViewHolder != null) {
                RecyclerView recyclerView = (RecyclerView) categoryViewHolder.itemView.findViewById(R.id.channel_recycler_view);
                Parcelable parcelableOnSaveInstanceState = (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null) ? null : layoutManager.onSaveInstanceState();
                if (iFindFirstVisibleItemPosition >= 0 && iFindFirstVisibleItemPosition < channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().size()) {
                    channelListFragment.getCategoryScrollStates$app_release().put(channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().get(iFindFirstVisibleItemPosition).getName(), parcelableOnSaveInstanceState);
                }
            }
            if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                return;
            } else {
                iFindFirstVisibleItemPosition++;
            }
        }
    }

    public static final void restoreHorizontalScrollPositions(final ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        if (channelListFragment.getIsGridMode() || channelListFragment.get_binding() == null) {
            return;
        }
        channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragmentChannelsKt.restoreHorizontalScrollPositions$lambda$0(channelListFragment);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restoreHorizontalScrollPositions$lambda$0(ChannelListFragment channelListFragment) {
        ItemCategoryBinding binding;
        RecyclerView recyclerView;
        RecyclerView.LayoutManager layoutManager;
        RecyclerView.LayoutManager layoutManager2 = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager2 instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager2 : null;
        if (linearLayoutManager == null) {
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1 || iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
            return;
        }
        while (true) {
            if (iFindFirstVisibleItemPosition >= 0 && iFindFirstVisibleItemPosition < channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().size()) {
                Parcelable parcelable = channelListFragment.getCategoryScrollStates$app_release().get(channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().get(iFindFirstVisibleItemPosition).getName());
                if (parcelable != null) {
                    RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
                    CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
                    if (categoryViewHolder != null && (binding = categoryViewHolder.getBinding()) != null && (recyclerView = binding.channelRecyclerView) != null && (layoutManager = recyclerView.getLayoutManager()) != null) {
                        layoutManager.onRestoreInstanceState(parcelable);
                    }
                }
            }
            if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                return;
            } else {
                iFindFirstVisibleItemPosition++;
            }
        }
    }

    public static final void toggleFavoriteChannel(ChannelListFragment channelListFragment, Channel channel, boolean z) {
        RecyclerView.LayoutManager layoutManager;
        List<Channel> listEmptyList;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        RecyclerView.LayoutManager layoutManager2 = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        Parcelable parcelableOnSaveInstanceState = layoutManager2 != null ? layoutManager2.onSaveInstanceState() : null;
        if (!channelListFragment.getIsGridMode()) {
            saveHorizontalScrollPositions(channelListFragment);
        }
        Iterator<Channel> it = channelListFragment.getFavoriteChannels$app_release().iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        if (z && i == -1) {
            channelListFragment.getFavoriteChannels$app_release().add(0, channel);
        } else if (!z && i != -1) {
            channelListFragment.getFavoriteChannels$app_release().remove(i);
        }
        saveFavoriteChannels(channelListFragment);
        List<Channel> favoriteChannels$app_release = channelListFragment.getFavoriteChannels$app_release();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(favoriteChannels$app_release, 10));
        Iterator<T> it2 = favoriteChannels$app_release.iterator();
        while (it2.hasNext()) {
            arrayList.add(((Channel) it2.next()).getId());
        }
        Set<String> set = CollectionsKt.toSet(arrayList);
        if (channelListFragment.getIsGridMode() && channelListFragment.getGridChannelAdapter() != null) {
            ChannelAdapter gridChannelAdapter$app_release = channelListFragment.getGridChannelAdapter();
            if (gridChannelAdapter$app_release != null) {
                ChannelAdapter gridChannelAdapter$app_release2 = channelListFragment.getGridChannelAdapter();
                if (gridChannelAdapter$app_release2 == null || (listEmptyList = gridChannelAdapter$app_release2.getChannels$app_release()) == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
                gridChannelAdapter$app_release.updateChannels(listEmptyList, set);
            }
            if (isFavoriteCategorySelected$default(channelListFragment, null, 1, null)) {
                ChannelListFragmentMenuKt.filterChannels(channelListFragment);
            }
        } else if (!channelListFragment.getIsGridMode() && channelListFragment.isCategoryAdapterInitialized$app_release()) {
            channelListFragment.getCategoryAdapter$app_release().updateFavoriteIds(set);
            channelListFragment.getCategoryAdapter$app_release().updateFavoritesCategory(channelListFragment.getFavoriteChannels$app_release());
        }
        if (parcelableOnSaveInstanceState != null && (layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager()) != null) {
            layoutManager.onRestoreInstanceState(parcelableOnSaveInstanceState);
        }
        if (channelListFragment.getIsGridMode()) {
            return;
        }
        restoreHorizontalScrollPositions(channelListFragment);
    }

    public static final void updateFavoriteChannels(ChannelListFragment channelListFragment) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        channelListFragment.setFavoriteChannels$app_release(orderFavoriteChannelsForProvider(loadFavoriteChannels(channelListFragment), channelListFragment.getAllChannels$app_release()));
    }

    public static final void saveRecentlyWatchedChannel(ChannelListFragment channelListFragment, final Channel channel) {
        ArrayList arrayList;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        String category = channel.getCategory();
        if (category == null && (category = channel.getCountry()) == null) {
            category = "Diğer";
        }
        CategoryPreferenceManager prefsManager$app_release = channelListFragment.getPrefsManager$app_release();
        String providerId$app_release = channelListFragment.getProviderId();
        if (providerId$app_release == null) {
            providerId$app_release = "";
        }
        if (prefsManager$app_release.isHidden(category, providerId$app_release, "live_channel")) {
            return;
        }
        SharedPreferences sharedPreferences = channelListFragment.requireContext().getSharedPreferences("recently_watched", 0);
        String string = sharedPreferences.getString(channelListFragment.getRECENTLY_WATCHED_KEY(), null);
        if (string != null) {
            try {
                arrayList = (List) channelListFragment.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$saveRecentlyWatchedChannel$currentChannels$1
                }.getType());
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        List listAsMutableList = TypeIntrinsics.asMutableList(arrayList);
        CollectionsKt.removeAll(listAsMutableList, new Function1() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(ChannelListFragmentChannelsKt.saveRecentlyWatchedChannel$lambda$0(channel, (Channel) obj));
            }
        });
        listAsMutableList.add(0, channel);
        sharedPreferences.edit().putString(channelListFragment.getRECENTLY_WATCHED_KEY(), channelListFragment.getGson().toJson(CollectionsKt.take(listAsMutableList, channelListFragment.getMAX_RECENT_CHANNELS()))).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveRecentlyWatchedChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    public static final boolean isFavoriteCategoryName(String str, String favoriteCategoryTitle) {
        Intrinsics.checkNotNullParameter(favoriteCategoryTitle, "favoriteCategoryTitle");
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return false;
        }
        return Intrinsics.areEqual(str, favoriteCategoryTitle) || Intrinsics.areEqual(str, "Favori Kanallar") || Intrinsics.areEqual(str, "Favoriler") || Intrinsics.areEqual(str, "Favorite Channels");
    }

    public static final List<Channel> orderFavoriteChannelsForProvider(List<Channel> globalFavorites, List<Channel> providerChannels) {
        Intrinsics.checkNotNullParameter(globalFavorites, "globalFavorites");
        Intrinsics.checkNotNullParameter(providerChannels, "providerChannels");
        if (globalFavorites.isEmpty() || providerChannels.isEmpty()) {
            return new ArrayList();
        }
        List<Channel> list = providerChannels;
        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(list, 10)), 16));
        for (Object obj : list) {
            linkedHashMap.put(((Channel) obj).getId(), obj);
        }
        ArrayList arrayList = new ArrayList(globalFavorites.size());
        HashSet hashSet = new HashSet(globalFavorites.size());
        Iterator<T> it = globalFavorites.iterator();
        while (it.hasNext()) {
            Channel channel = (Channel) linkedHashMap.get(((Channel) it.next()).getId());
            if (channel != null && hashSet.add(channel.getId())) {
                arrayList.add(channel);
            }
        }
        return arrayList;
    }

    public static final void findAndFocusChannel(final ChannelListFragment channelListFragment, final String channelId) {
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        if (channelListFragment.get_binding() == null || !channelListFragment.isAdded()) {
            return;
        }
        final int i = 0;
        if (channelListFragment.getIsGridMode() && channelListFragment.getGridChannelAdapter() != null) {
            List<Channel> allChannels$app_release = channelListFragment.getAllChannels$app_release();
            ArrayList arrayList = new ArrayList();
            for (Object obj : allChannels$app_release) {
                Channel channel = (Channel) obj;
                String category = channel.getCategory();
                if (category == null && (category = channel.getCountry()) == null) {
                    category = "Diğer";
                }
                if (Intrinsics.areEqual(category, channelListFragment.getSelectedCategory())) {
                    arrayList.add(obj);
                }
            }
            Iterator it = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$findAndFocusChannel$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
                }
            }).iterator();
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                } else if (Intrinsics.areEqual(((Channel) it.next()).getId(), channelId)) {
                    break;
                } else {
                    i++;
                }
            }
            if (i != -1) {
                channelListFragment.getBinding$app_release().categoryRecyclerView.scrollToPosition(i);
                channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        ChannelListFragmentChannelsKt.findAndFocusChannel$lambda$3(channelListFragment, i);
                    }
                });
                return;
            }
            return;
        }
        if (channelListFragment.getIsGridMode() || !channelListFragment.isCategoryAdapterInitialized$app_release()) {
            return;
        }
        Iterator<Category> it2 = channelListFragment.getCategoryAdapter$app_release().getCategories$app_release().iterator();
        loop2: while (true) {
            if (!it2.hasNext()) {
                i = -1;
                break;
            }
            List<Channel> channels = it2.next().getChannels();
            if (!(channels instanceof Collection) || !channels.isEmpty()) {
                Iterator<T> it3 = channels.iterator();
                while (it3.hasNext()) {
                    if (Intrinsics.areEqual(((Channel) it3.next()).getId(), channelId)) {
                        break loop2;
                    }
                }
            }
            i++;
        }
        if (i != -1) {
            channelListFragment.getBinding$app_release().categoryRecyclerView.scrollToPosition(i);
            channelListFragment.getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragmentChannelsKt$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelListFragmentChannelsKt.findAndFocusChannel$lambda$5(channelListFragment, i, channelId);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void findAndFocusChannel$lambda$3(ChannelListFragment channelListFragment, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void findAndFocusChannel$lambda$5(ChannelListFragment channelListFragment, int i, String str) {
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(i);
        CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
        if (categoryViewHolder == null || categoryViewHolder.focusChannel(str)) {
            return;
        }
        categoryViewHolder.getBinding().tvCategoryName.requestFocus();
    }
}
