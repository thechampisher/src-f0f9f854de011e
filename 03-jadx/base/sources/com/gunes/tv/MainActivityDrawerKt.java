package com.gunes.tv;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.core.app.NotificationCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.material.navigation.NavigationBarView;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.reflect.TypeToken;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.StateFlow;
import org.mozilla.geckoview.GeckoView;

/* JADX INFO: compiled from: MainActivityDrawer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000f\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\f\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0001\u001a0\u0010\u0003\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u00072\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0007H\u0001\u001a\u001c\u0010\n\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0001\u001a\u001c\u0010\u000f\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0003\u001a\f\u0010\u0010\u001a\u00020\u0001*\u00020\u0002H\u0001\u001a\f\u0010\u0011\u001a\u00020\u0001*\u00020\u0002H\u0001\u001a\u001a\u0010\u0012\u001a\u00020\u0001*\u00020\u00022\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\f0\u0014H\u0001\u001a*\u0010\u0015\u001a\u00020\u0001*\u00020\u00022\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0010\b\u0002\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0019H\u0001\u001a*\u0010\u001a\u001a\u00020\u0001*\u00020\u00022\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0010\b\u0002\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0019H\u0001\u001a*\u0010\u001b\u001a\u00020\u0001*\u00020\u00022\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0010\b\u0002\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0019H\u0001\u001a\u001c\u0010\u001c\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\u001eH\u0001\u001a\u001e\u0010\u001f\u001a\u00020\u0001*\u00020\u00022\u0010\b\u0002\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0019H\u0007\u001a\u0014\u0010 \u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\fH\u0001\u001a\u0014\u0010!\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\"\u001a\u00020#H\u0001\u001a\u0014\u0010$\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\"\u001a\u00020#H\u0001\u001a\u0014\u0010%\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\"\u001a\u00020&H\u0001\u001a\u0014\u0010'\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\"\u001a\u00020&H\u0001\u001a\u0014\u0010(\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\"\u001a\u00020&H\u0001\u001a\u001c\u0010)\u001a\u00020\u0001*\u00020\u00022\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020-H\u0001\u001a\f\u0010.\u001a\u00020\u0001*\u00020\u0002H\u0007\u001a\n\u0010/\u001a\u00020\u0001*\u00020\u0002\u001a\n\u00100\u001a\u00020\u0001*\u00020\u0002\u001a\n\u00101\u001a\u00020\u001e*\u00020\u0002¨\u00062"}, d2 = {"setupDrawer", "", "Lcom/gunes/tv/MainActivity;", "requestDrawerPrimaryFocus", "rvContent", "Landroidx/recyclerview/widget/RecyclerView;", "btnFavorites", "Landroid/view/View;", "btnWatchlist", "btnDownloads", "showChannelContextMenu", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "pos", "", "removeFavoriteChannel", "enterFavoritesEditMode", "exitFavoritesEditMode", "saveFavoriteOrder", "ordered", "", "loadDrawerFavorites", "tvEmpty", "Landroid/widget/TextView;", "onLoaded", "Lkotlin/Function0;", "loadDrawerWatchlist", "loadDrawerDownloads", "handleDrawerFavoriteToggle", "isFavorite", "", "refreshDrawerContent", "playChannelFromDrawer", "openWatchlistItemFromDrawer", "item", "Lcom/gunes/tv/WatchlistItem;", "showRemoveFromWatchlistDialog", "playDownloadedMediaFromDrawer", "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;", "showDeleteDownloadedMediaDialog", "showDownloadedMediaOptionsDialog", "handleDrawerActiveDownloadClick", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", NotificationCompat.CATEGORY_STATUS, "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "openDrawerToDownloads", "openDrawer", "closeDrawer", "isDrawerOpen", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityDrawerKt {

    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[MainActivity.DrawerTab.values().length];
            try {
                iArr[MainActivity.DrawerTab.FAVORITES.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[MainActivity.DrawerTab.WATCHLIST.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[MainActivity.DrawerTab.DOWNLOADS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static final void setupDrawer(final MainActivity mainActivity) {
        final MainActivity mainActivity2;
        CharSequence text;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        View viewFindViewById = mainActivity.findViewById(R.id.drawer_panel_root);
        if (viewFindViewById == null) {
            return;
        }
        final Button button = (Button) viewFindViewById.findViewById(R.id.btn_drawer_favorites);
        final Button button2 = (Button) viewFindViewById.findViewById(R.id.btn_drawer_watchlist);
        Button button3 = (Button) viewFindViewById.findViewById(R.id.btn_drawer_downloads);
        final RecyclerView recyclerView = (RecyclerView) viewFindViewById.findViewById(R.id.rv_drawer_content);
        final TextView textView = (TextView) viewFindViewById.findViewById(R.id.tv_drawer_empty);
        mainActivity.setBtnDrawerEditDone$app_release((Button) viewFindViewById.findViewById(R.id.btn_drawer_edit_done));
        recyclerView.setLayoutManager(new GridLayoutManager(mainActivity, 2));
        mainActivity.setDrawerFavoriteAdapter$app_release(new DrawerFavoriteAdapter(new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$0(mainActivity, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityDrawerKt.setupDrawer$lambda$1(mainActivity, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function2() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityDrawerKt.setupDrawer$lambda$2(mainActivity, (Channel) obj, ((Integer) obj2).intValue());
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$3(mainActivity, (List) obj);
            }
        }));
        mainActivity.setDrawerWatchlistAdapter$app_release(new DrawerWatchlistAdapter(new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$4(mainActivity, (WatchlistItem) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$5(mainActivity, (WatchlistItem) obj);
            }
        }));
        mainActivity.setDrawerDownloadAdapter$app_release(new DrawerDownloadAdapter(new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$6(mainActivity, (VideoDownloadManager.DownloadedMediaItem) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$7(mainActivity, (VideoDownloadManager.DownloadedMediaItem) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityDrawerKt.setupDrawer$lambda$8(mainActivity, (VideoDownloadManager.DownloadedMediaItem) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityDrawerKt.setupDrawer$lambda$9(mainActivity, (String) obj, (VideoDownloadManager.DownloadStatus) obj2);
            }
        }));
        DrawerDownloadAdapter drawerDownloadAdapter = mainActivity.getDrawerDownloadAdapter();
        if (drawerDownloadAdapter != null) {
            drawerDownloadAdapter.updateActiveDownloads(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
        }
        String string = (button3 == null || (text = button3.getText()) == null) ? null : text.toString();
        if (string == null) {
            string = "";
        }
        String str = string;
        if (StringsKt.isBlank(str)) {
            str = "İndirilenler";
        }
        String str2 = str;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LifecycleCoroutineScope lifecycleScope = LifecycleOwnerKt.getLifecycleScope(mainActivity);
        AnonymousClass11 anonymousClass11 = new AnonymousClass11(mainActivity, button3, str2, textView, linkedHashSet, null);
        final Button button4 = button3;
        BuildersKt__Builders_commonKt.launch$default(lifecycleScope, null, null, anonymousClass11, 3, null);
        recyclerView.setAdapter(mainActivity.getDrawerFavoriteAdapter());
        mainActivity.setDrawerCurrentTab$app_release(MainActivity.DrawerTab.FAVORITES);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        new ItemTouchHelper(new ItemTouchHelper.Callback() { // from class: com.gunes.tv.MainActivityDrawerKt$setupDrawer$touchHelper$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public int getMovementFlags(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
                if (drawerFavoriteAdapter == null || !drawerFavoriteAdapter.getIsEditMode()) {
                    return 0;
                }
                return ItemTouchHelper.Callback.makeMovementFlags(15, 0);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSelectedChanged(RecyclerView.ViewHolder viewHolder, int actionState) {
                super.onSelectedChanged(viewHolder, actionState);
                if (actionState != 2 || viewHolder == null) {
                    return;
                }
                booleanRef.element = false;
                mainActivity.getDrawerLayout$app_release().requestDisallowInterceptTouchEvent(true);
                viewHolder.itemView.animate().scaleX(1.12f).scaleY(1.12f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(0.9f);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder from, RecyclerView.ViewHolder to) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(from, "from");
                Intrinsics.checkNotNullParameter(to, "to");
                booleanRef.element = true;
                DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
                if (drawerFavoriteAdapter != null) {
                    drawerFavoriteAdapter.onItemMoved(from.getBindingAdapterPosition(), to.getBindingAdapterPosition());
                }
                return true;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
                return drawerFavoriteAdapter != null && drawerFavoriteAdapter.getIsEditMode();
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder) {
                DrawerFavoriteAdapter drawerFavoriteAdapter;
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(recyclerView2, viewHolder);
                mainActivity.getDrawerLayout$app_release().requestDisallowInterceptTouchEvent(false);
                viewHolder.itemView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(1.0f);
                if (booleanRef.element && (drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter()) != null) {
                    drawerFavoriteAdapter.onDragComplete();
                }
                booleanRef.element = false;
            }
        }).attachToRecyclerView(recyclerView);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityDrawerKt.setupDrawer$lambda$11(mainActivity, recyclerView, button, button2, button4, textView, view);
            }
        });
        final Button button5 = button2;
        final Button button6 = button;
        button5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityDrawerKt.setupDrawer$lambda$12(mainActivity, recyclerView, button2, button, button4, textView, view);
            }
        });
        if (button4 != null) {
            mainActivity2 = mainActivity;
            View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivityDrawerKt.setupDrawer$lambda$13(mainActivity2, recyclerView, button4, button6, button5, textView, view);
                }
            };
            button4 = button4;
            button6 = button6;
            button5 = button5;
            button4.setOnClickListener(onClickListener);
        } else {
            mainActivity2 = mainActivity;
        }
        Button btnDrawerEditDone = mainActivity2.getBtnDrawerEditDone();
        if (btnDrawerEditDone != null) {
            btnDrawerEditDone.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivityDrawerKt.exitFavoritesEditMode(mainActivity2);
                }
            });
        }
        mainActivity2.getDrawerLayout$app_release().addDrawerListener(new AnonymousClass16(mainActivity2, recyclerView, button6, button5, button4));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$0(MainActivity mainActivity, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        playChannelFromDrawer(mainActivity, channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$1(MainActivity mainActivity, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        handleDrawerFavoriteToggle(mainActivity, channel, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$2(MainActivity mainActivity, Channel channel, int i) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        showChannelContextMenu(mainActivity, channel, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$3(MainActivity mainActivity, List ordered) {
        Intrinsics.checkNotNullParameter(ordered, "ordered");
        saveFavoriteOrder(mainActivity, ordered);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$4(MainActivity mainActivity, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        openWatchlistItemFromDrawer(mainActivity, item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$5(MainActivity mainActivity, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        showRemoveFromWatchlistDialog(mainActivity, item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$6(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        playDownloadedMediaFromDrawer(mainActivity, item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$7(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        showDeleteDownloadedMediaDialog(mainActivity, item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$8(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        showDownloadedMediaOptionsDialog(mainActivity, item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupDrawer$lambda$9(MainActivity mainActivity, String title, VideoDownloadManager.DownloadStatus status) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(status, "status");
        handleDrawerActiveDownloadClick(mainActivity, title, status);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$setupDrawer$11, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$setupDrawer$11", f = "MainActivityDrawer.kt", i = {}, l = {64}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass11 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $baseDownloadsLabel;
        final /* synthetic */ Button $btnDownloads;
        final /* synthetic */ Set<String> $seenCompletedTitles;
        final /* synthetic */ MainActivity $this_setupDrawer;
        final /* synthetic */ TextView $tvEmpty;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass11(MainActivity mainActivity, Button button, String str, TextView textView, Set<String> set, Continuation<? super AnonymousClass11> continuation) {
            super(2, continuation);
            this.$this_setupDrawer = mainActivity;
            this.$btnDownloads = button;
            this.$baseDownloadsLabel = str;
            this.$tvEmpty = textView;
            this.$seenCompletedTitles = set;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass11(this.$this_setupDrawer, this.$btnDownloads, this.$baseDownloadsLabel, this.$tvEmpty, this.$seenCompletedTitles, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass11) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StateFlow<Map<String, VideoDownloadManager.DownloadStatus>> downloadState = VideoDownloadManager.INSTANCE.getDownloadState();
                final MainActivity mainActivity = this.$this_setupDrawer;
                final Button button = this.$btnDownloads;
                final String str = this.$baseDownloadsLabel;
                final TextView textView = this.$tvEmpty;
                final Set<String> set = this.$seenCompletedTitles;
                this.label = 1;
                if (downloadState.collect(new FlowCollector() { // from class: com.gunes.tv.MainActivityDrawerKt.setupDrawer.11.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((Map<String, ? extends VideoDownloadManager.DownloadStatus>) obj2, (Continuation<? super Unit>) continuation);
                    }

                    /* JADX WARN: Code duplicated, block: B:46:0x00d9  */
                    public final Object emit(Map<String, ? extends VideoDownloadManager.DownloadStatus> map, Continuation<? super Unit> continuation) {
                        int i2;
                        boolean z;
                        DrawerDownloadAdapter drawerDownloadAdapter = mainActivity.getDrawerDownloadAdapter();
                        if (drawerDownloadAdapter != null) {
                            drawerDownloadAdapter.updateActiveDownloads(map);
                        }
                        Collection<? extends VideoDownloadManager.DownloadStatus> collectionValues = map.values();
                        if ((collectionValues instanceof Collection) && collectionValues.isEmpty()) {
                            i2 = 0;
                        } else {
                            i2 = 0;
                            for (VideoDownloadManager.DownloadStatus downloadStatus : collectionValues) {
                                if ((downloadStatus instanceof VideoDownloadManager.DownloadStatus.Downloading) || (downloadStatus instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
                                    i2++;
                                    if (i2 < 0) {
                                        CollectionsKt.throwCountOverflow();
                                    }
                                }
                            }
                        }
                        Button button2 = button;
                        if (button2 != null) {
                            button2.setText(i2 > 0 ? str + " (" + i2 + ")" : str);
                        }
                        Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet = map.entrySet();
                        Set<String> set2 = set;
                        ArrayList arrayList = new ArrayList();
                        for (T t : setEntrySet) {
                            Map.Entry entry = (Map.Entry) t;
                            if ((entry.getValue() instanceof VideoDownloadManager.DownloadStatus.Completed) && set2.add((String) entry.getKey())) {
                                arrayList.add(t);
                            }
                        }
                        if (!arrayList.isEmpty() && mainActivity.getDrawerCurrentTab() == MainActivity.DrawerTab.DOWNLOADS) {
                            MainActivityDrawerKt.loadDrawerDownloads$default(mainActivity, textView, null, 2, null);
                        } else if (mainActivity.getDrawerCurrentTab() == MainActivity.DrawerTab.DOWNLOADS) {
                            DrawerDownloadAdapter drawerDownloadAdapter2 = mainActivity.getDrawerDownloadAdapter();
                            if (drawerDownloadAdapter2 != null) {
                                z = drawerDownloadAdapter2.hasAnyItems();
                            }
                            textView.setVisibility(z ? 8 : 0);
                        }
                        return Unit.INSTANCE;
                    }
                }, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            throw new KotlinNothingValueException();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupDrawer$lambda$11(MainActivity mainActivity, RecyclerView recyclerView, Button button, Button button2, Button button3, TextView textView, View view) {
        if (mainActivity.getDrawerCurrentTab() != MainActivity.DrawerTab.FAVORITES) {
            DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
            if (drawerFavoriteAdapter != null && drawerFavoriteAdapter.getIsEditMode()) {
                exitFavoritesEditMode(mainActivity);
            }
            mainActivity.setDrawerCurrentTab$app_release(MainActivity.DrawerTab.FAVORITES);
            MainActivity mainActivity2 = mainActivity;
            recyclerView.setLayoutManager(new GridLayoutManager(mainActivity2, 2));
            recyclerView.setAdapter(mainActivity.getDrawerFavoriteAdapter());
            button.setBackgroundResource(R.drawable.drawer_tab_active);
            button.setTextColor(AppColors.INSTANCE.text(mainActivity2));
            button2.setBackgroundResource(R.drawable.drawer_tab_inactive);
            button2.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            if (button3 != null) {
                button3.setBackgroundResource(R.drawable.drawer_tab_inactive);
            }
            if (button3 != null) {
                button3.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            }
            loadDrawerFavorites$default(mainActivity, textView, null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupDrawer$lambda$12(MainActivity mainActivity, RecyclerView recyclerView, Button button, Button button2, Button button3, TextView textView, View view) {
        if (mainActivity.getDrawerCurrentTab() != MainActivity.DrawerTab.WATCHLIST) {
            DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
            if (drawerFavoriteAdapter != null && drawerFavoriteAdapter.getIsEditMode()) {
                exitFavoritesEditMode(mainActivity);
            }
            mainActivity.setDrawerCurrentTab$app_release(MainActivity.DrawerTab.WATCHLIST);
            MainActivity mainActivity2 = mainActivity;
            recyclerView.setLayoutManager(new LinearLayoutManager(mainActivity2));
            recyclerView.setAdapter(mainActivity.getDrawerWatchlistAdapter());
            button.setBackgroundResource(R.drawable.drawer_tab_active);
            button.setTextColor(AppColors.INSTANCE.text(mainActivity2));
            button2.setBackgroundResource(R.drawable.drawer_tab_inactive);
            button2.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            if (button3 != null) {
                button3.setBackgroundResource(R.drawable.drawer_tab_inactive);
            }
            if (button3 != null) {
                button3.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            }
            loadDrawerWatchlist$default(mainActivity, textView, null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupDrawer$lambda$13(MainActivity mainActivity, RecyclerView recyclerView, Button button, Button button2, Button button3, TextView textView, View view) {
        if (mainActivity.getDrawerCurrentTab() != MainActivity.DrawerTab.DOWNLOADS) {
            DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
            if (drawerFavoriteAdapter != null && drawerFavoriteAdapter.getIsEditMode()) {
                exitFavoritesEditMode(mainActivity);
            }
            mainActivity.setDrawerCurrentTab$app_release(MainActivity.DrawerTab.DOWNLOADS);
            MainActivity mainActivity2 = mainActivity;
            recyclerView.setLayoutManager(new LinearLayoutManager(mainActivity2));
            recyclerView.setAdapter(mainActivity.getDrawerDownloadAdapter());
            button.setBackgroundResource(R.drawable.drawer_tab_active);
            button.setTextColor(AppColors.INSTANCE.text(mainActivity2));
            button2.setBackgroundResource(R.drawable.drawer_tab_inactive);
            button2.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            button3.setBackgroundResource(R.drawable.drawer_tab_inactive);
            button3.setTextColor(AppColors.INSTANCE.textMuted(mainActivity2));
            loadDrawerDownloads$default(mainActivity, textView, null, 2, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$setupDrawer$16, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\b\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\f\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\r"}, d2 = {"com/gunes/tv/MainActivityDrawerKt$setupDrawer$16", "Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;", "onDrawerSlide", "", "drawerView", "Landroid/view/View;", "slideOffset", "", "onDrawerStateChanged", "newState", "", "onDrawerClosed", "onDrawerOpened", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass16 implements DrawerLayout.DrawerListener {
        final /* synthetic */ Button $btnDownloads;
        final /* synthetic */ Button $btnFavorites;
        final /* synthetic */ Button $btnWatchlist;
        final /* synthetic */ RecyclerView $rvContent;
        final /* synthetic */ MainActivity $this_setupDrawer;

        @Override // androidx.drawerlayout.widget.DrawerLayout.DrawerListener
        public void onDrawerSlide(View drawerView, float slideOffset) {
            Intrinsics.checkNotNullParameter(drawerView, "drawerView");
        }

        @Override // androidx.drawerlayout.widget.DrawerLayout.DrawerListener
        public void onDrawerStateChanged(int newState) {
        }

        AnonymousClass16(MainActivity mainActivity, RecyclerView recyclerView, Button button, Button button2, Button button3) {
            this.$this_setupDrawer = mainActivity;
            this.$rvContent = recyclerView;
            this.$btnFavorites = button;
            this.$btnWatchlist = button2;
            this.$btnDownloads = button3;
        }

        @Override // androidx.drawerlayout.widget.DrawerLayout.DrawerListener
        public void onDrawerClosed(View drawerView) {
            View view;
            Intrinsics.checkNotNullParameter(drawerView, "drawerView");
            DrawerFavoriteAdapter drawerFavoriteAdapter = this.$this_setupDrawer.getDrawerFavoriteAdapter();
            if (drawerFavoriteAdapter != null && drawerFavoriteAdapter.getIsEditMode()) {
                MainActivityDrawerKt.exitFavoritesEditMode(this.$this_setupDrawer);
            }
            final Fragment activeMainFragment$app_release = this.$this_setupDrawer.getActiveMainFragment$app_release();
            if (!(activeMainFragment$app_release instanceof WebBrowserFragment) || (view = ((WebBrowserFragment) activeMainFragment$app_release).getView()) == null) {
                return;
            }
            view.post(new Runnable() { // from class: com.gunes.tv.MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivityDrawerKt.AnonymousClass16.onDrawerClosed$lambda$0(activeMainFragment$app_release);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onDrawerClosed$lambda$0(Fragment fragment) {
            GeckoView activeWebView = ((WebBrowserFragment) fragment).getActiveWebView();
            if (activeWebView != null) {
                activeWebView.requestFocus();
            }
        }

        @Override // androidx.drawerlayout.widget.DrawerLayout.DrawerListener
        public void onDrawerOpened(View drawerView) {
            Intrinsics.checkNotNullParameter(drawerView, "drawerView");
            final MainActivity mainActivity = this.$this_setupDrawer;
            final RecyclerView recyclerView = this.$rvContent;
            final Button button = this.$btnFavorites;
            final Button button2 = this.$btnWatchlist;
            final Button button3 = this.$btnDownloads;
            MainActivityDrawerKt.refreshDrawerContent(mainActivity, new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$setupDrawer$16$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return MainActivityDrawerKt.AnonymousClass16.onDrawerOpened$lambda$1(mainActivity, recyclerView, button, button2, button3);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit onDrawerOpened$lambda$1(MainActivity mainActivity, RecyclerView recyclerView, Button button, Button button2, Button button3) {
            Intrinsics.checkNotNull(recyclerView);
            Intrinsics.checkNotNull(button);
            Intrinsics.checkNotNull(button2);
            MainActivityDrawerKt.requestDrawerPrimaryFocus(mainActivity, recyclerView, button, button2, button3);
            return Unit.INSTANCE;
        }
    }

    public static /* synthetic */ void requestDrawerPrimaryFocus$default(MainActivity mainActivity, RecyclerView recyclerView, View view, View view2, View view3, int i, Object obj) {
        if ((i & 8) != 0) {
            view3 = null;
        }
        requestDrawerPrimaryFocus(mainActivity, recyclerView, view, view2, view3);
    }

    public static final void requestDrawerPrimaryFocus(final MainActivity mainActivity, RecyclerView rvContent, final View btnFavorites, final View btnWatchlist, final View view) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(rvContent, "rvContent");
        Intrinsics.checkNotNullParameter(btnFavorites, "btnFavorites");
        Intrinsics.checkNotNullParameter(btnWatchlist, "btnWatchlist");
        if (mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611)) {
            btnFavorites.post(new Runnable() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda27
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivityDrawerKt.requestDrawerPrimaryFocus$lambda$0(mainActivity, btnFavorites, btnWatchlist, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestDrawerPrimaryFocus$lambda$0(MainActivity mainActivity, View view, View view2, View view3) {
        if (mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611)) {
            int i = WhenMappings.$EnumSwitchMapping$0[mainActivity.getDrawerCurrentTab().ordinal()];
            if (i == 1) {
                view.requestFocus();
                return;
            }
            if (i == 2) {
                view2.requestFocus();
            } else {
                if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                if (view3 != null) {
                    view = view3;
                }
                view.requestFocus();
            }
        }
    }

    public static final void showChannelContextMenu(final MainActivity mainActivity, final Channel channel, final int i) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        MainActivity mainActivity2 = mainActivity;
        AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity2).setTitle(channel.getName()).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = mainActivity.getResources().getDisplayMetrics().density;
        int i2 = (int) (24 * f);
        int i3 = (int) (8 * f);
        int i4 = (int) (4 * f);
        final LinearLayout linearLayout = new LinearLayout(mainActivity2);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i2, i3, i2, i3);
        linearLayout.addView(showChannelContextMenu$makeBtn(mainActivity, f, i4, alertDialogCreate, "❌ Favoriden Çıkar", new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityDrawerKt.showChannelContextMenu$lambda$2(mainActivity, channel, i);
            }
        }));
        linearLayout.addView(showChannelContextMenu$makeBtn(mainActivity, f, i4, alertDialogCreate, "✏️ Sıralamayı Düzenle", new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityDrawerKt.showChannelContextMenu$lambda$3(mainActivity);
            }
        }));
        String string = mainActivity.getString(R.string.channel_action_add_to_user_list);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        linearLayout.addView(showChannelContextMenu$makeBtn(mainActivity, f, i4, alertDialogCreate, string, new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityDrawerKt.showChannelContextMenu$lambda$4(mainActivity, channel);
            }
        }));
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda26
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                MainActivityDrawerKt.showChannelContextMenu$lambda$5(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    private static final Button showChannelContextMenu$makeBtn(MainActivity mainActivity, float f, int i, final AlertDialog alertDialog, String str, final Function0<Unit> function0) {
        MainActivity mainActivity2 = mainActivity;
        Button button = new Button(mainActivity2);
        button.setText(str);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(AppColors.INSTANCE.accentSoft(mainActivity2));
        gradientDrawable.setCornerRadius(8 * f);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_focused}, gradientDrawable);
        stateListDrawable.addState(new int[0], new ColorDrawable(0));
        button.setBackground(stateListDrawable);
        button.setTextColor(AppColors.INSTANCE.text(mainActivity2));
        button.setTextSize(15.0f);
        button.setGravity(NavigationBarView.ITEM_GRAVITY_START_CENTER);
        button.setFocusable(true);
        button.setFocusableInTouchMode(false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, i, 0, i);
        button.setLayoutParams(layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityDrawerKt.showChannelContextMenu$makeBtn$lambda$1$3(alertDialog, function0, view);
            }
        });
        return button;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showChannelContextMenu$makeBtn$lambda$1$3(AlertDialog alertDialog, Function0 function0, View view) {
        alertDialog.dismiss();
        function0.invoke();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelContextMenu$lambda$2(MainActivity mainActivity, Channel channel, int i) {
        removeFavoriteChannel(mainActivity, channel, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelContextMenu$lambda$3(MainActivity mainActivity) {
        enterFavoritesEditMode(mainActivity);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelContextMenu$lambda$4(MainActivity mainActivity, Channel channel) {
        ChannelActionMenuKt.openAddChannelToUserListEditor$default(mainActivity, channel, "tv", null, 4, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showChannelContextMenu$lambda$5(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    private static final void removeFavoriteChannel(MainActivity mainActivity, Channel channel, int i) {
        handleDrawerFavoriteToggle(mainActivity, channel, false);
        DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
        if (drawerFavoriteAdapter != null) {
            drawerFavoriteAdapter.removeAt(i);
        }
        TextView textView = (TextView) mainActivity.findViewById(R.id.tv_drawer_empty);
        DrawerFavoriteAdapter drawerFavoriteAdapter2 = mainActivity.getDrawerFavoriteAdapter();
        if (drawerFavoriteAdapter2 == null || drawerFavoriteAdapter2.getItemCount() != 0) {
            return;
        }
        if (textView != null) {
            textView.setVisibility(0);
        }
        if (textView != null) {
            textView.setText(mainActivity.getString(R.string.drawer_empty_favorites_message));
        }
    }

    public static final void enterFavoritesEditMode(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
        if (drawerFavoriteAdapter != null) {
            drawerFavoriteAdapter.setEditMode(true);
        }
        Button btnDrawerEditDone = mainActivity.getBtnDrawerEditDone();
        if (btnDrawerEditDone != null) {
            btnDrawerEditDone.setVisibility(0);
        }
        Button btnDrawerEditDone2 = mainActivity.getBtnDrawerEditDone();
        if (btnDrawerEditDone2 != null) {
            btnDrawerEditDone2.requestFocus();
        }
    }

    public static final void exitFavoritesEditMode(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
        if (drawerFavoriteAdapter != null) {
            drawerFavoriteAdapter.setEditMode(false);
        }
        Button btnDrawerEditDone = mainActivity.getBtnDrawerEditDone();
        if (btnDrawerEditDone != null) {
            btnDrawerEditDone.setVisibility(8);
        }
    }

    public static final void saveFavoriteOrder(MainActivity mainActivity, List<Channel> ordered) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(ordered, "ordered");
        mainActivity.getSharedPreferences("favorites", 0).edit().putString("global_tv_favorites", mainActivity.getGson().toJson(ordered)).apply();
        MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
    }

    public static /* synthetic */ void loadDrawerFavorites$default(MainActivity mainActivity, TextView textView, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            textView = null;
        }
        if ((i & 2) != 0) {
            function0 = null;
        }
        loadDrawerFavorites(mainActivity, textView, function0);
    }

    public static final void loadDrawerFavorites(MainActivity mainActivity, TextView textView, Function0<Unit> function0) {
        List<Channel> listEmptyList;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        String string = mainActivity.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
        if (string != null) {
            try {
                listEmptyList = (List) mainActivity.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityDrawerKt$loadDrawerFavorites$channels$type$1
                }.getType());
                if (listEmptyList == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
            } catch (Exception unused) {
                listEmptyList = CollectionsKt.emptyList();
            }
        } else {
            listEmptyList = CollectionsKt.emptyList();
        }
        DrawerFavoriteAdapter drawerFavoriteAdapter = mainActivity.getDrawerFavoriteAdapter();
        if (drawerFavoriteAdapter != null) {
            drawerFavoriteAdapter.submitList(listEmptyList);
        }
        if (textView == null) {
            View viewFindViewById = mainActivity.findViewById(R.id.tv_drawer_empty);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            textView = (TextView) viewFindViewById;
        }
        textView.setVisibility(listEmptyList.isEmpty() ? 0 : 8);
        textView.setText(mainActivity.getString(R.string.drawer_empty_favorites_message));
        if (function0 != null) {
            function0.invoke();
        }
    }

    public static /* synthetic */ void loadDrawerWatchlist$default(MainActivity mainActivity, TextView textView, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            textView = null;
        }
        if ((i & 2) != 0) {
            function0 = null;
        }
        loadDrawerWatchlist(mainActivity, textView, function0);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1", f = "MainActivityDrawer.kt", i = {1}, l = {362, 363}, m = "invokeSuspend", n = {FirebaseAnalytics.Param.ITEMS}, s = {"L$0"}, v = 1)
    static final class C06131 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function0<Unit> $onLoaded;
        final /* synthetic */ MainActivity $this_loadDrawerWatchlist;
        final /* synthetic */ TextView $tvEmpty;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06131(MainActivity mainActivity, TextView textView, Function0<Unit> function0, Continuation<? super C06131> continuation) {
            super(2, continuation);
            this.$this_loadDrawerWatchlist = mainActivity;
            this.$tvEmpty = textView;
            this.$onLoaded = function0;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06131(this.$this_loadDrawerWatchlist, this.$tvEmpty, this.$onLoaded, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06131) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x0061, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDrawerKt.C06131.C01471(r9.$this_loadDrawerWatchlist, r5, r9.$tvEmpty, r9.$onLoaded, null), r9) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r10) {
            /*
                r9 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r9.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L22
                if (r1 == r3) goto L1e
                if (r1 != r2) goto L16
                java.lang.Object r0 = r9.L$0
                java.util.List r0 = (java.util.List) r0
                kotlin.ResultKt.throwOnFailure(r10)
                goto L64
            L16:
                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r10.<init>(r0)
                throw r10
            L1e:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L3b
            L22:
                kotlin.ResultKt.throwOnFailure(r10)
                com.gunes.tv.MainActivity r10 = r9.$this_loadDrawerWatchlist
                com.gunes.tv.VodDatabase r10 = r10.getVodDatabase$app_release()
                com.gunes.tv.VodDao r10 = r10.vodDao()
                r1 = r9
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r9.label = r3
                java.lang.Object r10 = r10.getAllWatchlistItems(r1)
                if (r10 != r0) goto L3b
                goto L63
            L3b:
                r5 = r10
                java.util.List r5 = (java.util.List) r5
                kotlinx.coroutines.MainCoroutineDispatcher r10 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r10 = (kotlin.coroutines.CoroutineContext) r10
                com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1$1 r3 = new com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1$1
                com.gunes.tv.MainActivity r4 = r9.$this_loadDrawerWatchlist
                android.widget.TextView r6 = r9.$tvEmpty
                kotlin.jvm.functions.Function0<kotlin.Unit> r7 = r9.$onLoaded
                r8 = 0
                r3.<init>(r4, r5, r6, r7, r8)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r1 = r9
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                java.lang.Object r4 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r5)
                r9.L$0 = r4
                r9.label = r2
                java.lang.Object r10 = kotlinx.coroutines.BuildersKt.withContext(r10, r3, r1)
                if (r10 != r0) goto L64
            L63:
                return r0
            L64:
                kotlin.Unit r10 = kotlin.Unit.INSTANCE
                return r10
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityDrawerKt.C06131.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityDrawer.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$loadDrawerWatchlist$1$1", f = "MainActivityDrawer.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01471 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<WatchlistItem> $items;
            final /* synthetic */ Function0<Unit> $onLoaded;
            final /* synthetic */ MainActivity $this_loadDrawerWatchlist;
            final /* synthetic */ TextView $tvEmpty;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01471(MainActivity mainActivity, List<WatchlistItem> list, TextView textView, Function0<Unit> function0, Continuation<? super C01471> continuation) {
                super(2, continuation);
                this.$this_loadDrawerWatchlist = mainActivity;
                this.$items = list;
                this.$tvEmpty = textView;
                this.$onLoaded = function0;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01471(this.$this_loadDrawerWatchlist, this.$items, this.$tvEmpty, this.$onLoaded, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01471) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                DrawerWatchlistAdapter drawerWatchlistAdapter = this.$this_loadDrawerWatchlist.getDrawerWatchlistAdapter();
                if (drawerWatchlistAdapter != null) {
                    drawerWatchlistAdapter.submitList(this.$items);
                }
                TextView textView = this.$tvEmpty;
                if (textView == null) {
                    View viewFindViewById = this.$this_loadDrawerWatchlist.findViewById(R.id.tv_drawer_empty);
                    Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                    textView = (TextView) viewFindViewById;
                }
                textView.setVisibility(this.$items.isEmpty() ? 0 : 8);
                textView.setText(this.$this_loadDrawerWatchlist.getString(R.string.drawer_empty_watchlist_message));
                Function0<Unit> function0 = this.$onLoaded;
                if (function0 != null) {
                    function0.invoke();
                }
                return Unit.INSTANCE;
            }
        }
    }

    public static final void loadDrawerWatchlist(MainActivity mainActivity, TextView textView, Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06131(mainActivity, textView, function0, null), 2, null);
    }

    public static /* synthetic */ void loadDrawerDownloads$default(MainActivity mainActivity, TextView textView, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            textView = null;
        }
        if ((i & 2) != 0) {
            function0 = null;
        }
        loadDrawerDownloads(mainActivity, textView, function0);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$loadDrawerDownloads$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$loadDrawerDownloads$1", f = "MainActivityDrawer.kt", i = {0}, l = {380}, m = "invokeSuspend", n = {FirebaseAnalytics.Param.ITEMS}, s = {"L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function0<Unit> $onLoaded;
        final /* synthetic */ MainActivity $this_loadDrawerDownloads;
        final /* synthetic */ TextView $tvEmpty;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, TextView textView, Function0<Unit> function0, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_loadDrawerDownloads = mainActivity;
            this.$tvEmpty = textView;
            this.$onLoaded = function0;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_loadDrawerDownloads, this.$tvEmpty, this.$onLoaded, continuation);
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
                List<VideoDownloadManager.DownloadedMediaItem> allDownloadedItems = VideoDownloadManager.INSTANCE.getAllDownloadedItems(this.$this_loadDrawerDownloads);
                this.L$0 = SpillingKt.nullOutSpilledVariable(allDownloadedItems);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01461(this.$this_loadDrawerDownloads, allDownloadedItems, this.$tvEmpty, this.$onLoaded, null), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$loadDrawerDownloads$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityDrawer.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$loadDrawerDownloads$1$1", f = "MainActivityDrawer.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01461 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<VideoDownloadManager.DownloadedMediaItem> $items;
            final /* synthetic */ Function0<Unit> $onLoaded;
            final /* synthetic */ MainActivity $this_loadDrawerDownloads;
            final /* synthetic */ TextView $tvEmpty;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01461(MainActivity mainActivity, List<VideoDownloadManager.DownloadedMediaItem> list, TextView textView, Function0<Unit> function0, Continuation<? super C01461> continuation) {
                super(2, continuation);
                this.$this_loadDrawerDownloads = mainActivity;
                this.$items = list;
                this.$tvEmpty = textView;
                this.$onLoaded = function0;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01461(this.$this_loadDrawerDownloads, this.$items, this.$tvEmpty, this.$onLoaded, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01461) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                boolean zHasAnyItems;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                DrawerDownloadAdapter drawerDownloadAdapter = this.$this_loadDrawerDownloads.getDrawerDownloadAdapter();
                if (drawerDownloadAdapter != null) {
                    drawerDownloadAdapter.updateActiveDownloads(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
                }
                DrawerDownloadAdapter drawerDownloadAdapter2 = this.$this_loadDrawerDownloads.getDrawerDownloadAdapter();
                if (drawerDownloadAdapter2 != null) {
                    drawerDownloadAdapter2.submitList(this.$items);
                }
                TextView textView = this.$tvEmpty;
                if (textView == null) {
                    View viewFindViewById = this.$this_loadDrawerDownloads.findViewById(R.id.tv_drawer_empty);
                    Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                    textView = (TextView) viewFindViewById;
                }
                DrawerDownloadAdapter drawerDownloadAdapter3 = this.$this_loadDrawerDownloads.getDrawerDownloadAdapter();
                if (drawerDownloadAdapter3 != null) {
                    zHasAnyItems = drawerDownloadAdapter3.hasAnyItems();
                } else {
                    zHasAnyItems = !this.$items.isEmpty();
                }
                textView.setVisibility(zHasAnyItems ? 8 : 0);
                textView.setText(this.$this_loadDrawerDownloads.getString(R.string.drawer_empty_downloads_message));
                Function0<Unit> function0 = this.$onLoaded;
                if (function0 != null) {
                    function0.invoke();
                }
                return Unit.INSTANCE;
            }
        }
    }

    public static final void loadDrawerDownloads(MainActivity mainActivity, TextView textView, Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass1(mainActivity, textView, function0, null), 2, null);
    }

    public static final void handleDrawerFavoriteToggle(MainActivity mainActivity, final Channel channel, boolean z) {
        ArrayList arrayList;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        SharedPreferences sharedPreferences = mainActivity.getSharedPreferences("favorites", 0);
        String string = sharedPreferences.getString("global_tv_favorites", null);
        if (string != null) {
            try {
                List list = (List) mainActivity.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityDrawerKt$handleDrawerFavoriteToggle$favorites$type$1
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
        if (!z) {
            CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda19
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(MainActivityDrawerKt.handleDrawerFavoriteToggle$lambda$0(channel, (Channel) obj));
                }
            });
        } else {
            List list2 = arrayList;
            if ((list2 instanceof Collection) && list2.isEmpty()) {
                arrayList.add(0, channel);
            } else {
                Iterator it = list2.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                    }
                }
                arrayList.add(0, channel);
            }
        }
        sharedPreferences.edit().putString("global_tv_favorites", mainActivity.getGson().toJson(arrayList)).apply();
        MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean handleDrawerFavoriteToggle$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    public static /* synthetic */ void refreshDrawerContent$default(MainActivity mainActivity, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            function0 = null;
        }
        refreshDrawerContent(mainActivity, function0);
    }

    public static final void refreshDrawerContent(MainActivity mainActivity, Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        int i = WhenMappings.$EnumSwitchMapping$0[mainActivity.getDrawerCurrentTab().ordinal()];
        if (i == 1) {
            loadDrawerFavorites$default(mainActivity, null, function0, 1, null);
        } else if (i == 2) {
            loadDrawerWatchlist$default(mainActivity, null, function0, 1, null);
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            loadDrawerDownloads$default(mainActivity, null, function0, 1, null);
        }
    }

    public static final void playChannelFromDrawer(MainActivity mainActivity, Channel channel) {
        List listListOf;
        String youtube_channel_id;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        mainActivity.getDrawerLayout$app_release().closeDrawer(8388611);
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        HashMap map = new HashMap();
        String userAgent = channel.getUserAgent();
        if (userAgent != null) {
            map.put("User-Agent", userAgent);
        }
        String referrer = channel.getReferrer();
        if (referrer != null) {
            map.put(HttpHeaders.REFERER, referrer);
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            map.put(HttpHeaders.ORIGIN, origin);
        }
        String string = mainActivity.getSharedPreferences("favorites", 0).getString("global_tv_favorites", null);
        if (string != null) {
            try {
                listListOf = (List) mainActivity.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityDrawerKt$playChannelFromDrawer$favoriteChannels$1$type$1
                }.getType());
                if (listListOf == null) {
                    listListOf = CollectionsKt.listOf(channel);
                }
            } catch (Exception unused) {
                listListOf = CollectionsKt.listOf(channel);
            }
        } else {
            listListOf = CollectionsKt.listOf(channel);
        }
        ArrayList arrayList = new ArrayList(listListOf);
        Iterator it = arrayList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        PlayerViewModel.load$default(mainActivity.getPlayerViewModel$app_release(), new ChannelGenerator(arrayList, numValueOf != null ? numValueOf.intValue() : 0), map.isEmpty() ? null : map, false, null, 8, null);
        if (mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content) instanceof PlayerFragment) {
            mainActivity.getSupportFragmentManager().popBackStack();
        }
        mainActivity.getSupportFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    public static final void openWatchlistItemFromDrawer(MainActivity mainActivity, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(item, "item");
        mainActivity.getDrawerLayout$app_release().closeDrawer(8388611);
        mainActivity.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(item.getSourceId(), item.getStreamId())).addToBackStack(null).commit();
    }

    public static final void showRemoveFromWatchlistDialog(final MainActivity mainActivity, final WatchlistItem item) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(item, "item");
        new AlertDialog.Builder(mainActivity).setTitle(item.getName()).setMessage(R.string.dialog_watchlist_remove_confirm).setPositiveButton(R.string.common_remove, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda21
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityDrawerKt.showRemoveFromWatchlistDialog$lambda$0(mainActivity, item, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveFromWatchlistDialog$lambda$0(MainActivity mainActivity, WatchlistItem watchlistItem, DialogInterface dialogInterface, int i) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new MainActivityDrawerKt$showRemoveFromWatchlistDialog$1$1(mainActivity, watchlistItem, null), 2, null);
    }

    public static final void playDownloadedMediaFromDrawer(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem item) {
        MediaSourceType mediaSourceType;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(item, "item");
        mainActivity.getDrawerLayout$app_release().closeDrawer(8388611);
        MainActivity mainActivity2 = mainActivity;
        Uri uriFindLocalOfflineManifestUri = VideoDownloadManager.INSTANCE.findLocalOfflineManifestUri(mainActivity2, item.getTitle());
        Uri fileUri = uriFindLocalOfflineManifestUri == null ? item.getFileUri() : uriFindLocalOfflineManifestUri;
        if (uriFindLocalOfflineManifestUri != null) {
            mediaSourceType = MediaSourceType.HLS;
        } else {
            mediaSourceType = MediaSourceType.PROGRESSIVE;
        }
        MediaSourceType mediaSourceType2 = mediaSourceType;
        List<IframeVideoExtractor.ExtractedSubtitle> listFindDownloadedSubtitles = VideoDownloadManager.INSTANCE.findDownloadedSubtitles(mainActivity2, item.getTitle());
        if (mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content) instanceof PlayerFragment) {
            mainActivity.getSupportFragmentManager().popBackStack();
        }
        PlayerFragment.Companion companion = PlayerFragment.INSTANCE;
        String string = fileUri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        mainActivity.getSupportFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, companion.newInstanceForDirectMedia(string, item.getTitle(), (32468 & 4) != 0 ? null : null, (32468 & 8) != 0 ? CollectionsKt.emptyList() : listFindDownloadedSubtitles, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : item.getPosterUrl(), (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : mediaSourceType2, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : null)).addToBackStack(null).commit();
    }

    public static final void showDeleteDownloadedMediaDialog(final MainActivity mainActivity, final VideoDownloadManager.DownloadedMediaItem item) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(item, "item");
        new AlertDialog.Builder(mainActivity).setTitle(item.getTitle()).setMessage(mainActivity.getString(R.string.dialog_download_delete_message, new Object[]{item.getTitle(), item.getFileSizeFormatted()})).setPositiveButton(R.string.common_remove, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityDrawerKt.showDeleteDownloadedMediaDialog$lambda$0(mainActivity, item, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDeleteDownloadedMediaDialog$lambda$0(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, DialogInterface dialogInterface, int i) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1(mainActivity, downloadedMediaItem, null), 2, null);
    }

    public static final void showDownloadedMediaOptionsDialog(final MainActivity mainActivity, final VideoDownloadManager.DownloadedMediaItem item) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(item, "item");
        MainActivity mainActivity2 = mainActivity;
        AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity2).setTitle(item.getTitle()).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = mainActivity.getResources().getDisplayMetrics().density;
        int i = (int) (24 * f);
        int i2 = (int) (8 * f);
        int i3 = (int) (4 * f);
        final LinearLayout linearLayout = new LinearLayout(mainActivity2);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i, i2, i, i2);
        linearLayout.addView(showDownloadedMediaOptionsDialog$makeBtn(mainActivity, f, i3, alertDialogCreate, "▶️ " + mainActivity.getString(R.string.action_play), new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityDrawerKt.showDownloadedMediaOptionsDialog$lambda$2(mainActivity, item);
            }
        }));
        linearLayout.addView(showDownloadedMediaOptionsDialog$makeBtn(mainActivity, f, i3, alertDialogCreate, "🗑️ " + mainActivity.getString(R.string.action_delete_from_device) + " (" + item.getFileSizeFormatted() + ")", new Function0() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return MainActivityDrawerKt.showDownloadedMediaOptionsDialog$lambda$3(mainActivity, item);
            }
        }));
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                MainActivityDrawerKt.showDownloadedMediaOptionsDialog$lambda$4(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    private static final Button showDownloadedMediaOptionsDialog$makeBtn(MainActivity mainActivity, float f, int i, final AlertDialog alertDialog, String str, final Function0<Unit> function0) {
        MainActivity mainActivity2 = mainActivity;
        Button button = new Button(mainActivity2);
        button.setText(str);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(AppColors.INSTANCE.accentSoft(mainActivity2));
        gradientDrawable.setCornerRadius(8 * f);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_focused}, gradientDrawable);
        stateListDrawable.addState(new int[0], new ColorDrawable(0));
        button.setBackground(stateListDrawable);
        button.setTextColor(AppColors.INSTANCE.text(mainActivity2));
        button.setTextSize(15.0f);
        button.setGravity(NavigationBarView.ITEM_GRAVITY_START_CENTER);
        button.setFocusable(true);
        button.setFocusableInTouchMode(false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, i, 0, i);
        button.setLayoutParams(layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivityDrawerKt.showDownloadedMediaOptionsDialog$makeBtn$lambda$1$3(alertDialog, function0, view);
            }
        });
        return button;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDownloadedMediaOptionsDialog$makeBtn$lambda$1$3(AlertDialog alertDialog, Function0 function0, View view) {
        alertDialog.dismiss();
        function0.invoke();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showDownloadedMediaOptionsDialog$lambda$2(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem) {
        playDownloadedMediaFromDrawer(mainActivity, downloadedMediaItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showDownloadedMediaOptionsDialog$lambda$3(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem) {
        showDeleteDownloadedMediaDialog(mainActivity, downloadedMediaItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDownloadedMediaOptionsDialog$lambda$4(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    public static final void handleDrawerActiveDownloadClick(final MainActivity mainActivity, final String title, VideoDownloadManager.DownloadStatus status) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(status, "status");
        if (status instanceof VideoDownloadManager.DownloadStatus.Failed) {
            VideoDownloadManager.INSTANCE.updateStatus(title, VideoDownloadManager.DownloadStatus.Idle.INSTANCE);
            return;
        }
        new AlertDialog.Builder(mainActivity).setTitle("İndirmeyi İptal Et").setMessage("\"" + title + "\" indiriliyor. İndirme işlemini iptal etmek istiyor musunuz?").setPositiveButton("İptal Et", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda20
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityDrawerKt.handleDrawerActiveDownloadClick$lambda$0(mainActivity, title, dialogInterface, i);
            }
        }).setNegativeButton("Devam Et", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleDrawerActiveDownloadClick$lambda$0(MainActivity mainActivity, String str, DialogInterface dialogInterface, int i) {
        MainActivity mainActivity2 = mainActivity;
        VideoDownloadManager.INSTANCE.cancelDownload(mainActivity2, str);
        Toast.makeText(mainActivity2, "İndirme iptal edildi.", 0).show();
    }

    public static final void openDrawerToDownloads(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        View viewFindViewById = mainActivity.findViewById(R.id.drawer_panel_root);
        final Button button = viewFindViewById != null ? (Button) viewFindViewById.findViewById(R.id.btn_drawer_downloads) : null;
        openDrawer(mainActivity);
        if (button != null) {
            button.post(new Runnable() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda17
                @Override // java.lang.Runnable
                public final void run() {
                    button.performClick();
                }
            });
        }
    }

    public static final void openDrawer(final MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        View currentFocus = mainActivity.getCurrentFocus();
        if (currentFocus != null) {
            currentFocus.clearFocus();
        }
        Fragment activeMainFragment$app_release = mainActivity.getActiveMainFragment$app_release();
        if (activeMainFragment$app_release instanceof WebBrowserFragment) {
            WebBrowserFragment webBrowserFragment = (WebBrowserFragment) activeMainFragment$app_release;
            if (webBrowserFragment.getIsMouseModeActive()) {
                webBrowserFragment.toggleMouseMode$app_release(false);
            }
        }
        mainActivity.getDrawerLayout$app_release().openDrawer(8388611);
        final View viewFindViewById = mainActivity.findViewById(R.id.drawer_panel_root);
        if (viewFindViewById != null) {
            viewFindViewById.post(new Runnable() { // from class: com.gunes.tv.MainActivityDrawerKt$$ExternalSyntheticLambda16
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivityDrawerKt.openDrawer$lambda$0(viewFindViewById, mainActivity);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void openDrawer$lambda$0(View view, MainActivity mainActivity) {
        Button button = (Button) view.findViewById(R.id.btn_drawer_favorites);
        Button button2 = (Button) view.findViewById(R.id.btn_drawer_watchlist);
        Button button3 = (Button) view.findViewById(R.id.btn_drawer_downloads);
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.rv_drawer_content);
        if (recyclerView == null || button == null || button2 == null) {
            return;
        }
        requestDrawerPrimaryFocus(mainActivity, recyclerView, button, button2, button3);
    }

    public static final void closeDrawer(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        mainActivity.setDrawerOpenedByLongBack$app_release(false);
        mainActivity.getDrawerLayout$app_release().closeDrawer(8388611);
    }

    public static final boolean isDrawerOpen(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        return mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611);
    }
}
