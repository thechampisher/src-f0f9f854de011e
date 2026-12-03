package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.widget.NestedScrollView;
import androidx.datastore.preferences.protobuf.DescriptorProtos;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.exoplayer.trackselection.AdaptiveTrackSelection;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.window.core.layout.WindowSizeClass;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.resource.drawable.DrawableTransitionOptions;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.material.imageview.ShapeableImageView;
import com.google.android.material.navigation.NavigationBarView;
import com.google.firebase.crashlytics.internal.common.IdManager;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.gunes.tv.databinding.FragmentVodDetailBinding;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import kotlin.KotlinNothingValueException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: VodDetailFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000ê\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010$\n\u0002\b\u0011\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0017\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0007\u0018\u0000 ±\u00012\u00020\u0001:\u0002±\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u00100\u001a\u0002012\b\u00102\u001a\u0004\u0018\u000103H\u0016J$\u00104\u001a\u0002052\u0006\u00106\u001a\u0002072\b\u00108\u001a\u0004\u0018\u0001092\b\u00102\u001a\u0004\u0018\u000103H\u0016J\b\u0010:\u001a\u000201H\u0016J\b\u0010;\u001a\u000201H\u0002J\u001a\u0010<\u001a\u0002012\u0006\u0010=\u001a\u0002052\b\u00102\u001a\u0004\u0018\u000103H\u0016J\b\u0010>\u001a\u000201H\u0002J\b\u0010?\u001a\u000201H\u0002J\b\u0010@\u001a\u000201H\u0002J\u0018\u0010A\u001a\u0002012\u0006\u0010=\u001a\u0002052\u0006\u0010B\u001a\u00020\u001dH\u0002J\u0010\u0010C\u001a\u0002012\u0006\u0010=\u001a\u000205H\u0002J\u0018\u0010D\u001a\u00020\u001d2\u0006\u0010=\u001a\u0002052\u0006\u0010E\u001a\u000209H\u0002J\b\u0010F\u001a\u000201H\u0002J\b\u0010G\u001a\u000201H\u0002J\b\u0010H\u001a\u000201H\u0002J\b\u0010I\u001a\u000201H\u0002J\u0010\u0010J\u001a\u0002012\u0006\u0010K\u001a\u00020\u001dH\u0002J\b\u0010L\u001a\u000201H\u0002J\u0012\u0010M\u001a\u0004\u0018\u00010\f2\u0006\u0010N\u001a\u00020\fH\u0002J\b\u0010O\u001a\u000201H\u0002J\u0010\u0010P\u001a\u0002012\u0006\u0010=\u001a\u000205H\u0002J\b\u0010Q\u001a\u00020\u001dH\u0002J\b\u0010R\u001a\u000201H\u0002J\b\u0010S\u001a\u000201H\u0002J\b\u0010T\u001a\u000201H\u0002J\b\u0010U\u001a\u000201H\u0002J\b\u0010V\u001a\u000201H\u0002J\u0010\u0010W\u001a\u0004\u0018\u00010\u0019H\u0082@¢\u0006\u0002\u0010XJ\u0018\u0010Y\u001a\u0004\u0018\u00010Z2\u0006\u0010[\u001a\u00020\\H\u0082@¢\u0006\u0002\u0010]J\u001e\u0010^\u001a\u0002012\u0006\u0010[\u001a\u00020\\2\u0006\u0010_\u001a\u00020ZH\u0082@¢\u0006\u0002\u0010`J,\u0010a\u001a\u0002012\n\b\u0002\u0010b\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010c\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010d\u001a\u0004\u0018\u00010\fH\u0002J\u0010\u0010e\u001a\u0002012\u0006\u0010f\u001a\u00020ZH\u0002J\u0010\u0010g\u001a\u0002012\u0006\u0010d\u001a\u00020\fH\u0002J\b\u0010h\u001a\u000201H\u0002J\u0018\u0010i\u001a\u0002012\u0006\u0010j\u001a\u00020k2\u0006\u0010l\u001a\u00020\nH\u0002J\u0018\u0010m\u001a\u0002012\u0006\u0010j\u001a\u00020k2\u0006\u0010n\u001a\u00020\nH\u0002J$\u0010o\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\n0p2\b\u0010n\u001a\u0004\u0018\u00010\fH\u0082@¢\u0006\u0002\u0010qJR\u0010r\u001a\u0002012\b\u0010s\u001a\u0004\u0018\u00010\f2\b\u0010c\u001a\u0004\u0018\u00010\f2\b\u0010t\u001a\u0004\u0018\u00010\f2\b\u0010u\u001a\u0004\u0018\u00010\f2\b\u0010v\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010w\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010x\u001a\u0004\u0018\u00010\fH\u0002J\u0010\u0010y\u001a\u0002012\u0006\u0010z\u001a\u00020\fH\u0002J\u0018\u0010{\u001a\u0002012\u0006\u0010|\u001a\u00020\n2\u0006\u0010}\u001a\u00020\u001dH\u0002J\"\u0010~\u001a\u0002012\u0006\u0010b\u001a\u00020\f2\b\u0010\u007f\u001a\u0004\u0018\u00010\f2\u0006\u0010}\u001a\u00020\u001dH\u0002J\u0015\u0010\u0080\u0001\u001a\u0002012\n\u0010\u0081\u0001\u001a\u0005\u0018\u00010\u0082\u0001H\u0002J\u0012\u0010\u0083\u0001\u001a\u0002012\u0007\u0010\u0084\u0001\u001a\u00020\u001dH\u0003J\u0013\u0010\u008a\u0001\u001a\u00020\f2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J \u0010\u008d\u0001\u001a\u0005\u0018\u00010\u0089\u00012\b\u0010\u008e\u0001\u001a\u00030\u008f\u00012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J\t\u0010\u0090\u0001\u001a\u000201H\u0002J\u001f\u0010\u0091\u0001\u001a\u0002012\u0014\u0010\u0092\u0001\u001a\u000f\u0012\u0004\u0012\u00020\f\u0012\u0005\u0012\u00030\u0093\u00010pH\u0002J\u0011\u0010\u0094\u0001\u001a\u0002012\u0006\u0010b\u001a\u00020\fH\u0002J\t\u0010\u0095\u0001\u001a\u000201H\u0002J\u001b\u0010\u0096\u0001\u001a\u0002012\b\u0010\u0097\u0001\u001a\u00030\u0093\u00012\u0006\u0010b\u001a\u00020\fH\u0002J\t\u0010\u0098\u0001\u001a\u000201H\u0002J\u0013\u0010\u0099\u0001\u001a\u0002012\b\u0010\u009a\u0001\u001a\u00030\u0086\u0001H\u0002J\t\u0010\u009b\u0001\u001a\u000201H\u0002J\t\u0010\u009c\u0001\u001a\u00020\u001dH\u0002J\u0011\u0010\u009d\u0001\u001a\u0002012\u0006\u0010b\u001a\u00020\fH\u0002J\u001b\u0010\u009e\u0001\u001a\u0002012\b\u0010\u009f\u0001\u001a\u00030\u0086\u00012\u0006\u0010b\u001a\u00020\fH\u0003J\t\u0010 \u0001\u001a\u000201H\u0003J\u0013\u0010¡\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0003J\u0013\u0010¢\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0003J\u0013\u0010£\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0003J\u001d\u0010¤\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u00012\b\u0010¥\u0001\u001a\u00030\u0089\u0001H\u0002J\u0013\u0010¦\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0003J\u0013\u0010§\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0003J\u001c\u0010¨\u0001\u001a\u0002012\b\u0010\u008b\u0001\u001a\u00030\u008c\u00012\u0007\u0010©\u0001\u001a\u00020/H\u0003J!\u0010ª\u0001\u001a\u001a\u0012\u0005\u0012\u00030¬\u0001\u0018\u00010«\u0001j\f\u0012\u0005\u0012\u00030¬\u0001\u0018\u0001`\u00ad\u0001H\u0002J\u0012\u0010®\u0001\u001a\u00020\f2\u0007\u0010¯\u0001\u001a\u00020/H\u0002J\t\u0010°\u0001\u001a\u000201H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\r\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\u000f\u0010\u0010R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0012\u001a\u0004\b\u0015\u0010\u0016R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010#\u001a\b\u0012\u0004\u0012\u00020%0$X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020,X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020/X\u0082D¢\u0006\u0002\n\u0000R\u0012\u0010\u0085\u0001\u001a\u0005\u0018\u00010\u0086\u0001X\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\u0087\u0001\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0005\u0012\u00030\u0089\u00010\u0088\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006²\u0001"}, d2 = {"Lcom/gunes/tv/VodDetailFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentVodDetailBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentVodDetailBinding;", "sourceId", "", "itemStreamId", "", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "currentVodItemWithSource", "Lcom/gunes/tv/VodItemWithSource;", "currentPlaybackState", "Lcom/gunes/tv/PlaybackState;", "isEpisodesReversed", "", "isInWatchlistState", "seasonAdapter", "Lcom/gunes/tv/SeasonAdapter;", "currentSeriesInfo", "Lcom/gunes/tv/SeriesInfo;", "currentSeasonList", "", "Lcom/gunes/tv/Season;", "currentTrailerUrl", "currentPosterUrl", "detectedTmdbId", "detectedImdbId", "hasAutoFocusedEpisodes", "FOCUS_SCALE", "", "NORMAL_SCALE", "FOCUS_ANIM_DURATION", "", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onResume", "refreshSeriesProgress", "onViewCreated", "view", "openFullscreenPoster", "applyTvActionButtonSizing", "setupFocusListeners", "animateFocusScale", "hasFocus", "scrollToMakeVisible", "isDescendantOf", "parent", "setupKeyNavigation", "updateFocusNavigation", "toggleEpisodeSortOrder", "toggleWatchlist", "updateWatchlistButtonState", "inList", "openTrailer", "extractYouTubeVideoId", ImagesContract.URL, "setupBottomNavFocusInterceptor", "attachKeyListenerToChildren", "handleUpKeyToFirstEpisode", "focusFirstEpisode", "setupSeasonRecyclerView", "setupScrollListenerForTV", "tryFocusFirstEpisodeFromScroll", "observeVodItemWithSource", "resolveInitialVodItem", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveWatchlistFallbackItem", "Lcom/gunes/tv/VodItem;", "watchlistItem", "Lcom/gunes/tv/WatchlistItem;", "(Lcom/gunes/tv/WatchlistItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "repairWatchlistReference", "resolvedItem", "(Lcom/gunes/tv/WatchlistItem;Lcom/gunes/tv/VodItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "showUnavailableState", TvContractCompat.ProgramColumns.COLUMN_TITLE, "posterUrl", "type", "updateUiWithBasicInfo", "item", "setupLayoutVisibility", "checkMovieResumeState", "fetchAndDisplayMovieInfo", "source", "Lcom/gunes/tv/VodSource;", "movieStreamId", "fetchAndDisplaySeriesDetails", "seriesStreamId", "loadEpisodeProgressMap", "", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "updateUiWithFetchedDetails", "plot", "rating", "director", "cast", "trailer", "coverImageUrl", "fetchAndDisplayTmdbMetadata", "imdbId", "fetchAndDisplayTmdbMetadataById", "tmdbId", "isMovie", "fetchAndDisplayTmdbMetadataBySearch", "year", "applyTmdbResultToUi", "result", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "playMovie", "fromStart", "downloadedMediaUri", "Landroid/net/Uri;", "localDownloadedEpisodesMap", "", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;", "buildEpisodeDownloadTitle", "episode", "Lcom/gunes/tv/Episode;", "findEpisodeDownloadedStatus", "context", "Landroid/content/Context;", "refreshSeriesEpisodeDownloadStates", "syncSeasonAdapterDownloadStates", "liveStateMap", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "observeDownloadState", "checkLocalDownloadStatus", "updateDownloadButtonUi", NotificationCompat.CATEGORY_STATUS, "applyDownloadIdleUi", "applyDownloadedUi", "uri", "handleDownloadButtonClick", "handleDownloadButtonLongClick", "showCancelDownloadDialog", "playLocalDownloadedVideo", "fileUri", "downloadMovie", "handleEpisodeClick", "handleEpisodeDownloadClick", "handleEpisodeLongClick", "showDownloadedEpisodeOptionsDialog", "completed", "downloadEpisode", "checkAndShowResumeDialog", "playEpisode", "startPositionMs", "buildEpisodeNavigation", "Ljava/util/ArrayList;", "Lcom/gunes/tv/EpisodeNavItem;", "Lkotlin/collections/ArrayList;", "formatDuration", "millis", "onDestroyView", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodDetailFragment extends Fragment {
    private static final String ARG_SOURCE_ID = "source_id";
    private static final String ARG_STREAM_ID = "stream_id";
    private FragmentVodDetailBinding _binding;
    private PlaybackState currentPlaybackState;
    private String currentPosterUrl;
    private SeriesInfo currentSeriesInfo;
    private String currentTrailerUrl;
    private VodItemWithSource currentVodItemWithSource;
    private String detectedImdbId;
    private String detectedTmdbId;
    private Uri downloadedMediaUri;
    private boolean hasAutoFocusedEpisodes;
    private boolean isEpisodesReversed;
    private boolean isInWatchlistState;
    private String itemStreamId;
    private SeasonAdapter seasonAdapter;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private int sourceId = -1;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda30
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodDetailFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda31
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodDetailFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });
    private List<Season> currentSeasonList = CollectionsKt.emptyList();
    private final float FOCUS_SCALE = 1.05f;
    private final float NORMAL_SCALE = 1.0f;
    private final long FOCUS_ANIM_DURATION = 150;
    private final Map<String, VideoDownloadManager.DownloadStatus.Completed> localDownloadedEpisodesMap = new LinkedHashMap();

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$loadEpisodeProgressMap$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment", f = "VodDetailFragment.kt", i = {0, 0, 0, 0, 0, 0, 0}, l = {1172}, m = "loadEpisodeProgressMap", n = {"seriesStreamId", "dao", "safeStreamId", "candidates", "prefixes", "episodeProgressMap", "prefix"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$7"}, v = 1)
    static final class C07021 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        C07021(Continuation<? super C07021> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodDetailFragment.this.loadEpisodeProgressMap(null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$repairWatchlistReference$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment", f = "VodDetailFragment.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3}, l = {829, 830, 832, WindowSizeClass.WIDTH_DP_EXPANDED_LOWER_BOUND}, m = "repairWatchlistReference", n = {"watchlistItem", "resolvedItem", "dao", "targetStreamId", "watchlistItem", "resolvedItem", "dao", "targetStreamId", "alreadyExists", "watchlistItem", "resolvedItem", "dao", "targetStreamId", "alreadyExists", "watchlistItem", "resolvedItem", "dao", "targetStreamId", "alreadyExists"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "Z$0", "L$0", "L$1", "L$2", "L$3", "Z$0", "L$0", "L$1", "L$2", "L$3", "Z$0"}, v = 1)
    static final class C07071 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C07071(Continuation<? super C07071> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodDetailFragment.this.repairWatchlistReference(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$resolveInitialVodItem$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment", f = "VodDetailFragment.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9}, l = {772, 774, 775, 779, 788, 790, 791, 795, 801, 803}, m = "resolveInitialVodItem", n = {"dao", "requestedStreamId", "source", "dao", "requestedStreamId", "source", "dao", "requestedStreamId", "source", "exactWatchlistItem", "dao", "requestedStreamId", "source", "exactWatchlistItem", "item", "$i$a$-let-VodDetailFragment$resolveInitialVodItem$2", "dao", "requestedStreamId", "source", "exactWatchlistItem", "dao", "requestedStreamId", "source", "exactWatchlistItem", "dao", "requestedStreamId", "source", "exactWatchlistItem", "dao", "requestedStreamId", "source", "exactWatchlistItem", "item", "$i$a$-let-VodDetailFragment$resolveInitialVodItem$3", "dao", "requestedStreamId", "source", "exactWatchlistItem", "it", "$i$a$-let-VodDetailFragment$resolveInitialVodItem$fallbackItem$1", "dao", "requestedStreamId", "source", "exactWatchlistItem", "fallbackItem"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class C07081 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07081(Continuation<? super C07081> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodDetailFragment.this.resolveInitialVodItem(this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$resolveWatchlistFallbackItem$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment", f = "VodDetailFragment.kt", i = {0, 0}, l = {812}, m = "resolveWatchlistFallbackItem", n = {"watchlistItem", "dao"}, s = {"L$0", "L$1"}, v = 1)
    static final class C07091 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C07091(Continuation<? super C07091> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodDetailFragment.this.resolveWatchlistFallbackItem(null, this);
        }
    }

    public static final /* synthetic */ void access$downloadEpisode(VodDetailFragment vodDetailFragment, Episode episode) {
        vodDetailFragment.downloadEpisode(episode);
    }

    public static final /* synthetic */ void access$playEpisode(VodDetailFragment vodDetailFragment, Episode episode, long j) {
        vodDetailFragment.playEpisode(episode, j);
    }

    public static final /* synthetic */ void access$tryFocusFirstEpisodeFromScroll(VodDetailFragment vodDetailFragment) {
        vodDetailFragment.tryFocusFirstEpisodeFromScroll();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentVodDetailBinding getBinding() {
        FragmentVodDetailBinding fragmentVodDetailBinding = this._binding;
        Intrinsics.checkNotNull(fragmentVodDetailBinding);
        return fragmentVodDetailBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(VodDetailFragment vodDetailFragment) {
        FragmentActivity activity = vodDetailFragment.getActivity();
        if (activity instanceof MainActivity) {
            return (MainActivity) activity;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VodDao getVodDao() {
        return (VodDao) this.vodDao.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao vodDao_delegate$lambda$0(VodDetailFragment vodDetailFragment) {
        VodDatabase vodDatabase$app_release;
        MainActivity mainActivity = vodDetailFragment.getMainActivity();
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.sourceId = arguments.getInt(ARG_SOURCE_ID);
            this.itemStreamId = arguments.getString(ARG_STREAM_ID);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentVodDetailBinding.inflate(inflater, container, false);
        ConstraintLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        VodItem item;
        VodItem item2;
        super.onResume();
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource != null) {
            String type = null;
            if (Intrinsics.areEqual((vodItemWithSource == null || (item2 = vodItemWithSource.getItem()) == null) ? null : item2.getType(), "movie")) {
                checkMovieResumeState();
                checkLocalDownloadStatus();
                return;
            }
            VodItemWithSource vodItemWithSource2 = this.currentVodItemWithSource;
            if (vodItemWithSource2 != null && (item = vodItemWithSource2.getItem()) != null) {
                type = item.getType();
            }
            if (Intrinsics.areEqual(type, "series")) {
                refreshSeriesProgress();
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1", f = "VodDetailFragment.kt", i = {1}, l = {MediaError.DetailedErrorCode.SOURCE_BUFFER_FAILURE, 111}, m = "invokeSuspend", n = {"episodeProgressMap"}, s = {"L$0"}, v = 1)
    static final class C07061 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        int label;

        C07061(Continuation<? super C07061> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C07061(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07061) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x0058, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.C07061.C01771(r6.this$0, r7, null), r6) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L22
                if (r1 == r3) goto L1e
                if (r1 != r2) goto L16
                java.lang.Object r0 = r6.L$0
                java.util.Map r0 = (java.util.Map) r0
                kotlin.ResultKt.throwOnFailure(r7)
                goto L5b
            L16:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1e:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L37
            L22:
                kotlin.ResultKt.throwOnFailure(r7)
                com.gunes.tv.VodDetailFragment r7 = com.gunes.tv.VodDetailFragment.this
                java.lang.String r1 = com.gunes.tv.VodDetailFragment.access$getItemStreamId$p(r7)
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r6.label = r3
                java.lang.Object r7 = com.gunes.tv.VodDetailFragment.access$loadEpisodeProgressMap(r7, r1, r4)
                if (r7 != r0) goto L37
                goto L5a
            L37:
                java.util.Map r7 = (java.util.Map) r7
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1$1 r3 = new com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1$1
                com.gunes.tv.VodDetailFragment r4 = com.gunes.tv.VodDetailFragment.this
                r5 = 0
                r3.<init>(r4, r7, r5)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
                r6.L$0 = r7
                r6.label = r2
                java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
                if (r7 != r0) goto L5b
            L5a:
                return r0
            L5b:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C07061.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$refreshSeriesProgress$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01771 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Map<String, Integer> $episodeProgressMap;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01771(VodDetailFragment vodDetailFragment, Map<String, Integer> map, Continuation<? super C01771> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$episodeProgressMap = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01771(this.this$0, this.$episodeProgressMap, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01771) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding != null && this.this$0.isAdded()) {
                        SeasonAdapter seasonAdapter = this.this$0.seasonAdapter;
                        if (seasonAdapter != null) {
                            seasonAdapter.updatePlaybackStates(this.$episodeProgressMap);
                        }
                        return Unit.INSTANCE;
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void refreshSeriesProgress() {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07061(null), 2, null);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        getBinding().loadingLayout.setVisibility(0);
        getBinding().contentLayout.setVisibility(8);
        setupSeasonRecyclerView();
        setupScrollListenerForTV();
        setupBottomNavFocusInterceptor();
        setupFocusListeners();
        setupKeyNavigation();
        applyTvActionButtonSizing();
        observeVodItemWithSource();
        getBinding().ivPoster.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.openFullscreenPoster();
            }
        });
        getBinding().btnPlay.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.playMovie(true);
            }
        });
        getBinding().btnDownload.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.handleDownloadButtonClick();
            }
        });
        getBinding().btnDownload.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda14
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return VodDetailFragment.onViewCreated$lambda$3(this.f$0, view2);
            }
        });
        getBinding().btnResume.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.playMovie(false);
            }
        });
        getBinding().btnBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                VodDetailFragment.onViewCreated$lambda$5(this.f$0, view2);
            }
        });
        getBinding().btnTrailer.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.openTrailer();
            }
        });
        getBinding().btnWatchlist.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.toggleWatchlist();
            }
        });
        getBinding().btnReverseEpisodes.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.toggleEpisodeSortOrder();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onViewCreated$lambda$3(VodDetailFragment vodDetailFragment, View view) {
        return vodDetailFragment.handleDownloadButtonLongClick();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$5(VodDetailFragment vodDetailFragment, View view) {
        vodDetailFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openFullscreenPoster() {
        VodItem item;
        VodItem item2;
        String posterUrl = this.currentPosterUrl;
        String name = null;
        if (posterUrl == null) {
            VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
            posterUrl = (vodItemWithSource == null || (item2 = vodItemWithSource.getItem()) == null) ? null : item2.getPosterUrl();
        }
        String str = posterUrl;
        if (str == null || StringsKt.isBlank(str)) {
            return;
        }
        PosterFullscreenDialogFragment.Companion companion = PosterFullscreenDialogFragment.INSTANCE;
        VodItemWithSource vodItemWithSource2 = this.currentVodItemWithSource;
        if (vodItemWithSource2 != null && (item = vodItemWithSource2.getItem()) != null) {
            name = item.getName();
        }
        companion.newInstance(posterUrl, name).show(getChildFragmentManager(), PosterFullscreenDialogFragment.TAG);
    }

    private final void applyTvActionButtonSizing() {
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (companion.isTvDevice(contextRequireContext)) {
            int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.vod_detail_action_button_width_tv);
            int dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.vod_detail_action_button_height);
            int dimensionPixelSize3 = getResources().getDimensionPixelSize(R.dimen.vod_detail_action_button_spacing);
            getBinding().layoutButtons.setGravity(NavigationBarView.ITEM_GRAVITY_START_CENTER);
            Button btnPlay = getBinding().btnPlay;
            Intrinsics.checkNotNullExpressionValue(btnPlay, "btnPlay");
            applyTvActionButtonSizing$resizeButton(dimensionPixelSize, dimensionPixelSize2, btnPlay, 0);
            Button btnResume = getBinding().btnResume;
            Intrinsics.checkNotNullExpressionValue(btnResume, "btnResume");
            applyTvActionButtonSizing$resizeButton(dimensionPixelSize, dimensionPixelSize2, btnResume, dimensionPixelSize3);
            Button btnDownload = getBinding().btnDownload;
            Intrinsics.checkNotNullExpressionValue(btnDownload, "btnDownload");
            applyTvActionButtonSizing$resizeButton(dimensionPixelSize, dimensionPixelSize2, btnDownload, dimensionPixelSize3);
        }
    }

    private static final void applyTvActionButtonSizing$resizeButton(int i, int i2, Button button, int i3) {
        ViewGroup.LayoutParams layoutParams = button.getLayoutParams();
        LinearLayout.LayoutParams layoutParams2 = layoutParams instanceof LinearLayout.LayoutParams ? (LinearLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 == null) {
            return;
        }
        layoutParams2.width = i;
        layoutParams2.height = i2;
        layoutParams2.weight = 0.0f;
        layoutParams2.setMarginStart(i3);
        button.setLayoutParams(layoutParams2);
        button.setMinWidth(i);
        button.setMaxWidth(i);
    }

    private final void setupFocusListeners() {
        ImageButton btnBack = getBinding().btnBack;
        Intrinsics.checkNotNullExpressionValue(btnBack, "btnBack");
        ShapeableImageView ivPoster = getBinding().ivPoster;
        Intrinsics.checkNotNullExpressionValue(ivPoster, "ivPoster");
        Button btnPlay = getBinding().btnPlay;
        Intrinsics.checkNotNullExpressionValue(btnPlay, "btnPlay");
        Button btnResume = getBinding().btnResume;
        Intrinsics.checkNotNullExpressionValue(btnResume, "btnResume");
        Button btnDownload = getBinding().btnDownload;
        Intrinsics.checkNotNullExpressionValue(btnDownload, "btnDownload");
        Button btnTrailer = getBinding().btnTrailer;
        Intrinsics.checkNotNullExpressionValue(btnTrailer, "btnTrailer");
        Iterator it = CollectionsKt.listOf((Object[]) new View[]{btnBack, ivPoster, btnPlay, btnResume, btnDownload, btnTrailer}).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda6
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodDetailFragment.setupFocusListeners$lambda$0(this.f$0, view, z);
                }
            });
        }
        TextView tvDescription = getBinding().tvDescription;
        Intrinsics.checkNotNullExpressionValue(tvDescription, "tvDescription");
        LinearLayout layoutCredits = getBinding().layoutCredits;
        Intrinsics.checkNotNullExpressionValue(layoutCredits, "layoutCredits");
        Iterator it2 = CollectionsKt.listOf((Object[]) new View[]{tvDescription, layoutCredits}).iterator();
        while (it2.hasNext()) {
            ((View) it2.next()).setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda7
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodDetailFragment.setupFocusListeners$lambda$1(this.f$0, view, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFocusListeners$lambda$0(VodDetailFragment vodDetailFragment, View view, boolean z) {
        Intrinsics.checkNotNull(view);
        vodDetailFragment.animateFocusScale(view, z);
        if (z) {
            vodDetailFragment.scrollToMakeVisible(view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFocusListeners$lambda$1(VodDetailFragment vodDetailFragment, View view, boolean z) {
        if (z) {
            Intrinsics.checkNotNull(view);
            vodDetailFragment.scrollToMakeVisible(view);
        }
    }

    private final void animateFocusScale(View view, boolean hasFocus) {
        float f = hasFocus ? this.FOCUS_SCALE : this.NORMAL_SCALE;
        view.animate().scaleX(f).scaleY(f).setDuration(this.FOCUS_ANIM_DURATION).setInterpolator(new DecelerateInterpolator()).start();
    }

    private final void scrollToMakeVisible(final View view) {
        if (this._binding == null) {
            return;
        }
        final NestedScrollView nestedScrollView = getBinding().contentLayout;
        if (!(nestedScrollView instanceof NestedScrollView)) {
            nestedScrollView = null;
        }
        if (nestedScrollView != null && isDescendantOf(view, nestedScrollView)) {
            view.post(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    VodDetailFragment.scrollToMakeVisible$lambda$0(view, nestedScrollView);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scrollToMakeVisible$lambda$0(View view, NestedScrollView nestedScrollView) {
        Rect rect = new Rect();
        view.getDrawingRect(rect);
        nestedScrollView.offsetDescendantRectToMyCoords(view, rect);
        int scrollY = nestedScrollView.getScrollY();
        int height = nestedScrollView.getHeight();
        if (rect.top < scrollY + 100) {
            nestedScrollView.smoothScrollTo(0, RangesKt.coerceAtLeast(rect.top - 100, 0));
        } else if (rect.bottom > (scrollY + height) - 100) {
            nestedScrollView.smoothScrollTo(0, (rect.bottom - height) + 100);
        }
    }

    private final boolean isDescendantOf(View view, ViewGroup parent) {
        for (ViewParent parent2 = view.getParent(); parent2 != null; parent2 = parent2.getParent()) {
            if (parent2 == parent) {
                return true;
            }
        }
        return false;
    }

    private final void setupKeyNavigation() {
        getBinding().getRoot().setFocusableInTouchMode(true);
        getBinding().getRoot().setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodDetailFragment.setupKeyNavigation$lambda$0(this.f$0, view, i, keyEvent);
            }
        });
        getBinding().btnBack.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodDetailFragment.setupKeyNavigation$lambda$1(this.f$0, view, i, keyEvent);
            }
        });
        getBinding().ivPoster.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodDetailFragment.setupKeyNavigation$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupKeyNavigation$lambda$0(VodDetailFragment vodDetailFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0 || i != 4) {
            return false;
        }
        vodDetailFragment.getParentFragmentManager().popBackStack();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupKeyNavigation$lambda$1(VodDetailFragment vodDetailFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 23 && i != 66) {
            return false;
        }
        vodDetailFragment.getParentFragmentManager().popBackStack();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupKeyNavigation$lambda$2(VodDetailFragment vodDetailFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 23 && i != 66) {
            return false;
        }
        vodDetailFragment.openFullscreenPoster();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateFocusNavigation() {
        int id;
        int id2;
        int id3;
        if (this._binding == null) {
            return;
        }
        int i = 0;
        boolean z = getBinding().btnPlay.getVisibility() == 0;
        boolean z2 = getBinding().btnResume.getVisibility() == 0;
        boolean z3 = getBinding().btnDownload.getVisibility() == 0;
        boolean z4 = getBinding().btnTrailer.getVisibility() == 0;
        boolean z5 = getBinding().layoutCredits.getVisibility() == 0;
        boolean z6 = getBinding().seasonsLayout.getVisibility() == 0;
        List listListOfNotNull = CollectionsKt.listOfNotNull((Object[]) new Button[]{z2 ? getBinding().btnResume : null, z ? getBinding().btnPlay : null, z3 ? getBinding().btnDownload : null, getBinding().btnWatchlist.getVisibility() == 0 ? getBinding().btnWatchlist : null});
        Button button = (Button) CollectionsKt.firstOrNull(listListOfNotNull);
        if (z5) {
            id = getBinding().layoutCredits.getId();
        } else if (z6) {
            id = getBinding().seasonsRecyclerView.getId();
        } else {
            id = getBinding().tvDescription.getId();
        }
        getBinding().ivPoster.setNextFocusUpId(getBinding().btnBack.getId());
        getBinding().ivPoster.setNextFocusRightId(button != null ? button.getId() : getBinding().tvDescription.getId());
        getBinding().ivPoster.setNextFocusDownId(z4 ? getBinding().btnTrailer.getId() : id);
        getBinding().ivPoster.setNextFocusLeftId(getBinding().ivPoster.getId());
        if (z4) {
            getBinding().btnTrailer.setNextFocusUpId(getBinding().ivPoster.getId());
            getBinding().btnTrailer.setNextFocusDownId(id);
            getBinding().btnTrailer.setNextFocusRightId(button != null ? button.getId() : getBinding().tvDescription.getId());
            getBinding().btnTrailer.setNextFocusLeftId(getBinding().btnTrailer.getId());
        }
        getBinding().btnBack.setNextFocusDownId(getBinding().ivPoster.getId());
        getBinding().btnBack.setNextFocusRightId(button != null ? button.getId() : getBinding().ivPoster.getId());
        int size = listListOfNotNull.size();
        while (i < size) {
            Button button2 = (Button) listListOfNotNull.get(i);
            button2.setNextFocusUpId(getBinding().btnBack.getId());
            button2.setNextFocusDownId(id);
            button2.setNextFocusLeftId(i > 0 ? ((Button) listListOfNotNull.get(i - 1)).getId() : getBinding().ivPoster.getId());
            button2.setNextFocusRightId(i < listListOfNotNull.size() - 1 ? ((Button) listListOfNotNull.get(i + 1)).getId() : button2.getId());
            i++;
        }
        if (button != null) {
            getBinding().tvDescription.setNextFocusUpId(button.getId());
        } else {
            getBinding().tvDescription.setNextFocusUpId(getBinding().ivPoster.getId());
        }
        TextView textView = getBinding().tvDescription;
        if (z5) {
            id2 = getBinding().layoutCredits.getId();
        } else if (z6) {
            id2 = getBinding().seasonsRecyclerView.getId();
        } else {
            id2 = getBinding().tvDescription.getId();
        }
        textView.setNextFocusDownId(id2);
        getBinding().layoutCredits.setNextFocusUpId(getBinding().tvDescription.getId());
        LinearLayout linearLayout = getBinding().layoutCredits;
        if (z6) {
            id3 = getBinding().seasonsRecyclerView.getId();
        } else {
            id3 = getBinding().layoutCredits.getId();
        }
        linearLayout.setNextFocusDownId(id3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleEpisodeSortOrder() {
        SeasonAdapter seasonAdapter = this.seasonAdapter;
        if (seasonAdapter == null) {
            return;
        }
        List<Season> currentList = seasonAdapter.getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        if (currentList.isEmpty()) {
            return;
        }
        this.isEpisodesReversed = !this.isEpisodesReversed;
        getBinding().btnReverseEpisodes.setText(this.isEpisodesReversed ? "⇅ İlk Bölümden Sona" : "⇅ Son Bölümden Başa");
        List<Season> list = currentList;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (Season season : list) {
            Intrinsics.checkNotNull(season);
            arrayList.add(Season.copy$default(season, 0, null, CollectionsKt.reversed(season.getEpisodes()), null, null, 27, null));
        }
        seasonAdapter.submitList(arrayList, new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VodDetailFragment.toggleEpisodeSortOrder$lambda$1(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void toggleEpisodeSortOrder$lambda$1(final VodDetailFragment vodDetailFragment) {
        FragmentVodDetailBinding fragmentVodDetailBinding = vodDetailFragment._binding;
        if (fragmentVodDetailBinding == null) {
            return;
        }
        fragmentVodDetailBinding.seasonsRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                VodDetailFragment.toggleEpisodeSortOrder$lambda$1$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void toggleEpisodeSortOrder$lambda$1$0(VodDetailFragment vodDetailFragment) {
        RecyclerView.LayoutManager layoutManager;
        RecyclerView recyclerView;
        FragmentVodDetailBinding fragmentVodDetailBinding = vodDetailFragment._binding;
        if (fragmentVodDetailBinding == null || (layoutManager = fragmentVodDetailBinding.seasonsRecyclerView.getLayoutManager()) == null) {
            return;
        }
        int childCount = layoutManager.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = layoutManager.getChildAt(i);
            if (childAt != null && (recyclerView = (RecyclerView) childAt.findViewById(R.id.channel_recycler_view)) != null) {
                recyclerView.scrollToPosition(0);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleWatchlist() {
        VodDao vodDao;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null || (vodDao = getVodDao()) == null) {
            return;
        }
        VodItem item = vodItemWithSource.getItem();
        VodSource source = vodItemWithSource.getSource();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new C07101(vodDao, source, item, this, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$toggleWatchlist$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$toggleWatchlist$1", f = "VodDetailFragment.kt", i = {1, 2, 2, 3}, l = {449, 451, 460, 462}, m = "invokeSuspend", n = {"inList", "watchlistItem", "inList", "inList"}, s = {"Z$0", "L$0", "Z$0", "Z$0"}, v = 1)
    static final class C07101 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ VodItem $item;
        final /* synthetic */ VodSource $source;
        Object L$0;
        boolean Z$0;
        int label;
        final /* synthetic */ VodDetailFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07101(VodDao vodDao, VodSource vodSource, VodItem vodItem, VodDetailFragment vodDetailFragment, Continuation<? super C07101> continuation) {
            super(2, continuation);
            this.$dao = vodDao;
            this.$source = vodSource;
            this.$item = vodItem;
            this.this$0 = vodDetailFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07101(this.$dao, this.$source, this.$item, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07101) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:29:0x00c1 A[PHI: r2
          0x00c1: PHI (r2v6 boolean) = (r2v5 boolean), (r2v5 boolean), (r2v10 boolean) binds: [B:27:0x00be, B:21:0x0076, B:13:0x002c] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code restructure failed: missing block: B:30:0x00de, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.C07101.C01781(r16.this$0, r2, null), r16) == r1) goto L31;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                Method dump skipped, instruction units count: 228
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C07101.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$toggleWatchlist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$toggleWatchlist$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01781 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $inList;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01781(VodDetailFragment vodDetailFragment, boolean z, Continuation<? super C01781> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$inList = z;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01781(this.this$0, this.$inList, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01781) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.isInWatchlistState = !this.$inList;
                this.this$0.updateWatchlistButtonState(!this.$inList);
                MainActivity mainActivity = this.this$0.getMainActivity();
                if (mainActivity != null) {
                    MainActivityTvHomeKt.refreshWatchlistChannel(mainActivity);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateWatchlistButtonState(boolean inList) {
        if (this._binding == null) {
            return;
        }
        this.isInWatchlistState = inList;
        if (inList) {
            getBinding().btnWatchlist.setText("✓ Listemde");
            getBinding().btnWatchlist.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_check, 0, 0, 0);
        } else {
            getBinding().btnWatchlist.setText("+ Sonra İzle");
            getBinding().btnWatchlist.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_add, 0, 0, 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openTrailer() {
        VodItem item;
        String str = this.currentTrailerUrl;
        if (str == null) {
            return;
        }
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(str);
        if (strExtractVideoId != null) {
            VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
            getParentFragmentManager().beginTransaction().replace(R.id.main_content, YouTubePlayerFragment.Companion.newInstance$default(YouTubePlayerFragment.INSTANCE, strExtractVideoId, (vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null) ? null : item.getName(), null, null, true, 12, null)).addToBackStack("vod_trailer").commit();
            return;
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
            intent.addFlags(268435456);
            startActivity(intent);
        } catch (Exception unused) {
            Toast.makeText(getContext(), getString(R.string.toast_trailer_could_not_open), 0).show();
        }
    }

    private final String extractYouTubeVideoId(String url) {
        return YouTubeHelper.INSTANCE.extractVideoId(url);
    }

    private final void setupBottomNavFocusInterceptor() {
        final View viewFindViewById;
        FragmentActivity activity = getActivity();
        if (activity == null || (viewFindViewById = activity.findViewById(R.id.bottom_navigation)) == null) {
            return;
        }
        viewFindViewById.post(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.attachKeyListenerToChildren(viewFindViewById);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void attachKeyListenerToChildren(View view) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt = viewGroup.getChildAt(i);
                Intrinsics.checkNotNullExpressionValue(childAt, "getChildAt(...)");
                attachKeyListenerToChildren(childAt);
            }
        }
        if (view.isFocusable()) {
            view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda27
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i2, KeyEvent keyEvent) {
                    return VodDetailFragment.attachKeyListenerToChildren$lambda$0(this.f$0, view2, i2, keyEvent);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean attachKeyListenerToChildren$lambda$0(VodDetailFragment vodDetailFragment, View view, int i, KeyEvent keyEvent) {
        if (vodDetailFragment._binding != null && vodDetailFragment.isAdded() && keyEvent.getAction() == 0 && i == 19) {
            return vodDetailFragment.handleUpKeyToFirstEpisode();
        }
        return false;
    }

    private final boolean handleUpKeyToFirstEpisode() {
        ImageButton imageButton;
        VodItem item;
        if (this._binding == null || !isAdded()) {
            return false;
        }
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (Intrinsics.areEqual((vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null) ? null : item.getType(), "series")) {
            SeasonAdapter seasonAdapter = this.seasonAdapter;
            if ((seasonAdapter != null ? seasonAdapter.getItemCount() : 0) > 0) {
                focusFirstEpisode();
                return true;
            }
        }
        if (getBinding().btnTrailer.getVisibility() == 0) {
            Button btnTrailer = getBinding().btnTrailer;
            Intrinsics.checkNotNullExpressionValue(btnTrailer, "btnTrailer");
            imageButton = btnTrailer;
        } else if (getBinding().btnResume.getVisibility() == 0) {
            Button btnResume = getBinding().btnResume;
            Intrinsics.checkNotNullExpressionValue(btnResume, "btnResume");
            imageButton = btnResume;
        } else if (getBinding().btnPlay.getVisibility() == 0) {
            Button btnPlay = getBinding().btnPlay;
            Intrinsics.checkNotNullExpressionValue(btnPlay, "btnPlay");
            imageButton = btnPlay;
        } else {
            ImageButton btnBack = getBinding().btnBack;
            Intrinsics.checkNotNullExpressionValue(btnBack, "btnBack");
            imageButton = btnBack;
        }
        imageButton.requestFocus();
        return true;
    }

    private final void focusFirstEpisode() {
        if (this._binding == null || !isAdded()) {
            return;
        }
        if (getBinding().contentLayout instanceof NestedScrollView) {
            NestedScrollView nestedScrollView = getBinding().contentLayout;
            Intrinsics.checkNotNull(nestedScrollView, "null cannot be cast to non-null type androidx.core.widget.NestedScrollView");
            nestedScrollView.smoothScrollTo(0, 0);
        } else {
            getBinding().contentLayout.scrollTo(0, 0);
        }
        getBinding().seasonsRecyclerView.postDelayed(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                VodDetailFragment.focusFirstEpisode$lambda$0(this.f$0);
            }
        }, 100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusFirstEpisode$lambda$0(final VodDetailFragment vodDetailFragment) {
        if (vodDetailFragment._binding == null || !vodDetailFragment.isAdded()) {
            return;
        }
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = vodDetailFragment.getBinding().seasonsRecyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition instanceof SeasonAdapter.SeasonViewHolder) {
            final RecyclerView channelRecyclerView = ((SeasonAdapter.SeasonViewHolder) viewHolderFindViewHolderForAdapterPosition).getBinding().channelRecyclerView;
            Intrinsics.checkNotNullExpressionValue(channelRecyclerView, "channelRecyclerView");
            RecyclerView.LayoutManager layoutManager = channelRecyclerView.getLayoutManager();
            final LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
            if (linearLayoutManager != null) {
                linearLayoutManager.scrollToPositionWithOffset(0, 0);
            }
            channelRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    VodDetailFragment.focusFirstEpisode$lambda$0$0(this.f$0, linearLayoutManager, channelRecyclerView);
                }
            });
            return;
        }
        if (vodDetailFragment._binding != null) {
            vodDetailFragment.getBinding().seasonsRecyclerView.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusFirstEpisode$lambda$0$0(VodDetailFragment vodDetailFragment, LinearLayoutManager linearLayoutManager, RecyclerView recyclerView) {
        if (vodDetailFragment._binding == null || !vodDetailFragment.isAdded()) {
            return;
        }
        View viewFindViewByPosition = linearLayoutManager != null ? linearLayoutManager.findViewByPosition(0) : null;
        if (viewFindViewByPosition != null) {
            viewFindViewByPosition.requestFocus();
            return;
        }
        View childAt = recyclerView.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    private final void setupSeasonRecyclerView() {
        this.seasonAdapter = new SeasonAdapter(new Function1() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDetailFragment.setupSeasonRecyclerView$lambda$0(this.f$0, (Episode) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDetailFragment.setupSeasonRecyclerView$lambda$1(this.f$0, (Episode) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodDetailFragment.setupSeasonRecyclerView$lambda$2(this.f$0, (Episode) obj);
            }
        });
        RecyclerView recyclerView = getBinding().seasonsRecyclerView;
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        recyclerView.setAdapter(this.seasonAdapter);
        recyclerView.setNestedScrollingEnabled(false);
        recyclerView.setHasFixedSize(false);
        recyclerView.setFocusable(false);
        recyclerView.setDescendantFocusability(262144);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSeasonRecyclerView$lambda$0(VodDetailFragment vodDetailFragment, Episode episode) {
        Intrinsics.checkNotNullParameter(episode, "episode");
        Log.d("VodDetailFragment", "Bölüm tıklandı: " + episode.getTitle());
        vodDetailFragment.handleEpisodeClick(episode);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSeasonRecyclerView$lambda$1(VodDetailFragment vodDetailFragment, Episode episode) {
        Intrinsics.checkNotNullParameter(episode, "episode");
        Log.d("VodDetailFragment", "Bölüm indirme/oynatma tıklandı: " + episode.getTitle());
        vodDetailFragment.handleEpisodeDownloadClick(episode);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSeasonRecyclerView$lambda$2(VodDetailFragment vodDetailFragment, Episode episode) {
        Intrinsics.checkNotNullParameter(episode, "episode");
        Log.d("VodDetailFragment", "Bölüm uzun basıldı: " + episode.getTitle());
        vodDetailFragment.handleEpisodeLongClick(episode);
        return Unit.INSTANCE;
    }

    private final void setupScrollListenerForTV() {
        if (getBinding().contentLayout instanceof NestedScrollView) {
            NestedScrollView nestedScrollView = getBinding().contentLayout;
            Intrinsics.checkNotNull(nestedScrollView, "null cannot be cast to non-null type androidx.core.widget.NestedScrollView");
            nestedScrollView.setOnScrollChangeListener(new NestedScrollView.OnScrollChangeListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda29
                @Override // androidx.core.widget.NestedScrollView.OnScrollChangeListener
                public final void onScrollChange(NestedScrollView nestedScrollView2, int i, int i2, int i3, int i4) {
                    VodDetailFragment.setupScrollListenerForTV$lambda$0(this.f$0, nestedScrollView2, i, i2, i3, i4);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupScrollListenerForTV$lambda$0(VodDetailFragment vodDetailFragment, NestedScrollView v, int i, int i2, int i3, int i4) {
        Intrinsics.checkNotNullParameter(v, "v");
        if (vodDetailFragment.hasAutoFocusedEpisodes) {
            return;
        }
        SeasonAdapter seasonAdapter = vodDetailFragment.seasonAdapter;
        if (seasonAdapter == null || seasonAdapter.getItemCount() != 0) {
            Rect rect = new Rect();
            vodDetailFragment.getBinding().contentLayout.getHitRect(rect);
            if (vodDetailFragment.getBinding().seasonsRecyclerView.getLocalVisibleRect(rect)) {
                vodDetailFragment.tryFocusFirstEpisodeFromScroll();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void tryFocusFirstEpisodeFromScroll() {
        int iFindFirstVisibleItemPosition;
        View childAt;
        if (this.hasAutoFocusedEpisodes) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = getBinding().seasonsRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null || (iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition()) == -1) {
            return;
        }
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = getBinding().seasonsRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
        if (viewHolderFindViewHolderForAdapterPosition instanceof SeasonAdapter.SeasonViewHolder) {
            RecyclerView channelRecyclerView = ((SeasonAdapter.SeasonViewHolder) viewHolderFindViewHolderForAdapterPosition).getBinding().channelRecyclerView;
            Intrinsics.checkNotNullExpressionValue(channelRecyclerView, "channelRecyclerView");
            if (channelRecyclerView.getChildCount() <= 0 || (childAt = channelRecyclerView.getChildAt(0)) == null) {
                return;
            }
            childAt.requestFocus();
            this.hasAutoFocusedEpisodes = true;
        }
    }

    private final void observeVodItemWithSource() {
        if (this.itemStreamId != null && this.sourceId != -1) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C07041(null), 3, null);
        } else {
            Log.w("VodDetailFragment", "Eksik argüman: streamId veya sourceId null.");
            showUnavailableState$default(this, null, null, null, 7, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$observeVodItemWithSource$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$observeVodItemWithSource$1", f = "VodDetailFragment.kt", i = {1}, l = {666, 673}, m = "invokeSuspend", n = {"resolvedItem"}, s = {"L$0"}, v = 1)
    static final class C07041 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        int label;

        C07041(Continuation<? super C07041> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C07041(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07041) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:88:0x021a  */
        /* JADX WARN: Code restructure failed: missing block: B:20:0x0075, code lost:
        
            if (r15 == r0) goto L21;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) throws java.io.IOException {
            /*
                Method dump skipped, instruction units count: 770
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C07041.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:100:0x02d8  */
    /* JADX WARN: Code duplicated, block: B:102:0x02e6  */
    /* JADX WARN: Code duplicated, block: B:105:0x0307  */
    /* JADX WARN: Code duplicated, block: B:34:0x0145 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x0146  */
    /* JADX WARN: Code duplicated, block: B:38:0x015d  */
    /* JADX WARN: Code duplicated, block: B:42:0x0177  */
    /* JADX WARN: Code duplicated, block: B:45:0x0181  */
    /* JADX WARN: Code duplicated, block: B:47:0x018b  */
    /* JADX WARN: Code duplicated, block: B:49:0x0193  */
    /* JADX WARN: Code duplicated, block: B:54:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:58:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:60:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:63:0x020b  */
    /* JADX WARN: Code duplicated, block: B:65:0x0216  */
    /* JADX WARN: Code duplicated, block: B:69:0x022f  */
    /* JADX WARN: Code duplicated, block: B:72:0x0234 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:73:0x0235  */
    /* JADX WARN: Code duplicated, block: B:76:0x0252  */
    /* JADX WARN: Code duplicated, block: B:79:0x025a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code duplicated, block: B:81:0x0264  */
    /* JADX WARN: Code duplicated, block: B:83:0x026c  */
    /* JADX WARN: Code duplicated, block: B:88:0x029e  */
    /* JADX WARN: Code duplicated, block: B:92:0x02ac A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:93:0x02ae  */
    /* JADX WARN: Code duplicated, block: B:96:0x02d1  */
    /* JADX WARN: Instruction removed from duplicated block: B:58:0x01d2, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v25, types: [T, com.gunes.tv.VodSource] */
    /* JADX WARN: Type inference failed for: r13v5, types: [T, com.gunes.tv.VodSource] */
    public final Object resolveInitialVodItem(Continuation<? super VodItemWithSource> continuation) {
        C07081 c07081;
        String str;
        Ref.ObjectRef objectRef;
        VodDao vodDao;
        String str2;
        Ref.ObjectRef objectRef2;
        ?? r13;
        Ref.ObjectRef objectRef3;
        String str3;
        VodDao vodDao2;
        WatchlistItem watchlistItem;
        Object objResolveVodItemForSourceStream;
        WatchlistItem watchlistItem2;
        VodDao vodDao3;
        String str4;
        Ref.ObjectRef objectRef4;
        VodItem vodItem;
        MainActivity mainActivity;
        WatchlistItem watchlistItem3;
        Ref.ObjectRef objectRef5;
        Ref.ObjectRef objectRef6;
        String str5;
        VodDao vodDao4;
        VodItem vodItem2;
        Ref.ObjectRef objectRef7;
        Ref.ObjectRef objectRef8;
        ?? r14;
        WatchlistItem watchlistItem4;
        Ref.ObjectRef objectRef9;
        String str6;
        VodDao vodDao5;
        VodItem vodItem3;
        String str7;
        VodDao vodDao6;
        VodItem vodItem4;
        Ref.ObjectRef objectRef10;
        VodItem vodItem5;
        VodItem vodItem6;
        Ref.ObjectRef objectRef11;
        if (continuation instanceof C07081) {
            c07081 = (C07081) continuation;
            if ((c07081.label & Integer.MIN_VALUE) != 0) {
                c07081.label -= Integer.MIN_VALUE;
            } else {
                c07081 = new C07081(continuation);
            }
        } else {
            c07081 = new C07081(continuation);
        }
        Object watchlistItemBySourceAndStreamId = c07081.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (c07081.label) {
            case 0:
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                VodDao vodDao7 = getVodDao();
                if (vodDao7 == null || (str = this.itemStreamId) == null) {
                    return null;
                }
                objectRef = new Ref.ObjectRef();
                int i = this.sourceId;
                c07081.L$0 = vodDao7;
                c07081.L$1 = str;
                c07081.L$2 = objectRef;
                c07081.L$3 = objectRef;
                c07081.label = 1;
                Object sourceById = vodDao7.getSourceById(i, c07081);
                if (sourceById != coroutine_suspended) {
                    vodDao = vodDao7;
                    watchlistItemBySourceAndStreamId = sourceById;
                    str2 = str;
                    objectRef2 = objectRef;
                    r13 = (VodSource) watchlistItemBySourceAndStreamId;
                    if (r13 == 0) {
                        return null;
                    }
                    objectRef2.element = r13;
                    int i2 = this.sourceId;
                    c07081.L$0 = vodDao;
                    c07081.L$1 = str2;
                    c07081.L$2 = objectRef;
                    c07081.L$3 = null;
                    c07081.label = 2;
                    watchlistItemBySourceAndStreamId = vodDao.getWatchlistItemBySourceAndStreamId(i2, str2, c07081);
                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                        objectRef3 = objectRef;
                        str3 = str2;
                        vodDao2 = vodDao;
                        watchlistItem = (WatchlistItem) watchlistItemBySourceAndStreamId;
                        int i3 = this.sourceId;
                        c07081.L$0 = vodDao2;
                        c07081.L$1 = str3;
                        c07081.L$2 = objectRef3;
                        c07081.L$3 = watchlistItem;
                        c07081.label = 3;
                        objResolveVodItemForSourceStream = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao2, i3, str3, c07081);
                        if (objResolveVodItemForSourceStream != coroutine_suspended) {
                            Ref.ObjectRef objectRef12 = objectRef3;
                            watchlistItem2 = watchlistItem;
                            watchlistItemBySourceAndStreamId = objResolveVodItemForSourceStream;
                            vodDao3 = vodDao2;
                            str4 = str3;
                            objectRef4 = objectRef12;
                            vodItem = (VodItem) watchlistItemBySourceAndStreamId;
                            if (vodItem != null) {
                                if (!Intrinsics.areEqual(vodItem.getStreamId(), str4)) {
                                    this.itemStreamId = vodItem.getStreamId();
                                    if (watchlistItem2 != null && !Intrinsics.areEqual(watchlistItem2.getStreamId(), vodItem.getStreamId())) {
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str4);
                                        c07081.L$2 = objectRef4;
                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem2);
                                        c07081.L$4 = vodItem;
                                        c07081.I$0 = 0;
                                        c07081.label = 4;
                                        if (repairWatchlistReference(watchlistItem2, vodItem, c07081) != coroutine_suspended) {
                                            vodItem2 = vodItem;
                                            objectRef7 = objectRef4;
                                            vodItem = vodItem2;
                                            objectRef4 = objectRef7;
                                        }
                                    }
                                }
                                return new VodItemWithSource(vodItem, (VodSource) objectRef4.element);
                            }
                            Log.w("VodDetailFragment", "İlk DB eşleşmesi bulunamadı, source refresh denenecek. sourceId=" + this.sourceId + ", streamId=" + str4);
                            mainActivity = getMainActivity();
                            if (mainActivity != null) {
                                int i4 = this.sourceId;
                                c07081.L$0 = vodDao3;
                                c07081.L$1 = str4;
                                c07081.L$2 = objectRef4;
                                c07081.L$3 = watchlistItem2;
                                c07081.label = 5;
                                watchlistItemBySourceAndStreamId = MainActivityXtreamParserKt.fetchVodContent(mainActivity, i4, true, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    objectRef6 = objectRef4;
                                    str5 = str4;
                                    vodDao4 = vodDao3;
                                    Ref.ObjectRef objectRef13 = objectRef6;
                                    watchlistItem3 = watchlistItem2;
                                    objectRef5 = objectRef13;
                                    vodDao3 = vodDao4;
                                    str4 = str5;
                                    int i5 = this.sourceId;
                                    c07081.L$0 = vodDao3;
                                    c07081.L$1 = str4;
                                    c07081.L$2 = objectRef5;
                                    c07081.L$3 = watchlistItem3;
                                    c07081.L$4 = objectRef5;
                                    c07081.label = 6;
                                    watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i5, c07081);
                                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                        objectRef8 = objectRef5;
                                        r14 = (VodSource) watchlistItemBySourceAndStreamId;
                                        if (r14 == 0) {
                                            return null;
                                        }
                                        objectRef5.element = r14;
                                        int i6 = this.sourceId;
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                        c07081.L$1 = str4;
                                        c07081.L$2 = objectRef8;
                                        c07081.L$3 = watchlistItem3;
                                        c07081.L$4 = null;
                                        c07081.label = 7;
                                        watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i6, str4, c07081);
                                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                            watchlistItem4 = watchlistItem3;
                                            objectRef9 = objectRef8;
                                            str6 = str4;
                                            vodDao5 = vodDao3;
                                            vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                            if (vodItem3 != null) {
                                                if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                                    this.itemStreamId = vodItem3.getStreamId();
                                                    if (watchlistItem4 != null && !Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem3.getStreamId())) {
                                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                        c07081.L$2 = objectRef9;
                                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                        c07081.L$4 = vodItem3;
                                                        c07081.I$0 = 0;
                                                        c07081.label = 8;
                                                        if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                            vodItem4 = vodItem3;
                                                            objectRef10 = objectRef9;
                                                            vodItem3 = vodItem4;
                                                            objectRef9 = objectRef10;
                                                        }
                                                    }
                                                }
                                                return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                            }
                                            if (watchlistItem4 != null) {
                                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                c07081.L$2 = objectRef9;
                                                c07081.L$3 = watchlistItem4;
                                                c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                c07081.I$0 = 0;
                                                c07081.label = 9;
                                                watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                                    str7 = str6;
                                                    vodDao6 = vodDao5;
                                                    vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                                    if (vodItem5 != null) {
                                                        if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                            c07081.L$2 = objectRef9;
                                                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                            c07081.L$4 = vodItem5;
                                                            c07081.label = 10;
                                                            if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                                vodItem6 = vodItem5;
                                                                objectRef11 = objectRef9;
                                                                this.itemStreamId = vodItem6.getStreamId();
                                                                vodItem5 = vodItem6;
                                                                objectRef9 = objectRef11;
                                                            }
                                                        }
                                                        return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                                    }
                                                }
                                            }
                                            return null;
                                        }
                                    }
                                }
                            } else {
                                watchlistItem3 = watchlistItem2;
                                objectRef5 = objectRef4;
                                int i7 = this.sourceId;
                                c07081.L$0 = vodDao3;
                                c07081.L$1 = str4;
                                c07081.L$2 = objectRef5;
                                c07081.L$3 = watchlistItem3;
                                c07081.L$4 = objectRef5;
                                c07081.label = 6;
                                watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i7, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    objectRef8 = objectRef5;
                                    r14 = (VodSource) watchlistItemBySourceAndStreamId;
                                    if (r14 == 0) {
                                        return null;
                                    }
                                    objectRef5.element = r14;
                                    int i8 = this.sourceId;
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                    c07081.L$1 = str4;
                                    c07081.L$2 = objectRef8;
                                    c07081.L$3 = watchlistItem3;
                                    c07081.L$4 = null;
                                    c07081.label = 7;
                                    watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i8, str4, c07081);
                                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                        watchlistItem4 = watchlistItem3;
                                        objectRef9 = objectRef8;
                                        str6 = str4;
                                        vodDao5 = vodDao3;
                                        vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                        if (vodItem3 != null) {
                                            if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                                this.itemStreamId = vodItem3.getStreamId();
                                                if (watchlistItem4 != null) {
                                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                    c07081.L$2 = objectRef9;
                                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                    c07081.L$4 = vodItem3;
                                                    c07081.I$0 = 0;
                                                    c07081.label = 8;
                                                    if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                        vodItem4 = vodItem3;
                                                        objectRef10 = objectRef9;
                                                        vodItem3 = vodItem4;
                                                        objectRef9 = objectRef10;
                                                    }
                                                }
                                            }
                                            return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                        }
                                        if (watchlistItem4 != null) {
                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                            c07081.L$2 = objectRef9;
                                            c07081.L$3 = watchlistItem4;
                                            c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                            c07081.I$0 = 0;
                                            c07081.label = 9;
                                            watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                                str7 = str6;
                                                vodDao6 = vodDao5;
                                                vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                                if (vodItem5 != null) {
                                                    if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                        c07081.L$2 = objectRef9;
                                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                        c07081.L$4 = vodItem5;
                                                        c07081.label = 10;
                                                        if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                            vodItem6 = vodItem5;
                                                            objectRef11 = objectRef9;
                                                            this.itemStreamId = vodItem6.getStreamId();
                                                            vodItem5 = vodItem6;
                                                            objectRef9 = objectRef11;
                                                        }
                                                    }
                                                    return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                                }
                                            }
                                        }
                                        return null;
                                    }
                                }
                            }
                        }
                    }
                }
                return coroutine_suspended;
            case 1:
                objectRef2 = (Ref.ObjectRef) c07081.L$3;
                objectRef = (Ref.ObjectRef) c07081.L$2;
                str2 = (String) c07081.L$1;
                vodDao = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                r13 = (VodSource) watchlistItemBySourceAndStreamId;
                if (r13 == 0) {
                    return null;
                }
                objectRef2.element = r13;
                int i9 = this.sourceId;
                c07081.L$0 = vodDao;
                c07081.L$1 = str2;
                c07081.L$2 = objectRef;
                c07081.L$3 = null;
                c07081.label = 2;
                watchlistItemBySourceAndStreamId = vodDao.getWatchlistItemBySourceAndStreamId(i9, str2, c07081);
                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                    objectRef3 = objectRef;
                    str3 = str2;
                    vodDao2 = vodDao;
                    watchlistItem = (WatchlistItem) watchlistItemBySourceAndStreamId;
                    int i10 = this.sourceId;
                    c07081.L$0 = vodDao2;
                    c07081.L$1 = str3;
                    c07081.L$2 = objectRef3;
                    c07081.L$3 = watchlistItem;
                    c07081.label = 3;
                    objResolveVodItemForSourceStream = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao2, i10, str3, c07081);
                    if (objResolveVodItemForSourceStream != coroutine_suspended) {
                        Ref.ObjectRef objectRef14 = objectRef3;
                        watchlistItem2 = watchlistItem;
                        watchlistItemBySourceAndStreamId = objResolveVodItemForSourceStream;
                        vodDao3 = vodDao2;
                        str4 = str3;
                        objectRef4 = objectRef14;
                        vodItem = (VodItem) watchlistItemBySourceAndStreamId;
                        if (vodItem != null) {
                            if (!Intrinsics.areEqual(vodItem.getStreamId(), str4)) {
                                this.itemStreamId = vodItem.getStreamId();
                                if (watchlistItem2 != null) {
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str4);
                                    c07081.L$2 = objectRef4;
                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem2);
                                    c07081.L$4 = vodItem;
                                    c07081.I$0 = 0;
                                    c07081.label = 4;
                                    if (repairWatchlistReference(watchlistItem2, vodItem, c07081) != coroutine_suspended) {
                                        vodItem2 = vodItem;
                                        objectRef7 = objectRef4;
                                        vodItem = vodItem2;
                                        objectRef4 = objectRef7;
                                    }
                                }
                            }
                            return new VodItemWithSource(vodItem, (VodSource) objectRef4.element);
                        }
                        Log.w("VodDetailFragment", "İlk DB eşleşmesi bulunamadı, source refresh denenecek. sourceId=" + this.sourceId + ", streamId=" + str4);
                        mainActivity = getMainActivity();
                        if (mainActivity != null) {
                            int i11 = this.sourceId;
                            c07081.L$0 = vodDao3;
                            c07081.L$1 = str4;
                            c07081.L$2 = objectRef4;
                            c07081.L$3 = watchlistItem2;
                            c07081.label = 5;
                            watchlistItemBySourceAndStreamId = MainActivityXtreamParserKt.fetchVodContent(mainActivity, i11, true, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                objectRef6 = objectRef4;
                                str5 = str4;
                                vodDao4 = vodDao3;
                                Ref.ObjectRef objectRef15 = objectRef6;
                                watchlistItem3 = watchlistItem2;
                                objectRef5 = objectRef15;
                                vodDao3 = vodDao4;
                                str4 = str5;
                                int i12 = this.sourceId;
                                c07081.L$0 = vodDao3;
                                c07081.L$1 = str4;
                                c07081.L$2 = objectRef5;
                                c07081.L$3 = watchlistItem3;
                                c07081.L$4 = objectRef5;
                                c07081.label = 6;
                                watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i12, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    objectRef8 = objectRef5;
                                    r14 = (VodSource) watchlistItemBySourceAndStreamId;
                                    if (r14 == 0) {
                                        return null;
                                    }
                                    objectRef5.element = r14;
                                    int i13 = this.sourceId;
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                    c07081.L$1 = str4;
                                    c07081.L$2 = objectRef8;
                                    c07081.L$3 = watchlistItem3;
                                    c07081.L$4 = null;
                                    c07081.label = 7;
                                    watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i13, str4, c07081);
                                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                        watchlistItem4 = watchlistItem3;
                                        objectRef9 = objectRef8;
                                        str6 = str4;
                                        vodDao5 = vodDao3;
                                        vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                        if (vodItem3 != null) {
                                            if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                                this.itemStreamId = vodItem3.getStreamId();
                                                if (watchlistItem4 != null) {
                                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                    c07081.L$2 = objectRef9;
                                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                    c07081.L$4 = vodItem3;
                                                    c07081.I$0 = 0;
                                                    c07081.label = 8;
                                                    if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                        vodItem4 = vodItem3;
                                                        objectRef10 = objectRef9;
                                                        vodItem3 = vodItem4;
                                                        objectRef9 = objectRef10;
                                                    }
                                                }
                                            }
                                            return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                        }
                                        if (watchlistItem4 != null) {
                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                            c07081.L$2 = objectRef9;
                                            c07081.L$3 = watchlistItem4;
                                            c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                            c07081.I$0 = 0;
                                            c07081.label = 9;
                                            watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                                str7 = str6;
                                                vodDao6 = vodDao5;
                                                vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                                if (vodItem5 != null) {
                                                    if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                        c07081.L$2 = objectRef9;
                                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                        c07081.L$4 = vodItem5;
                                                        c07081.label = 10;
                                                        if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                            vodItem6 = vodItem5;
                                                            objectRef11 = objectRef9;
                                                            this.itemStreamId = vodItem6.getStreamId();
                                                            vodItem5 = vodItem6;
                                                            objectRef9 = objectRef11;
                                                        }
                                                    }
                                                    return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                                }
                                            }
                                        }
                                        return null;
                                    }
                                }
                            }
                        } else {
                            watchlistItem3 = watchlistItem2;
                            objectRef5 = objectRef4;
                            int i14 = this.sourceId;
                            c07081.L$0 = vodDao3;
                            c07081.L$1 = str4;
                            c07081.L$2 = objectRef5;
                            c07081.L$3 = watchlistItem3;
                            c07081.L$4 = objectRef5;
                            c07081.label = 6;
                            watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i14, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                objectRef8 = objectRef5;
                                r14 = (VodSource) watchlistItemBySourceAndStreamId;
                                if (r14 == 0) {
                                    return null;
                                }
                                objectRef5.element = r14;
                                int i15 = this.sourceId;
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                c07081.L$1 = str4;
                                c07081.L$2 = objectRef8;
                                c07081.L$3 = watchlistItem3;
                                c07081.L$4 = null;
                                c07081.label = 7;
                                watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i15, str4, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    watchlistItem4 = watchlistItem3;
                                    objectRef9 = objectRef8;
                                    str6 = str4;
                                    vodDao5 = vodDao3;
                                    vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                    if (vodItem3 != null) {
                                        if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                            this.itemStreamId = vodItem3.getStreamId();
                                            if (watchlistItem4 != null) {
                                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                c07081.L$2 = objectRef9;
                                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                c07081.L$4 = vodItem3;
                                                c07081.I$0 = 0;
                                                c07081.label = 8;
                                                if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                    vodItem4 = vodItem3;
                                                    objectRef10 = objectRef9;
                                                    vodItem3 = vodItem4;
                                                    objectRef9 = objectRef10;
                                                }
                                            }
                                        }
                                        return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                    }
                                    if (watchlistItem4 != null) {
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                        c07081.L$2 = objectRef9;
                                        c07081.L$3 = watchlistItem4;
                                        c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                        c07081.I$0 = 0;
                                        c07081.label = 9;
                                        watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                            str7 = str6;
                                            vodDao6 = vodDao5;
                                            vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                            if (vodItem5 != null) {
                                                if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                    c07081.L$2 = objectRef9;
                                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                    c07081.L$4 = vodItem5;
                                                    c07081.label = 10;
                                                    if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                        vodItem6 = vodItem5;
                                                        objectRef11 = objectRef9;
                                                        this.itemStreamId = vodItem6.getStreamId();
                                                        vodItem5 = vodItem6;
                                                        objectRef9 = objectRef11;
                                                    }
                                                }
                                                return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                            }
                                        }
                                    }
                                    return null;
                                }
                            }
                        }
                    }
                }
                return coroutine_suspended;
            case 2:
                objectRef3 = (Ref.ObjectRef) c07081.L$2;
                str3 = (String) c07081.L$1;
                vodDao2 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                watchlistItem = (WatchlistItem) watchlistItemBySourceAndStreamId;
                int i16 = this.sourceId;
                c07081.L$0 = vodDao2;
                c07081.L$1 = str3;
                c07081.L$2 = objectRef3;
                c07081.L$3 = watchlistItem;
                c07081.label = 3;
                objResolveVodItemForSourceStream = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao2, i16, str3, c07081);
                if (objResolveVodItemForSourceStream != coroutine_suspended) {
                    Ref.ObjectRef objectRef16 = objectRef3;
                    watchlistItem2 = watchlistItem;
                    watchlistItemBySourceAndStreamId = objResolveVodItemForSourceStream;
                    vodDao3 = vodDao2;
                    str4 = str3;
                    objectRef4 = objectRef16;
                    vodItem = (VodItem) watchlistItemBySourceAndStreamId;
                    if (vodItem != null) {
                        if (!Intrinsics.areEqual(vodItem.getStreamId(), str4)) {
                            this.itemStreamId = vodItem.getStreamId();
                            if (watchlistItem2 != null) {
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str4);
                                c07081.L$2 = objectRef4;
                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem2);
                                c07081.L$4 = vodItem;
                                c07081.I$0 = 0;
                                c07081.label = 4;
                                if (repairWatchlistReference(watchlistItem2, vodItem, c07081) != coroutine_suspended) {
                                    vodItem2 = vodItem;
                                    objectRef7 = objectRef4;
                                    vodItem = vodItem2;
                                    objectRef4 = objectRef7;
                                }
                            }
                        }
                        return new VodItemWithSource(vodItem, (VodSource) objectRef4.element);
                    }
                    Log.w("VodDetailFragment", "İlk DB eşleşmesi bulunamadı, source refresh denenecek. sourceId=" + this.sourceId + ", streamId=" + str4);
                    mainActivity = getMainActivity();
                    if (mainActivity != null) {
                        int i17 = this.sourceId;
                        c07081.L$0 = vodDao3;
                        c07081.L$1 = str4;
                        c07081.L$2 = objectRef4;
                        c07081.L$3 = watchlistItem2;
                        c07081.label = 5;
                        watchlistItemBySourceAndStreamId = MainActivityXtreamParserKt.fetchVodContent(mainActivity, i17, true, c07081);
                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                            objectRef6 = objectRef4;
                            str5 = str4;
                            vodDao4 = vodDao3;
                            Ref.ObjectRef objectRef17 = objectRef6;
                            watchlistItem3 = watchlistItem2;
                            objectRef5 = objectRef17;
                            vodDao3 = vodDao4;
                            str4 = str5;
                            int i18 = this.sourceId;
                            c07081.L$0 = vodDao3;
                            c07081.L$1 = str4;
                            c07081.L$2 = objectRef5;
                            c07081.L$3 = watchlistItem3;
                            c07081.L$4 = objectRef5;
                            c07081.label = 6;
                            watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i18, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                objectRef8 = objectRef5;
                                r14 = (VodSource) watchlistItemBySourceAndStreamId;
                                if (r14 == 0) {
                                    return null;
                                }
                                objectRef5.element = r14;
                                int i19 = this.sourceId;
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                                c07081.L$1 = str4;
                                c07081.L$2 = objectRef8;
                                c07081.L$3 = watchlistItem3;
                                c07081.L$4 = null;
                                c07081.label = 7;
                                watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i19, str4, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    watchlistItem4 = watchlistItem3;
                                    objectRef9 = objectRef8;
                                    str6 = str4;
                                    vodDao5 = vodDao3;
                                    vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                    if (vodItem3 != null) {
                                        if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                            this.itemStreamId = vodItem3.getStreamId();
                                            if (watchlistItem4 != null) {
                                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                                c07081.L$2 = objectRef9;
                                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                c07081.L$4 = vodItem3;
                                                c07081.I$0 = 0;
                                                c07081.label = 8;
                                                if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                    vodItem4 = vodItem3;
                                                    objectRef10 = objectRef9;
                                                    vodItem3 = vodItem4;
                                                    objectRef9 = objectRef10;
                                                }
                                            }
                                        }
                                        return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                    }
                                    if (watchlistItem4 != null) {
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                        c07081.L$2 = objectRef9;
                                        c07081.L$3 = watchlistItem4;
                                        c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                        c07081.I$0 = 0;
                                        c07081.label = 9;
                                        watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                            str7 = str6;
                                            vodDao6 = vodDao5;
                                            vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                            if (vodItem5 != null) {
                                                if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                    c07081.L$2 = objectRef9;
                                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                    c07081.L$4 = vodItem5;
                                                    c07081.label = 10;
                                                    if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                        vodItem6 = vodItem5;
                                                        objectRef11 = objectRef9;
                                                        this.itemStreamId = vodItem6.getStreamId();
                                                        vodItem5 = vodItem6;
                                                        objectRef9 = objectRef11;
                                                    }
                                                }
                                                return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                            }
                                        }
                                    }
                                    return null;
                                }
                            }
                        }
                    } else {
                        watchlistItem3 = watchlistItem2;
                        objectRef5 = objectRef4;
                        int i110 = this.sourceId;
                        c07081.L$0 = vodDao3;
                        c07081.L$1 = str4;
                        c07081.L$2 = objectRef5;
                        c07081.L$3 = watchlistItem3;
                        c07081.L$4 = objectRef5;
                        c07081.label = 6;
                        watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i110, c07081);
                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                            objectRef8 = objectRef5;
                            r14 = (VodSource) watchlistItemBySourceAndStreamId;
                            if (r14 == 0) {
                                return null;
                            }
                            objectRef5.element = r14;
                            int i111 = this.sourceId;
                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                            c07081.L$1 = str4;
                            c07081.L$2 = objectRef8;
                            c07081.L$3 = watchlistItem3;
                            c07081.L$4 = null;
                            c07081.label = 7;
                            watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i111, str4, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                watchlistItem4 = watchlistItem3;
                                objectRef9 = objectRef8;
                                str6 = str4;
                                vodDao5 = vodDao3;
                                vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                if (vodItem3 != null) {
                                    if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                        this.itemStreamId = vodItem3.getStreamId();
                                        if (watchlistItem4 != null) {
                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                            c07081.L$2 = objectRef9;
                                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                            c07081.L$4 = vodItem3;
                                            c07081.I$0 = 0;
                                            c07081.label = 8;
                                            if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                vodItem4 = vodItem3;
                                                objectRef10 = objectRef9;
                                                vodItem3 = vodItem4;
                                                objectRef9 = objectRef10;
                                            }
                                        }
                                    }
                                    return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                }
                                if (watchlistItem4 != null) {
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                    c07081.L$2 = objectRef9;
                                    c07081.L$3 = watchlistItem4;
                                    c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                    c07081.I$0 = 0;
                                    c07081.label = 9;
                                    watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                        str7 = str6;
                                        vodDao6 = vodDao5;
                                        vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                        if (vodItem5 != null) {
                                            if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                c07081.L$2 = objectRef9;
                                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                c07081.L$4 = vodItem5;
                                                c07081.label = 10;
                                                if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                    vodItem6 = vodItem5;
                                                    objectRef11 = objectRef9;
                                                    this.itemStreamId = vodItem6.getStreamId();
                                                    vodItem5 = vodItem6;
                                                    objectRef9 = objectRef11;
                                                }
                                            }
                                            return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                        }
                                    }
                                }
                                return null;
                            }
                        }
                    }
                }
                return coroutine_suspended;
            case 3:
                watchlistItem2 = (WatchlistItem) c07081.L$3;
                objectRef4 = (Ref.ObjectRef) c07081.L$2;
                str4 = (String) c07081.L$1;
                vodDao3 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                vodItem = (VodItem) watchlistItemBySourceAndStreamId;
                if (vodItem != null) {
                    if (!Intrinsics.areEqual(vodItem.getStreamId(), str4)) {
                        this.itemStreamId = vodItem.getStreamId();
                        if (watchlistItem2 != null) {
                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str4);
                            c07081.L$2 = objectRef4;
                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem2);
                            c07081.L$4 = vodItem;
                            c07081.I$0 = 0;
                            c07081.label = 4;
                            if (repairWatchlistReference(watchlistItem2, vodItem, c07081) != coroutine_suspended) {
                                vodItem2 = vodItem;
                                objectRef7 = objectRef4;
                                vodItem = vodItem2;
                                objectRef4 = objectRef7;
                            }
                        }
                    }
                    return new VodItemWithSource(vodItem, (VodSource) objectRef4.element);
                }
                Log.w("VodDetailFragment", "İlk DB eşleşmesi bulunamadı, source refresh denenecek. sourceId=" + this.sourceId + ", streamId=" + str4);
                mainActivity = getMainActivity();
                if (mainActivity != null) {
                    int i112 = this.sourceId;
                    c07081.L$0 = vodDao3;
                    c07081.L$1 = str4;
                    c07081.L$2 = objectRef4;
                    c07081.L$3 = watchlistItem2;
                    c07081.label = 5;
                    watchlistItemBySourceAndStreamId = MainActivityXtreamParserKt.fetchVodContent(mainActivity, i112, true, c07081);
                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                        objectRef6 = objectRef4;
                        str5 = str4;
                        vodDao4 = vodDao3;
                        Ref.ObjectRef objectRef18 = objectRef6;
                        watchlistItem3 = watchlistItem2;
                        objectRef5 = objectRef18;
                        vodDao3 = vodDao4;
                        str4 = str5;
                        int i113 = this.sourceId;
                        c07081.L$0 = vodDao3;
                        c07081.L$1 = str4;
                        c07081.L$2 = objectRef5;
                        c07081.L$3 = watchlistItem3;
                        c07081.L$4 = objectRef5;
                        c07081.label = 6;
                        watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i113, c07081);
                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                            objectRef8 = objectRef5;
                            r14 = (VodSource) watchlistItemBySourceAndStreamId;
                            if (r14 == 0) {
                                return null;
                            }
                            objectRef5.element = r14;
                            int i114 = this.sourceId;
                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                            c07081.L$1 = str4;
                            c07081.L$2 = objectRef8;
                            c07081.L$3 = watchlistItem3;
                            c07081.L$4 = null;
                            c07081.label = 7;
                            watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i114, str4, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                watchlistItem4 = watchlistItem3;
                                objectRef9 = objectRef8;
                                str6 = str4;
                                vodDao5 = vodDao3;
                                vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                                if (vodItem3 != null) {
                                    if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                        this.itemStreamId = vodItem3.getStreamId();
                                        if (watchlistItem4 != null) {
                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                            c07081.L$2 = objectRef9;
                                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                            c07081.L$4 = vodItem3;
                                            c07081.I$0 = 0;
                                            c07081.label = 8;
                                            if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                                vodItem4 = vodItem3;
                                                objectRef10 = objectRef9;
                                                vodItem3 = vodItem4;
                                                objectRef9 = objectRef10;
                                            }
                                        }
                                    }
                                    return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                                }
                                if (watchlistItem4 != null) {
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                    c07081.L$2 = objectRef9;
                                    c07081.L$3 = watchlistItem4;
                                    c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                    c07081.I$0 = 0;
                                    c07081.label = 9;
                                    watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                        str7 = str6;
                                        vodDao6 = vodDao5;
                                        vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                        if (vodItem5 != null) {
                                            if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                                c07081.L$2 = objectRef9;
                                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                                c07081.L$4 = vodItem5;
                                                c07081.label = 10;
                                                if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                    vodItem6 = vodItem5;
                                                    objectRef11 = objectRef9;
                                                    this.itemStreamId = vodItem6.getStreamId();
                                                    vodItem5 = vodItem6;
                                                    objectRef9 = objectRef11;
                                                }
                                            }
                                            return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                        }
                                    }
                                }
                                return null;
                            }
                        }
                    }
                } else {
                    watchlistItem3 = watchlistItem2;
                    objectRef5 = objectRef4;
                    int i115 = this.sourceId;
                    c07081.L$0 = vodDao3;
                    c07081.L$1 = str4;
                    c07081.L$2 = objectRef5;
                    c07081.L$3 = watchlistItem3;
                    c07081.L$4 = objectRef5;
                    c07081.label = 6;
                    watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i115, c07081);
                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                        objectRef8 = objectRef5;
                        r14 = (VodSource) watchlistItemBySourceAndStreamId;
                        if (r14 == 0) {
                            return null;
                        }
                        objectRef5.element = r14;
                        int i116 = this.sourceId;
                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                        c07081.L$1 = str4;
                        c07081.L$2 = objectRef8;
                        c07081.L$3 = watchlistItem3;
                        c07081.L$4 = null;
                        c07081.label = 7;
                        watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i116, str4, c07081);
                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                            watchlistItem4 = watchlistItem3;
                            objectRef9 = objectRef8;
                            str6 = str4;
                            vodDao5 = vodDao3;
                            vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                            if (vodItem3 != null) {
                                if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                    this.itemStreamId = vodItem3.getStreamId();
                                    if (watchlistItem4 != null) {
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                        c07081.L$2 = objectRef9;
                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                        c07081.L$4 = vodItem3;
                                        c07081.I$0 = 0;
                                        c07081.label = 8;
                                        if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                            vodItem4 = vodItem3;
                                            objectRef10 = objectRef9;
                                            vodItem3 = vodItem4;
                                            objectRef9 = objectRef10;
                                        }
                                    }
                                }
                                return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                            }
                            if (watchlistItem4 != null) {
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                c07081.L$2 = objectRef9;
                                c07081.L$3 = watchlistItem4;
                                c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                c07081.I$0 = 0;
                                c07081.label = 9;
                                watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                    str7 = str6;
                                    vodDao6 = vodDao5;
                                    vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                    if (vodItem5 != null) {
                                        if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                            c07081.L$2 = objectRef9;
                                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                            c07081.L$4 = vodItem5;
                                            c07081.label = 10;
                                            if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                                vodItem6 = vodItem5;
                                                objectRef11 = objectRef9;
                                                this.itemStreamId = vodItem6.getStreamId();
                                                vodItem5 = vodItem6;
                                                objectRef9 = objectRef11;
                                            }
                                        }
                                        return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                    }
                                }
                            }
                            return null;
                        }
                    }
                }
                return coroutine_suspended;
            case 4:
                int i20 = c07081.I$0;
                vodItem2 = (VodItem) c07081.L$4;
                objectRef7 = (Ref.ObjectRef) c07081.L$2;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                vodItem = vodItem2;
                objectRef4 = objectRef7;
                return new VodItemWithSource(vodItem, (VodSource) objectRef4.element);
            case 5:
                watchlistItem2 = (WatchlistItem) c07081.L$3;
                objectRef6 = (Ref.ObjectRef) c07081.L$2;
                str5 = (String) c07081.L$1;
                vodDao4 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                Ref.ObjectRef objectRef19 = objectRef6;
                watchlistItem3 = watchlistItem2;
                objectRef5 = objectRef19;
                vodDao3 = vodDao4;
                str4 = str5;
                int i117 = this.sourceId;
                c07081.L$0 = vodDao3;
                c07081.L$1 = str4;
                c07081.L$2 = objectRef5;
                c07081.L$3 = watchlistItem3;
                c07081.L$4 = objectRef5;
                c07081.label = 6;
                watchlistItemBySourceAndStreamId = vodDao3.getSourceById(i117, c07081);
                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                    objectRef8 = objectRef5;
                    r14 = (VodSource) watchlistItemBySourceAndStreamId;
                    if (r14 == 0) {
                        return null;
                    }
                    objectRef5.element = r14;
                    int i118 = this.sourceId;
                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                    c07081.L$1 = str4;
                    c07081.L$2 = objectRef8;
                    c07081.L$3 = watchlistItem3;
                    c07081.L$4 = null;
                    c07081.label = 7;
                    watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i118, str4, c07081);
                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                        watchlistItem4 = watchlistItem3;
                        objectRef9 = objectRef8;
                        str6 = str4;
                        vodDao5 = vodDao3;
                        vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                        if (vodItem3 != null) {
                            if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                                this.itemStreamId = vodItem3.getStreamId();
                                if (watchlistItem4 != null) {
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                    c07081.L$2 = objectRef9;
                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                    c07081.L$4 = vodItem3;
                                    c07081.I$0 = 0;
                                    c07081.label = 8;
                                    if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                        vodItem4 = vodItem3;
                                        objectRef10 = objectRef9;
                                        vodItem3 = vodItem4;
                                        objectRef9 = objectRef10;
                                    }
                                }
                            }
                            return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                        }
                        if (watchlistItem4 != null) {
                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                            c07081.L$2 = objectRef9;
                            c07081.L$3 = watchlistItem4;
                            c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                            c07081.I$0 = 0;
                            c07081.label = 9;
                            watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                            if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                                str7 = str6;
                                vodDao6 = vodDao5;
                                vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                                if (vodItem5 != null) {
                                    if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                        c07081.L$2 = objectRef9;
                                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                        c07081.L$4 = vodItem5;
                                        c07081.label = 10;
                                        if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                            vodItem6 = vodItem5;
                                            objectRef11 = objectRef9;
                                            this.itemStreamId = vodItem6.getStreamId();
                                            vodItem5 = vodItem6;
                                            objectRef9 = objectRef11;
                                        }
                                    }
                                    return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                                }
                            }
                        }
                        return null;
                    }
                }
                return coroutine_suspended;
            case 6:
                objectRef5 = (Ref.ObjectRef) c07081.L$4;
                watchlistItem3 = (WatchlistItem) c07081.L$3;
                objectRef8 = (Ref.ObjectRef) c07081.L$2;
                str4 = (String) c07081.L$1;
                vodDao3 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                r14 = (VodSource) watchlistItemBySourceAndStreamId;
                if (r14 == 0) {
                    return null;
                }
                objectRef5.element = r14;
                int i119 = this.sourceId;
                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao3);
                c07081.L$1 = str4;
                c07081.L$2 = objectRef8;
                c07081.L$3 = watchlistItem3;
                c07081.L$4 = null;
                c07081.label = 7;
                watchlistItemBySourceAndStreamId = VodPlaybackResolverKt.resolveVodItemForSourceStream(vodDao3, i119, str4, c07081);
                if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                    watchlistItem4 = watchlistItem3;
                    objectRef9 = objectRef8;
                    str6 = str4;
                    vodDao5 = vodDao3;
                    vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                    if (vodItem3 != null) {
                        if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                            this.itemStreamId = vodItem3.getStreamId();
                            if (watchlistItem4 != null) {
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                                c07081.L$2 = objectRef9;
                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                c07081.L$4 = vodItem3;
                                c07081.I$0 = 0;
                                c07081.label = 8;
                                if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                    vodItem4 = vodItem3;
                                    objectRef10 = objectRef9;
                                    vodItem3 = vodItem4;
                                    objectRef9 = objectRef10;
                                }
                            }
                        }
                        return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                    }
                    if (watchlistItem4 != null) {
                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                        c07081.L$2 = objectRef9;
                        c07081.L$3 = watchlistItem4;
                        c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                        c07081.I$0 = 0;
                        c07081.label = 9;
                        watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                        if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                            str7 = str6;
                            vodDao6 = vodDao5;
                            vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                            if (vodItem5 != null) {
                                if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                    c07081.L$2 = objectRef9;
                                    c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                    c07081.L$4 = vodItem5;
                                    c07081.label = 10;
                                    if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                        vodItem6 = vodItem5;
                                        objectRef11 = objectRef9;
                                        this.itemStreamId = vodItem6.getStreamId();
                                        vodItem5 = vodItem6;
                                        objectRef9 = objectRef11;
                                    }
                                }
                                return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                            }
                        }
                    }
                    return null;
                }
                return coroutine_suspended;
            case 7:
                watchlistItem4 = (WatchlistItem) c07081.L$3;
                objectRef9 = (Ref.ObjectRef) c07081.L$2;
                str6 = (String) c07081.L$1;
                vodDao5 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                vodItem3 = (VodItem) watchlistItemBySourceAndStreamId;
                if (vodItem3 != null) {
                    if (!Intrinsics.areEqual(vodItem3.getStreamId(), str6)) {
                        this.itemStreamId = vodItem3.getStreamId();
                        if (watchlistItem4 != null) {
                            c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                            c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                            c07081.L$2 = objectRef9;
                            c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                            c07081.L$4 = vodItem3;
                            c07081.I$0 = 0;
                            c07081.label = 8;
                            if (repairWatchlistReference(watchlistItem4, vodItem3, c07081) != coroutine_suspended) {
                                vodItem4 = vodItem3;
                                objectRef10 = objectRef9;
                                vodItem3 = vodItem4;
                                objectRef9 = objectRef10;
                            }
                        }
                    }
                    return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
                }
                if (watchlistItem4 != null) {
                    c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao5);
                    c07081.L$1 = SpillingKt.nullOutSpilledVariable(str6);
                    c07081.L$2 = objectRef9;
                    c07081.L$3 = watchlistItem4;
                    c07081.L$4 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                    c07081.I$0 = 0;
                    c07081.label = 9;
                    watchlistItemBySourceAndStreamId = resolveWatchlistFallbackItem(watchlistItem4, c07081);
                    if (watchlistItemBySourceAndStreamId != coroutine_suspended) {
                        str7 = str6;
                        vodDao6 = vodDao5;
                        vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                        if (vodItem5 != null) {
                            if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                                c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                                c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                                c07081.L$2 = objectRef9;
                                c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                                c07081.L$4 = vodItem5;
                                c07081.label = 10;
                                if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                                    vodItem6 = vodItem5;
                                    objectRef11 = objectRef9;
                                    this.itemStreamId = vodItem6.getStreamId();
                                    vodItem5 = vodItem6;
                                    objectRef9 = objectRef11;
                                }
                            }
                            return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                        }
                    }
                }
                return null;
                return coroutine_suspended;
            case 8:
                int i21 = c07081.I$0;
                vodItem4 = (VodItem) c07081.L$4;
                objectRef10 = (Ref.ObjectRef) c07081.L$2;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                vodItem3 = vodItem4;
                objectRef9 = objectRef10;
                return new VodItemWithSource(vodItem3, (VodSource) objectRef9.element);
            case 9:
                int i22 = c07081.I$0;
                watchlistItem4 = (WatchlistItem) c07081.L$3;
                objectRef9 = (Ref.ObjectRef) c07081.L$2;
                str7 = (String) c07081.L$1;
                vodDao6 = (VodDao) c07081.L$0;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                vodItem5 = (VodItem) watchlistItemBySourceAndStreamId;
                if (vodItem5 != null) {
                    if (!Intrinsics.areEqual(watchlistItem4.getStreamId(), vodItem5.getStreamId())) {
                        c07081.L$0 = SpillingKt.nullOutSpilledVariable(vodDao6);
                        c07081.L$1 = SpillingKt.nullOutSpilledVariable(str7);
                        c07081.L$2 = objectRef9;
                        c07081.L$3 = SpillingKt.nullOutSpilledVariable(watchlistItem4);
                        c07081.L$4 = vodItem5;
                        c07081.label = 10;
                        if (repairWatchlistReference(watchlistItem4, vodItem5, c07081) != coroutine_suspended) {
                            vodItem6 = vodItem5;
                            objectRef11 = objectRef9;
                            this.itemStreamId = vodItem6.getStreamId();
                            vodItem5 = vodItem6;
                            objectRef9 = objectRef11;
                        }
                        return coroutine_suspended;
                    }
                    return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
                }
                return null;
            case 10:
                vodItem6 = (VodItem) c07081.L$4;
                objectRef11 = (Ref.ObjectRef) c07081.L$2;
                ResultKt.throwOnFailure(watchlistItemBySourceAndStreamId);
                this.itemStreamId = vodItem6.getStreamId();
                vodItem5 = vodItem6;
                objectRef9 = objectRef11;
                return new VodItemWithSource(vodItem5, (VodSource) objectRef9.element);
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object resolveWatchlistFallbackItem(WatchlistItem watchlistItem, Continuation<? super VodItem> continuation) {
        C07091 c07091;
        if (continuation instanceof C07091) {
            c07091 = (C07091) continuation;
            if ((c07091.label & Integer.MIN_VALUE) != 0) {
                c07091.label -= Integer.MIN_VALUE;
            } else {
                c07091 = new C07091(continuation);
            }
        } else {
            c07091 = new C07091(continuation);
        }
        Object vodItemsBySourceNameAndType = c07091.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c07091.label;
        Object obj = null;
        if (i == 0) {
            ResultKt.throwOnFailure(vodItemsBySourceNameAndType);
            VodDao vodDao = getVodDao();
            if (vodDao == null) {
                return null;
            }
            int sourceId = watchlistItem.getSourceId();
            String name = watchlistItem.getName();
            String type = watchlistItem.getType();
            c07091.L$0 = watchlistItem;
            c07091.L$1 = SpillingKt.nullOutSpilledVariable(vodDao);
            c07091.label = 1;
            vodItemsBySourceNameAndType = vodDao.getVodItemsBySourceNameAndType(sourceId, name, type, c07091);
            if (vodItemsBySourceNameAndType == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            watchlistItem = (WatchlistItem) c07091.L$0;
            ResultKt.throwOnFailure(vodItemsBySourceNameAndType);
        }
        List list = (List) vodItemsBySourceNameAndType;
        if (list.isEmpty()) {
            return null;
        }
        for (Object obj2 : list) {
            VodItem vodItem = (VodItem) obj2;
            String posterUrl = watchlistItem.getPosterUrl();
            if (posterUrl != null && !StringsKt.isBlank(posterUrl) && Intrinsics.areEqual(vodItem.getPosterUrl(), watchlistItem.getPosterUrl())) {
                obj = obj2;
                break;
            }
        }
        VodItem vodItem2 = (VodItem) obj;
        return vodItem2 == null ? (VodItem) CollectionsKt.first(list) : vodItem2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:38:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:40:0x0101  */
    /* JADX WARN: Code duplicated, block: B:44:0x0137  */
    /* JADX WARN: Code duplicated, block: B:46:0x013d A[PHI: r1 r4 r7 r8 r11
      0x013d: PHI (r1v11 com.gunes.tv.VodItem) = (r1v10 com.gunes.tv.VodItem), (r1v16 com.gunes.tv.VodItem) binds: [B:37:0x00f9, B:45:0x013a] A[DONT_GENERATE, DONT_INLINE]
      0x013d: PHI (r4v5 boolean) = (r4v4 boolean), (r4v6 boolean) binds: [B:37:0x00f9, B:45:0x013a] A[DONT_GENERATE, DONT_INLINE]
      0x013d: PHI (r7v4 com.gunes.tv.VodDao) = (r7v3 com.gunes.tv.VodDao), (r7v5 com.gunes.tv.VodDao) binds: [B:37:0x00f9, B:45:0x013a] A[DONT_GENERATE, DONT_INLINE]
      0x013d: PHI (r8v7 com.gunes.tv.WatchlistItem) = (r8v5 com.gunes.tv.WatchlistItem), (r8v10 com.gunes.tv.WatchlistItem) binds: [B:37:0x00f9, B:45:0x013a] A[DONT_GENERATE, DONT_INLINE]
      0x013d: PHI (r11v4 java.lang.String) = (r11v3 java.lang.String), (r11v5 java.lang.String) binds: [B:37:0x00f9, B:45:0x013a] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:49:0x016e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object repairWatchlistReference(WatchlistItem watchlistItem, VodItem vodItem, Continuation<? super Unit> continuation) {
        C07071 c07071;
        String streamId;
        WatchlistItem watchlistItem2;
        VodDao vodDao;
        VodItem vodItem2;
        String str;
        boolean z;
        VodDao vodDao2;
        WatchlistItem watchlistItem3;
        VodItem vodItem3;
        String posterUrl;
        WatchlistItem watchlistItemCopy$default;
        WatchlistItem watchlistItem4;
        String str2;
        VodItem vodItem4;
        Object objWithContext;
        if (continuation instanceof C07071) {
            c07071 = (C07071) continuation;
            if ((c07071.label & Integer.MIN_VALUE) != 0) {
                c07071.label -= Integer.MIN_VALUE;
            } else {
                c07071 = new C07071(continuation);
            }
        } else {
            c07071 = new C07071(continuation);
        }
        Object obj = c07071.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c07071.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodDao vodDao3 = getVodDao();
            if (vodDao3 == null) {
                return Unit.INSTANCE;
            }
            streamId = vodItem.getStreamId();
            if (Intrinsics.areEqual(watchlistItem.getStreamId(), streamId)) {
                return Unit.INSTANCE;
            }
            int sourceId = watchlistItem.getSourceId();
            watchlistItem2 = watchlistItem;
            c07071.L$0 = watchlistItem2;
            c07071.L$1 = vodItem;
            c07071.L$2 = vodDao3;
            c07071.L$3 = streamId;
            c07071.label = 1;
            Object objIsInWatchlistForStream = VodPlaybackResolverKt.isInWatchlistForStream(vodDao3, sourceId, streamId, c07071);
            if (objIsInWatchlistForStream != coroutine_suspended) {
                vodDao = vodDao3;
                obj = objIsInWatchlistForStream;
                vodItem2 = vodItem;
            }
            return coroutine_suspended;
        }
        if (i == 1) {
            streamId = (String) c07071.L$3;
            vodDao = (VodDao) c07071.L$2;
            vodItem2 = (VodItem) c07071.L$1;
            watchlistItem2 = (WatchlistItem) c07071.L$0;
            ResultKt.throwOnFailure(obj);
        } else {
            if (i == 2) {
                z = c07071.Z$0;
                String str3 = (String) c07071.L$3;
                VodDao vodDao4 = (VodDao) c07071.L$2;
                VodItem vodItem5 = (VodItem) c07071.L$1;
                WatchlistItem watchlistItem5 = (WatchlistItem) c07071.L$0;
                ResultKt.throwOnFailure(obj);
                str = str3;
                vodDao2 = vodDao4;
                vodItem3 = vodItem5;
                watchlistItem3 = watchlistItem5;
                if (z) {
                    posterUrl = vodItem3.getPosterUrl();
                    if (posterUrl == null) {
                        posterUrl = watchlistItem3.getPosterUrl();
                    }
                    watchlistItemCopy$default = WatchlistItem.copy$default(watchlistItem3, 0, 0, str, null, posterUrl, null, 0L, 107, null);
                    c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
                    c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
                    c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                    c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
                    c07071.Z$0 = z;
                    c07071.label = 3;
                    if (vodDao2.insertWatchlistItem(watchlistItemCopy$default, c07071) != coroutine_suspended) {
                        watchlistItem4 = watchlistItem3;
                        str2 = str;
                        vodItem4 = vodItem3;
                    }
                } else {
                    MainCoroutineDispatcher main = Dispatchers.getMain();
                    AnonymousClass2 anonymousClass2 = new AnonymousClass2(null);
                    c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
                    c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
                    c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                    c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
                    c07071.Z$0 = z;
                    c07071.label = 4;
                    objWithContext = BuildersKt.withContext(main, anonymousClass2, c07071);
                    if (objWithContext != coroutine_suspended) {
                        return objWithContext;
                    }
                }
                return coroutine_suspended;
            }
            if (i != 3) {
                if (i != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                boolean z2 = c07071.Z$0;
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            z = c07071.Z$0;
            str2 = (String) c07071.L$3;
            vodDao2 = (VodDao) c07071.L$2;
            vodItem4 = (VodItem) c07071.L$1;
            watchlistItem4 = (WatchlistItem) c07071.L$0;
            ResultKt.throwOnFailure(obj);
        }
        str = str2;
        vodItem3 = vodItem4;
        watchlistItem3 = watchlistItem4;
        MainCoroutineDispatcher main2 = Dispatchers.getMain();
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(null);
        c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
        c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
        c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
        c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
        c07071.Z$0 = z;
        c07071.label = 4;
        objWithContext = BuildersKt.withContext(main2, anonymousClass3, c07071);
        if (objWithContext != coroutine_suspended) {
            return coroutine_suspended;
        }
        return objWithContext;
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        int sourceId2 = watchlistItem2.getSourceId();
        String streamId2 = watchlistItem2.getStreamId();
        c07071.L$0 = watchlistItem2;
        c07071.L$1 = vodItem2;
        c07071.L$2 = vodDao;
        c07071.L$3 = streamId;
        c07071.Z$0 = zBooleanValue;
        c07071.label = 2;
        if (vodDao.removeWatchlistItem(sourceId2, streamId2, c07071) != coroutine_suspended) {
            str = streamId;
            z = zBooleanValue;
            vodDao2 = vodDao;
            watchlistItem3 = watchlistItem2;
            vodItem3 = vodItem2;
            if (z) {
                posterUrl = vodItem3.getPosterUrl();
                if (posterUrl == null) {
                    posterUrl = watchlistItem3.getPosterUrl();
                }
                watchlistItemCopy$default = WatchlistItem.copy$default(watchlistItem3, 0, 0, str, null, posterUrl, null, 0L, 107, null);
                c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
                c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
                c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
                c07071.Z$0 = z;
                c07071.label = 3;
                if (vodDao2.insertWatchlistItem(watchlistItemCopy$default, c07071) != coroutine_suspended) {
                    watchlistItem4 = watchlistItem3;
                    str2 = str;
                    vodItem4 = vodItem3;
                    str = str2;
                    vodItem3 = vodItem4;
                    watchlistItem3 = watchlistItem4;
                    MainCoroutineDispatcher main3 = Dispatchers.getMain();
                    AnonymousClass2 anonymousClass4 = new AnonymousClass2(null);
                    c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
                    c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
                    c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                    c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
                    c07071.Z$0 = z;
                    c07071.label = 4;
                    objWithContext = BuildersKt.withContext(main3, anonymousClass4, c07071);
                    if (objWithContext != coroutine_suspended) {
                        return objWithContext;
                    }
                }
            } else {
                MainCoroutineDispatcher main4 = Dispatchers.getMain();
                AnonymousClass2 anonymousClass5 = new AnonymousClass2(null);
                c07071.L$0 = SpillingKt.nullOutSpilledVariable(watchlistItem3);
                c07071.L$1 = SpillingKt.nullOutSpilledVariable(vodItem3);
                c07071.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                c07071.L$3 = SpillingKt.nullOutSpilledVariable(str);
                c07071.Z$0 = z;
                c07071.label = 4;
                objWithContext = BuildersKt.withContext(main4, anonymousClass5, c07071);
                if (objWithContext != coroutine_suspended) {
                    return objWithContext;
                }
            }
        }
        return coroutine_suspended;
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$repairWatchlistReference$2, reason: invalid class name */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$repairWatchlistReference$2", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                MainActivity mainActivity = VodDetailFragment.this.getMainActivity();
                if (mainActivity == null) {
                    return null;
                }
                MainActivityTvHomeKt.refreshWatchlistChannel(mainActivity);
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    static /* synthetic */ void showUnavailableState$default(VodDetailFragment vodDetailFragment, String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            str3 = null;
        }
        vodDetailFragment.showUnavailableState(str, str2, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showUnavailableState(String title, String posterUrl, String type) {
        if (this._binding == null) {
            return;
        }
        this.currentPosterUrl = posterUrl;
        getBinding().loadingLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(0);
        getBinding().layoutButtons.setVisibility(8);
        TextView textView = getBinding().tvTitle;
        if (title == null) {
            title = getString(R.string.common_error);
            Intrinsics.checkNotNullExpressionValue(title, "getString(...)");
        }
        textView.setText(title);
        getBinding().tvDescription.setText(getString(R.string.vod_detail_content_unavailable));
        getBinding().tvRating.setVisibility(8);
        getBinding().tvYear.setVisibility(8);
        getBinding().tvPlatform.setVisibility(8);
        getBinding().tvGenres.setVisibility(8);
        getBinding().layoutCredits.setVisibility(8);
        getBinding().tvDirector.setVisibility(8);
        getBinding().tvCast.setVisibility(8);
        getBinding().btnTrailer.setVisibility(8);
        getBinding().btnResume.setVisibility(8);
        getBinding().progressBar.setVisibility(8);
        if (Intrinsics.areEqual(type, "series")) {
            getBinding().seasonsLayout.setVisibility(0);
            TextView textView2 = (TextView) getBinding().seasonsLayout.findViewById(R.id.tv_category_name);
            if (textView2 != null) {
                textView2.setText(getString(R.string.vod_detail_episode_info_unavailable));
            }
        } else {
            getBinding().seasonsLayout.setVisibility(8);
        }
        String str = posterUrl;
        if (str != null && !StringsKt.isBlank(str)) {
            Intrinsics.checkNotNull(Glide.with(this).load(posterUrl).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(getBinding().ivPoster));
        } else {
            getBinding().ivPoster.setImageResource(R.drawable.ic_default_logo);
        }
        getBinding().ivBackdrop.setImageDrawable(null);
        getBinding().btnBack.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateUiWithBasicInfo(VodItem item) {
        VodItem vodItem;
        VodDetailFragment vodDetailFragment;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        VodSource source = vodItemWithSource != null ? vodItemWithSource.getSource() : null;
        if (source != null) {
            getBinding().tvSourceBadge.setText("Kaynak: " + source.getName());
            getBinding().tvSourceBadge.setVisibility(0);
        }
        VodDao vodDao = getVodDao();
        if (vodDao == null || source == null) {
            vodItem = item;
            vodDetailFragment = this;
        } else {
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            LifecycleCoroutineScope lifecycleScope = LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner);
            CoroutineDispatcher io2 = Dispatchers.getIO();
            C07111 c07111 = new C07111(vodDao, source, item, this, null);
            vodItem = item;
            vodDetailFragment = this;
            BuildersKt__Builders_commonKt.launch$default(lifecycleScope, io2, null, c07111, 2, null);
        }
        if (vodDetailFragment._binding == null) {
            return;
        }
        vodDetailFragment.currentPosterUrl = vodItem.getPosterUrl();
        getBinding().loadingLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(0);
        getBinding().tvTitle.setText(vodItem.getName());
        TextView textView = getBinding().tvDescription;
        String plot = vodItem.getPlot();
        if (plot == null) {
            plot = getString(R.string.vod_detail_description_pending);
            Intrinsics.checkNotNullExpressionValue(plot, "getString(...)");
        }
        textView.setText(plot);
        VodDetailFragment vodDetailFragment2 = vodDetailFragment;
        Glide.with(vodDetailFragment2).load(vodItem.getPosterUrl()).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(getBinding().ivPoster);
        String coverImageUrl = vodItem.getCoverImageUrl();
        if (coverImageUrl == null) {
            coverImageUrl = vodItem.getPosterUrl();
        }
        String str = coverImageUrl;
        if (str != null && str.length() != 0) {
            Glide.with(vodDetailFragment2).load(coverImageUrl).transition(DrawableTransitionOptions.withCrossFade(300)).error(android.R.color.transparent).into(getBinding().ivBackdrop);
        }
        setupLayoutVisibility(vodItem.getType());
        String imdb = vodItem.getImdb();
        String string = imdb != null ? StringsKt.trim((CharSequence) imdb).toString() : null;
        String str2 = string;
        if (str2 != null && !StringsKt.isBlank(str2) && !StringsKt.startsWith(string, "tt", true) && !Intrinsics.areEqual(string, SessionDescription.SUPPORTED_SDP_VERSION) && !Intrinsics.areEqual(string, IdManager.DEFAULT_VERSION_NAME) && !Intrinsics.areEqual(string, AbstractJsonLexerKt.NULL)) {
            getBinding().tvRating.setText("IMDB " + string);
            getBinding().tvRating.setVisibility(0);
        }
        String year = vodItem.getYear();
        if (year != null && !StringsKt.isBlank(year)) {
            getBinding().tvYear.setText(vodItem.getYear());
            getBinding().tvYear.setVisibility(0);
        }
        String platform = vodItem.getPlatform();
        if (platform != null && !StringsKt.isBlank(platform)) {
            getBinding().tvPlatform.setText(vodItem.getPlatform());
            getBinding().tvPlatform.setVisibility(0);
        }
        String category = vodItem.getCategory();
        if (category != null && !StringsKt.isBlank(category)) {
            getBinding().tvGenres.setText(vodItem.getCategory());
            getBinding().tvGenres.setVisibility(0);
        }
        String trailer = vodItem.getTrailer();
        if (trailer != null && !StringsKt.isBlank(trailer)) {
            vodDetailFragment.currentTrailerUrl = vodItem.getTrailer();
            getBinding().btnTrailer.setVisibility(0);
        }
        updateFocusNavigation();
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1", f = "VodDetailFragment.kt", i = {1}, l = {900, 901}, m = "invokeSuspend", n = {"inList"}, s = {"Z$0"}, v = 1)
    static final class C07111 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodSource $currentSource;
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ VodItem $item;
        boolean Z$0;
        int label;
        final /* synthetic */ VodDetailFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07111(VodDao vodDao, VodSource vodSource, VodItem vodItem, VodDetailFragment vodDetailFragment, Continuation<? super C07111> continuation) {
            super(2, continuation);
            this.$dao = vodDao;
            this.$currentSource = vodSource;
            this.$item = vodItem;
            this.this$0 = vodDetailFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07111(this.$dao, this.$currentSource, this.$item, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07111) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x005c, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.C07111.C01791(r6.this$0, r7, null), r6) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r7)
                goto L5f
            L12:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1a:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L3b
            L1e:
                kotlin.ResultKt.throwOnFailure(r7)
                com.gunes.tv.VodDao r7 = r6.$dao
                com.gunes.tv.VodSource r1 = r6.$currentSource
                int r1 = r1.getId()
                com.gunes.tv.VodItem r4 = r6.$item
                java.lang.String r4 = r4.getStreamId()
                r5 = r6
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r6.label = r3
                java.lang.Object r7 = com.gunes.tv.VodPlaybackResolverKt.isInWatchlistForStream(r7, r1, r4, r5)
                if (r7 != r0) goto L3b
                goto L5e
            L3b:
                java.lang.Boolean r7 = (java.lang.Boolean) r7
                boolean r7 = r7.booleanValue()
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1$1 r3 = new com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1$1
                com.gunes.tv.VodDetailFragment r4 = r6.this$0
                r5 = 0
                r3.<init>(r4, r7, r5)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r6.Z$0 = r7
                r6.label = r2
                java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
                if (r7 != r0) goto L5f
            L5e:
                return r0
            L5f:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C07111.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01791 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $inList;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01791(VodDetailFragment vodDetailFragment, boolean z, Continuation<? super C01791> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$inList = z;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01791(this.this$0, this.$inList, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01791) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.updateWatchlistButtonState(this.$inList);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void setupLayoutVisibility(String type) {
        if (this._binding == null) {
            return;
        }
        getBinding().btnTrailer.setVisibility(8);
        getBinding().tvRating.setVisibility(8);
        getBinding().tvYear.setVisibility(8);
        getBinding().tvPlatform.setVisibility(8);
        getBinding().tvGenres.setVisibility(8);
        getBinding().layoutCredits.setVisibility(8);
        getBinding().tvDirector.setVisibility(8);
        getBinding().tvCast.setVisibility(8);
        if (Intrinsics.areEqual(type, "movie")) {
            getBinding().btnPlay.setVisibility(0);
            getBinding().btnDownload.setVisibility(0);
            getBinding().seasonsLayout.setVisibility(8);
            getBinding().btnPlay.post(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    VodDetailFragment.setupLayoutVisibility$lambda$0(this.f$0);
                }
            });
        } else {
            getBinding().btnPlay.setVisibility(8);
            getBinding().btnResume.setVisibility(8);
            getBinding().btnDownload.setVisibility(8);
            getBinding().progressBar.setVisibility(8);
            getBinding().seasonsLayout.setVisibility(0);
        }
        updateFocusNavigation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupLayoutVisibility$lambda$0(VodDetailFragment vodDetailFragment) {
        Button button;
        FragmentVodDetailBinding fragmentVodDetailBinding = vodDetailFragment._binding;
        if (fragmentVodDetailBinding == null || (button = fragmentVodDetailBinding.btnPlay) == null) {
            return;
        }
        button.requestFocus();
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkMovieResumeState$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkMovieResumeState$1", f = "VodDetailFragment.kt", i = {1}, l = {DescriptorProtos.Edition.EDITION_PROTO2_VALUE, 999}, m = "invokeSuspend", n = {RemoteConfigConstants.ResponseFieldKey.STATE}, s = {"L$0"}, v = 1)
    static final class C06961 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        int label;

        C06961(Continuation<? super C06961> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C06961(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06961) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:13:0x0040, code lost:
        
            if (r7 == r0) goto L19;
         */
        /* JADX WARN: Code restructure failed: missing block: B:18:0x0065, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.C06961.C01731(r6.this$0, r7, null), r6) == r0) goto L19;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 0
                r3 = 2
                r4 = 1
                if (r1 == 0) goto L23
                if (r1 == r4) goto L1f
                if (r1 != r3) goto L17
                java.lang.Object r0 = r6.L$0
                com.gunes.tv.PlaybackState r0 = (com.gunes.tv.PlaybackState) r0
                kotlin.ResultKt.throwOnFailure(r7)
                goto L68
            L17:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1f:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L43
            L23:
                kotlin.ResultKt.throwOnFailure(r7)
                com.gunes.tv.VodDetailFragment r7 = com.gunes.tv.VodDetailFragment.this
                com.gunes.tv.VodDao r7 = com.gunes.tv.VodDetailFragment.access$getVodDao(r7)
                if (r7 == 0) goto L46
                com.gunes.tv.VodDetailFragment r1 = com.gunes.tv.VodDetailFragment.this
                java.lang.String r1 = com.gunes.tv.VodDetailFragment.access$getItemStreamId$p(r1)
                kotlin.jvm.internal.Intrinsics.checkNotNull(r1)
                r5 = r6
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r6.label = r4
                java.lang.Object r7 = com.gunes.tv.VodPlaybackResolverKt.resolvePlaybackStateForStream(r7, r1, r5)
                if (r7 != r0) goto L43
                goto L67
            L43:
                com.gunes.tv.PlaybackState r7 = (com.gunes.tv.PlaybackState) r7
                goto L47
            L46:
                r7 = r2
            L47:
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.VodDetailFragment$checkMovieResumeState$1$1 r4 = new com.gunes.tv.VodDetailFragment$checkMovieResumeState$1$1
                com.gunes.tv.VodDetailFragment r5 = com.gunes.tv.VodDetailFragment.this
                r4.<init>(r5, r7, r2)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r2 = r6
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
                r6.L$0 = r7
                r6.label = r3
                java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r1, r4, r2)
                if (r7 != r0) goto L68
            L67:
                return r0
            L68:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C06961.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkMovieResumeState$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkMovieResumeState$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01731 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ PlaybackState $state;
            private /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01731(VodDetailFragment vodDetailFragment, PlaybackState playbackState, Continuation<? super C01731> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$state = playbackState;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01731 c01731 = new C01731(this.this$0, this.$state, continuation);
                c01731.L$0 = obj;
                return c01731;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01731) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                boolean zRequestFocus;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null || !this.this$0.isAdded()) {
                        return Unit.INSTANCE;
                    }
                    this.this$0.currentPlaybackState = this.$state;
                    this.this$0.getBinding().btnResume.setVisibility(8);
                    this.this$0.getBinding().progressBar.setVisibility(8);
                    this.this$0.getBinding().btnPlay.setText(this.this$0.getString(R.string.ui_oynat));
                    PlaybackState playbackState = this.$state;
                    if (playbackState != null) {
                        VodDetailFragment vodDetailFragment = this.this$0;
                        if (playbackState.getLastPositionMs() <= 0 || playbackState.getDurationMs() <= 0 || (playbackState.getLastPositionMs() * ((long) 100)) / playbackState.getDurationMs() >= 98) {
                            vodDetailFragment.updateFocusNavigation();
                            zRequestFocus = vodDetailFragment.getBinding().btnPlay.requestFocus();
                        } else {
                            vodDetailFragment.getBinding().btnResume.setVisibility(0);
                            vodDetailFragment.getBinding().btnPlay.setText(vodDetailFragment.getString(R.string.vod_detail_play_from_start));
                            vodDetailFragment.getBinding().btnResume.setText(vodDetailFragment.getString(R.string.vod_detail_resume_from_format, vodDetailFragment.formatDuration(playbackState.getLastPositionMs())));
                            vodDetailFragment.getBinding().progressBar.setMax((int) playbackState.getDurationMs());
                            vodDetailFragment.getBinding().progressBar.setProgress((int) playbackState.getLastPositionMs());
                            vodDetailFragment.getBinding().progressBar.setVisibility(0);
                            vodDetailFragment.updateFocusNavigation();
                            zRequestFocus = vodDetailFragment.getBinding().btnResume.requestFocus();
                        }
                        Boxing.boxBoolean(zRequestFocus);
                    } else {
                        VodDetailFragment vodDetailFragment2 = this.this$0;
                        vodDetailFragment2.updateFocusNavigation();
                        vodDetailFragment2.getBinding().btnPlay.requestFocus();
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void checkMovieResumeState() {
        if (this.itemStreamId == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C06961(null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1", f = "VodDetailFragment.kt", i = {0, 1, 1, 2, 4}, l = {1046, 1051, 1055, 1057, 1060}, m = "invokeSuspend", n = {"item", "item", "macOriginalId", "item", "detailedInfo"}, s = {"L$0", "L$0", "L$1", "L$0", "L$0"}, v = 1)
    static final class C06971 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $movieStreamId;
        final /* synthetic */ VodSource $source;
        Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ VodDetailFragment this$0;

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1$WhenMappings */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[VodSource.SourceType.values().length];
                try {
                    iArr[VodSource.SourceType.DIZIPAL.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[VodSource.SourceType.MAC.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06971(VodSource vodSource, VodDetailFragment vodDetailFragment, int i, Continuation<? super C06971> continuation) {
            super(2, continuation);
            this.$source = vodSource;
            this.this$0 = vodDetailFragment;
            this.$movieStreamId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06971(this.$source, this.this$0, this.$movieStreamId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06971) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:26:0x008d  */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x0085, code lost:
        
            if (r2 == r1) goto L66;
         */
        /* JADX WARN: Code restructure failed: missing block: B:35:0x00c1, code lost:
        
            if (r2 == r1) goto L66;
         */
        /* JADX WARN: Code restructure failed: missing block: B:50:0x0108, code lost:
        
            if (r2 == r1) goto L66;
         */
        /* JADX WARN: Code restructure failed: missing block: B:61:0x013b, code lost:
        
            if (r2 == r1) goto L66;
         */
        /* JADX WARN: Code restructure failed: missing block: B:65:0x0160, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.C06971.C01741(r16.this$0, r2, null), r16) == r1) goto L66;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                Method dump skipped, instruction units count: 358
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C06971.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01741 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ MovieInfo $detailedInfo;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01741(VodDetailFragment vodDetailFragment, MovieInfo movieInfo, Continuation<? super C01741> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$detailedInfo = movieInfo;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01741(this.this$0, this.$detailedInfo, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01741) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null || !this.this$0.isAdded()) {
                        return Unit.INSTANCE;
                    }
                    MovieInfo movieInfo = this.$detailedInfo;
                    if (movieInfo != null) {
                        String tmdbId = movieInfo.getTmdbId();
                        if (tmdbId != null && !StringsKt.isBlank(tmdbId)) {
                            this.this$0.detectedTmdbId = this.$detailedInfo.getTmdbId();
                        }
                        String imdbId = this.$detailedInfo.getImdbId();
                        if (imdbId != null && !StringsKt.isBlank(imdbId)) {
                            this.this$0.detectedImdbId = this.$detailedInfo.getImdbId();
                        }
                        this.this$0.updateUiWithFetchedDetails(this.$detailedInfo.getPlot(), this.$detailedInfo.getPosterUrl(), this.$detailedInfo.getRating(), this.$detailedInfo.getDirector(), this.$detailedInfo.getCast(), this.$detailedInfo.getTrailer(), this.$detailedInfo.getCoverImageUrl());
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fetchAndDisplayMovieInfo(VodSource source, int movieStreamId) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C06971(source, this, movieStreamId, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fetchAndDisplaySeriesDetails(VodSource source, int seriesStreamId) {
        setupLayoutVisibility("series");
        this.hasAutoFocusedEpisodes = false;
        this.currentSeasonList = CollectionsKt.emptyList();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C06981(source, seriesStreamId, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1", f = "VodDetailFragment.kt", i = {0, 0, 1, 1, 1}, l = {1093, 1151}, m = "invokeSuspend", n = {"$this$launch", "episodeProgressDeferred", "$this$launch", "episodeProgressDeferred", "parsedData"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2"}, v = 1)
    static final class C06981 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $seriesStreamId;
        final /* synthetic */ VodSource $source;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06981(VodSource vodSource, int i, Continuation<? super C06981> continuation) {
            super(2, continuation);
            this.$source = vodSource;
            this.$seriesStreamId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06981 c06981 = VodDetailFragment.this.new C06981(this.$source, this.$seriesStreamId, continuation);
            c06981.L$0 = obj;
            return c06981;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06981) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:46:0x01b4, code lost:
        
            if (r2 == r1) goto L47;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 519
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.C06981.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0(final VodDetailFragment vodDetailFragment) {
            vodDetailFragment.getBinding().seasonsRecyclerView.postDelayed(new Runnable() { // from class: com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    VodDetailFragment.access$tryFocusFirstEpisodeFromScroll(vodDetailFragment);
                }
            }, 500L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:28:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:30:0x0101 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x0102  */
    /* JADX WARN: Code duplicated, block: B:35:0x0113  */
    /* JADX WARN: Code duplicated, block: B:46:0x0124 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0142 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x010d A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x010d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x0102 -> B:32:0x0107). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object loadEpisodeProgressMap(java.lang.String r24, kotlin.coroutines.Continuation<? super java.util.Map<java.lang.String, java.lang.Integer>> r25) {
        /*
            Method dump skipped, instruction units count: 334
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.loadEpisodeProgressMap(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ void updateUiWithFetchedDetails$default(VodDetailFragment vodDetailFragment, String str, String str2, String str3, String str4, String str5, String str6, String str7, int i, Object obj) {
        if ((i & 32) != 0) {
            str6 = null;
        }
        if ((i & 64) != 0) {
            str7 = null;
        }
        vodDetailFragment.updateUiWithFetchedDetails(str, str2, str3, str4, str5, str6, str7);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateUiWithFetchedDetails(String plot, String posterUrl, String rating, String director, String cast, String trailer, String coverImageUrl) {
        boolean z;
        if (this._binding == null || !isAdded()) {
            return;
        }
        String str = plot;
        if (str != null && str.length() != 0) {
            getBinding().tvDescription.setText(str);
        }
        String str2 = posterUrl;
        if (str2 != null && str2.length() != 0) {
            this.currentPosterUrl = posterUrl;
            Glide.with(this).load(posterUrl).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(getBinding().ivPoster);
        }
        String str3 = coverImageUrl;
        if (str3 != null && str3.length() != 0) {
            Glide.with(this).load(coverImageUrl).transition(DrawableTransitionOptions.withCrossFade(300)).error(android.R.color.transparent).into(getBinding().ivBackdrop);
        }
        String string = rating != null ? StringsKt.trim((CharSequence) rating).toString() : null;
        String str4 = string;
        boolean z2 = true;
        if (str4 != null && str4.length() != 0 && !StringsKt.startsWith(string, "tt", true) && !Intrinsics.areEqual(string, SessionDescription.SUPPORTED_SDP_VERSION) && !Intrinsics.areEqual(string, IdManager.DEFAULT_VERSION_NAME) && !Intrinsics.areEqual(string, AbstractJsonLexerKt.NULL)) {
            getBinding().tvRating.setText("IMDB " + string);
            getBinding().tvRating.setVisibility(0);
        }
        String str5 = director;
        if (str5 == null || str5.length() == 0) {
            z = false;
        } else {
            getBinding().tvDirector.setText(getString(R.string.vod_detail_director_format, director));
            getBinding().tvDirector.setVisibility(0);
            z = true;
        }
        String str6 = cast;
        if (str6 != null && str6.length() != 0) {
            getBinding().tvCast.setText(getString(R.string.vod_detail_cast_format, cast));
            getBinding().tvCast.setVisibility(0);
            z = true;
        }
        if (z) {
            getBinding().layoutCredits.setVisibility(0);
        }
        String str7 = trailer;
        if (str7 != null && str7.length() != 0) {
            z2 = false;
        }
        if (!z2) {
            this.currentTrailerUrl = trailer;
            getBinding().btnTrailer.setVisibility(0);
        }
        updateFocusNavigation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fetchAndDisplayTmdbMetadata(String imdbId) {
        Toast.makeText(requireContext(), getString(R.string.toast_fetching_tmdb_metadata), 0).show();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getMain(), null, new C06991(imdbId, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadata$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadata$1", f = "VodDetailFragment.kt", i = {}, l = {1258}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06991 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $imdbId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06991(String str, Continuation<? super C06991> continuation) {
            super(2, continuation);
            this.$imdbId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C06991(this.$imdbId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06991) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new VodDetailFragment$fetchAndDisplayTmdbMetadata$1$result$1(this.$imdbId, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            TmdbMetadataFetcher.TmdbResult tmdbResult = (TmdbMetadataFetcher.TmdbResult) obj;
            if (VodDetailFragment.this._binding != null && VodDetailFragment.this.isAdded()) {
                VodDetailFragment.this.applyTmdbResultToUi(tmdbResult);
                return Unit.INSTANCE;
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataById$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataById$1", f = "VodDetailFragment.kt", i = {}, l = {1269}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07001 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $isMovie;
        final /* synthetic */ int $tmdbId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07001(int i, boolean z, Continuation<? super C07001> continuation) {
            super(2, continuation);
            this.$tmdbId = i;
            this.$isMovie = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C07001(this.$tmdbId, this.$isMovie, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07001) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1(this.$tmdbId, this.$isMovie, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            TmdbMetadataFetcher.TmdbResult tmdbResult = (TmdbMetadataFetcher.TmdbResult) obj;
            if (VodDetailFragment.this._binding != null && VodDetailFragment.this.isAdded()) {
                VodDetailFragment.this.applyTmdbResultToUi(tmdbResult);
                return Unit.INSTANCE;
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fetchAndDisplayTmdbMetadataById(int tmdbId, boolean isMovie) {
        Toast.makeText(requireContext(), getString(R.string.toast_fetching_tmdb_metadata), 0).show();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getMain(), null, new C07001(tmdbId, isMovie, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1", f = "VodDetailFragment.kt", i = {}, l = {AdaptiveTrackSelection.DEFAULT_MAX_WIDTH_TO_DISCARD}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07011 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $isMovie;
        final /* synthetic */ String $title;
        final /* synthetic */ String $year;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07011(String str, String str2, boolean z, Continuation<? super C07011> continuation) {
            super(2, continuation);
            this.$title = str;
            this.$year = str2;
            this.$isMovie = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C07011(this.$title, this.$year, this.$isMovie, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07011) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1(this.$title, this.$year, this.$isMovie, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            TmdbMetadataFetcher.TmdbResult tmdbResult = (TmdbMetadataFetcher.TmdbResult) obj;
            if (VodDetailFragment.this._binding == null || !VodDetailFragment.this.isAdded()) {
                return Unit.INSTANCE;
            }
            if (tmdbResult != null) {
                VodDetailFragment.this.applyTmdbResultToUi(tmdbResult);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fetchAndDisplayTmdbMetadataBySearch(String title, String year, boolean isMovie) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getMain(), null, new C07011(title, year, isMovie, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyTmdbResultToUi(TmdbMetadataFetcher.TmdbResult result) {
        Object next;
        String thumbnail;
        if (result != null) {
            if (result.getTmdbId() != null) {
                this.detectedTmdbId = String.valueOf(result.getTmdbId().intValue());
            }
            String imdbId = result.getImdbId();
            if (imdbId != null && !StringsKt.isBlank(imdbId)) {
                this.detectedImdbId = result.getImdbId();
            }
            updateUiWithFetchedDetails(result.getPlot(), result.getPosterUrl(), result.getRating(), result.getDirector(), result.getCast(), result.getTrailer(), result.getCoverImageUrl());
            if (!Intrinsics.areEqual(result.getType(), "series") || result.getSeasonsMap() == null) {
                return;
            }
            List<Season> list = this.currentSeasonList;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (Season seasonCopy$default : list) {
                List<TmdbMetadataFetcher.TmdbEpisode> list2 = result.getSeasonsMap().get(Integer.valueOf(seasonCopy$default.getSeasonNumber()));
                if (list2 != null) {
                    List<Episode> episodes = seasonCopy$default.getEpisodes();
                    ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(episodes, 10));
                    for (Episode episodeCopy$default : episodes) {
                        Iterator<T> it = list2.iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (((TmdbMetadataFetcher.TmdbEpisode) next).getEpisodeNumber() != episodeCopy$default.getEpisodeNumber());
                        TmdbMetadataFetcher.TmdbEpisode tmdbEpisode = (TmdbMetadataFetcher.TmdbEpisode) next;
                        if (tmdbEpisode != null && (thumbnail = tmdbEpisode.getThumbnail()) != null && thumbnail.length() != 0) {
                            String thumbnail2 = tmdbEpisode.getThumbnail();
                            String plot = tmdbEpisode.getPlot();
                            if (plot == null) {
                                plot = episodeCopy$default.getPlot();
                            }
                            episodeCopy$default = Episode.copy$default(episodeCopy$default, null, null, 0, null, plot, thumbnail2, null, 0, 0, 463, null);
                        }
                        arrayList2.add(episodeCopy$default);
                    }
                    seasonCopy$default = Season.copy$default(seasonCopy$default, 0, null, arrayList2, null, null, 27, null);
                }
                arrayList.add(seasonCopy$default);
            }
            ArrayList arrayList3 = arrayList;
            this.currentSeasonList = arrayList3;
            SeasonAdapter seasonAdapter = this.seasonAdapter;
            if (seasonAdapter != null) {
                seasonAdapter.submitList(arrayList3);
            }
            refreshSeriesEpisodeDownloadStates();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void playMovie(boolean fromStart) {
        PlaybackState playbackState;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null) {
            return;
        }
        VodItem item = vodItemWithSource.getItem();
        VodSource source = vodItemWithSource.getSource();
        if (Intrinsics.areEqual(item.getType(), "movie")) {
            String streamId = item.getStreamId();
            if (StringsKt.isBlank(streamId)) {
                Toast.makeText(requireContext(), getString(R.string.toast_movie_id_not_found), 0).show();
                return;
            }
            long lastPositionMs = 0;
            if (!fromStart && (playbackState = this.currentPlaybackState) != null) {
                lastPositionMs = playbackState.getLastPositionMs();
            }
            getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, source.getId(), streamId, lastPositionMs, null, null, null, this.detectedTmdbId, this.detectedImdbId, false, null, null, 1848, null)).addToBackStack(null).commit();
        }
    }

    private final String buildEpisodeDownloadTitle(Episode episode) {
        String name;
        VodItem item;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null || (name = item.getName()) == null) {
            name = "";
        }
        return name + " - " + episode.getSeasonNumber() + ". Sezon " + episode.getEpisodeNumber() + ". Bölüm (" + episode.getTitle() + ")";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VideoDownloadManager.DownloadStatus.Completed findEpisodeDownloadedStatus(Context context, Episode episode) {
        VodItem item;
        String name;
        File file;
        String strBuildEpisodeDownloadTitle = buildEpisodeDownloadTitle(episode);
        Uri uriFindDownloadedFileUri = VideoDownloadManager.INSTANCE.findDownloadedFileUri(context, strBuildEpisodeDownloadTitle);
        if (uriFindDownloadedFileUri != null) {
            String path = uriFindDownloadedFileUri.getPath();
            return new VideoDownloadManager.DownloadStatus.Completed(strBuildEpisodeDownloadTitle, uriFindDownloadedFileUri, path != null ? path : "");
        }
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource != null && (item = vodItemWithSource.getItem()) != null && (name = item.getName()) != null) {
            String strSubstringBeforeLast$default = StringsKt.substringBeforeLast$default(VideoDownloadManager.INSTANCE.sanitizeFileName(name + " - " + episode.getSeasonNumber() + ". Sezon " + episode.getEpisodeNumber() + ". Bölüm", "mp4"), ".", (String) null, 2, (Object) null);
            File[] fileArrListFiles = new File(context.getFilesDir(), "offline_hls").listFiles();
            if (fileArrListFiles == null) {
                file = null;
                break;
            }
            int length = fileArrListFiles.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    file = null;
                    break;
                }
                file = fileArrListFiles[i];
                if (file.isDirectory()) {
                    String name2 = file.getName();
                    Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                    if (StringsKt.startsWith(name2, strSubstringBeforeLast$default, true)) {
                        break;
                    }
                }
                i++;
            }
            if (file != null) {
                String name3 = file.getName();
                VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
                Intrinsics.checkNotNull(name3);
                Uri uriFindDownloadedFileUri2 = videoDownloadManager.findDownloadedFileUri(context, name3);
                if (uriFindDownloadedFileUri2 != null) {
                    String path2 = uriFindDownloadedFileUri2.getPath();
                    return new VideoDownloadManager.DownloadStatus.Completed(name3, uriFindDownloadedFileUri2, path2 != null ? path2 : "");
                }
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshSeriesEpisodeDownloadStates() {
        Context context = getContext();
        if (context == null) {
            return;
        }
        List<Season> list = this.currentSeasonList;
        if (list.isEmpty()) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07051(list, this, context, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$refreshSeriesEpisodeDownloadStates$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$refreshSeriesEpisodeDownloadStates$1", f = "VodDetailFragment.kt", i = {0}, l = {1413}, m = "invokeSuspend", n = {"foundMap"}, s = {"L$0"}, v = 1)
    static final class C07051 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $ctx;
        final /* synthetic */ List<Season> $seasonsSnapshot;
        Object L$0;
        int label;
        final /* synthetic */ VodDetailFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07051(List<Season> list, VodDetailFragment vodDetailFragment, Context context, Continuation<? super C07051> continuation) {
            super(2, continuation);
            this.$seasonsSnapshot = list;
            this.this$0 = vodDetailFragment;
            this.$ctx = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07051(this.$seasonsSnapshot, this.this$0, this.$ctx, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07051) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                Iterator<Season> it = this.$seasonsSnapshot.iterator();
                while (it.hasNext()) {
                    for (Episode episode : it.next().getEpisodes()) {
                        VideoDownloadManager.DownloadStatus.Completed completedFindEpisodeDownloadedStatus = this.this$0.findEpisodeDownloadedStatus(this.$ctx, episode);
                        if (completedFindEpisodeDownloadedStatus != null) {
                            linkedHashMap.put(episode.getId(), completedFindEpisodeDownloadedStatus);
                        }
                    }
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(linkedHashMap);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01761(this.this$0, linkedHashMap, null), this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$refreshSeriesEpisodeDownloadStates$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$refreshSeriesEpisodeDownloadStates$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01761 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Map<String, VideoDownloadManager.DownloadStatus.Completed> $foundMap;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01761(VodDetailFragment vodDetailFragment, Map<String, VideoDownloadManager.DownloadStatus.Completed> map, Continuation<? super C01761> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$foundMap = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01761(this.this$0, this.$foundMap, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01761) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding != null && this.this$0.isAdded()) {
                        this.this$0.localDownloadedEpisodesMap.clear();
                        this.this$0.localDownloadedEpisodesMap.putAll(this.$foundMap);
                        this.this$0.syncSeasonAdapterDownloadStates(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
                        return Unit.INSTANCE;
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void syncSeasonAdapterDownloadStates(Map<String, ? extends VideoDownloadManager.DownloadStatus> liveStateMap) {
        if (this._binding == null || !isAdded() || this.currentSeasonList.isEmpty()) {
            return;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<Season> it = this.currentSeasonList.iterator();
        while (it.hasNext()) {
            for (Episode episode : it.next().getEpisodes()) {
                VideoDownloadManager.DownloadStatus.Completed completed = liveStateMap.get(buildEpisodeDownloadTitle(episode));
                if (completed instanceof VideoDownloadManager.DownloadStatus.Completed) {
                    this.localDownloadedEpisodesMap.put(episode.getId(), (VideoDownloadManager.DownloadStatus.Completed) completed);
                    linkedHashMap.put(episode.getId(), completed);
                } else if ((completed instanceof VideoDownloadManager.DownloadStatus.Downloading) || (completed instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
                    linkedHashMap.put(episode.getId(), completed);
                } else if (completed instanceof VideoDownloadManager.DownloadStatus.Failed) {
                    VideoDownloadManager.DownloadStatus.Completed completed2 = this.localDownloadedEpisodesMap.get(episode.getId());
                    String id = episode.getId();
                    if (completed2 != null) {
                        completed = completed2;
                    }
                    linkedHashMap.put(id, completed);
                } else {
                    VideoDownloadManager.DownloadStatus.Completed completed3 = this.localDownloadedEpisodesMap.get(episode.getId());
                    if (completed3 != null) {
                        linkedHashMap.put(episode.getId(), completed3);
                    }
                }
            }
        }
        SeasonAdapter seasonAdapter = this.seasonAdapter;
        if (seasonAdapter != null) {
            seasonAdapter.updateDownloadStates(linkedHashMap);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$observeDownloadState$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$observeDownloadState$1", f = "VodDetailFragment.kt", i = {}, l = {1458}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07031 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $title;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07031(String str, Continuation<? super C07031> continuation) {
            super(2, continuation);
            this.$title = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C07031(this.$title, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07031) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StateFlow<Map<String, VideoDownloadManager.DownloadStatus>> downloadState = VideoDownloadManager.INSTANCE.getDownloadState();
                final VodDetailFragment vodDetailFragment = VodDetailFragment.this;
                final String str = this.$title;
                this.label = 1;
                if (downloadState.collect(new FlowCollector() { // from class: com.gunes.tv.VodDetailFragment.observeDownloadState.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((Map<String, ? extends VideoDownloadManager.DownloadStatus>) obj2, (Continuation<? super Unit>) continuation);
                    }

                    public final Object emit(Map<String, ? extends VideoDownloadManager.DownloadStatus> map, Continuation<? super Unit> continuation) {
                        VodItem item;
                        if (vodDetailFragment._binding != null && vodDetailFragment.isAdded()) {
                            VodItemWithSource vodItemWithSource = vodDetailFragment.currentVodItemWithSource;
                            if (Intrinsics.areEqual((vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null) ? null : item.getType(), "series")) {
                                vodDetailFragment.syncSeasonAdapterDownloadStates(map);
                            } else {
                                VideoDownloadManager.DownloadStatus.Idle idle = map.get(str);
                                if (idle == null) {
                                    idle = VideoDownloadManager.DownloadStatus.Idle.INSTANCE;
                                }
                                vodDetailFragment.updateDownloadButtonUi(idle, str);
                            }
                            return Unit.INSTANCE;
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
    public final void observeDownloadState(String title) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C07031(title, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkLocalDownloadStatus$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkLocalDownloadStatus$1", f = "VodDetailFragment.kt", i = {0}, l = {1474}, m = "invokeSuspend", n = {"localUri"}, s = {"L$0"}, v = 1)
    static final class C06951 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $title;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06951(String str, Continuation<? super C06951> continuation) {
            super(2, continuation);
            this.$title = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new C06951(this.$title, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06951) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
                Context contextRequireContext = VodDetailFragment.this.requireContext();
                Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
                Uri uriFindDownloadedFileUri = videoDownloadManager.findDownloadedFileUri(contextRequireContext, this.$title);
                this.L$0 = SpillingKt.nullOutSpilledVariable(uriFindDownloadedFileUri);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01721(VodDetailFragment.this, uriFindDownloadedFileUri, this.$title, null), this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkLocalDownloadStatus$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkLocalDownloadStatus$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01721 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Uri $localUri;
            final /* synthetic */ String $title;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01721(VodDetailFragment vodDetailFragment, Uri uri, String str, Continuation<? super C01721> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$localUri = uri;
                this.$title = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01721(this.this$0, this.$localUri, this.$title, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01721) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null || !this.this$0.isAdded()) {
                        return Unit.INSTANCE;
                    }
                    this.this$0.downloadedMediaUri = this.$localUri;
                    Uri uri = this.$localUri;
                    if (uri != null) {
                        this.this$0.applyDownloadedUi(uri);
                    } else {
                        this.this$0.updateDownloadButtonUi(VideoDownloadManager.INSTANCE.getStatus(this.$title), this.$title);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void checkLocalDownloadStatus() {
        VodItem item;
        String name;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null || (name = item.getName()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C06951(name, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateDownloadButtonUi(VideoDownloadManager.DownloadStatus status, String title) {
        VodItem item;
        if (this._binding == null || !isAdded()) {
            return;
        }
        Button btnDownload = getBinding().btnDownload;
        Intrinsics.checkNotNullExpressionValue(btnDownload, "btnDownload");
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (!Intrinsics.areEqual((vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null) ? null : item.getType(), "movie")) {
            btnDownload.setVisibility(8);
            return;
        }
        btnDownload.setVisibility(0);
        if (status instanceof VideoDownloadManager.DownloadStatus.Idle) {
            Uri uri = this.downloadedMediaUri;
            if (uri != null) {
                Intrinsics.checkNotNull(uri);
                applyDownloadedUi(uri);
                return;
            } else {
                applyDownloadIdleUi();
                return;
            }
        }
        if (status instanceof VideoDownloadManager.DownloadStatus.Connecting) {
            btnDownload.setText("Bağlanıyor...");
            btnDownload.setBackgroundResource(R.drawable.channel_card_selector);
            btnDownload.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_file_download, 0, 0, 0);
            btnDownload.setTextColor(getResources().getColor(R.color.white, null));
            return;
        }
        if (status instanceof VideoDownloadManager.DownloadStatus.Downloading) {
            VideoDownloadManager.DownloadStatus.Downloading downloading = (VideoDownloadManager.DownloadStatus.Downloading) status;
            btnDownload.setText("İndiriliyor %" + downloading.getPercent() + " (" + downloading.getSpeedText() + ")");
            btnDownload.setBackgroundResource(R.drawable.channel_card_selector);
            btnDownload.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_close, 0, 0, 0);
            btnDownload.setTextColor(getResources().getColor(R.color.white, null));
            return;
        }
        if (status instanceof VideoDownloadManager.DownloadStatus.Completed) {
            VideoDownloadManager.DownloadStatus.Completed completed = (VideoDownloadManager.DownloadStatus.Completed) status;
            this.downloadedMediaUri = completed.getFileUri();
            applyDownloadedUi(completed.getFileUri());
        } else {
            if (!(status instanceof VideoDownloadManager.DownloadStatus.Failed)) {
                throw new NoWhenBranchMatchedException();
            }
            Toast.makeText(getContext(), "İndirme başarısız: " + ((VideoDownloadManager.DownloadStatus.Failed) status).getError(), 0).show();
            applyDownloadIdleUi();
        }
    }

    private final void applyDownloadIdleUi() {
        Button btnDownload = getBinding().btnDownload;
        Intrinsics.checkNotNullExpressionValue(btnDownload, "btnDownload");
        btnDownload.setText("İndir");
        btnDownload.setBackgroundResource(R.drawable.channel_card_selector);
        btnDownload.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_file_download, 0, 0, 0);
        btnDownload.setTextColor(getResources().getColor(R.color.white, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyDownloadedUi(Uri uri) {
        Button btnDownload = getBinding().btnDownload;
        Intrinsics.checkNotNullExpressionValue(btnDownload, "btnDownload");
        btnDownload.setText("İndirilmiş İçeriği Başlat");
        btnDownload.setBackgroundResource(R.drawable.bg_btn_download_completed);
        btnDownload.setCompoundDrawablesWithIntrinsicBounds(R.drawable.ic_play_arrow_24, 0, 0, 0);
        btnDownload.setTextColor(getResources().getColor(R.color.white, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleDownloadButtonClick() {
        VodItem item;
        String name;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null || (name = item.getName()) == null) {
            return;
        }
        VideoDownloadManager.DownloadStatus status = VideoDownloadManager.INSTANCE.getStatus(name);
        Uri uri = this.downloadedMediaUri;
        if (uri != null) {
            Intrinsics.checkNotNull(uri);
            playLocalDownloadedVideo(uri, name);
        } else if ((status instanceof VideoDownloadManager.DownloadStatus.Downloading) || (status instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
            showCancelDownloadDialog(name);
        } else {
            downloadMovie();
        }
    }

    private final boolean handleDownloadButtonLongClick() {
        VodItem item;
        final String name;
        final Context context;
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null || (name = item.getName()) == null || (context = getContext()) == null || this.downloadedMediaUri == null) {
            return false;
        }
        new AlertDialog.Builder(context).setTitle("İndirilen İçerik Seçenekleri").setMessage("\"" + name + "\" cihazınıza indirilmiş durumda. Ne yapmak istersiniz?").setPositiveButton("Farklı Kalitede Yeniden İndir", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.handleDownloadButtonLongClick$lambda$0(context, name, this, dialogInterface, i);
            }
        }).setNeutralButton("Cihazdan Sil", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.handleDownloadButtonLongClick$lambda$1(context, name, this, dialogInterface, i);
            }
        }).setNegativeButton("Vazgeç", (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleDownloadButtonLongClick$lambda$0(Context context, String str, VodDetailFragment vodDetailFragment, DialogInterface dialogInterface, int i) {
        VideoDownloadManager.INSTANCE.deleteDownloadedFiles(context, str);
        vodDetailFragment.downloadedMediaUri = null;
        vodDetailFragment.applyDownloadIdleUi();
        vodDetailFragment.downloadMovie();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleDownloadButtonLongClick$lambda$1(Context context, String str, VodDetailFragment vodDetailFragment, DialogInterface dialogInterface, int i) {
        VideoDownloadManager.INSTANCE.deleteDownloadedFiles(context, str);
        vodDetailFragment.downloadedMediaUri = null;
        vodDetailFragment.applyDownloadIdleUi();
        Toast.makeText(context, "İndirilen içerik silindi.", 0).show();
    }

    private final void showCancelDownloadDialog(final String title) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle("İndirmeyi İptal Et").setMessage("\"" + title + "\" indiriliyor. İndirme işlemini durdurup iptal etmek istiyor musunuz?").setPositiveButton("İptal Et", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.showCancelDownloadDialog$lambda$0(context, title, this, dialogInterface, i);
            }
        }).setNegativeButton("Devam Et", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCancelDownloadDialog$lambda$0(Context context, String str, VodDetailFragment vodDetailFragment, DialogInterface dialogInterface, int i) {
        VodItem item;
        VideoDownloadManager.INSTANCE.cancelDownload(context, str);
        VodItemWithSource vodItemWithSource = vodDetailFragment.currentVodItemWithSource;
        if (Intrinsics.areEqual((vodItemWithSource == null || (item = vodItemWithSource.getItem()) == null) ? null : item.getType(), "series")) {
            vodDetailFragment.syncSeasonAdapterDownloadStates(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
        } else {
            vodDetailFragment.downloadedMediaUri = null;
            vodDetailFragment.applyDownloadIdleUi();
        }
        Toast.makeText(context, "İndirme iptal edildi.", 0).show();
    }

    private final void playLocalDownloadedVideo(Uri fileUri, String title) {
        MediaSourceType mediaSourceType;
        String str;
        VodItem item;
        VodSource source;
        VodItem item2;
        Toast.makeText(requireContext(), "İndirilen video yerel diskten oynatılıyor...", 0).show();
        VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        List<IframeVideoExtractor.ExtractedSubtitle> listFindDownloadedSubtitles = videoDownloadManager.findDownloadedSubtitles(contextRequireContext, title);
        VideoDownloadManager videoDownloadManager2 = VideoDownloadManager.INSTANCE;
        Context contextRequireContext2 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        Uri uriFindLocalOfflineManifestUri = videoDownloadManager2.findLocalOfflineManifestUri(contextRequireContext2, title);
        Uri uri = uriFindLocalOfflineManifestUri == null ? fileUri : uriFindLocalOfflineManifestUri;
        if (uriFindLocalOfflineManifestUri != null) {
            mediaSourceType = MediaSourceType.HLS;
        } else {
            mediaSourceType = MediaSourceType.PROGRESSIVE;
        }
        MediaSourceType mediaSourceType2 = mediaSourceType;
        PlayerFragment.Companion companion = PlayerFragment.INSTANCE;
        String string = uri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String posterUrl = this.currentPosterUrl;
        if (posterUrl != null) {
            str = posterUrl;
        } else {
            VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
            if (vodItemWithSource == null || (item2 = vodItemWithSource.getItem()) == null) {
                str = null;
            } else {
                posterUrl = item2.getPosterUrl();
                str = posterUrl;
            }
        }
        String str2 = this.detectedTmdbId;
        String str3 = this.detectedImdbId;
        VodItemWithSource vodItemWithSource2 = this.currentVodItemWithSource;
        Integer numValueOf = (vodItemWithSource2 == null || (source = vodItemWithSource2.getSource()) == null) ? null : Integer.valueOf(source.getId());
        VodItemWithSource vodItemWithSource3 = this.currentVodItemWithSource;
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, companion.newInstanceForDirectMedia(string, title, (32468 & 4) != 0 ? null : null, (32468 & 8) != 0 ? CollectionsKt.emptyList() : listFindDownloadedSubtitles, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : str, (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : mediaSourceType2, (32468 & 512) != 0 ? null : str2, (32468 & 1024) != 0 ? null : str3, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : numValueOf, (32468 & 16384) != 0 ? null : (vodItemWithSource3 == null || (item = vodItemWithSource3.getItem()) == null) ? null : item.getStreamId(), (32468 & 32768) != 0 ? null : "origin_vod")).addToBackStack(null).commit();
    }

    private final void downloadMovie() {
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null) {
            return;
        }
        VodItem item = vodItemWithSource.getItem();
        VodSource source = vodItemWithSource.getSource();
        if (Intrinsics.areEqual(item.getType(), "movie")) {
            String streamId = item.getStreamId();
            if (StringsKt.isBlank(streamId)) {
                Toast.makeText(requireContext(), getString(R.string.toast_movie_id_not_found), 0).show();
                return;
            }
            Toast.makeText(requireContext(), "İndirme bağlantısı çözümleniyor: " + item.getName(), 0).show();
            getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, source.getId(), streamId, 0L, null, null, null, this.detectedTmdbId, this.detectedImdbId, true, item.getName(), null, 1080, null)).addToBackStack(null).commit();
        }
    }

    private final void handleEpisodeClick(Episode episode) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        VideoDownloadManager.DownloadStatus.Completed completedFindEpisodeDownloadedStatus = this.localDownloadedEpisodesMap.get(episode.getId());
        if (completedFindEpisodeDownloadedStatus == null) {
            completedFindEpisodeDownloadedStatus = findEpisodeDownloadedStatus(context, episode);
        }
        if (completedFindEpisodeDownloadedStatus != null) {
            this.localDownloadedEpisodesMap.put(episode.getId(), completedFindEpisodeDownloadedStatus);
            playLocalDownloadedVideo(completedFindEpisodeDownloadedStatus.getFileUri(), completedFindEpisodeDownloadedStatus.getTitle());
        } else {
            checkAndShowResumeDialog(episode);
        }
    }

    private final void handleEpisodeDownloadClick(Episode episode) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        String strBuildEpisodeDownloadTitle = buildEpisodeDownloadTitle(episode);
        VideoDownloadManager.DownloadStatus status = VideoDownloadManager.INSTANCE.getStatus(strBuildEpisodeDownloadTitle);
        if ((status instanceof VideoDownloadManager.DownloadStatus.Downloading) || (status instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
            showCancelDownloadDialog(strBuildEpisodeDownloadTitle);
            return;
        }
        VideoDownloadManager.DownloadStatus.Completed completedFindEpisodeDownloadedStatus = this.localDownloadedEpisodesMap.get(episode.getId());
        if (completedFindEpisodeDownloadedStatus == null) {
            completedFindEpisodeDownloadedStatus = findEpisodeDownloadedStatus(context, episode);
        }
        if (completedFindEpisodeDownloadedStatus != null) {
            this.localDownloadedEpisodesMap.put(episode.getId(), completedFindEpisodeDownloadedStatus);
            playLocalDownloadedVideo(completedFindEpisodeDownloadedStatus.getFileUri(), completedFindEpisodeDownloadedStatus.getTitle());
        } else {
            downloadEpisode(episode);
        }
    }

    private final void handleEpisodeLongClick(Episode episode) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        String strBuildEpisodeDownloadTitle = buildEpisodeDownloadTitle(episode);
        VideoDownloadManager.DownloadStatus status = VideoDownloadManager.INSTANCE.getStatus(strBuildEpisodeDownloadTitle);
        if ((status instanceof VideoDownloadManager.DownloadStatus.Downloading) || (status instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
            showCancelDownloadDialog(strBuildEpisodeDownloadTitle);
            return;
        }
        VideoDownloadManager.DownloadStatus.Completed completedFindEpisodeDownloadedStatus = this.localDownloadedEpisodesMap.get(episode.getId());
        if (completedFindEpisodeDownloadedStatus == null) {
            completedFindEpisodeDownloadedStatus = findEpisodeDownloadedStatus(context, episode);
        }
        if (completedFindEpisodeDownloadedStatus != null) {
            this.localDownloadedEpisodesMap.put(episode.getId(), completedFindEpisodeDownloadedStatus);
            showDownloadedEpisodeOptionsDialog(episode, completedFindEpisodeDownloadedStatus);
        } else {
            downloadEpisode(episode);
        }
    }

    private final void showDownloadedEpisodeOptionsDialog(final Episode episode, final VideoDownloadManager.DownloadStatus.Completed completed) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(context).setTitle(episode.getSeasonNumber() + ". Sezon " + episode.getEpisodeNumber() + ". Bölüm");
        String title2 = episode.getTitle();
        StringBuilder sb = new StringBuilder("\"");
        sb.append(title2);
        sb.append("\" cihazınıza indirilmiş durumda. Ne yapmak istersiniz?");
        title.setMessage(sb.toString()).setPositiveButton("▶ İndirilmiş İçeriği Başlat", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda24
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.showDownloadedEpisodeOptionsDialog$lambda$0(this.f$0, completed, dialogInterface, i);
            }
        }).setNeutralButton("Cihazdan Sil", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda25
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.showDownloadedEpisodeOptionsDialog$lambda$1(context, completed, this, episode, dialogInterface, i);
            }
        }).setNegativeButton("Farklı Kalitede İndir", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$$ExternalSyntheticLambda26
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodDetailFragment.showDownloadedEpisodeOptionsDialog$lambda$2(context, completed, this, episode, dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDownloadedEpisodeOptionsDialog$lambda$0(VodDetailFragment vodDetailFragment, VideoDownloadManager.DownloadStatus.Completed completed, DialogInterface dialogInterface, int i) {
        vodDetailFragment.playLocalDownloadedVideo(completed.getFileUri(), completed.getTitle());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDownloadedEpisodeOptionsDialog$lambda$1(Context context, VideoDownloadManager.DownloadStatus.Completed completed, VodDetailFragment vodDetailFragment, Episode episode, DialogInterface dialogInterface, int i) {
        VideoDownloadManager.INSTANCE.deleteDownloadedFiles(context, completed.getTitle());
        vodDetailFragment.localDownloadedEpisodesMap.remove(episode.getId());
        vodDetailFragment.syncSeasonAdapterDownloadStates(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
        Toast.makeText(context, "İndirilen bölüm cihazdan silindi.", 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDownloadedEpisodeOptionsDialog$lambda$2(Context context, VideoDownloadManager.DownloadStatus.Completed completed, VodDetailFragment vodDetailFragment, Episode episode, DialogInterface dialogInterface, int i) {
        VideoDownloadManager.INSTANCE.deleteDownloadedFiles(context, completed.getTitle());
        vodDetailFragment.localDownloadedEpisodesMap.remove(episode.getId());
        vodDetailFragment.syncSeasonAdapterDownloadStates(VideoDownloadManager.INSTANCE.getDownloadState().getValue());
        vodDetailFragment.downloadEpisode(episode);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void downloadEpisode(Episode episode) {
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null) {
            return;
        }
        VodItem item = vodItemWithSource.getItem();
        VodSource source = vodItemWithSource.getSource();
        if (source.getSourceType() == VodSource.SourceType.M3U8) {
            Toast.makeText(getContext(), getString(R.string.toast_m3u8_series_playback_not_supported), 0).show();
            return;
        }
        String strBuildEpisodePlaybackStreamId = VodStreamIdsKt.buildEpisodePlaybackStreamId(item.getStreamId(), episode.getId());
        String strBuildEpisodeDownloadTitle = buildEpisodeDownloadTitle(episode);
        Toast.makeText(requireContext(), "İndirme bağlantısı çözümleniyor: " + episode.getEpisodeNumber() + ". Bölüm", 0).show();
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, source.getId(), strBuildEpisodePlaybackStreamId, 0L, Integer.valueOf(episode.getEpisodeNumber()), episode.getTitle(), buildEpisodeNavigation(), this.detectedTmdbId, this.detectedImdbId, true, strBuildEpisodeDownloadTitle, null, 1024, null)).addToBackStack(null).commit();
    }

    private final void checkAndShowResumeDialog(Episode episode) {
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new AnonymousClass1(VodStreamIdsKt.buildEpisodePlaybackStreamId(vodItemWithSource.getItem().getStreamId(), episode.getId()), episode, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1, reason: invalid class name */
    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1", f = "VodDetailFragment.kt", i = {1, 1, 1, 1}, l = {1802, 1809}, m = "invokeSuspend", n = {"playbackState", "startPositionMs", "durationMs", "canResume"}, s = {"L$0", "J$0", "J$1", "I$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Episode $episode;
        final /* synthetic */ String $episodeStreamId;
        int I$0;
        long J$0;
        long J$1;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Episode episode, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$episodeStreamId = str;
            this.$episode = episode;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodDetailFragment.this.new AnonymousClass1(this.$episodeStreamId, this.$episode, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:19:0x0048  */
        /* JADX WARN: Code duplicated, block: B:20:0x004e  */
        /* JADX WARN: Code duplicated, block: B:22:0x0051  */
        /* JADX WARN: Code duplicated, block: B:23:0x0056  */
        /* JADX WARN: Code duplicated, block: B:31:0x006d  */
        /* JADX WARN: Code restructure failed: missing block: B:13:0x003d, code lost:
        
            if (r2 == r1) goto L34;
         */
        /* JADX WARN: Code restructure failed: missing block: B:33:0x0096, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodDetailFragment.AnonymousClass1.C01711(r16.this$0, r11, r12, r16.$episode, null), r16) == r1) goto L34;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                r16 = this;
                r0 = r16
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r2 = r0.label
                r3 = 2
                r4 = 1
                if (r2 == 0) goto L27
                if (r2 == r4) goto L21
                if (r2 != r3) goto L19
                java.lang.Object r1 = r0.L$0
                com.gunes.tv.PlaybackState r1 = (com.gunes.tv.PlaybackState) r1
                kotlin.ResultKt.throwOnFailure(r17)
                goto L99
            L19:
                java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
                java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
                r1.<init>(r2)
                throw r1
            L21:
                kotlin.ResultKt.throwOnFailure(r17)
                r2 = r17
                goto L40
            L27:
                kotlin.ResultKt.throwOnFailure(r17)
                com.gunes.tv.VodDetailFragment r2 = com.gunes.tv.VodDetailFragment.this
                com.gunes.tv.VodDao r2 = com.gunes.tv.VodDetailFragment.access$getVodDao(r2)
                if (r2 == 0) goto L43
                java.lang.String r5 = r0.$episodeStreamId
                r6 = r0
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r0.label = r4
                java.lang.Object r2 = com.gunes.tv.VodPlaybackResolverKt.resolvePlaybackStateForStream(r2, r5, r6)
                if (r2 != r1) goto L40
                goto L98
            L40:
                com.gunes.tv.PlaybackState r2 = (com.gunes.tv.PlaybackState) r2
                goto L44
            L43:
                r2 = 0
            L44:
                r5 = 0
                if (r2 == 0) goto L4e
                long r7 = r2.getLastPositionMs()
                r12 = r7
                goto L4f
            L4e:
                r12 = r5
            L4f:
                if (r2 == 0) goto L56
                long r7 = r2.getDurationMs()
                goto L57
            L56:
                r7 = r5
            L57:
                r9 = 10000(0x2710, double:4.9407E-320)
                int r9 = (r12 > r9 ? 1 : (r12 == r9 ? 0 : -1))
                if (r9 <= 0) goto L6d
                int r5 = (r7 > r5 ? 1 : (r7 == r5 ? 0 : -1))
                if (r5 <= 0) goto L6d
                r5 = 100
                long r5 = (long) r5
                long r5 = r5 * r12
                long r5 = r5 / r7
                r9 = 98
                int r5 = (r5 > r9 ? 1 : (r5 == r9 ? 0 : -1))
                if (r5 >= 0) goto L6d
                goto L6e
            L6d:
                r4 = 0
            L6e:
                r11 = r4
                kotlinx.coroutines.MainCoroutineDispatcher r4 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r4 = (kotlin.coroutines.CoroutineContext) r4
                com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1 r9 = new com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1
                com.gunes.tv.VodDetailFragment r10 = com.gunes.tv.VodDetailFragment.this
                com.gunes.tv.Episode r14 = r0.$episode
                r15 = 0
                r9.<init>(r10, r11, r12, r14, r15)
                kotlin.jvm.functions.Function2 r9 = (kotlin.jvm.functions.Function2) r9
                r5 = r0
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                java.lang.Object r2 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r2)
                r0.L$0 = r2
                r0.J$0 = r12
                r0.J$1 = r7
                r0.I$0 = r11
                r0.label = r3
                java.lang.Object r2 = kotlinx.coroutines.BuildersKt.withContext(r4, r9, r5)
                if (r2 != r1) goto L99
            L98:
                return r1
            L99:
                kotlin.Unit r1 = kotlin.Unit.INSTANCE
                return r1
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodDetailFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodDetailFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1", f = "VodDetailFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01711 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $canResume;
            final /* synthetic */ Episode $episode;
            final /* synthetic */ long $startPositionMs;
            int label;
            final /* synthetic */ VodDetailFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01711(VodDetailFragment vodDetailFragment, boolean z, long j, Episode episode, Continuation<? super C01711> continuation) {
                super(2, continuation);
                this.this$0 = vodDetailFragment;
                this.$canResume = z;
                this.$startPositionMs = j;
                this.$episode = episode;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01711(this.this$0, this.$canResume, this.$startPositionMs, this.$episode, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01711) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null || !this.this$0.isAdded()) {
                        return Unit.INSTANCE;
                    }
                    if (this.$canResume) {
                        String duration = this.this$0.formatDuration(this.$startPositionMs);
                        AlertDialog.Builder message = new AlertDialog.Builder(this.this$0.requireContext()).setTitle(this.this$0.getString(R.string.dialog_episode_title_format, Boxing.boxInt(this.$episode.getEpisodeNumber()), this.$episode.getTitle())).setMessage(this.this$0.getString(R.string.dialog_resume_from_position_message, duration));
                        String string = this.this$0.getString(R.string.dialog_resume_continue_format, duration);
                        final VodDetailFragment vodDetailFragment = this.this$0;
                        final Episode episode = this.$episode;
                        final long j = this.$startPositionMs;
                        AlertDialog.Builder positiveButton = message.setPositiveButton(string, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0
                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i) {
                                VodDetailFragment.access$playEpisode(vodDetailFragment, episode, j);
                            }
                        });
                        int i = R.string.common_start_over;
                        final VodDetailFragment vodDetailFragment2 = this.this$0;
                        final Episode episode2 = this.$episode;
                        final VodDetailFragment vodDetailFragment3 = this.this$0;
                        final Episode episode3 = this.$episode;
                        positiveButton.setNegativeButton(i, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda1
                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i2) {
                                VodDetailFragment.access$playEpisode(vodDetailFragment2, episode2, 0L);
                            }
                        }).setNeutralButton("⬇ İndir", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2
                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i2) {
                                VodDetailFragment.access$downloadEpisode(vodDetailFragment3, episode3);
                            }
                        }).show();
                    } else {
                        this.this$0.playEpisode(this.$episode, 0L);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void playEpisode(Episode episode, long startPositionMs) {
        VodItemWithSource vodItemWithSource = this.currentVodItemWithSource;
        if (vodItemWithSource == null) {
            return;
        }
        VodSource source = vodItemWithSource.getSource();
        if (source.getSourceType() == VodSource.SourceType.M3U8) {
            Toast.makeText(getContext(), getString(R.string.toast_m3u8_series_playback_not_supported), 0).show();
            return;
        }
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, source.getId(), VodStreamIdsKt.buildEpisodePlaybackStreamId(vodItemWithSource.getItem().getStreamId(), episode.getId()), startPositionMs, Integer.valueOf(episode.getEpisodeNumber()), episode.getTitle(), buildEpisodeNavigation(), this.detectedTmdbId, this.detectedImdbId, false, null, null, 1792, null)).addToBackStack(null).commit();
    }

    private final ArrayList<EpisodeNavItem> buildEpisodeNavigation() {
        List listSortedWith = CollectionsKt.sortedWith(this.currentSeasonList, new Comparator() { // from class: com.gunes.tv.VodDetailFragment$buildEpisodeNavigation$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((Season) t).getSeasonNumber()), Integer.valueOf(((Season) t2).getSeasonNumber()));
            }
        });
        ArrayList arrayList = new ArrayList();
        Iterator it = listSortedWith.iterator();
        while (it.hasNext()) {
            List listSortedWith2 = CollectionsKt.sortedWith(((Season) it.next()).getEpisodes(), new Comparator() { // from class: com.gunes.tv.VodDetailFragment$buildEpisodeNavigation$lambda$1$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(((Episode) t).getEpisodeNumber()), Integer.valueOf(((Episode) t2).getEpisodeNumber()));
                }
            });
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith2, 10));
            Iterator it2 = listSortedWith2.iterator();
            while (it2.hasNext()) {
                arrayList2.add(EpisodeNavItem.INSTANCE.fromEpisode((Episode) it2.next()));
            }
            CollectionsKt.addAll(arrayList, arrayList2);
        }
        ArrayList arrayList3 = arrayList;
        if (arrayList3.isEmpty()) {
            return null;
        }
        return new ArrayList<>(arrayList3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String formatDuration(long millis) {
        long minutes = TimeUnit.MILLISECONDS.toMinutes(millis);
        long seconds = TimeUnit.MILLISECONDS.toSeconds(millis) - TimeUnit.MINUTES.toSeconds(minutes);
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format("%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(minutes), Long.valueOf(seconds)}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
    }

    /* JADX INFO: compiled from: VodDetailFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/gunes/tv/VodDetailFragment$Companion;", "", "<init>", "()V", "ARG_SOURCE_ID", "", "ARG_STREAM_ID", "newInstance", "Lcom/gunes/tv/VodDetailFragment;", "sourceId", "", "streamId", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final VodDetailFragment newInstance(int sourceId, String streamId) {
            Intrinsics.checkNotNullParameter(streamId, "streamId");
            VodDetailFragment vodDetailFragment = new VodDetailFragment();
            Bundle bundle = new Bundle();
            bundle.putInt(VodDetailFragment.ARG_SOURCE_ID, sourceId);
            bundle.putString(VodDetailFragment.ARG_STREAM_ID, streamId);
            vodDetailFragment.setArguments(bundle);
            return vodDetailFragment;
        }
    }
}
