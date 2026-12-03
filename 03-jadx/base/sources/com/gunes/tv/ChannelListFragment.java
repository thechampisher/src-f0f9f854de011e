package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.work.PeriodicWorkRequest;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: ChannelListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000ð\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0012\b\u0007\u0018\u0000 â\u00012\u00020\u00012\u00020\u0002:\u0004á\u0001â\u0001B\u0007¢\u0006\u0004\b\u0003\u0010\u0004J\u000f\u0010½\u0001\u001a\u00020[H\u0000¢\u0006\u0003\b¾\u0001J\u0013\u0010¿\u0001\u001a\u00030À\u00012\u0007\u0010Á\u0001\u001a\u00020[H\u0016J\u0016\u0010Â\u0001\u001a\u00030À\u00012\n\u0010Ã\u0001\u001a\u0005\u0018\u00010Ä\u0001H\u0016J\u0014\u0010Å\u0001\u001a\u00030À\u00012\b\u0010Æ\u0001\u001a\u00030Ä\u0001H\u0016J,\u0010Ç\u0001\u001a\u00030È\u00012\b\u0010É\u0001\u001a\u00030Ê\u00012\n\u0010Ë\u0001\u001a\u0005\u0018\u00010Ì\u00012\n\u0010Ã\u0001\u001a\u0005\u0018\u00010Ä\u0001H\u0016J \u0010Í\u0001\u001a\u00030À\u00012\b\u0010Î\u0001\u001a\u00030È\u00012\n\u0010Ã\u0001\u001a\u0005\u0018\u00010Ä\u0001H\u0017J\u0014\u0010Ï\u0001\u001a\u00030À\u00012\b\u0010Ð\u0001\u001a\u00030Ñ\u0001H\u0016J\t\u0010Ò\u0001\u001a\u00020[H\u0002J\n\u0010Ó\u0001\u001a\u00030À\u0001H\u0016J\n\u0010Ô\u0001\u001a\u00030À\u0001H\u0016J\n\u0010Õ\u0001\u001a\u00030À\u0001H\u0016J\u0013\u0010Ö\u0001\u001a\u00030À\u00012\u0007\u0010×\u0001\u001a\u00020&H\u0016J\u0013\u0010Ø\u0001\u001a\u00030À\u00012\u0007\u0010Ù\u0001\u001a\u00020[H\u0016J\u0014\u0010Ú\u0001\u001a\u00030À\u00012\b\u0010}\u001a\u0004\u0018\u00010&H\u0016J\u0013\u0010Û\u0001\u001a\u00030À\u00012\u0007\u0010Ü\u0001\u001a\u00020&H\u0016J\n\u0010Ý\u0001\u001a\u00030À\u0001H\u0003JB\u0010Þ\u0001\u001a\u00030À\u00012\r\u0010ß\u0001\u001a\b\u0012\u0004\u0012\u00020-0,2'\u0010à\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u00010Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u0001`HH\u0017R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u00068@X\u0080\u0004¢\u0006\u0006\u001a\u0004\b\f\u0010\bR\u001a\u0010\r\u001a\u00020\u000eX\u0080.¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u001c\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001b\u0010\u001c\"\u0004\b\u001d\u0010\u001eR\u001c\u0010\u001f\u001a\u0004\u0018\u00010 X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R\u001c\u0010%\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R \u0010+\u001a\b\u0012\u0004\u0012\u00020-0,X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b.\u0010/\"\u0004\b0\u00101R \u00102\u001a\b\u0012\u0004\u0012\u00020-03X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b4\u0010/\"\u0004\b5\u00101R\u0014\u00106\u001a\u000207X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b8\u00109R\u001b\u0010:\u001a\u00020;8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b>\u0010?\u001a\u0004\b<\u0010=R\u001b\u0010@\u001a\u00020A8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\bD\u0010?\u001a\u0004\bB\u0010CR4\u0010E\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010G0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010G`HX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\bI\u0010JR\u001c\u0010K\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bL\u0010(\"\u0004\bM\u0010*R \u0010N\u001a\b\u0012\u0004\u0012\u00020&0,X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bO\u0010/\"\u0004\bP\u00101R\u001c\u0010Q\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bR\u0010(\"\u0004\bS\u0010*R\u001c\u0010T\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bU\u0010(\"\u0004\bV\u0010*R \u0010W\u001a\b\u0012\u0004\u0012\u00020&0,X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bX\u0010/\"\u0004\bY\u00101R\u001a\u0010Z\u001a\u00020[X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\\\u0010]\"\u0004\b^\u0010_R\u001a\u0010`\u001a\u00020[X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\ba\u0010]\"\u0004\bb\u0010_R\u001a\u0010c\u001a\u00020[X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bd\u0010]\"\u0004\be\u0010_R\u001a\u0010f\u001a\u00020gX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bh\u0010i\"\u0004\bj\u0010kR\u001a\u0010l\u001a\u00020[X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bm\u0010]\"\u0004\bn\u0010_R\u0014\u0010o\u001a\u00020&X\u0080D¢\u0006\b\n\u0000\u001a\u0004\bp\u0010(R\u0014\u0010q\u001a\u00020gX\u0080D¢\u0006\b\n\u0000\u001a\u0004\br\u0010iR:\u0010s\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u00010Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u0001`HX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bt\u0010J\"\u0004\bu\u0010vR\u001c\u0010w\u001a\u0004\u0018\u00010xX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\by\u0010z\"\u0004\b{\u0010|R\u001c\u0010}\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b~\u0010(\"\u0004\b\u007f\u0010*R\u001d\u0010\u0080\u0001\u001a\u00020[X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0081\u0001\u0010]\"\u0005\b\u0082\u0001\u0010_R\"\u0010\u0083\u0001\u001a\u0005\u0018\u00010\u0084\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u0085\u0001\u0010\u0086\u0001\"\u0006\b\u0087\u0001\u0010\u0088\u0001R\"\u0010\u0089\u0001\u001a\u0005\u0018\u00010\u008a\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u008b\u0001\u0010\u008c\u0001\"\u0006\b\u008d\u0001\u0010\u008e\u0001R \u0010\u008f\u0001\u001a\u00030\u0090\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u0091\u0001\u0010\u0092\u0001\"\u0006\b\u0093\u0001\u0010\u0094\u0001R\u0018\u0010\u0095\u0001\u001a\u00030\u0090\u0001X\u0080\u0004¢\u0006\n\n\u0000\u001a\u0006\b\u0096\u0001\u0010\u0092\u0001R\u0018\u0010\u0097\u0001\u001a\u00030\u0090\u0001X\u0080\u0004¢\u0006\n\n\u0000\u001a\u0006\b\u0098\u0001\u0010\u0092\u0001R2\u0010\u0099\u0001\u001a\u001e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0Fj\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&`HX\u0080\u0004¢\u0006\t\n\u0000\u001a\u0005\b\u009a\u0001\u0010JR\"\u0010\u009b\u0001\u001a\u0005\u0018\u00010\u009c\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b\u009d\u0001\u0010\u009e\u0001\"\u0006\b\u009f\u0001\u0010 \u0001R2\u0010¡\u0001\u001a\u001e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0Fj\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&`HX\u0080\u0004¢\u0006\t\n\u0000\u001a\u0005\b¢\u0001\u0010JR6\u0010£\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&`HX\u0080\u0004¢\u0006\t\n\u0000\u001a\u0005\b¤\u0001\u0010JR6\u0010¥\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&`HX\u0080\u0004¢\u0006\t\n\u0000\u001a\u0005\b¦\u0001\u0010JR\u001f\u0010§\u0001\u001a\u0004\u0018\u00010&X\u0080\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b¨\u0001\u0010(\"\u0005\b©\u0001\u0010*R\"\u0010ª\u0001\u001a\u0005\u0018\u00010«\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b¬\u0001\u0010\u00ad\u0001\"\u0006\b®\u0001\u0010¯\u0001R!\u0010°\u0001\u001a\u0004\u0018\u00010-X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b±\u0001\u0010²\u0001\"\u0006\b³\u0001\u0010´\u0001R\"\u0010µ\u0001\u001a\u0005\u0018\u00010\u0084\u0001X\u0080\u000e¢\u0006\u0012\n\u0000\u001a\u0006\b¶\u0001\u0010\u0086\u0001\"\u0006\b·\u0001\u0010\u0088\u0001R \u0010¸\u0001\u001a\u00030¹\u00018@X\u0080\u0084\u0002¢\u0006\u000f\n\u0005\b¼\u0001\u0010?\u001a\u0006\bº\u0001\u0010»\u0001¨\u0006ã\u0001"}, d2 = {"Lcom/gunes/tv/ChannelListFragment;", "Landroidx/fragment/app/Fragment;", "Lcom/gunes/tv/IListFragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "get_binding$app_release", "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "set_binding$app_release", "(Lcom/gunes/tv/databinding/FragmentChannelListBinding;)V", "binding", "getBinding$app_release", "categoryAdapter", "Lcom/gunes/tv/CategoryAdapter;", "getCategoryAdapter$app_release", "()Lcom/gunes/tv/CategoryAdapter;", "setCategoryAdapter$app_release", "(Lcom/gunes/tv/CategoryAdapter;)V", "gridChannelAdapter", "Lcom/gunes/tv/ChannelAdapter;", "getGridChannelAdapter$app_release", "()Lcom/gunes/tv/ChannelAdapter;", "setGridChannelAdapter$app_release", "(Lcom/gunes/tv/ChannelAdapter;)V", "gridItemDecoration", "Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;", "getGridItemDecoration$app_release", "()Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;", "setGridItemDecoration$app_release", "(Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;)V", "itemTouchHelper", "Landroidx/recyclerview/widget/ItemTouchHelper;", "getItemTouchHelper$app_release", "()Landroidx/recyclerview/widget/ItemTouchHelper;", "setItemTouchHelper$app_release", "(Landroidx/recyclerview/widget/ItemTouchHelper;)V", "providerId", "", "getProviderId$app_release", "()Ljava/lang/String;", "setProviderId$app_release", "(Ljava/lang/String;)V", "allChannels", "", "Lcom/gunes/tv/Channel;", "getAllChannels$app_release", "()Ljava/util/List;", "setAllChannels$app_release", "(Ljava/util/List;)V", "favoriteChannels", "", "getFavoriteChannels$app_release", "setFavoriteChannels$app_release", "gson", "Lcom/google/gson/Gson;", "getGson$app_release", "()Lcom/google/gson/Gson;", "prefsManager", "Lcom/gunes/tv/CategoryPreferenceManager;", "getPrefsManager$app_release", "()Lcom/gunes/tv/CategoryPreferenceManager;", "prefsManager$delegate", "Lkotlin/Lazy;", "sortPrefs", "Landroid/content/SharedPreferences;", "getSortPrefs$app_release", "()Landroid/content/SharedPreferences;", "sortPrefs$delegate", "categoryScrollStates", "Ljava/util/HashMap;", "Landroid/os/Parcelable;", "Lkotlin/collections/HashMap;", "getCategoryScrollStates$app_release", "()Ljava/util/HashMap;", "selectedCountry", "getSelectedCountry$app_release", "setSelectedCountry$app_release", "allCountries", "getAllCountries$app_release", "setAllCountries$app_release", "selectedCategory", "getSelectedCategory$app_release", "setSelectedCategory$app_release", "authorizedHiddenCategoryName", "getAuthorizedHiddenCategoryName$app_release", "setAuthorizedHiddenCategoryName$app_release", "allCategories", "getAllCategories$app_release", "setAllCategories$app_release", "isGridMode", "", "isGridMode$app_release", "()Z", "setGridMode$app_release", "(Z)V", "isEditMode", "isEditMode$app_release", "setEditMode$app_release", "isReordering", "isReordering$app_release", "setReordering$app_release", "reorderPosition", "", "getReorderPosition$app_release", "()I", "setReorderPosition$app_release", "(I)V", "isMenuVisible", "isMenuVisible$app_release", "setMenuVisible$app_release", "RECENTLY_WATCHED_KEY", "getRECENTLY_WATCHED_KEY$app_release", "MAX_RECENT_CHANNELS", "getMAX_RECENT_CHANNELS$app_release", "customHeaders", "getCustomHeaders$app_release", "setCustomHeaders$app_release", "(Ljava/util/HashMap;)V", "categoryListLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getCategoryListLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "setCategoryListLongPressHandler$app_release", "(Lcom/gunes/tv/RemoteLongPressHandler;)V", "epgUrl", "getEpgUrl$app_release", "setEpgUrl$app_release", "isEpgLoading", "isEpgLoading$app_release", "setEpgLoading$app_release", "epgRefreshJob", "Lkotlinx/coroutines/Job;", "getEpgRefreshJob$app_release", "()Lkotlinx/coroutines/Job;", "setEpgRefreshJob$app_release", "(Lkotlinx/coroutines/Job;)V", "epgCache", "Lcom/gunes/tv/EpgCache;", "getEpgCache$app_release", "()Lcom/gunes/tv/EpgCache;", "setEpgCache$app_release", "(Lcom/gunes/tv/EpgCache;)V", "lastEpgNetworkFetchAt", "", "getLastEpgNetworkFetchAt$app_release", "()J", "setLastEpgNetworkFetchAt$app_release", "(J)V", "epgCacheTtlMs", "getEpgCacheTtlMs$app_release", "epgMinNetworkIntervalMs", "getEpgMinNetworkIntervalMs$app_release", "normalizedChannelNames", "getNormalizedChannelNames$app_release", "lastEpgResult", "Lcom/gunes/tv/EpgParser$EpgResult;", "getLastEpgResult$app_release", "()Lcom/gunes/tv/EpgParser$EpgResult;", "setLastEpgResult$app_release", "(Lcom/gunes/tv/EpgParser$EpgResult;)V", "epgStringPool", "getEpgStringPool$app_release", "channelEpgCache", "getChannelEpgCache$app_release", "channelEpgFullCache", "getChannelEpgFullCache$app_release", "pendingEpgRefreshReason", "getPendingEpgRefreshReason$app_release", "setPendingEpgRefreshReason$app_release", "previewPlayer", "Landroidx/media3/exoplayer/ExoPlayer;", "getPreviewPlayer$app_release", "()Landroidx/media3/exoplayer/ExoPlayer;", "setPreviewPlayer$app_release", "(Landroidx/media3/exoplayer/ExoPlayer;)V", "currentPreviewChannel", "getCurrentPreviewChannel$app_release", "()Lcom/gunes/tv/Channel;", "setCurrentPreviewChannel$app_release", "(Lcom/gunes/tv/Channel;)V", "previewJob", "getPreviewJob$app_release", "setPreviewJob$app_release", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel$app_release", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "isCategoryAdapterInitialized", "isCategoryAdapterInitialized$app_release", "onHiddenChanged", "", "hidden", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "moveFocusToBottomNavIfAtListEnd", "onPause", "onDestroyView", "showLoading", "showError", "message", "showRefreshIndicator", "show", "updateEpgUrl", "triggerEpgRefreshIfPossible", "reason", "loadChannels", "updateChannels", "channels", "headers", "GridSpacingItemDecoration", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragment extends Fragment implements IListFragment {
    private static final String ARG_PROVIDER_ID = "provider_id";
    private FragmentChannelListBinding _binding;
    private String authorizedHiddenCategoryName;
    public CategoryAdapter categoryAdapter;
    private RemoteLongPressHandler categoryListLongPressHandler;
    private Channel currentPreviewChannel;
    private HashMap<String, String> customHeaders;
    private EpgCache epgCache;
    private Job epgRefreshJob;
    private String epgUrl;
    private ChannelAdapter gridChannelAdapter;
    private GridSpacingItemDecoration gridItemDecoration;
    private boolean isEditMode;
    private boolean isEpgLoading;
    private boolean isGridMode;
    private boolean isReordering;
    private ItemTouchHelper itemTouchHelper;
    private long lastEpgNetworkFetchAt;
    private EpgParser.EpgResult lastEpgResult;
    private String pendingEpgRefreshReason;
    private Job previewJob;
    private ExoPlayer previewPlayer;
    private String providerId;
    private String selectedCategory;
    private String selectedCountry;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private List<Channel> allChannels = CollectionsKt.emptyList();
    private List<Channel> favoriteChannels = new ArrayList();
    private final Gson gson = new Gson();

    /* JADX INFO: renamed from: prefsManager$delegate, reason: from kotlin metadata */
    private final Lazy prefsManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelListFragment.prefsManager_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: sortPrefs$delegate, reason: from kotlin metadata */
    private final Lazy sortPrefs = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda5
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelListFragment.sortPrefs_delegate$lambda$0(this.f$0);
        }
    });
    private final HashMap<String, Parcelable> categoryScrollStates = new HashMap<>();
    private List<String> allCountries = CollectionsKt.emptyList();
    private List<String> allCategories = CollectionsKt.emptyList();
    private int reorderPosition = -1;
    private boolean isMenuVisible = true;
    private final String RECENTLY_WATCHED_KEY = "recently_watched_channels";
    private final int MAX_RECENT_CHANNELS = 20;
    private final long epgCacheTtlMs = PeriodicWorkRequest.MIN_PERIODIC_INTERVAL_MILLIS;
    private final long epgMinNetworkIntervalMs = 60000;
    private final HashMap<String, String> normalizedChannelNames = new HashMap<>();
    private final HashMap<String, String> epgStringPool = new HashMap<>(256);
    private final HashMap<String, String> channelEpgCache = new HashMap<>(512);
    private final HashMap<String, String> channelEpgFullCache = new HashMap<>(512);

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda6
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelListFragment.playerViewModel_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: get_binding$app_release, reason: from getter */
    public final FragmentChannelListBinding get_binding() {
        return this._binding;
    }

    public final void set_binding$app_release(FragmentChannelListBinding fragmentChannelListBinding) {
        this._binding = fragmentChannelListBinding;
    }

    public final FragmentChannelListBinding getBinding$app_release() {
        FragmentChannelListBinding fragmentChannelListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentChannelListBinding);
        return fragmentChannelListBinding;
    }

    public final CategoryAdapter getCategoryAdapter$app_release() {
        CategoryAdapter categoryAdapter = this.categoryAdapter;
        if (categoryAdapter != null) {
            return categoryAdapter;
        }
        Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
        return null;
    }

    public final void setCategoryAdapter$app_release(CategoryAdapter categoryAdapter) {
        Intrinsics.checkNotNullParameter(categoryAdapter, "<set-?>");
        this.categoryAdapter = categoryAdapter;
    }

    /* JADX INFO: renamed from: getGridChannelAdapter$app_release, reason: from getter */
    public final ChannelAdapter getGridChannelAdapter() {
        return this.gridChannelAdapter;
    }

    public final void setGridChannelAdapter$app_release(ChannelAdapter channelAdapter) {
        this.gridChannelAdapter = channelAdapter;
    }

    /* JADX INFO: renamed from: getGridItemDecoration$app_release, reason: from getter */
    public final GridSpacingItemDecoration getGridItemDecoration() {
        return this.gridItemDecoration;
    }

    public final void setGridItemDecoration$app_release(GridSpacingItemDecoration gridSpacingItemDecoration) {
        this.gridItemDecoration = gridSpacingItemDecoration;
    }

    /* JADX INFO: renamed from: getItemTouchHelper$app_release, reason: from getter */
    public final ItemTouchHelper getItemTouchHelper() {
        return this.itemTouchHelper;
    }

    public final void setItemTouchHelper$app_release(ItemTouchHelper itemTouchHelper) {
        this.itemTouchHelper = itemTouchHelper;
    }

    /* JADX INFO: renamed from: getProviderId$app_release, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    public final void setProviderId$app_release(String str) {
        this.providerId = str;
    }

    public final List<Channel> getAllChannels$app_release() {
        return this.allChannels;
    }

    public final void setAllChannels$app_release(List<Channel> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.allChannels = list;
    }

    public final List<Channel> getFavoriteChannels$app_release() {
        return this.favoriteChannels;
    }

    public final void setFavoriteChannels$app_release(List<Channel> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.favoriteChannels = list;
    }

    /* JADX INFO: renamed from: getGson$app_release, reason: from getter */
    public final Gson getGson() {
        return this.gson;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CategoryPreferenceManager prefsManager_delegate$lambda$0(ChannelListFragment channelListFragment) {
        Context contextRequireContext = channelListFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new CategoryPreferenceManager(contextRequireContext);
    }

    public final CategoryPreferenceManager getPrefsManager$app_release() {
        return (CategoryPreferenceManager) this.prefsManager.getValue();
    }

    public final SharedPreferences getSortPrefs$app_release() {
        Object value = this.sortPrefs.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (SharedPreferences) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SharedPreferences sortPrefs_delegate$lambda$0(ChannelListFragment channelListFragment) {
        return channelListFragment.requireContext().getSharedPreferences("channel_sort_prefs", 0);
    }

    public final HashMap<String, Parcelable> getCategoryScrollStates$app_release() {
        return this.categoryScrollStates;
    }

    /* JADX INFO: renamed from: getSelectedCountry$app_release, reason: from getter */
    public final String getSelectedCountry() {
        return this.selectedCountry;
    }

    public final void setSelectedCountry$app_release(String str) {
        this.selectedCountry = str;
    }

    public final List<String> getAllCountries$app_release() {
        return this.allCountries;
    }

    public final void setAllCountries$app_release(List<String> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.allCountries = list;
    }

    /* JADX INFO: renamed from: getSelectedCategory$app_release, reason: from getter */
    public final String getSelectedCategory() {
        return this.selectedCategory;
    }

    public final void setSelectedCategory$app_release(String str) {
        this.selectedCategory = str;
    }

    /* JADX INFO: renamed from: getAuthorizedHiddenCategoryName$app_release, reason: from getter */
    public final String getAuthorizedHiddenCategoryName() {
        return this.authorizedHiddenCategoryName;
    }

    public final void setAuthorizedHiddenCategoryName$app_release(String str) {
        this.authorizedHiddenCategoryName = str;
    }

    public final List<String> getAllCategories$app_release() {
        return this.allCategories;
    }

    public final void setAllCategories$app_release(List<String> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.allCategories = list;
    }

    /* JADX INFO: renamed from: isGridMode$app_release, reason: from getter */
    public final boolean getIsGridMode() {
        return this.isGridMode;
    }

    public final void setGridMode$app_release(boolean z) {
        this.isGridMode = z;
    }

    /* JADX INFO: renamed from: isEditMode$app_release, reason: from getter */
    public final boolean getIsEditMode() {
        return this.isEditMode;
    }

    public final void setEditMode$app_release(boolean z) {
        this.isEditMode = z;
    }

    /* JADX INFO: renamed from: isReordering$app_release, reason: from getter */
    public final boolean getIsReordering() {
        return this.isReordering;
    }

    public final void setReordering$app_release(boolean z) {
        this.isReordering = z;
    }

    /* JADX INFO: renamed from: getReorderPosition$app_release, reason: from getter */
    public final int getReorderPosition() {
        return this.reorderPosition;
    }

    public final void setReorderPosition$app_release(int i) {
        this.reorderPosition = i;
    }

    /* JADX INFO: renamed from: isMenuVisible$app_release, reason: from getter */
    public final boolean getIsMenuVisible() {
        return this.isMenuVisible;
    }

    public final void setMenuVisible$app_release(boolean z) {
        this.isMenuVisible = z;
    }

    /* JADX INFO: renamed from: getRECENTLY_WATCHED_KEY$app_release, reason: from getter */
    public final String getRECENTLY_WATCHED_KEY() {
        return this.RECENTLY_WATCHED_KEY;
    }

    /* JADX INFO: renamed from: getMAX_RECENT_CHANNELS$app_release, reason: from getter */
    public final int getMAX_RECENT_CHANNELS() {
        return this.MAX_RECENT_CHANNELS;
    }

    public final HashMap<String, String> getCustomHeaders$app_release() {
        return this.customHeaders;
    }

    public final void setCustomHeaders$app_release(HashMap<String, String> map) {
        this.customHeaders = map;
    }

    /* JADX INFO: renamed from: getCategoryListLongPressHandler$app_release, reason: from getter */
    public final RemoteLongPressHandler getCategoryListLongPressHandler() {
        return this.categoryListLongPressHandler;
    }

    public final void setCategoryListLongPressHandler$app_release(RemoteLongPressHandler remoteLongPressHandler) {
        this.categoryListLongPressHandler = remoteLongPressHandler;
    }

    /* JADX INFO: renamed from: getEpgUrl$app_release, reason: from getter */
    public final String getEpgUrl() {
        return this.epgUrl;
    }

    public final void setEpgUrl$app_release(String str) {
        this.epgUrl = str;
    }

    /* JADX INFO: renamed from: isEpgLoading$app_release, reason: from getter */
    public final boolean getIsEpgLoading() {
        return this.isEpgLoading;
    }

    public final void setEpgLoading$app_release(boolean z) {
        this.isEpgLoading = z;
    }

    /* JADX INFO: renamed from: getEpgRefreshJob$app_release, reason: from getter */
    public final Job getEpgRefreshJob() {
        return this.epgRefreshJob;
    }

    public final void setEpgRefreshJob$app_release(Job job) {
        this.epgRefreshJob = job;
    }

    /* JADX INFO: renamed from: getEpgCache$app_release, reason: from getter */
    public final EpgCache getEpgCache() {
        return this.epgCache;
    }

    public final void setEpgCache$app_release(EpgCache epgCache) {
        this.epgCache = epgCache;
    }

    /* JADX INFO: renamed from: getLastEpgNetworkFetchAt$app_release, reason: from getter */
    public final long getLastEpgNetworkFetchAt() {
        return this.lastEpgNetworkFetchAt;
    }

    public final void setLastEpgNetworkFetchAt$app_release(long j) {
        this.lastEpgNetworkFetchAt = j;
    }

    /* JADX INFO: renamed from: getEpgCacheTtlMs$app_release, reason: from getter */
    public final long getEpgCacheTtlMs() {
        return this.epgCacheTtlMs;
    }

    /* JADX INFO: renamed from: getEpgMinNetworkIntervalMs$app_release, reason: from getter */
    public final long getEpgMinNetworkIntervalMs() {
        return this.epgMinNetworkIntervalMs;
    }

    public final HashMap<String, String> getNormalizedChannelNames$app_release() {
        return this.normalizedChannelNames;
    }

    /* JADX INFO: renamed from: getLastEpgResult$app_release, reason: from getter */
    public final EpgParser.EpgResult getLastEpgResult() {
        return this.lastEpgResult;
    }

    public final void setLastEpgResult$app_release(EpgParser.EpgResult epgResult) {
        this.lastEpgResult = epgResult;
    }

    public final HashMap<String, String> getEpgStringPool$app_release() {
        return this.epgStringPool;
    }

    public final HashMap<String, String> getChannelEpgCache$app_release() {
        return this.channelEpgCache;
    }

    public final HashMap<String, String> getChannelEpgFullCache$app_release() {
        return this.channelEpgFullCache;
    }

    /* JADX INFO: renamed from: getPendingEpgRefreshReason$app_release, reason: from getter */
    public final String getPendingEpgRefreshReason() {
        return this.pendingEpgRefreshReason;
    }

    public final void setPendingEpgRefreshReason$app_release(String str) {
        this.pendingEpgRefreshReason = str;
    }

    /* JADX INFO: renamed from: getPreviewPlayer$app_release, reason: from getter */
    public final ExoPlayer getPreviewPlayer() {
        return this.previewPlayer;
    }

    public final void setPreviewPlayer$app_release(ExoPlayer exoPlayer) {
        this.previewPlayer = exoPlayer;
    }

    /* JADX INFO: renamed from: getCurrentPreviewChannel$app_release, reason: from getter */
    public final Channel getCurrentPreviewChannel() {
        return this.currentPreviewChannel;
    }

    public final void setCurrentPreviewChannel$app_release(Channel channel) {
        this.currentPreviewChannel = channel;
    }

    /* JADX INFO: renamed from: getPreviewJob$app_release, reason: from getter */
    public final Job getPreviewJob() {
        return this.previewJob;
    }

    public final void setPreviewJob$app_release(Job job) {
        this.previewJob = job;
    }

    public final PlayerViewModel getPlayerViewModel$app_release() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlayerViewModel playerViewModel_delegate$lambda$0(ChannelListFragment channelListFragment) {
        FragmentActivity activity = channelListFragment.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.gunes.tv.MainActivity");
        return ((MainActivity) activity).getPlayerViewModel$app_release();
    }

    public final boolean isCategoryAdapterInitialized$app_release() {
        return this.categoryAdapter != null;
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean hidden) {
        ChannelListFragment channelListFragment;
        View view;
        View view2;
        super.onHiddenChanged(hidden);
        if (hidden) {
            ChannelListFragmentPreviewKt.stopLivePreview(this);
            return;
        }
        Channel channelFindInitialPreviewChannel = this.currentPreviewChannel;
        if (channelFindInitialPreviewChannel == null) {
            channelFindInitialPreviewChannel = ChannelListFragmentPreviewKt.findInitialPreviewChannel(this);
        }
        Channel channel = channelFindInitialPreviewChannel;
        if (channel != null) {
            channelListFragment = this;
            ChannelListFragmentPreviewKt.setupLivePreview$default(channelListFragment, channel, 0L, 2, null);
        } else {
            channelListFragment = this;
        }
        Log.d("ChannelListFragment", "Fragment gösterildi, odak kontrol ediliyor.");
        if ((!channelListFragment.channelEpgCache.isEmpty() || !channelListFragment.channelEpgFullCache.isEmpty()) && (view = getView()) != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelListFragment.onHiddenChanged$lambda$0(this.f$0);
                }
            });
        }
        final String lastPlayedChannelId = getPlayerViewModel$app_release().getLastPlayedChannelId();
        if (lastPlayedChannelId == null || (view2 = getView()) == null) {
            return;
        }
        view2.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragment.onHiddenChanged$lambda$1$0(this.f$0, lastPlayedChannelId);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$0(ChannelListFragment channelListFragment) {
        if (channelListFragment._binding == null || !channelListFragment.isAdded()) {
            return;
        }
        ChannelListFragmentEpgKt.forceRefreshAllChannelAdapters(channelListFragment);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$1$0(ChannelListFragment channelListFragment, String str) {
        if (channelListFragment._binding == null || !channelListFragment.isAdded()) {
            return;
        }
        ChannelListFragmentChannelsKt.findAndFocusChannel(channelListFragment, str);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.providerId = arguments.getString(ARG_PROVIDER_ID);
        }
        if (savedInstanceState != null) {
            this.isGridMode = savedInstanceState.getBoolean("isGridMode", false);
            this.selectedCategory = savedInstanceState.getString("selectedCategory");
            this.selectedCountry = savedInstanceState.getString("selectedCountry");
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putBoolean("isGridMode", this.isGridMode);
        outState.putString("selectedCategory", this.selectedCategory);
        outState.putString("selectedCountry", this.selectedCountry);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentChannelListBinding.inflate(inflater, container, false);
        ConstraintLayout root = getBinding$app_release().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        ChannelListFragmentChannelsKt.loadFavoriteChannels(this);
        ChannelListFragmentChannelsKt.setupCategoryAdapter(this);
        ChannelListFragmentMenuKt.setupTopMenu(this);
        ChannelListFragmentMenuKt.setupScrollListener(this);
        getBinding$app_release().categoryRecyclerView.setItemAnimator(null);
        boolean z = true;
        getBinding$app_release().categoryRecyclerView.setHasFixedSize(true);
        getBinding$app_release().categoryRecyclerView.setItemViewCacheSize(24);
        getBinding$app_release().contentLayout.setVisibility(8);
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, new AnonymousClass1());
        if (this.selectedCategory == null && this.selectedCountry == null) {
            z = false;
        }
        if (!this.allChannels.isEmpty() && z) {
            ChannelListFragmentMenuKt.filterChannels(this);
        }
        loadChannels();
        if (savedInstanceState != null && this.isGridMode && this.selectedCategory != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelListFragment.onViewCreated$lambda$0(this.f$0);
                }
            });
        }
        RecyclerView categoryRecyclerView = getBinding$app_release().categoryRecyclerView;
        Intrinsics.checkNotNullExpressionValue(categoryRecyclerView, "categoryRecyclerView");
        this.categoryListLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler(categoryRecyclerView, SetsKt.setOf(20), new Function1() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelListFragment.onViewCreated$lambda$1(this.f$0, ((Integer) obj).intValue());
            }
        });
        getBinding$app_release().categoryRecyclerView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return ChannelListFragment.onViewCreated$lambda$2(this.f$0, view2, i, keyEvent);
            }
        });
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragment$onViewCreated$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragment.kt */
    @Metadata(d1 = {"\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016¨\u0006\u0004"}, d2 = {"com/gunes/tv/ChannelListFragment$onViewCreated$1", "Landroidx/activity/OnBackPressedCallback;", "handleOnBackPressed", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 extends OnBackPressedCallback {
        AnonymousClass1() {
            super(true);
        }

        @Override // androidx.activity.OnBackPressedCallback
        public void handleOnBackPressed() {
            if (ChannelListFragment.this.getIsReordering()) {
                ChannelListFragmentChannelsKt.stopReordering(ChannelListFragment.this);
                return;
            }
            if (ChannelListFragment.this.getIsEditMode()) {
                ChannelListFragmentMenuKt.toggleEditMode(ChannelListFragment.this);
                return;
            }
            if (ChannelListFragment.this.getIsGridMode()) {
                ChannelListFragment.this.setSelectedCategory$app_release(null);
                ChannelListFragment.this.getBinding$app_release().btnCategoryFilter.setText(ChannelListFragment.this.getString(R.string.ui_categories));
                ChannelListFragmentMenuKt.filterChannels(ChannelListFragment.this);
                RecyclerView recyclerView = ChannelListFragment.this.getBinding$app_release().categoryRecyclerView;
                final ChannelListFragment channelListFragment = ChannelListFragment.this;
                recyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$onViewCreated$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ChannelListFragment.AnonymousClass1.handleOnBackPressed$lambda$0(channelListFragment);
                    }
                });
                return;
            }
            setEnabled(false);
            ChannelListFragment.this.requireActivity().onBackPressed();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void handleOnBackPressed$lambda$0(ChannelListFragment channelListFragment) {
            RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
            if (layoutManager != null) {
                layoutManager.scrollToPosition(0);
            }
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(0);
            View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
            if (view != null) {
                view.requestFocus();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(ChannelListFragment channelListFragment) {
        try {
            List<Channel> list = channelListFragment.allChannels;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                Channel channel = (Channel) obj;
                String category = channel.getCategory();
                if (category == null && (category = channel.getCountry()) == null) {
                    category = "Diğer";
                }
                if (Intrinsics.areEqual(category, channelListFragment.selectedCategory)) {
                    arrayList.add(obj);
                }
            }
            String str = channelListFragment.selectedCategory;
            Intrinsics.checkNotNull(str);
            List<Channel> listApplySavedSortOrder = ChannelListFragmentMenuKt.applySavedSortOrder(channelListFragment, arrayList, str);
            if (listApplySavedSortOrder.isEmpty()) {
                return;
            }
            ChannelListFragmentMenuKt.switchToGridMode(channelListFragment, listApplySavedSortOrder);
        } catch (Exception e) {
            Log.e("ChannelListFragment", "Ekran döndüğünde Grid yenileme hatası", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onViewCreated$lambda$1(ChannelListFragment channelListFragment, int i) {
        channelListFragment.moveFocusToBottomNavIfAtListEnd();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onViewCreated$lambda$2(ChannelListFragment channelListFragment, View view, int i, KeyEvent keyEvent) {
        RemoteLongPressHandler remoteLongPressHandler = channelListFragment.categoryListLongPressHandler;
        if (remoteLongPressHandler != null) {
            Intrinsics.checkNotNull(keyEvent);
            if (remoteLongPressHandler.handle(i, keyEvent)) {
                return true;
            }
        }
        if (keyEvent.getAction() == 0) {
            if (i == 19) {
                RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
                LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
                if (linearLayoutManager == null || linearLayoutManager.findFirstVisibleItemPosition() != 0) {
                    return false;
                }
                ChannelListFragmentMenuKt.showMenu(channelListFragment);
                channelListFragment.getBinding$app_release().btnCategoryFilter.requestFocus();
                return true;
            }
            if (i == 20 && keyEvent.getRepeatCount() == 1) {
                return channelListFragment.moveFocusToBottomNavIfAtListEnd();
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        if (this._binding == null || !isAdded() || !this.isGridMode || this.selectedCategory == null) {
            return;
        }
        ChannelListFragmentMenuKt.filterChannels(this);
    }

    private final boolean moveFocusToBottomNavIfAtListEnd() {
        if (this._binding == null || this.isGridMode || getBinding$app_release().categoryRecyclerView.canScrollVertically(1)) {
            return false;
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.requestBottomNavFocus();
        }
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        ChannelListFragmentPreviewKt.stopLivePreview(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        ChannelListFragmentPreviewKt.releaseLivePreview(this);
        super.onDestroyView();
        ChannelListFragmentChannelsKt.persistVisibleGridOrder(this);
        Job job = this.epgRefreshJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.epgStringPool.clear();
        this.channelEpgCache.clear();
        this.channelEpgFullCache.clear();
        this.pendingEpgRefreshReason = null;
        this.normalizedChannelNames.clear();
        RemoteLongPressHandler remoteLongPressHandler = this.categoryListLongPressHandler;
        if (remoteLongPressHandler != null) {
            remoteLongPressHandler.cancel();
        }
        this.categoryListLongPressHandler = null;
        this._binding = null;
        this.gridChannelAdapter = null;
    }

    @Override // com.gunes.tv.IListFragment
    public void showLoading() {
        if (this._binding == null) {
            return;
        }
        getBinding$app_release().refreshStatusTextView.setVisibility(8);
        getBinding$app_release().errorAnimationView.cancelAnimation();
        getBinding$app_release().errorLayout.setVisibility(8);
        getBinding$app_release().contentLayout.setVisibility(8);
        getBinding$app_release().loadingAnimationView.setVisibility(0);
        getBinding$app_release().loadingAnimationView.playAnimation();
    }

    @Override // com.gunes.tv.IListFragment
    public void showError(String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        if (this._binding == null) {
            return;
        }
        getBinding$app_release().refreshStatusTextView.setVisibility(8);
        getBinding$app_release().loadingAnimationView.cancelAnimation();
        getBinding$app_release().loadingAnimationView.setVisibility(8);
        getBinding$app_release().contentLayout.setVisibility(8);
        getBinding$app_release().errorLayout.setVisibility(0);
        getBinding$app_release().errorTextView.setText(message);
        getBinding$app_release().errorAnimationView.playAnimation();
    }

    @Override // com.gunes.tv.IListFragment
    public void showRefreshIndicator(boolean show) {
        if (this._binding == null) {
            return;
        }
        getBinding$app_release().refreshStatusTextView.setVisibility(show ? 0 : 8);
    }

    @Override // com.gunes.tv.IListFragment
    public void updateEpgUrl(String epgUrl) {
        String str = null;
        String string = epgUrl != null ? StringsKt.trim((CharSequence) epgUrl).toString() : null;
        String str2 = string;
        if (str2 != null && str2.length() != 0) {
            str = string;
        }
        String str3 = this.epgUrl;
        this.epgUrl = str;
        if (Intrinsics.areEqual(str3, str)) {
            return;
        }
        Log.d("EPG", "updateEpgUrl old=" + str3 + " new=" + str);
        String str4 = str;
        if (str4 == null || StringsKt.isBlank(str4) || this.allChannels.isEmpty()) {
            return;
        }
        triggerEpgRefreshIfPossible("epg_url_updated");
    }

    @Override // com.gunes.tv.IListFragment
    public void triggerEpgRefreshIfPossible(String reason) {
        Intrinsics.checkNotNullParameter(reason, "reason");
        String str = this.epgUrl;
        if (str == null || StringsKt.isBlank(str) || this._binding == null || !isAdded()) {
            return;
        }
        if (this.isEpgLoading) {
            this.pendingEpgRefreshReason = reason;
            Log.d("EPG", "EPG refresh queued: reason=" + reason);
            return;
        }
        ChannelListFragmentEpgKt.startEpgFlow(this, false, reason);
    }

    private final void loadChannels() {
        List<Provider> providers;
        String str = this.providerId;
        if (str != null) {
            FragmentActivity activity = getActivity();
            Provider provider = null;
            Object obj = null;
            provider = null;
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (providers = mainActivity.getProviders()) != null) {
                for (Object obj2 : providers) {
                    if (Intrinsics.areEqual(((Provider) obj2).getId(), str)) {
                        obj = obj2;
                        break;
                    }
                }
                provider = (Provider) obj;
            }
            if (provider != null) {
                MainActivityChannelFetchKt.fetchChannels(mainActivity, provider);
            }
        }
    }

    @Override // com.gunes.tv.IListFragment
    public void updateChannels(List<Channel> channels, HashMap<String, String> headers) {
        Provider provider;
        String name;
        String string;
        List<Provider> providers;
        Object obj;
        Intrinsics.checkNotNullParameter(channels, "channels");
        if (this._binding == null) {
            return;
        }
        if (channels.isEmpty()) {
            String string2 = getString(R.string.channel_not_found);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            showError(string2);
            return;
        }
        getBinding$app_release().loadingAnimationView.cancelAnimation();
        getBinding$app_release().loadingAnimationView.setVisibility(8);
        getBinding$app_release().errorLayout.setVisibility(8);
        getBinding$app_release().contentLayout.setVisibility(0);
        this.customHeaders = headers;
        this.allChannels = CollectionsKt.toList(channels);
        this.normalizedChannelNames.clear();
        for (Channel channel : this.allChannels) {
            this.normalizedChannelNames.put(channel.getId(), ChannelListFragmentEpgKt.normalizeForMatch(this, channel.getName()));
        }
        this.channelEpgCache.clear();
        this.channelEpgFullCache.clear();
        List<Channel> list = this.allChannels;
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            provider = null;
            str = null;
            str = null;
            String str = null;
            obj = null;
            provider = null;
            if (!it.hasNext()) {
                break;
            }
            String country = ((Channel) it.next()).getCountry();
            if (country != null && !StringsKt.isBlank(country) && !Intrinsics.areEqual(country, "Diğer")) {
                str = country;
            }
            if (str != null) {
                arrayList.add(str);
            }
        }
        this.allCountries = CollectionsKt.sorted(CollectionsKt.distinct(arrayList));
        List<Channel> list2 = this.allChannels;
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it2 = list2.iterator();
        while (it2.hasNext()) {
            String category = ((Channel) it2.next()).getCategory();
            if (category == null || StringsKt.isBlank(category)) {
                category = null;
            }
            if (category != null) {
                arrayList2.add(category);
            }
        }
        this.allCategories = CollectionsKt.distinct(arrayList2);
        boolean z = !this.allChannels.isEmpty();
        getBinding$app_release().btnCategoryFilter.setEnabled(z);
        getBinding$app_release().btnSort.setEnabled(z);
        getBinding$app_release().btnOpenSearch.setEnabled(z);
        ChannelListFragmentChannelsKt.updateFavoriteChannels(this);
        ChannelListFragmentMenuKt.filterChannels(this);
        FragmentActivity activity = getActivity();
        final MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null && (providers = mainActivity.getProviders()) != null) {
            for (Object obj2 : providers) {
                if (Intrinsics.areEqual(((Provider) obj2).getId(), this.providerId)) {
                    obj = obj2;
                    break;
                }
            }
            provider = (Provider) obj;
        }
        final String str2 = "Tr Ulusal";
        if (provider != null && (name = provider.getName()) != null && (string = StringsKt.trim((CharSequence) name).toString()) != null) {
            String str3 = string;
            str2 = str3.length() != 0 ? str3 : "Tr Ulusal";
        }
        getBinding$app_release().btnProviderSwitch.setText("📺 Kaynak: " + str2 + " (" + this.allChannels.size() + ") ▾");
        final Channel channelFindInitialPreviewChannel = ChannelListFragmentPreviewKt.findInitialPreviewChannel(this);
        if (channelFindInitialPreviewChannel != null) {
            ChannelListFragmentPreviewKt.setupLivePreview$default(this, channelFindInitialPreviewChannel, 0L, 2, null);
            MainActivity.Companion companion = MainActivity.INSTANCE;
            Context contextRequireContext = requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            if (companion.isTvDevice(contextRequireContext)) {
                getBinding$app_release().getRoot().post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        ChannelListFragment.updateChannels$lambda$4(this.f$0, channelFindInitialPreviewChannel);
                    }
                });
            }
        }
        getBinding$app_release().btnProviderSwitch.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragment.updateChannels$lambda$5(mainActivity, this, str2, view);
            }
        });
        getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragment.updateChannels$lambda$6(this.f$0);
            }
        });
        getBinding$app_release().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragmentEpgKt.startEpgFlow(this.f$0, false, "updateChannels_post");
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateChannels$lambda$4(ChannelListFragment channelListFragment, Channel channel) {
        ChannelListFragmentChannelsKt.findAndFocusChannel(channelListFragment, channel.getId());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateChannels$lambda$5(MainActivity mainActivity, final ChannelListFragment channelListFragment, String str, View view) {
        final ArrayList arrayListEmptyList;
        List<Provider> providers;
        if (mainActivity == null || (providers = mainActivity.getProviders()) == null) {
            arrayListEmptyList = null;
        } else {
            ArrayList arrayList = new ArrayList();
            for (Object obj : providers) {
                if (Intrinsics.areEqual(((Provider) obj).getSource(), "TV")) {
                    arrayList.add(obj);
                }
            }
            arrayListEmptyList = arrayList;
        }
        if (arrayListEmptyList == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        if (arrayListEmptyList.size() > 1) {
            List list = arrayListEmptyList;
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList2.add(((Provider) it.next()).getName());
            }
            new AlertDialog.Builder(channelListFragment.requireContext()).setTitle("Kaynak / Liste Seç").setItems((String[]) arrayList2.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    ChannelListFragment.updateChannels$lambda$5$2(arrayListEmptyList, channelListFragment, dialogInterface, i);
                }
            }).show();
            return;
        }
        Toast.makeText(channelListFragment.getContext(), "Mevcut kaynak: " + str, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateChannels$lambda$5$2(List list, ChannelListFragment channelListFragment, DialogInterface dialogInterface, int i) {
        Provider provider = (Provider) list.get(i);
        if (Intrinsics.areEqual(provider.getId(), channelListFragment.providerId)) {
            return;
        }
        channelListFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, INSTANCE.newInstance(provider.getId())).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateChannels$lambda$6(ChannelListFragment channelListFragment) {
        final RecyclerView recyclerView;
        View view;
        if (channelListFragment.isGridMode) {
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelListFragment.getBinding$app_release().categoryRecyclerView.findViewHolderForAdapterPosition(0);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
            return;
        }
        RecyclerView.LayoutManager layoutManager = channelListFragment.getBinding$app_release().categoryRecyclerView.getLayoutManager();
        View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(0) : null;
        if (viewFindViewByPosition == null || (recyclerView = (RecyclerView) viewFindViewByPosition.findViewById(R.id.channel_recycler_view)) == null) {
            return;
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.ChannelListFragment$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ChannelListFragment.updateChannels$lambda$6$0(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateChannels$lambda$6$0(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    /* JADX INFO: compiled from: ChannelListFragment.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ(\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;", "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;", "spanCount", "", "spacing", "includeEdge", "", "<init>", "(IIZ)V", "getItemOffsets", "", "outRect", "Landroid/graphics/Rect;", "view", "Landroid/view/View;", "parent", "Landroidx/recyclerview/widget/RecyclerView;", RemoteConfigConstants.ResponseFieldKey.STATE, "Landroidx/recyclerview/widget/RecyclerView$State;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class GridSpacingItemDecoration extends RecyclerView.ItemDecoration {
        public static final int $stable = 8;
        private final boolean includeEdge;
        private final int spacing;
        private final int spanCount;

        public GridSpacingItemDecoration(int i, int i2, boolean z) {
            this.spanCount = i;
            this.spacing = i2;
            this.includeEdge = z;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect outRect, View view, RecyclerView parent, RecyclerView.State state) {
            Intrinsics.checkNotNullParameter(outRect, "outRect");
            Intrinsics.checkNotNullParameter(view, "view");
            Intrinsics.checkNotNullParameter(parent, "parent");
            Intrinsics.checkNotNullParameter(state, "state");
            int childAdapterPosition = parent.getChildAdapterPosition(view);
            int i = this.spanCount;
            int i2 = childAdapterPosition % i;
            if (this.includeEdge) {
                int i3 = this.spacing;
                outRect.left = i3 - ((i2 * i3) / i);
                outRect.right = ((i2 + 1) * this.spacing) / this.spanCount;
                if (childAdapterPosition < this.spanCount) {
                    outRect.top = this.spacing;
                }
                outRect.bottom = this.spacing;
                return;
            }
            outRect.left = (this.spacing * i2) / i;
            int i4 = this.spacing;
            outRect.right = i4 - (((i2 + 1) * i4) / this.spanCount);
            if (childAdapterPosition >= this.spanCount) {
                outRect.top = this.spacing;
            }
        }
    }

    /* JADX INFO: compiled from: ChannelListFragment.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"Lcom/gunes/tv/ChannelListFragment$Companion;", "", "<init>", "()V", "ARG_PROVIDER_ID", "", "newInstance", "Lcom/gunes/tv/ChannelListFragment;", "providerId", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ChannelListFragment newInstance(String providerId) {
            Intrinsics.checkNotNullParameter(providerId, "providerId");
            ChannelListFragment channelListFragment = new ChannelListFragment();
            Bundle bundle = new Bundle();
            bundle.putString(ChannelListFragment.ARG_PROVIDER_ID, providerId);
            channelListFragment.setArguments(bundle);
            return channelListFragment;
        }
    }
}
