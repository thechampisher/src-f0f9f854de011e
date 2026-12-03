package com.gunes.tv;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.text.Editable;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import androidx.browser.trusted.sharing.ShareTarget;
import androidx.core.graphics.ColorUtils;
import androidx.core.internal.view.SupportMenu;
import androidx.core.provider.FontsContractCompat;
import androidx.core.view.InputDeviceCompat;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.media3.common.Format;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.Player;
import androidx.media3.common.TrackGroup;
import androidx.media3.common.TrackSelectionOverride;
import androidx.media3.common.TrackSelectionParameters;
import androidx.media3.common.Tracks;
import androidx.media3.common.text.Cue;
import androidx.media3.common.text.CueGroup;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.ui.CaptionStyleCompat;
import androidx.media3.ui.PlayerView;
import androidx.media3.ui.SubtitleView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.collect.ImmutableList;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.annotations.SerializedName;
import com.google.mlkit.nl.translate.TranslateLanguage;
import com.sun.jna.Callback;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.IntProgression;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.CharsKt;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: SubtitleManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Á\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\b\u001e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b4*\u0001S\b\u0007\u0018\u0000 \u0089\u00022\u00020\u0001:\u001e\u0089\u0002\u008a\u0002\u008b\u0002\u008c\u0002\u008d\u0002\u008e\u0002\u008f\u0002\u0090\u0002\u0091\u0002\u0092\u0002\u0093\u0002\u0094\u0002\u0095\u0002\u0096\u0002\u0097\u0002B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u001e\u0010\n\u001a\u001a\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000b\u0012\u0014\b\u0002\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0\u0010¢\u0006\u0004\b\u0012\u0010\u0013J\u0010\u00105\u001a\u00020\u000e2\b\u00106\u001a\u0004\u0018\u000100J\u0006\u0010C\u001a\u00020DJ<\u0010E\u001a\u00020\u000e2\u0006\u0010F\u001a\u00020D2\b\u0010G\u001a\u0004\u0018\u00010\r2\u0006\u0010H\u001a\u00020I2\u0012\u0010J\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,2\u0006\u0010K\u001a\u00020\rJ\u001e\u0010L\u001a\u00020\u000e2\f\u0010M\u001a\b\u0012\u0004\u0012\u0002080)2\u0006\u0010N\u001a\u00020\rH\u0002J\u0006\u0010O\u001a\u00020DJ\u000e\u0010P\u001a\u00020\u000e2\u0006\u0010Q\u001a\u00020\rJ\b\u0010U\u001a\u00020\u000eH\u0002J\u0006\u0010V\u001a\u00020\u000eJ\u0006\u0010W\u001a\u00020\u000eJ\u0006\u0010X\u001a\u00020\u000eJ\u0006\u0010Y\u001a\u00020\u000eJ\u0014\u0010Z\u001a\u0004\u0018\u00010\r2\b\b\u0002\u0010[\u001a\u00020DH\u0002J\n\u0010\\\u001a\u0004\u0018\u00010\rH\u0002J\u0010\u0010]\u001a\u00020\u000e2\u0006\u0010^\u001a\u00020\rH\u0002J\b\u0010_\u001a\u00020\u000eH\u0002J\u0010\u0010`\u001a\u00020\u000e2\u0006\u0010a\u001a\u00020DH\u0002J\u0006\u0010b\u001a\u00020\u000eJ\u0006\u0010c\u001a\u00020\u000eJG\u0010d\u001a\u00020\u000e2\u0006\u0010e\u001a\u00020\f2\b\b\u0002\u0010f\u001a\u00020D2\b\b\u0002\u0010g\u001a\u00020\r2\b\b\u0002\u0010h\u001a\u00020\r2\b\b\u0002\u0010[\u001a\u00020D2\n\b\u0002\u0010i\u001a\u0004\u0018\u00010<¢\u0006\u0002\u0010jJ\f\u0010k\u001a\b\u0012\u0004\u0012\u00020*0)J*\u0010l\u001a\u00020\u000e2\f\u0010m\u001a\b\u0012\u0004\u0012\u00020*0)2\u0014\b\u0002\u0010J\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,JB\u0010n\u001a\u00020\u000e2\u0006\u0010o\u001a\u00020*2\b\b\u0002\u0010[\u001a\u00020D2\u0010\b\u0002\u0010p\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010q2\u0016\b\u0002\u0010r\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u0010J\u0006\u0010s\u001a\u00020\u000eJ\u0018\u0010t\u001a\u00020\u000e2\u0006\u0010u\u001a\u00020v2\b\b\u0002\u0010w\u001a\u00020\u001aJ\u0006\u0010x\u001a\u00020\u000eJ\u000e\u0010y\u001a\u00020D2\u0006\u0010z\u001a\u00020\rJ\u000e\u0010{\u001a\u00020D2\u0006\u0010K\u001a\u00020\rJ\u0006\u0010|\u001a\u00020DJ\u001e\u0010}\u001a\u00020\u000e2\f\u0010~\u001a\b\u0012\u0004\u0012\u00020*0)2\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J/\u0010\u0080\u0001\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\b\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u000e0qJ1\u0010\u0083\u0001\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\b\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u000e0qH\u0002JJ\u0010\u0084\u0001\u001a\u00020\u000e2\u0007\u0010\u0085\u0001\u001a\u00020\r2\u000e\u0010\u0086\u0001\u001a\t\u0012\u0005\u0012\u00030\u0087\u00010)2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\b\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u000e0qH\u0002J%\u0010\u0088\u0001\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u000e0qH\u0002J\u0007\u0010\u0089\u0001\u001a\u00020\u000eJ\u0017\u0010\u008a\u0001\u001a\u00020\u000e2\f\u0010M\u001a\b\u0012\u0004\u0012\u00020.0)H\u0002J\t\u0010\u008b\u0001\u001a\u00020\u000eH\u0002J\u0012\u0010\u008c\u0001\u001a\u00020.2\u0007\u0010\u008d\u0001\u001a\u00020.H\u0002J\u0015\u0010\u008e\u0001\u001a\u0005\u0018\u00010\u008f\u00012\u0007\u0010\u0090\u0001\u001a\u00020\u001aH\u0002J\u0011\u0010\u0091\u0001\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u001aH\u0002J\u0015\u0010\u0092\u0001\u001a\u00030\u0093\u00012\t\b\u0002\u0010\u0094\u0001\u001a\u00020DH\u0002J\u0012\u0010\u0095\u0001\u001a\u00020\u001a2\u0007\u0010\u0096\u0001\u001a\u00020\u001aH\u0002J\u0012\u0010\u0097\u0001\u001a\u00020\u001a2\u0007\u0010\u0096\u0001\u001a\u00020\u001aH\u0002J\u001f\u0010\u0098\u0001\u001a\t\u0012\u0004\u0012\u00020\r0\u0099\u00012\r\u0010\u009a\u0001\u001a\b\u0012\u0004\u0012\u00020\r0)H\u0002J\n\u0010\u009b\u0001\u001a\u00030\u009c\u0001H\u0002J\u0013\u0010\u009d\u0001\u001a\u00020\u000e2\b\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0002J\u001e\u0010 \u0001\u001a\u00020\u000e2\b\u0010¡\u0001\u001a\u00030¢\u00012\t\b\u0002\u0010£\u0001\u001a\u00020DH\u0002J\u001e\u0010¤\u0001\u001a\u00030\u0093\u00012\u0007\u0010¥\u0001\u001a\u00020D2\t\b\u0002\u0010\u0094\u0001\u001a\u00020DH\u0002J'\u0010¦\u0001\u001a\u00020\u000e2\b\u0010§\u0001\u001a\u00030¨\u00012\u0007\u0010¥\u0001\u001a\u00020D2\t\b\u0002\u0010©\u0001\u001a\u00020DH\u0002J\u001b\u0010ª\u0001\u001a\u00020\u001a2\u0007\u0010¥\u0001\u001a\u00020D2\u0007\u0010\u0094\u0001\u001a\u00020DH\u0002J\u001b\u0010«\u0001\u001a\u00020\u001a2\u0007\u0010¥\u0001\u001a\u00020D2\u0007\u0010\u0094\u0001\u001a\u00020DH\u0002J\u0012\u0010¬\u0001\u001a\u00020\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J\u0014\u0010®\u0001\u001a\u0004\u0018\u00010\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J\n\u0010¯\u0001\u001a\u00030°\u0001H\u0002J\u0010\u0010±\u0001\u001a\t\u0012\u0005\u0012\u00030²\u00010)H\u0002J\u001a\u0010³\u0001\u001a\u00020\r2\u0007\u0010H\u001a\u00030´\u00012\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J\u0014\u0010µ\u0001\u001a\u00020D2\t\u0010¶\u0001\u001a\u0004\u0018\u00010\rH\u0002J\u0014\u0010·\u0001\u001a\u00020D2\t\u0010¸\u0001\u001a\u0004\u0018\u00010\rH\u0002J\u0012\u0010¹\u0001\u001a\u00020\u001a2\u0007\u0010H\u001a\u00030´\u0001H\u0002J\u001c\u0010º\u0001\u001a\u0005\u0018\u00010²\u00012\u000e\u0010»\u0001\u001a\t\u0012\u0005\u0012\u00030²\u00010)H\u0002J\u0011\u0010¼\u0001\u001a\u00020\r2\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J\u0012\u0010½\u0001\u001a\u00020\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J4\u0010¾\u0001\u001a\u00020\u000e2\b\u0010¿\u0001\u001a\u00030À\u00012\t\b\u0002\u0010Á\u0001\u001a\u00020D2\t\b\u0002\u0010Â\u0001\u001a\u00020D2\t\b\u0002\u0010Ã\u0001\u001a\u00020DH\u0002J\u0013\u0010Ä\u0001\u001a\u00020\u000e2\b\u0010¿\u0001\u001a\u00030À\u0001H\u0002J\n\u0010Å\u0001\u001a\u00030\u0093\u0001H\u0002J\u0015\u0010Æ\u0001\u001a\u00030Ç\u00012\t\b\u0002\u0010È\u0001\u001a\u00020\u001aH\u0002J\u0013\u0010É\u0001\u001a\u00030Ê\u00012\u0007\u0010Ë\u0001\u001a\u00020\rH\u0002J\u0013\u0010Ì\u0001\u001a\u00030Ê\u00012\u0007\u0010Ë\u0001\u001a\u00020\rH\u0002J*\u0010Í\u0001\u001a\u00030\u0093\u00012\b\u0010Î\u0001\u001a\u00030Ï\u00012\t\b\u0002\u0010\u0094\u0001\u001a\u00020D2\t\b\u0002\u0010Ð\u0001\u001a\u00020DH\u0002J\u001c\u0010Ñ\u0001\u001a\u00020\u001a2\b\u0010Î\u0001\u001a\u00030Ï\u00012\u0007\u0010Ð\u0001\u001a\u00020DH\u0002J\u001c\u0010Ò\u0001\u001a\u00020\u001a2\b\u0010Î\u0001\u001a\u00030Ï\u00012\u0007\u0010Ð\u0001\u001a\u00020DH\u0002J\u001d\u0010Ó\u0001\u001a\u00030\u0093\u00012\b\u0010Î\u0001\u001a\u00030Ï\u00012\u0007\u0010Ð\u0001\u001a\u00020DH\u0002J\u0010\u0010Ô\u0001\u001a\u0005\u0018\u00010Õ\u0001¢\u0006\u0003\u0010Ö\u0001J\u0012\u0010×\u0001\u001a\u00020\r2\u0007\u0010Ø\u0001\u001a\u00020\rH\u0002J\u0012\u0010Ù\u0001\u001a\u00020\r2\u0007\u0010\u0081\u0001\u001a\u00020\rH\u0002J \u0010Ú\u0001\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\b\u0002\u00106\u001a\u0004\u0018\u000100J\u0098\u0001\u0010Û\u0001\u001a\u00020\u000e2\t\u0010Ü\u0001\u001a\u0004\u0018\u00010\r2\t\u0010Ø\u0001\u001a\u0004\u0018\u00010\r2\t\u0010Ý\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010Þ\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010ß\u0001\u001a\u00020D2\b\u0010^\u001a\u0004\u0018\u00010\r2\u0007\u0010à\u0001\u001a\u00020\r2\n\u0010á\u0001\u001a\u0005\u0018\u00010Õ\u00012\u0017\b\u0002\u0010â\u0001\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u00102\u001a\u0010ã\u0001\u001a\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030ä\u00010)\u0012\u0004\u0012\u00020\u000e0\u0010H\u0002¢\u0006\u0003\u0010å\u0001JJ\u0010æ\u0001\u001a\t\u0012\u0005\u0012\u00030ä\u00010)2\u0013\u0010ç\u0001\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,2\u0007\u0010è\u0001\u001a\u00020\r2\b\u0010^\u001a\u0004\u0018\u00010\r2\n\u0010á\u0001\u001a\u0005\u0018\u00010Õ\u0001H\u0002¢\u0006\u0003\u0010é\u0001J>\u0010ê\u0001\u001a\t\u0012\u0005\u0012\u00030ä\u00010)2\u0007\u0010ë\u0001\u001a\u00020\r2\t\u0010ì\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010í\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010à\u0001\u001a\u00020\rH\u0002¢\u0006\u0003\u0010î\u0001J>\u0010ï\u0001\u001a\t\u0012\u0005\u0012\u00030ä\u00010)2\u0007\u0010ð\u0001\u001a\u00020\r2\t\u0010ì\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010í\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010à\u0001\u001a\u00020\rH\u0002¢\u0006\u0003\u0010î\u0001J>\u0010ñ\u0001\u001a\t\u0012\u0005\u0012\u00030ä\u00010)2\u0007\u0010Ü\u0001\u001a\u00020\r2\t\u0010ì\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010í\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010à\u0001\u001a\u00020\rH\u0002¢\u0006\u0003\u0010î\u0001J\"\u0010ò\u0001\u001a\t\u0012\u0005\u0012\u00030ä\u00010)2\u0007\u0010ó\u0001\u001a\u00020\r2\u0007\u0010à\u0001\u001a\u00020\rH\u0002J\u001d\u0010ô\u0001\u001a\u00020\u000e2\b\u0010õ\u0001\u001a\u00030ä\u00012\b\u0010^\u001a\u0004\u0018\u00010\rH\u0002J,\u0010ö\u0001\u001a\u00020\u000e2\u0007\u0010÷\u0001\u001a\u00020\r2\b\u0010^\u001a\u0004\u0018\u00010\r2\u0006\u0010g\u001a\u00020\r2\u0006\u0010h\u001a\u00020\rH\u0002J\u0016\u0010ø\u0001\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\rH\u0002J(\u0010ù\u0001\u001a\u00020\u000e2\u0007\u0010ú\u0001\u001a\u00020\r2\u0007\u0010û\u0001\u001a\u00020\r2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\rH\u0002J'\u0010ü\u0001\u001a\u00020\u000e2\u0007\u0010ý\u0001\u001a\u00020\r2\u0013\u0010þ\u0001\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u0010H\u0002J\t\u0010ÿ\u0001\u001a\u00020\u000eH\u0002J\t\u0010\u0080\u0002\u001a\u00020\u000eH\u0002J\u0010\u0010\u0081\u0002\u001a\u00020\u000e2\u0007\u0010\u0082\u0002\u001a\u00020<J\u0012\u0010\u0083\u0002\u001a\u00020\u000e2\u0007\u0010\u0082\u0002\u001a\u00020<H\u0002J\u0012\u0010\u0084\u0002\u001a\u00020<2\u0007\u0010\u0085\u0002\u001a\u00020\rH\u0002J\u0012\u0010\u0086\u0002\u001a\u00020\r2\u0007\u0010\u0087\u0002\u001a\u00020<H\u0002J1\u0010\u0088\u0002\u001a\u00020\u000e2\u000b\b\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\b\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u000e0qH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\n\u001a\u001a\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0019\u001a\u00020\u001a8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u001cR\u0014\u0010\u001d\u001a\u00020\u001a8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001e\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u001a8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b \u0010\u001cR\"\u0010\"\u001a\u0004\u0018\u00010\f2\b\u0010!\u001a\u0004\u0018\u00010\f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b#\u0010$R\u0010\u0010%\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010(\u001a\b\u0012\u0004\u0012\u00020*0)X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010-\u001a\b\u0012\u0004\u0012\u00020.0)X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010/\u001a\u0004\u0018\u000100X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b1\u00102\"\u0004\b3\u00104R\u0016\u00107\u001a\n\u0012\u0004\u0012\u000208\u0018\u00010)X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010:X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020?X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010@\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020BX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010R\u001a\u00020SX\u0082\u0004¢\u0006\u0004\n\u0002\u0010T¨\u0006\u0098\u0002"}, d2 = {"Lcom/gunes/tv/SubtitleManager;", "", "context", "Landroid/content/Context;", "player", "Landroidx/media3/exoplayer/ExoPlayer;", "playerView", "Landroidx/media3/ui/PlayerView;", "lifecycleScope", "Landroidx/lifecycle/LifecycleCoroutineScope;", "onSubtitleLoaded", "Lkotlin/Function3;", "Landroid/net/Uri;", "", "", "onTrackSelectionParametersChanged", "Lkotlin/Function1;", "Landroidx/media3/common/TrackSelectionParameters;", "<init>", "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V", "subtitlePrefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "securePrefs", "Lcom/gunes/tv/SecurePreferenceStore;", "accentColor", "", "getAccentColor", "()I", "focusColor", "getFocusColor", "focusAccentLight", "getFocusAccentLight", "value", "currentSubtitleUri", "getCurrentSubtitleUri", "()Landroid/net/Uri;", "originalSubtitleUri", "currentSubtitleLanguageCode", "currentSubtitleLanguageName", "availableExternalSubtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "externalSubtitleRequestHeaders", "", "lastPlayerCues", "Landroidx/media3/common/text/Cue;", "currentMediaMetadata", "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;", "getCurrentMediaMetadata", "()Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;", "setCurrentMediaMetadata", "(Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V", "setMediaMetadata", "metadata", "activeExternalCues", "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;", "externalCueTickerJob", "Lkotlinx/coroutines/Job;", "currentExternalDelayMs", "", "currentContentKey", "externalSubtitleLoadGen", "Ljava/util/concurrent/atomic/AtomicLong;", "inFlightOrLoadedExternalSubUrl", "aiSubtitleEngine", "Lcom/gunes/tv/VodLookAheadSubtitleEngine;", "isAiSubtitleActive", "", "configureVodAiContext", "isVodMode", "mediaUrl", "format", "Lcom/gunes/tv/MediaSourceType;", "headers", "contentKey", "applyLiveAiSubtitleCues", "cues", Constants.ScionAnalytics.PARAM_LABEL, "isExternalSubtitleActive", "setContentKey", "key", "subtitleCueListener", "com/gunes/tv/SubtitleManager$subtitleCueListener$1", "Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;", "startExternalCueTicker", "notifyPlaybackSpeedChanged", "updateExternalCuesAtCurrentPosition", "release", "resetForNewPlayback", "getOpenSubtitlesApiKey", "showToast", "getSavedOpenSubtitlesToken", "saveOpenSubtitlesToken", "token", "clearOpenSubtitlesSession", "setSubtitleEnabledPreference", "enabled", "applySubtitleEnabledPreference", "forceEnableSubtitles", "loadExternalSubtitle", "uri", "isDelayAdjustment", RemoteConfigConstants.RequestFieldKey.LANGUAGE_CODE, "languageName", "expectedGeneration", "(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V", "getAvailableExternalSubtitles", "setAvailableExternalSubtitles", "subtitles", "downloadAndApplyExternalSubtitle", MediaTrack.ROLE_SUBTITLE, "onComplete", "Lkotlin/Function0;", "onError", "disableSubtitles", "enableSubtitle", "trackGroup", "Landroidx/media3/common/TrackGroup;", "trackIndex", "applyDisabledStateSilent", "selectPreferredEmbeddedSubtitle", "preferredLang", "restoreContentSubtitle", "maybeAutoSelectExternalSubtitle", "attemptDownloadChain", "candidates", FirebaseAnalytics.Param.INDEX, "showCustomSubtitleDialog", "channelName", "onSelectLocalSubtitle", "showStructuredSubtitleDialog", "showLanguageSubtitlesSubDialog", "languageDisplayName", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;", "showCustomSubtitleDialogLegacy", "applySubtitleSettings", "handlePlayerCues", "applySubtitleCueOverrides", "applyVerticalPositionOverride", "cue", "subtitleLineOverrideForPosition", "Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;", "positionIndex", "dp", "buildFieldBackground", "Landroid/graphics/drawable/GradientDrawable;", "focused", "readableTextColor", "backgroundColor", "readableMutedTextColor", "createSpinnerAdapter", "Landroid/widget/ArrayAdapter;", FirebaseAnalytics.Param.ITEMS, "buildSpinnerDropdownItemBackground", "Landroid/graphics/drawable/StateListDrawable;", "styleSpinner", "spinner", "Landroid/widget/Spinner;", "styleEditTextField", "editText", "Landroid/widget/EditText;", "hideKeyboardOnBlur", "buildActionButtonBackground", "primary", "styleActionButton", "button", "Landroid/widget/Button;", "compact", "resolveActionButtonFillColor", "resolveActionButtonStrokeColor", "subtitleLanguageName", "code", "normalizeSubtitleLanguageCode", "currentAppLocale", "Ljava/util/Locale;", "supportedTextGroups", "Landroidx/media3/common/Tracks$Group;", "subtitleTrackLabel", "Landroidx/media3/common/Format;", "isUndeterminedLanguage", TranslationsController.RuntimeTranslation.LANGUAGE, "isEmbeddedCaptionMimeType", "mimeType", "autoSelectionScore", "pickBestAutoTextGroup", "textGroups", "subtitleUnknownLanguageLabel", "subtitleLanguageOptionLabel", "styleDialogButtons", "dialog", "Landroid/app/AlertDialog;", "positivePrimary", "negativePrimary", "neutralPrimary", "styleAlertDialog", "buildSectionCardBackground", "createSectionCard", "Landroid/widget/LinearLayout;", "topMarginDp", "createSectionLabel", "Landroid/widget/TextView;", "text", "createFieldLabel", "buildOptionRowBackground", "kind", "Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;", "selected", "buildOptionRowTextColor", "buildOptionSupportingTextColor", "buildOptionBadgeBackground", "getVideoFps", "", "()Ljava/lang/Float;", "cleanMediaId", "rawId", "cleanMediaTitle", "showOnlineSubtitleSearchDialog", "searchOnlineSubtitles", SearchIntents.EXTRA_QUERY, "seasonNumber", "episodeNumber", "isSeries", "languages", "videoFps", "onIdDiscovered", Callback.METHOD_NAME, "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "searchOpenSubtitlesV1", "params", "apiKey", "(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;", "searchVdrkSubtitles", "tmdbId", "season", "episode", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;", "searchOpenSubtitlesRest", "imdbId", "searchOpenSubtitlesRestByQuery", "executeOpenSubtitlesRestRequest", "urlString", "downloadOnlineSubtitle", "item", "downloadRealSubtitle", "fileId", "showOpenSubtitlesLoginDialog", "performLogin", "user", "pass", "showLanguageSelectorDialog", "currentSelection", "onSelected", "showSubtitleSettingsDialog", "showSubtitleSettingsDialogLegacy", "setSubtitleDelayMs", "delayMs", "applyDelayAndReload", "parseTimestamp", "timestamp", "formatTimestamp", "timeMs", "showAiSubtitleStudioDialog", "Companion", "SubtitleLineOverride", "OsSearchResponse", "OsData", "OsAttributes", "OsFile", "OsDownloadResponse", "OsLoginResponse", "MediaSubtitleMetadata", "OnlineSubtitle", "SubtitleOptionKind", "SubtitleOptionItem", "UnifiedSubtitleEntry", "SubtitleOptionAdapter", "OnlineSubtitleAdapter", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SubtitleManager {
    private static final String KEY_OS_PASS = "os_password";
    private static final String KEY_OS_SEARCH_LANGS = "os_search_languages";
    private static final String KEY_OS_TOKEN = "os_token";
    private static final String KEY_OS_USER = "os_username";
    private static final String KEY_SUB_BG_COLOR = "sub_bg_color";
    private static final String KEY_SUB_COLOR = "sub_color";
    private static final String KEY_SUB_DELAY = "sub_delay";
    private static final String KEY_SUB_ENABLED = "sub_enabled";
    private static final String KEY_SUB_SIZE = "sub_size_numeric";
    private static final String KEY_SUB_VERTICAL_POS = "sub_vertical_pos";
    private static final String PREF_SUBTITLE = "subtitle_prefs";
    private static final String TAG = "SubtitleManager";
    private static final String USER_AGENT_GLOBAL = "GunesTV";
    private List<SubtitleParserHelper.TimedCue> activeExternalCues;
    private final VodLookAheadSubtitleEngine aiSubtitleEngine;
    private List<IframeVideoExtractor.ExtractedSubtitle> availableExternalSubtitles;
    private final Context context;
    private String currentContentKey;
    private long currentExternalDelayMs;
    private MediaSubtitleMetadata currentMediaMetadata;
    private String currentSubtitleLanguageCode;
    private String currentSubtitleLanguageName;
    private Uri currentSubtitleUri;
    private Job externalCueTickerJob;
    private final AtomicLong externalSubtitleLoadGen;
    private Map<String, String> externalSubtitleRequestHeaders;
    private volatile String inFlightOrLoadedExternalSubUrl;
    private List<Cue> lastPlayerCues;
    private final LifecycleCoroutineScope lifecycleScope;
    private final Function3<Uri, String, String, Unit> onSubtitleLoaded;
    private final Function1<TrackSelectionParameters, Unit> onTrackSelectionParametersChanged;
    private Uri originalSubtitleUri;
    private final ExoPlayer player;
    private final PlayerView playerView;
    private final SecurePreferenceStore securePrefs;
    private final SubtitleManager$subtitleCueListener$1 subtitleCueListener;
    private final SharedPreferences subtitlePrefs;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;", "", "<init>", "(Ljava/lang/String;I)V", "HEADER", "TRACK", "ACTION", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private enum SubtitleOptionKind {
        HEADER,
        TRACK,
        ACTION;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<SubtitleOptionKind> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;
        public static final /* synthetic */ int[] $EnumSwitchMapping$2;
        public static final /* synthetic */ int[] $EnumSwitchMapping$3;

        static {
            int[] iArr = new int[MediaTrackMemoryManager.SubtitleType.values().length];
            try {
                iArr[MediaTrackMemoryManager.SubtitleType.OFF.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[MediaTrackMemoryManager.SubtitleType.EMBEDDED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[MediaTrackMemoryManager.SubtitleType.EXTERNAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[AiSubtitleSettingsManager.DisplayMode.values().length];
            try {
                iArr2[AiSubtitleSettingsManager.DisplayMode.DUAL_ORIG_TOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[AiSubtitleSettingsManager.DisplayMode.TRANSLATED_ONLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[AiSubtitleSettingsManager.DisplayMode.ORIGINAL_ONLY.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$1 = iArr2;
            int[] iArr3 = new int[SubtitleOptionKind.values().length];
            try {
                iArr3[SubtitleOptionKind.HEADER.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr3[SubtitleOptionKind.TRACK.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr3[SubtitleOptionKind.ACTION.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            $EnumSwitchMapping$2 = iArr3;
            int[] iArr4 = new int[AiSubtitleSettingsManager.Provider.values().length];
            try {
                iArr4[AiSubtitleSettingsManager.Provider.FREE_OFFLINE_NO_KEY.ordinal()] = 1;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                iArr4[AiSubtitleSettingsManager.Provider.GEMINI_API.ordinal()] = 2;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr4[AiSubtitleSettingsManager.Provider.GROQ_WHISPER.ordinal()] = 3;
            } catch (NoSuchFieldError unused12) {
            }
            $EnumSwitchMapping$3 = iArr4;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v1, types: [com.gunes.tv.SubtitleManager$subtitleCueListener$1] */
    public SubtitleManager(Context context, ExoPlayer player, PlayerView playerView, LifecycleCoroutineScope lifecycleScope, Function3<? super Uri, ? super String, ? super String, Unit> onSubtitleLoaded, Function1<? super TrackSelectionParameters, Unit> onTrackSelectionParametersChanged) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(player, "player");
        Intrinsics.checkNotNullParameter(playerView, "playerView");
        Intrinsics.checkNotNullParameter(lifecycleScope, "lifecycleScope");
        Intrinsics.checkNotNullParameter(onSubtitleLoaded, "onSubtitleLoaded");
        Intrinsics.checkNotNullParameter(onTrackSelectionParametersChanged, "onTrackSelectionParametersChanged");
        this.context = context;
        this.player = player;
        this.playerView = playerView;
        this.lifecycleScope = lifecycleScope;
        this.onSubtitleLoaded = onSubtitleLoaded;
        this.onTrackSelectionParametersChanged = onTrackSelectionParametersChanged;
        this.subtitlePrefs = context.getSharedPreferences(PREF_SUBTITLE, 0);
        this.securePrefs = new SecurePreferenceStore(context, "subtitle_prefs_secure", "gunes_tv_subtitle_secure_v1");
        this.currentSubtitleLanguageCode = "tr";
        this.currentSubtitleLanguageName = "Türkçe";
        this.availableExternalSubtitles = CollectionsKt.emptyList();
        this.externalSubtitleRequestHeaders = MapsKt.emptyMap();
        this.lastPlayerCues = CollectionsKt.emptyList();
        this.currentContentKey = "generic_playback";
        this.externalSubtitleLoadGen = new AtomicLong(0L);
        this.aiSubtitleEngine = new VodLookAheadSubtitleEngine(context, player, playerView, lifecycleScope, new Function2() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return SubtitleManager.aiSubtitleEngine$lambda$0(this.f$0, (List) obj, (String) obj2);
            }
        });
        ?? r9 = new Player.Listener() { // from class: com.gunes.tv.SubtitleManager$subtitleCueListener$1
            @Override // androidx.media3.common.Player.Listener
            public void onCues(List<Cue> cues) {
                Intrinsics.checkNotNullParameter(cues, "cues");
                if (this.this$0.activeExternalCues == null) {
                    this.this$0.handlePlayerCues(cues);
                }
            }

            @Override // androidx.media3.common.Player.Listener
            public void onCues(CueGroup cueGroup) {
                Intrinsics.checkNotNullParameter(cueGroup, "cueGroup");
                if (this.this$0.activeExternalCues == null) {
                    SubtitleManager subtitleManager = this.this$0;
                    ImmutableList<Cue> cues = cueGroup.cues;
                    Intrinsics.checkNotNullExpressionValue(cues, "cues");
                    subtitleManager.handlePlayerCues(cues);
                }
            }

            @Override // androidx.media3.common.Player.Listener
            public void onIsPlayingChanged(boolean isPlaying) {
                if (!isPlaying || this.this$0.activeExternalCues == null) {
                    if (this.this$0.activeExternalCues != null) {
                        this.this$0.updateExternalCuesAtCurrentPosition();
                        return;
                    }
                    return;
                }
                this.this$0.startExternalCueTicker();
            }

            @Override // androidx.media3.common.Player.Listener
            public void onPositionDiscontinuity(Player.PositionInfo oldPosition, Player.PositionInfo newPosition, int reason) {
                Intrinsics.checkNotNullParameter(oldPosition, "oldPosition");
                Intrinsics.checkNotNullParameter(newPosition, "newPosition");
                if (this.this$0.activeExternalCues != null) {
                    this.this$0.updateExternalCuesAtCurrentPosition();
                }
            }

            @Override // androidx.media3.common.Player.Listener
            public void onPlaybackParametersChanged(PlaybackParameters playbackParameters) {
                Intrinsics.checkNotNullParameter(playbackParameters, "playbackParameters");
                if (this.this$0.activeExternalCues != null) {
                    this.this$0.updateExternalCuesAtCurrentPosition();
                    if (this.this$0.player.isPlaying()) {
                        this.this$0.startExternalCueTicker();
                    }
                }
            }
        };
        this.subtitleCueListener = r9;
        player.addListener((Player.Listener) r9);
    }

    public /* synthetic */ SubtitleManager(Context context, ExoPlayer exoPlayer, PlayerView playerView, LifecycleCoroutineScope lifecycleCoroutineScope, Function3 function3, Function1 function1, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, exoPlayer, playerView, lifecycleCoroutineScope, function3, (i & 32) != 0 ? new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager._init_$lambda$0((TrackSelectionParameters) obj);
            }
        } : function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(TrackSelectionParameters it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0015\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0000¢\u0006\u0002\b\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/SubtitleManager$Companion;", "", "<init>", "()V", "TAG", "", "USER_AGENT_GLOBAL", "PREF_SUBTITLE", "KEY_SUB_ENABLED", "KEY_SUB_COLOR", "KEY_SUB_BG_COLOR", "KEY_SUB_SIZE", "KEY_SUB_DELAY", "KEY_OS_USER", "KEY_OS_PASS", "KEY_OS_TOKEN", "KEY_OS_SEARCH_LANGS", "KEY_SUB_VERTICAL_POS", "isSubtitleEnabledPreference", "", "context", "Landroid/content/Context;", "isSubtitleEnabledPreference$app_release", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isSubtitleEnabledPreference$app_release(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            return context.getApplicationContext().getSharedPreferences(SubtitleManager.PREF_SUBTITLE, 0).getBoolean(SubtitleManager.KEY_SUB_ENABLED, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getAccentColor() {
        return AppColors.INSTANCE.accent(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getFocusColor() {
        return ColorUtils.setAlphaComponent(getAccentColor(), 80);
    }

    private final int getFocusAccentLight() {
        return AppColors.INSTANCE.warning(this.context);
    }

    public final Uri getCurrentSubtitleUri() {
        return this.currentSubtitleUri;
    }

    public final MediaSubtitleMetadata getCurrentMediaMetadata() {
        return this.currentMediaMetadata;
    }

    public final void setCurrentMediaMetadata(MediaSubtitleMetadata mediaSubtitleMetadata) {
        this.currentMediaMetadata = mediaSubtitleMetadata;
    }

    public final void setMediaMetadata(MediaSubtitleMetadata metadata) {
        this.currentMediaMetadata = metadata;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit aiSubtitleEngine$lambda$0(SubtitleManager subtitleManager, List cues, String label) {
        Intrinsics.checkNotNullParameter(cues, "cues");
        Intrinsics.checkNotNullParameter(label, "label");
        subtitleManager.applyLiveAiSubtitleCues(cues, label);
        return Unit.INSTANCE;
    }

    public final boolean isAiSubtitleActive() {
        return this.aiSubtitleEngine.getIsRunning();
    }

    public final void configureVodAiContext(boolean isVodMode, String mediaUrl, MediaSourceType format, Map<String, String> headers, String contentKey) {
        Intrinsics.checkNotNullParameter(format, "format");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        this.currentContentKey = contentKey;
        this.aiSubtitleEngine.configureMediaContext(isVodMode, mediaUrl, format, headers, contentKey);
    }

    private final void applyLiveAiSubtitleCues(List<SubtitleParserHelper.TimedCue> cues, String label) {
        if (this.aiSubtitleEngine.getIsRunning()) {
            this.externalSubtitleLoadGen.incrementAndGet();
            this.inFlightOrLoadedExternalSubUrl = null;
            this.currentSubtitleUri = Uri.parse("ai://lookahead/" + AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(this.context));
            this.currentSubtitleLanguageCode = AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(this.context);
            this.currentSubtitleLanguageName = label;
            setSubtitleEnabledPreference(true);
            ExoPlayer exoPlayer = this.player;
            exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().clearOverridesOfType(3).setTrackTypeDisabled(3, true).build());
            Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
            TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
            Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
            function1.invoke(trackSelectionParameters);
            this.activeExternalCues = cues;
            applySubtitleSettings();
            if (this.player.isPlaying()) {
                startExternalCueTicker();
            } else {
                updateExternalCuesAtCurrentPosition();
            }
        }
    }

    public final boolean isExternalSubtitleActive() {
        return this.activeExternalCues != null;
    }

    public final void setContentKey(String key) {
        Intrinsics.checkNotNullParameter(key, "key");
        this.currentContentKey = key;
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;", "", "lineFraction", "", "lineAnchor", "", "<init>", "(FI)V", "getLineFraction", "()F", "getLineAnchor", "()I", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class SubtitleLineOverride {
        private final int lineAnchor;
        private final float lineFraction;

        public static /* synthetic */ SubtitleLineOverride copy$default(SubtitleLineOverride subtitleLineOverride, float f, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                f = subtitleLineOverride.lineFraction;
            }
            if ((i2 & 2) != 0) {
                i = subtitleLineOverride.lineAnchor;
            }
            return subtitleLineOverride.copy(f, i);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final float getLineFraction() {
            return this.lineFraction;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getLineAnchor() {
            return this.lineAnchor;
        }

        public final SubtitleLineOverride copy(float lineFraction, int lineAnchor) {
            return new SubtitleLineOverride(lineFraction, lineAnchor);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SubtitleLineOverride)) {
                return false;
            }
            SubtitleLineOverride subtitleLineOverride = (SubtitleLineOverride) other;
            return Float.compare(this.lineFraction, subtitleLineOverride.lineFraction) == 0 && this.lineAnchor == subtitleLineOverride.lineAnchor;
        }

        public int hashCode() {
            return (Float.hashCode(this.lineFraction) * 31) + Integer.hashCode(this.lineAnchor);
        }

        public String toString() {
            return "SubtitleLineOverride(lineFraction=" + this.lineFraction + ", lineAnchor=" + this.lineAnchor + ")";
        }

        public SubtitleLineOverride(float f, int i) {
            this.lineFraction = f;
            this.lineAnchor = i;
        }

        public final float getLineFraction() {
            return this.lineFraction;
        }

        public final int getLineAnchor() {
            return this.lineAnchor;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startExternalCueTicker() {
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        if (this.activeExternalCues == null) {
            return;
        }
        this.externalCueTickerJob = BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getMain(), null, new C06821(null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$startExternalCueTicker$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$startExternalCueTicker$1", f = "SubtitleManager.kt", i = {0, 0, 0}, l = {281}, m = "invokeSuspend", n = {"$this$launch", "currentSpeed", "tickerIntervalMs"}, s = {"L$0", "F$0", "J$0"}, v = 1)
    static final class C06821 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        float F$0;
        long J$0;
        private /* synthetic */ Object L$0;
        int label;

        C06821(Continuation<? super C06821> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06821 c06821 = SubtitleManager.this.new C06821(continuation);
            c06821.L$0 = obj;
            return c06821;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06821) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0 && i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            while (CoroutineScopeKt.isActive(coroutineScope) && SubtitleManager.this.activeExternalCues != null && SubtitleManager.this.player.isPlaying()) {
                SubtitleManager.this.updateExternalCuesAtCurrentPosition();
                SubtitleManager subtitleManager = SubtitleManager.this;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(Boxing.boxFloat(subtitleManager.player.getPlaybackParameters().speed));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Float fBoxFloat = Boxing.boxFloat(1.0f);
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = fBoxFloat;
                }
                float fCoerceIn = RangesKt.coerceIn(((Number) objM11376constructorimpl).floatValue(), 0.25f, 4.0f);
                long jCoerceIn = RangesKt.coerceIn((long) (60 / fCoerceIn), 20L, 80L);
                this.L$0 = coroutineScope;
                this.F$0 = fCoerceIn;
                this.J$0 = jCoerceIn;
                this.label = 1;
                if (DelayKt.delay(jCoerceIn, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return Unit.INSTANCE;
        }
    }

    public final void notifyPlaybackSpeedChanged() {
        if (this.activeExternalCues != null) {
            updateExternalCuesAtCurrentPosition();
            if (this.player.isPlaying()) {
                startExternalCueTicker();
            }
        }
    }

    public final void updateExternalCuesAtCurrentPosition() {
        List<SubtitleParserHelper.TimedCue> list = this.activeExternalCues;
        if (list == null) {
            return;
        }
        if (!INSTANCE.isSubtitleEnabledPreference$app_release(this.context)) {
            SubtitleView subtitleView = this.playerView.getSubtitleView();
            if (subtitleView != null) {
                subtitleView.setCues(CollectionsKt.emptyList());
                return;
            }
            return;
        }
        handlePlayerCues(SubtitleParserHelper.INSTANCE.findActiveCues(list, RangesKt.coerceAtLeast(this.player.getCurrentPosition() + this.currentExternalDelayMs, 0L)));
    }

    public final void release() {
        this.aiSubtitleEngine.release();
        this.externalSubtitleLoadGen.incrementAndGet();
        Unit unit = null;
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        this.originalSubtitleUri = null;
        this.availableExternalSubtitles = CollectionsKt.emptyList();
        this.externalSubtitleRequestHeaders = MapsKt.emptyMap();
        this.lastPlayerCues = CollectionsKt.emptyList();
        this.currentMediaMetadata = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            SubtitleManager subtitleManager = this;
            SubtitleView subtitleView = this.playerView.getSubtitleView();
            if (subtitleView != null) {
                subtitleView.setCues(CollectionsKt.emptyList());
                unit = Unit.INSTANCE;
            }
            Result.m11376constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void resetForNewPlayback() {
        this.aiSubtitleEngine.stop(true);
        this.externalSubtitleLoadGen.incrementAndGet();
        Unit unit = null;
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        this.originalSubtitleUri = null;
        this.currentSubtitleLanguageCode = "tr";
        this.currentSubtitleLanguageName = "Türkçe";
        this.currentExternalDelayMs = 0L;
        this.availableExternalSubtitles = CollectionsKt.emptyList();
        this.externalSubtitleRequestHeaders = MapsKt.emptyMap();
        this.lastPlayerCues = CollectionsKt.emptyList();
        this.currentMediaMetadata = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            SubtitleManager subtitleManager = this;
            SubtitleView subtitleView = this.playerView.getSubtitleView();
            if (subtitleView != null) {
                subtitleView.setCues(CollectionsKt.emptyList());
                unit = Unit.INSTANCE;
            }
            Result.m11376constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    static /* synthetic */ String getOpenSubtitlesApiKey$default(SubtitleManager subtitleManager, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        return subtitleManager.getOpenSubtitlesApiKey(z);
    }

    private final String getOpenSubtitlesApiKey(boolean showToast) {
        String string = StringsKt.trim((CharSequence) BuildConfig.OPEN_SUBTITLES_API_KEY).toString();
        if (string.length() > 0) {
            return string;
        }
        Log.w(TAG, "OpenSubtitles API key is missing.");
        if (!showToast) {
            return null;
        }
        Context context = this.context;
        Toast.makeText(context, context.getString(R.string.toast_opensubtitles_api_key_missing), 1).show();
        return null;
    }

    private final String getSavedOpenSubtitlesToken() {
        String string = this.securePrefs.getString(KEY_OS_TOKEN);
        if (string != null) {
            return string;
        }
        String string2 = this.subtitlePrefs.getString(KEY_OS_TOKEN, null);
        String str = string2;
        if (str != null && !StringsKt.isBlank(str)) {
            this.securePrefs.putString(KEY_OS_TOKEN, string2);
            this.subtitlePrefs.edit().remove(KEY_OS_USER).remove(KEY_OS_PASS).remove(KEY_OS_TOKEN).apply();
        }
        return string2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void saveOpenSubtitlesToken(String token) {
        this.securePrefs.putString(KEY_OS_TOKEN, token);
        this.subtitlePrefs.edit().remove(KEY_OS_USER).remove(KEY_OS_PASS).remove(KEY_OS_TOKEN).apply();
    }

    private final void clearOpenSubtitlesSession() {
        this.securePrefs.remove(KEY_OS_TOKEN);
        this.subtitlePrefs.edit().remove(KEY_OS_USER).remove(KEY_OS_PASS).remove(KEY_OS_TOKEN).apply();
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0011\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\n\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001R\u001e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\b¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsSearchResponse;", "", "data", "", "Lcom/gunes/tv/SubtitleManager$OsData;", "<init>", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsSearchResponse {
        public static final int $stable = 8;

        @SerializedName("data")
        private final List<OsData> data;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ OsSearchResponse copy$default(OsSearchResponse osSearchResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = osSearchResponse.data;
            }
            return osSearchResponse.copy(list);
        }

        public final List<OsData> component1() {
            return this.data;
        }

        public final OsSearchResponse copy(List<OsData> data) {
            return new OsSearchResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof OsSearchResponse) && Intrinsics.areEqual(this.data, ((OsSearchResponse) other).data);
        }

        public int hashCode() {
            List<OsData> list = this.data;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "OsSearchResponse(data=" + this.data + ")";
        }

        public OsSearchResponse(List<OsData> list) {
            this.data = list;
        }

        public final List<OsData> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsData;", "", "id", "", "attributes", "Lcom/gunes/tv/SubtitleManager$OsAttributes;", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)V", "getId", "()Ljava/lang/String;", "getAttributes", "()Lcom/gunes/tv/SubtitleManager$OsAttributes;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsData {
        public static final int $stable = 8;
        private final OsAttributes attributes;
        private final String id;

        public static /* synthetic */ OsData copy$default(OsData osData, String str, OsAttributes osAttributes, int i, Object obj) {
            if ((i & 1) != 0) {
                str = osData.id;
            }
            if ((i & 2) != 0) {
                osAttributes = osData.attributes;
            }
            return osData.copy(str, osAttributes);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final OsAttributes getAttributes() {
            return this.attributes;
        }

        public final OsData copy(String id, OsAttributes attributes) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(attributes, "attributes");
            return new OsData(id, attributes);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof OsData)) {
                return false;
            }
            OsData osData = (OsData) other;
            return Intrinsics.areEqual(this.id, osData.id) && Intrinsics.areEqual(this.attributes, osData.attributes);
        }

        public int hashCode() {
            return (this.id.hashCode() * 31) + this.attributes.hashCode();
        }

        public String toString() {
            return "OsData(id=" + this.id + ", attributes=" + this.attributes + ")";
        }

        public OsData(String id, OsAttributes attributes) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(attributes, "attributes");
            this.id = id;
            this.attributes = attributes;
        }

        public final OsAttributes getAttributes() {
            return this.attributes;
        }

        public final String getId() {
            return this.id;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0017\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\t\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0014J\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0017JL\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010\u001fJ\u0013\u0010 \u001a\u00020\u000b2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020#HÖ\u0001J\t\u0010$\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0018\u0010\u0007\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u001a\u0010\b\u001a\u0004\u0018\u00010\t8\u0006X\u0087\u0004¢\u0006\n\n\u0002\u0010\u0015\u001a\u0004\b\u0013\u0010\u0014R\u001a\u0010\n\u001a\u0004\u0018\u00010\u000b8\u0006X\u0087\u0004¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0016\u0010\u0017¨\u0006%"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsAttributes;", "", TranslationsController.RuntimeTranslation.LANGUAGE, "", "files", "", "Lcom/gunes/tv/SubtitleManager$OsFile;", "releaseName", "fps", "", "hashMatch", "", "<init>", "(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/Boolean;)V", "getLanguage", "()Ljava/lang/String;", "getFiles", "()Ljava/util/List;", "getReleaseName", "getFps", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getHashMatch", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/Boolean;)Lcom/gunes/tv/SubtitleManager$OsAttributes;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsAttributes {
        public static final int $stable = 8;
        private final List<OsFile> files;

        @SerializedName("fps")
        private final Float fps;

        @SerializedName("moviehash_match")
        private final Boolean hashMatch;
        private final String language;

        @SerializedName("release")
        private final String releaseName;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ OsAttributes copy$default(OsAttributes osAttributes, String str, List list, String str2, Float f, Boolean bool, int i, Object obj) {
            if ((i & 1) != 0) {
                str = osAttributes.language;
            }
            if ((i & 2) != 0) {
                list = osAttributes.files;
            }
            if ((i & 4) != 0) {
                str2 = osAttributes.releaseName;
            }
            if ((i & 8) != 0) {
                f = osAttributes.fps;
            }
            if ((i & 16) != 0) {
                bool = osAttributes.hashMatch;
            }
            Boolean bool2 = bool;
            String str3 = str2;
            return osAttributes.copy(str, list, str3, f, bool2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        public final List<OsFile> component2() {
            return this.files;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getReleaseName() {
            return this.releaseName;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Float getFps() {
            return this.fps;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Boolean getHashMatch() {
            return this.hashMatch;
        }

        public final OsAttributes copy(String language, List<OsFile> files, String releaseName, Float fps, Boolean hashMatch) {
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(files, "files");
            return new OsAttributes(language, files, releaseName, fps, hashMatch);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof OsAttributes)) {
                return false;
            }
            OsAttributes osAttributes = (OsAttributes) other;
            return Intrinsics.areEqual(this.language, osAttributes.language) && Intrinsics.areEqual(this.files, osAttributes.files) && Intrinsics.areEqual(this.releaseName, osAttributes.releaseName) && Intrinsics.areEqual((Object) this.fps, (Object) osAttributes.fps) && Intrinsics.areEqual(this.hashMatch, osAttributes.hashMatch);
        }

        public int hashCode() {
            int iHashCode = ((this.language.hashCode() * 31) + this.files.hashCode()) * 31;
            String str = this.releaseName;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            Float f = this.fps;
            int iHashCode3 = (iHashCode2 + (f == null ? 0 : f.hashCode())) * 31;
            Boolean bool = this.hashMatch;
            return iHashCode3 + (bool != null ? bool.hashCode() : 0);
        }

        public String toString() {
            return "OsAttributes(language=" + this.language + ", files=" + this.files + ", releaseName=" + this.releaseName + ", fps=" + this.fps + ", hashMatch=" + this.hashMatch + ")";
        }

        public OsAttributes(String language, List<OsFile> files, String str, Float f, Boolean bool) {
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(files, "files");
            this.language = language;
            this.files = files;
            this.releaseName = str;
            this.fps = f;
            this.hashMatch = bool;
        }

        public final String getLanguage() {
            return this.language;
        }

        public final List<OsFile> getFiles() {
            return this.files;
        }

        public final String getReleaseName() {
            return this.releaseName;
        }

        public final Float getFps() {
            return this.fps;
        }

        public final Boolean getHashMatch() {
            return this.hashMatch;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0005HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsFile;", "", "fileId", "", "fileName", "", "<init>", "(ILjava/lang/String;)V", "getFileId", "()I", "getFileName", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsFile {
        public static final int $stable = 0;

        @SerializedName(FontsContractCompat.Columns.FILE_ID)
        private final int fileId;

        @SerializedName("file_name")
        private final String fileName;

        public static /* synthetic */ OsFile copy$default(OsFile osFile, int i, String str, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = osFile.fileId;
            }
            if ((i2 & 2) != 0) {
                str = osFile.fileName;
            }
            return osFile.copy(i, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getFileId() {
            return this.fileId;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getFileName() {
            return this.fileName;
        }

        public final OsFile copy(int fileId, String fileName) {
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            return new OsFile(fileId, fileName);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof OsFile)) {
                return false;
            }
            OsFile osFile = (OsFile) other;
            return this.fileId == osFile.fileId && Intrinsics.areEqual(this.fileName, osFile.fileName);
        }

        public int hashCode() {
            return (Integer.hashCode(this.fileId) * 31) + this.fileName.hashCode();
        }

        public String toString() {
            return "OsFile(fileId=" + this.fileId + ", fileName=" + this.fileName + ")";
        }

        public OsFile(int i, String fileName) {
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            this.fileId = i;
            this.fileName = fileName;
        }

        public final int getFileId() {
            return this.fileId;
        }

        public final String getFileName() {
            return this.fileName;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsDownloadResponse;", "", "link", "", "<init>", "(Ljava/lang/String;)V", "getLink", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsDownloadResponse {
        public static final int $stable = 0;
        private final String link;

        public static /* synthetic */ OsDownloadResponse copy$default(OsDownloadResponse osDownloadResponse, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = osDownloadResponse.link;
            }
            return osDownloadResponse.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLink() {
            return this.link;
        }

        public final OsDownloadResponse copy(String link) {
            Intrinsics.checkNotNullParameter(link, "link");
            return new OsDownloadResponse(link);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof OsDownloadResponse) && Intrinsics.areEqual(this.link, ((OsDownloadResponse) other).link);
        }

        public int hashCode() {
            return this.link.hashCode();
        }

        public String toString() {
            return "OsDownloadResponse(link=" + this.link + ")";
        }

        public OsDownloadResponse(String link) {
            Intrinsics.checkNotNullParameter(link, "link");
            this.link = link;
        }

        public final String getLink() {
            return this.link;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OsLoginResponse;", "", "token", "", "<init>", "(Ljava/lang/String;)V", "getToken", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OsLoginResponse {
        public static final int $stable = 0;
        private final String token;

        public static /* synthetic */ OsLoginResponse copy$default(OsLoginResponse osLoginResponse, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = osLoginResponse.token;
            }
            return osLoginResponse.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getToken() {
            return this.token;
        }

        public final OsLoginResponse copy(String token) {
            Intrinsics.checkNotNullParameter(token, "token");
            return new OsLoginResponse(token);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof OsLoginResponse) && Intrinsics.areEqual(this.token, ((OsLoginResponse) other).token);
        }

        public int hashCode() {
            return this.token.hashCode();
        }

        public String toString() {
            return "OsLoginResponse(token=" + this.token + ")";
        }

        public OsLoginResponse(String token) {
            Intrinsics.checkNotNullParameter(token, "token");
            this.token = token;
        }

        public final String getToken() {
            return this.token;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0019\b\u0087\b\u0018\u00002\u00020\u0001BM\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\t¢\u0006\u0004\b\u000b\u0010\fJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0007HÆ\u0003J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0013J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0013JT\u0010\u001c\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\tHÆ\u0001¢\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\u00072\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020\tHÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0011R\u0015\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013R\u0015\u0010\n\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0015\u0010\u0013¨\u0006\""}, d2 = {"Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "tmdbId", "imdbId", "isSeries", "", "seasonNumber", "", "episodeNumber", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Integer;Ljava/lang/Integer;)V", "getTitle", "()Ljava/lang/String;", "getTmdbId", "getImdbId", "()Z", "getSeasonNumber", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getEpisodeNumber", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Integer;Ljava/lang/Integer;)Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MediaSubtitleMetadata {
        public static final int $stable = 0;
        private final Integer episodeNumber;
        private final String imdbId;
        private final boolean isSeries;
        private final Integer seasonNumber;
        private final String title;
        private final String tmdbId;

        public MediaSubtitleMetadata() {
            this(null, null, null, false, null, null, 63, null);
        }

        public static /* synthetic */ MediaSubtitleMetadata copy$default(MediaSubtitleMetadata mediaSubtitleMetadata, String str, String str2, String str3, boolean z, Integer num, Integer num2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mediaSubtitleMetadata.title;
            }
            if ((i & 2) != 0) {
                str2 = mediaSubtitleMetadata.tmdbId;
            }
            if ((i & 4) != 0) {
                str3 = mediaSubtitleMetadata.imdbId;
            }
            if ((i & 8) != 0) {
                z = mediaSubtitleMetadata.isSeries;
            }
            if ((i & 16) != 0) {
                num = mediaSubtitleMetadata.seasonNumber;
            }
            if ((i & 32) != 0) {
                num2 = mediaSubtitleMetadata.episodeNumber;
            }
            Integer num3 = num;
            Integer num4 = num2;
            return mediaSubtitleMetadata.copy(str, str2, str3, z, num3, num4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTmdbId() {
            return this.tmdbId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getImdbId() {
            return this.imdbId;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getIsSeries() {
            return this.isSeries;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Integer getSeasonNumber() {
            return this.seasonNumber;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Integer getEpisodeNumber() {
            return this.episodeNumber;
        }

        public final MediaSubtitleMetadata copy(String title, String tmdbId, String imdbId, boolean isSeries, Integer seasonNumber, Integer episodeNumber) {
            return new MediaSubtitleMetadata(title, tmdbId, imdbId, isSeries, seasonNumber, episodeNumber);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MediaSubtitleMetadata)) {
                return false;
            }
            MediaSubtitleMetadata mediaSubtitleMetadata = (MediaSubtitleMetadata) other;
            return Intrinsics.areEqual(this.title, mediaSubtitleMetadata.title) && Intrinsics.areEqual(this.tmdbId, mediaSubtitleMetadata.tmdbId) && Intrinsics.areEqual(this.imdbId, mediaSubtitleMetadata.imdbId) && this.isSeries == mediaSubtitleMetadata.isSeries && Intrinsics.areEqual(this.seasonNumber, mediaSubtitleMetadata.seasonNumber) && Intrinsics.areEqual(this.episodeNumber, mediaSubtitleMetadata.episodeNumber);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.tmdbId;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.imdbId;
            int iHashCode3 = (((iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31) + Boolean.hashCode(this.isSeries)) * 31;
            Integer num = this.seasonNumber;
            int iHashCode4 = (iHashCode3 + (num == null ? 0 : num.hashCode())) * 31;
            Integer num2 = this.episodeNumber;
            return iHashCode4 + (num2 != null ? num2.hashCode() : 0);
        }

        public String toString() {
            return "MediaSubtitleMetadata(title=" + this.title + ", tmdbId=" + this.tmdbId + ", imdbId=" + this.imdbId + ", isSeries=" + this.isSeries + ", seasonNumber=" + this.seasonNumber + ", episodeNumber=" + this.episodeNumber + ")";
        }

        public MediaSubtitleMetadata(String str, String str2, String str3, boolean z, Integer num, Integer num2) {
            this.title = str;
            this.tmdbId = str2;
            this.imdbId = str3;
            this.isSeries = z;
            this.seasonNumber = num;
            this.episodeNumber = num2;
        }

        public /* synthetic */ MediaSubtitleMetadata(String str, String str2, String str3, boolean z, Integer num, Integer num2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? false : z, (i & 16) != 0 ? null : num, (i & 32) != 0 ? null : num2);
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getTmdbId() {
            return this.tmdbId;
        }

        public final String getImdbId() {
            return this.imdbId;
        }

        public final boolean isSeries() {
            return this.isSeries;
        }

        public final Integer getSeasonNumber() {
            return this.seasonNumber;
        }

        public final Integer getEpisodeNumber() {
            return this.episodeNumber;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u001e\b\u0087\b\u0018\u00002\u00020\u0001BO\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\r¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0017J\t\u0010#\u001a\u00020\u000bHÆ\u0003J\t\u0010$\u001a\u00020\rHÆ\u0003J`\u0010%\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\rHÆ\u0001¢\u0006\u0002\u0010&J\u0013\u0010'\u001a\u00020\u000b2\b\u0010(\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010)\u001a\u00020\rHÖ\u0001J\t\u0010*\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0015\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001c¨\u0006+"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;", "", "id", "", "name", TranslationsController.RuntimeTranslation.LANGUAGE, ImagesContract.URL, "source", "fps", "", "hashMatch", "", "matchScore", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ZI)V", "getId", "()Ljava/lang/String;", "getName", "getLanguage", "getUrl", "getSource", "getFps", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getHashMatch", "()Z", "getMatchScore", "()I", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ZI)Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class OnlineSubtitle {
        public static final int $stable = 0;
        private final Float fps;
        private final boolean hashMatch;
        private final String id;
        private final String language;
        private final int matchScore;
        private final String name;
        private final String source;
        private final String url;

        public static /* synthetic */ OnlineSubtitle copy$default(OnlineSubtitle onlineSubtitle, String str, String str2, String str3, String str4, String str5, Float f, boolean z, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = onlineSubtitle.id;
            }
            if ((i2 & 2) != 0) {
                str2 = onlineSubtitle.name;
            }
            if ((i2 & 4) != 0) {
                str3 = onlineSubtitle.language;
            }
            if ((i2 & 8) != 0) {
                str4 = onlineSubtitle.url;
            }
            if ((i2 & 16) != 0) {
                str5 = onlineSubtitle.source;
            }
            if ((i2 & 32) != 0) {
                f = onlineSubtitle.fps;
            }
            if ((i2 & 64) != 0) {
                z = onlineSubtitle.hashMatch;
            }
            if ((i2 & 128) != 0) {
                i = onlineSubtitle.matchScore;
            }
            boolean z2 = z;
            int i3 = i;
            String str6 = str5;
            Float f2 = f;
            return onlineSubtitle.copy(str, str2, str3, str4, str6, f2, z2, i3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Float getFps() {
            return this.fps;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final boolean getHashMatch() {
            return this.hashMatch;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final int getMatchScore() {
            return this.matchScore;
        }

        public final OnlineSubtitle copy(String id, String name, String language, String url, String source, Float fps, boolean hashMatch, int matchScore) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            return new OnlineSubtitle(id, name, language, url, source, fps, hashMatch, matchScore);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof OnlineSubtitle)) {
                return false;
            }
            OnlineSubtitle onlineSubtitle = (OnlineSubtitle) other;
            return Intrinsics.areEqual(this.id, onlineSubtitle.id) && Intrinsics.areEqual(this.name, onlineSubtitle.name) && Intrinsics.areEqual(this.language, onlineSubtitle.language) && Intrinsics.areEqual(this.url, onlineSubtitle.url) && Intrinsics.areEqual(this.source, onlineSubtitle.source) && Intrinsics.areEqual((Object) this.fps, (Object) onlineSubtitle.fps) && this.hashMatch == onlineSubtitle.hashMatch && this.matchScore == onlineSubtitle.matchScore;
        }

        public int hashCode() {
            int iHashCode = ((((((((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.language.hashCode()) * 31) + this.url.hashCode()) * 31) + this.source.hashCode()) * 31;
            Float f = this.fps;
            return ((((iHashCode + (f == null ? 0 : f.hashCode())) * 31) + Boolean.hashCode(this.hashMatch)) * 31) + Integer.hashCode(this.matchScore);
        }

        public String toString() {
            return "OnlineSubtitle(id=" + this.id + ", name=" + this.name + ", language=" + this.language + ", url=" + this.url + ", source=" + this.source + ", fps=" + this.fps + ", hashMatch=" + this.hashMatch + ", matchScore=" + this.matchScore + ")";
        }

        public OnlineSubtitle(String id, String name, String language, String url, String source, Float f, boolean z, int i) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(source, "source");
            this.id = id;
            this.name = name;
            this.language = language;
            this.url = url;
            this.source = source;
            this.fps = f;
            this.hashMatch = z;
            this.matchScore = i;
        }

        public /* synthetic */ OnlineSubtitle(String str, String str2, String str3, String str4, String str5, Float f, boolean z, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, str3, str4, str5, (i2 & 32) != 0 ? null : f, (i2 & 64) != 0 ? false : z, (i2 & 128) != 0 ? 0 : i);
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final String getLanguage() {
            return this.language;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getSource() {
            return this.source;
        }

        public final Float getFps() {
            return this.fps;
        }

        public final boolean getHashMatch() {
            return this.hashMatch;
        }

        public final int getMatchScore() {
            return this.matchScore;
        }
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0015\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\tHÆ\u0003J\u0011\u0010\u001d\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bHÆ\u0003JQ\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\b\u001a\u00020\t2\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bHÆ\u0001J\u0013\u0010\u001f\u001a\u00020\t2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\"HÖ\u0001J\t\u0010#\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0015R\u0019\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006$"}, d2 = {"Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;", "", Constants.ScionAnalytics.PARAM_LABEL, "", "kind", "Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;", "supportingText", "badgeText", "isSelected", "", "onClick", "Lkotlin/Function0;", "", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V", "getLabel", "()Ljava/lang/String;", "getKind", "()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;", "getSupportingText", "getBadgeText", "()Z", "getOnClick", "()Lkotlin/jvm/functions/Function0;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class SubtitleOptionItem {
        private final String badgeText;
        private final boolean isSelected;
        private final SubtitleOptionKind kind;
        private final String label;
        private final Function0<Unit> onClick;
        private final String supportingText;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SubtitleOptionItem copy$default(SubtitleOptionItem subtitleOptionItem, String str, SubtitleOptionKind subtitleOptionKind, String str2, String str3, boolean z, Function0 function0, int i, Object obj) {
            if ((i & 1) != 0) {
                str = subtitleOptionItem.label;
            }
            if ((i & 2) != 0) {
                subtitleOptionKind = subtitleOptionItem.kind;
            }
            if ((i & 4) != 0) {
                str2 = subtitleOptionItem.supportingText;
            }
            if ((i & 8) != 0) {
                str3 = subtitleOptionItem.badgeText;
            }
            if ((i & 16) != 0) {
                z = subtitleOptionItem.isSelected;
            }
            if ((i & 32) != 0) {
                function0 = subtitleOptionItem.onClick;
            }
            boolean z2 = z;
            Function0 function1 = function0;
            return subtitleOptionItem.copy(str, subtitleOptionKind, str2, str3, z2, function1);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final SubtitleOptionKind getKind() {
            return this.kind;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSupportingText() {
            return this.supportingText;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getBadgeText() {
            return this.badgeText;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final boolean getIsSelected() {
            return this.isSelected;
        }

        public final Function0<Unit> component6() {
            return this.onClick;
        }

        public final SubtitleOptionItem copy(String label, SubtitleOptionKind kind, String supportingText, String badgeText, boolean isSelected, Function0<Unit> onClick) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(kind, "kind");
            return new SubtitleOptionItem(label, kind, supportingText, badgeText, isSelected, onClick);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SubtitleOptionItem)) {
                return false;
            }
            SubtitleOptionItem subtitleOptionItem = (SubtitleOptionItem) other;
            return Intrinsics.areEqual(this.label, subtitleOptionItem.label) && this.kind == subtitleOptionItem.kind && Intrinsics.areEqual(this.supportingText, subtitleOptionItem.supportingText) && Intrinsics.areEqual(this.badgeText, subtitleOptionItem.badgeText) && this.isSelected == subtitleOptionItem.isSelected && Intrinsics.areEqual(this.onClick, subtitleOptionItem.onClick);
        }

        public int hashCode() {
            int iHashCode = ((this.label.hashCode() * 31) + this.kind.hashCode()) * 31;
            String str = this.supportingText;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.badgeText;
            int iHashCode3 = (((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + Boolean.hashCode(this.isSelected)) * 31;
            Function0<Unit> function0 = this.onClick;
            return iHashCode3 + (function0 != null ? function0.hashCode() : 0);
        }

        public String toString() {
            return "SubtitleOptionItem(label=" + this.label + ", kind=" + this.kind + ", supportingText=" + this.supportingText + ", badgeText=" + this.badgeText + ", isSelected=" + this.isSelected + ", onClick=" + this.onClick + ")";
        }

        public SubtitleOptionItem(String label, SubtitleOptionKind kind, String str, String str2, boolean z, Function0<Unit> function0) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(kind, "kind");
            this.label = label;
            this.kind = kind;
            this.supportingText = str;
            this.badgeText = str2;
            this.isSelected = z;
            this.onClick = function0;
        }

        public /* synthetic */ SubtitleOptionItem(String str, SubtitleOptionKind subtitleOptionKind, String str2, String str3, boolean z, Function0 function0, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, subtitleOptionKind, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : str3, (i & 16) != 0 ? false : z, (i & 32) != 0 ? null : function0);
        }

        public final String getLabel() {
            return this.label;
        }

        public final SubtitleOptionKind getKind() {
            return this.kind;
        }

        public final String getSupportingText() {
            return this.supportingText;
        }

        public final String getBadgeText() {
            return this.badgeText;
        }

        public final boolean isSelected() {
            return this.isSelected;
        }

        public final Function0<Unit> getOnClick() {
            return this.onClick;
        }
    }

    private final void setSubtitleEnabledPreference(boolean enabled) {
        this.context.getSharedPreferences(PREF_SUBTITLE, 0).edit().putBoolean(KEY_SUB_ENABLED, enabled).apply();
    }

    public final void applySubtitleEnabledPreference() {
        boolean zIsSubtitleEnabledPreference$app_release = INSTANCE.isSubtitleEnabledPreference$app_release(this.context);
        ExoPlayer exoPlayer = this.player;
        exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, !zIsSubtitleEnabledPreference$app_release).build());
        Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        function1.invoke(trackSelectionParameters);
        applySubtitleCueOverrides();
    }

    public final void forceEnableSubtitles() {
        Log.d(TAG, "=== forceEnableSubtitles() Çağrıldı ===");
        setSubtitleEnabledPreference(true);
        List<Tracks.Group> listSupportedTextGroups = supportedTextGroups();
        Log.d(TAG, "Text track sayısı: " + listSupportedTextGroups.size());
        if (listSupportedTextGroups.isEmpty()) {
            ExoPlayer exoPlayer = this.player;
            exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, false).build());
            Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
            TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
            Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
            function1.invoke(trackSelectionParameters);
            Log.w(TAG, "⚠️ Altyazı track'i bulunamadı, sadece enable edildi");
            return;
        }
        int i = 0;
        for (Object obj : listSupportedTextGroups) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Format format = ((Tracks.Group) obj).getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
            Log.d(TAG, "Track " + i + ": label=" + format.label + ", language=" + format.language + ", mimeType=" + format.sampleMimeType + ", autoScore=" + autoSelectionScore(format));
            i = i2;
        }
        Tracks.Group groupPickBestAutoTextGroup = pickBestAutoTextGroup(listSupportedTextGroups);
        if (groupPickBestAutoTextGroup != null) {
            Format format2 = groupPickBestAutoTextGroup.getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format2, "getFormat(...)");
            ExoPlayer exoPlayer2 = this.player;
            exoPlayer2.setTrackSelectionParameters(exoPlayer2.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, false).clearOverridesOfType(3).setOverrideForType(new TrackSelectionOverride(groupPickBestAutoTextGroup.getMediaTrackGroup(), 0)).build());
            Function1<TrackSelectionParameters, Unit> function2 = this.onTrackSelectionParametersChanged;
            TrackSelectionParameters trackSelectionParameters2 = this.player.getTrackSelectionParameters();
            Intrinsics.checkNotNullExpressionValue(trackSelectionParameters2, "getTrackSelectionParameters(...)");
            function2.invoke(trackSelectionParameters2);
            Log.d(TAG, "✅ En uygun altyazı track'i otomatik seçildi: " + subtitleTrackLabel(format2, listSupportedTextGroups.indexOf(groupPickBestAutoTextGroup)));
            return;
        }
        ExoPlayer exoPlayer3 = this.player;
        exoPlayer3.setTrackSelectionParameters(exoPlayer3.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, false).clearOverridesOfType(3).build());
        Function1<TrackSelectionParameters, Unit> function3 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters3 = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters3, "getTrackSelectionParameters(...)");
        function3.invoke(trackSelectionParameters3);
        Log.w(TAG, "⚠️ Sadece yerleşik/undetermined caption track'leri bulundu, otomatik seçim yapılmadı");
    }

    public static /* synthetic */ void loadExternalSubtitle$default(SubtitleManager subtitleManager, Uri uri, boolean z, String str, String str2, boolean z2, Long l, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        boolean z3 = z;
        if ((i & 4) != 0) {
            str = "und";
        }
        String str3 = str;
        if ((i & 8) != 0) {
            str2 = "Altyazı";
        }
        String str4 = str2;
        if ((i & 16) != 0) {
            z2 = true;
        }
        boolean z4 = z2;
        if ((i & 32) != 0) {
            l = null;
        }
        subtitleManager.loadExternalSubtitle(uri, z3, str3, str4, z4, l);
    }

    public final void loadExternalSubtitle(Uri uri, boolean isDelayAdjustment, String languageCode, String languageName, boolean showToast, Long expectedGeneration) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(languageCode, "languageCode");
        Intrinsics.checkNotNullParameter(languageName, "languageName");
        long jLongValue = expectedGeneration != null ? expectedGeneration.longValue() : this.externalSubtitleLoadGen.incrementAndGet();
        if (!isDelayAdjustment && this.aiSubtitleEngine.getIsRunning()) {
            this.aiSubtitleEngine.stop(false);
        }
        Log.d(TAG, "=== loadExternalSubtitle() Çağrıldı ===");
        Log.d(TAG, "URI: " + uri + " | lang=" + languageCode + " (" + languageName + ") | isDelayAdjustment=" + isDelayAdjustment + " | showToast=" + showToast);
        if (!isDelayAdjustment) {
            this.originalSubtitleUri = uri;
        }
        this.currentSubtitleUri = uri;
        this.currentSubtitleLanguageCode = languageCode;
        this.currentSubtitleLanguageName = languageName;
        setSubtitleEnabledPreference(true);
        BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06781(uri, this, jLongValue, isDelayAdjustment, showToast, languageName, languageCode, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$loadExternalSubtitle$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$loadExternalSubtitle$1", f = "SubtitleManager.kt", i = {0}, l = {561}, m = "invokeSuspend", n = {"parsedCues"}, s = {"L$0"}, v = 1)
    static final class C06781 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $isDelayAdjustment;
        final /* synthetic */ String $languageCode;
        final /* synthetic */ String $languageName;
        final /* synthetic */ long $myGen;
        final /* synthetic */ boolean $showToast;
        final /* synthetic */ Uri $uri;
        Object L$0;
        int label;
        final /* synthetic */ SubtitleManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06781(Uri uri, SubtitleManager subtitleManager, long j, boolean z, boolean z2, String str, String str2, Continuation<? super C06781> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.this$0 = subtitleManager;
            this.$myGen = j;
            this.$isDelayAdjustment = z;
            this.$showToast = z2;
            this.$languageName = str;
            this.$languageCode = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06781(this.$uri, this.this$0, this.$myGen, this.$isDelayAdjustment, this.$showToast, this.$languageName, this.$languageCode, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06781) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:30:0x0071 A[Catch: Exception -> 0x0076, TRY_LEAVE, TryCatch #1 {Exception -> 0x0076, blocks: (B:9:0x001f, B:11:0x002d, B:14:0x0039, B:15:0x0043, B:17:0x0055, B:20:0x0061, B:28:0x006d, B:29:0x0070, B:30:0x0071, B:18:0x0057, B:26:0x006b), top: B:41:0x001f, inners: #0, #2 }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            List<SubtitleParserHelper.TimedCue> listEmptyList;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                try {
                    if (!Intrinsics.areEqual(this.$uri.getScheme(), "file")) {
                        InputStream inputStreamOpenInputStream = this.this$0.context.getContentResolver().openInputStream(this.$uri);
                        if (inputStreamOpenInputStream != null) {
                            InputStream inputStream = inputStreamOpenInputStream;
                            try {
                                List<SubtitleParserHelper.TimedCue> inputStream2 = SubtitleParserHelper.INSTANCE.parseInputStream(inputStream);
                                CloseableKt.closeFinally(inputStream, null);
                                if (inputStream2 == null) {
                                    listEmptyList = CollectionsKt.emptyList();
                                } else {
                                    listEmptyList = inputStream2;
                                }
                            } catch (Throwable th) {
                                try {
                                    throw th;
                                } catch (Throwable th2) {
                                    CloseableKt.closeFinally(inputStream, th);
                                    throw th2;
                                }
                            }
                        } else {
                            listEmptyList = CollectionsKt.emptyList();
                        }
                    } else {
                        String path = this.$uri.getPath();
                        if (path == null) {
                            path = "";
                        }
                        listEmptyList = SubtitleParserHelper.INSTANCE.parseFile(new File(path));
                    }
                } catch (Exception e) {
                    Log.e(SubtitleManager.TAG, "Altyazı ayrıştırma hatası: " + e.getMessage(), e);
                    listEmptyList = CollectionsKt.emptyList();
                }
                List<SubtitleParserHelper.TimedCue> list = listEmptyList;
                this.L$0 = SpillingKt.nullOutSpilledVariable(list);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getMain(), new C01671(this.this$0, this.$myGen, list, this.$isDelayAdjustment, this.$showToast, this.$languageName, this.$languageCode, this.$uri, null), this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$loadExternalSubtitle$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$loadExternalSubtitle$1$1", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01671 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $isDelayAdjustment;
            final /* synthetic */ String $languageCode;
            final /* synthetic */ String $languageName;
            final /* synthetic */ long $myGen;
            final /* synthetic */ List<SubtitleParserHelper.TimedCue> $parsedCues;
            final /* synthetic */ boolean $showToast;
            final /* synthetic */ Uri $uri;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01671(SubtitleManager subtitleManager, long j, List<SubtitleParserHelper.TimedCue> list, boolean z, boolean z2, String str, String str2, Uri uri, Continuation<? super C01671> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$myGen = j;
                this.$parsedCues = list;
                this.$isDelayAdjustment = z;
                this.$showToast = z2;
                this.$languageName = str;
                this.$languageCode = str2;
                this.$uri = uri;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01671(this.this$0, this.$myGen, this.$parsedCues, this.$isDelayAdjustment, this.$showToast, this.$languageName, this.$languageCode, this.$uri, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01671) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.externalSubtitleLoadGen.get() != this.$myGen) {
                    return Unit.INSTANCE;
                }
                if (this.$parsedCues.isEmpty()) {
                    Log.w(SubtitleManager.TAG, "Ayrıştırılan altyazı listesi boş!");
                    this.this$0.inFlightOrLoadedExternalSubUrl = null;
                    Toast.makeText(this.this$0.context, "Altyazı okunamadı veya biçim desteklenmiyor", 0).show();
                    return Unit.INSTANCE;
                }
                this.this$0.player.setTrackSelectionParameters(this.this$0.player.getTrackSelectionParameters().buildUpon().clearOverridesOfType(3).setTrackTypeDisabled(3, true).build());
                Function1 function1 = this.this$0.onTrackSelectionParametersChanged;
                TrackSelectionParameters trackSelectionParameters = this.this$0.player.getTrackSelectionParameters();
                Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
                function1.invoke(trackSelectionParameters);
                this.this$0.activeExternalCues = this.$parsedCues;
                SubtitleManager subtitleManager = this.this$0;
                MediaTrackMemoryManager.SavedSubtitle contentSubtitle = MediaTrackMemoryManager.INSTANCE.getContentSubtitle(this.this$0.context, this.this$0.currentContentKey);
                subtitleManager.currentExternalDelayMs = contentSubtitle != null ? contentSubtitle.getDelayMs() : this.this$0.subtitlePrefs.getLong(SubtitleManager.KEY_SUB_DELAY, 0L);
                this.this$0.applySubtitleSettings();
                if (this.this$0.player.isPlaying()) {
                    this.this$0.startExternalCueTicker();
                } else {
                    this.this$0.updateExternalCuesAtCurrentPosition();
                }
                if (!this.$isDelayAdjustment && this.$showToast) {
                    Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_subtitle_added_format, this.$languageName), 0).show();
                }
                MediaTrackMemoryManager.INSTANCE.saveContentSubtitle(this.this$0.context, this.this$0.currentContentKey, MediaTrackMemoryManager.SubtitleType.EXTERNAL, this.$languageCode, this.$languageName, this.$uri.toString(), this.this$0.currentExternalDelayMs);
                this.this$0.onSubtitleLoaded.invoke(this.$uri, this.$languageCode, this.$languageName);
                return Unit.INSTANCE;
            }
        }
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> getAvailableExternalSubtitles() {
        return this.availableExternalSubtitles;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void setAvailableExternalSubtitles$default(SubtitleManager subtitleManager, List list, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        subtitleManager.setAvailableExternalSubtitles(list, map);
    }

    public final void setAvailableExternalSubtitles(List<IframeVideoExtractor.ExtractedSubtitle> subtitles, Map<String, String> headers) {
        Object objM11376constructorimpl;
        boolean z;
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(headers, "headers");
        ArrayList arrayList = new ArrayList();
        for (Object obj : subtitles) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = (IframeVideoExtractor.ExtractedSubtitle) obj;
            String lowerCase = extractedSubtitle.getUrl().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String lowerCase2 = extractedSubtitle.getLabel().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            String lowerCase3 = extractedSubtitle.getLanguage().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
            if (!Intrinsics.areEqual(lowerCase3, "thumbnails") && !Intrinsics.areEqual(lowerCase2, "thumbnails")) {
                String str = lowerCase;
                if (!StringsKt.contains$default((CharSequence) str, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || (!StringsKt.contains$default((CharSequence) str, (CharSequence) "thumb", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "sprite", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "storyboard", false, 2, (Object) null))) {
                    arrayList.add(obj);
                }
            }
        }
        this.availableExternalSubtitles = arrayList;
        if (!headers.isEmpty()) {
            this.externalSubtitleRequestHeaders = headers;
        }
        Log.d(TAG, "Harici altyazılar SubtitleManager'a kaydedildi: " + this.availableExternalSubtitles.size() + " adet");
        if (this.activeExternalCues == null && INSTANCE.isSubtitleEnabledPreference$app_release(this.context) && !this.availableExternalSubtitles.isEmpty()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                SubtitleManager subtitleManager = this;
                ImmutableList<Tracks.Group> groups = this.player.getCurrentTracks().getGroups();
                Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
                ImmutableList<Tracks.Group> immutableList = groups;
                if ((immutableList instanceof Collection) && immutableList.isEmpty()) {
                    z = false;
                    break;
                }
                Iterator<Tracks.Group> it = immutableList.iterator();
                loop1: while (true) {
                    if (!it.hasNext()) {
                        z = false;
                        break;
                    }
                    Tracks.Group next = it.next();
                    if (next.getType() == 3) {
                        Iterable iterableUntil = RangesKt.until(0, next.getMediaTrackGroup().length);
                        if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                            Iterator it2 = iterableUntil.iterator();
                            while (it2.hasNext()) {
                                if (next.isTrackSelected(((IntIterator) it2).nextInt())) {
                                    z = true;
                                    break loop1;
                                }
                            }
                        }
                    }
                }
                objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(z));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = false;
            }
            if (((Boolean) objM11376constructorimpl).booleanValue()) {
                return;
            }
            maybeAutoSelectExternalSubtitle();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void downloadAndApplyExternalSubtitle$default(SubtitleManager subtitleManager, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle, boolean z, Function0 function0, Function1 function1, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        if ((i & 4) != 0) {
            function0 = null;
        }
        if ((i & 8) != 0) {
            function1 = null;
        }
        subtitleManager.downloadAndApplyExternalSubtitle(extractedSubtitle, z, function0, function1);
    }

    public final void downloadAndApplyExternalSubtitle(IframeVideoExtractor.ExtractedSubtitle subtitle, boolean showToast, Function0<Unit> onComplete, Function1<? super String, Unit> onError) {
        Intrinsics.checkNotNullParameter(subtitle, "subtitle");
        String lowerCase = subtitle.getUrl().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null)) {
            Log.w(TAG, "HLS alt akışı (.m3u8) harici cue olarak indirilemez, ExoPlayer bunu yerleşik oynatmalıdır: " + subtitle.getUrl());
            return;
        }
        if (showToast || !StringsKt.equals(subtitle.getUrl(), this.inFlightOrLoadedExternalSubUrl, true)) {
            this.inFlightOrLoadedExternalSubUrl = subtitle.getUrl();
            long jIncrementAndGet = this.externalSubtitleLoadGen.incrementAndGet();
            if (!StringsKt.startsWith$default(lowerCase, "content://", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase, "file://", false, 2, (Object) null)) {
                if (showToast) {
                    Toast.makeText(this.context, subtitle.getLabel() + " yükleniyor...", 0).show();
                }
                BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06751(subtitle, lowerCase, jIncrementAndGet, showToast, onComplete, onError, null), 2, null);
                return;
            }
            Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(subtitle.getUrl(), subtitle.getLabel(), subtitle.getLanguage());
            String first = (StringsKt.isBlank(subtitle.getLanguage()) || Intrinsics.areEqual(subtitle.getLanguage(), "und")) ? pairGuessSubtitleLanguage.getFirst() : subtitle.getLanguage();
            String second = (StringsKt.isBlank(subtitle.getLabel()) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(subtitle.getLabel())) ? pairGuessSubtitleLanguage.getSecond() : subtitle.getLabel();
            Uri uri = Uri.parse(subtitle.getUrl());
            Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
            loadExternalSubtitle(uri, false, first, second, showToast, Long.valueOf(jIncrementAndGet));
            if (onComplete != null) {
                onComplete.invoke();
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1", f = "SubtitleManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1}, l = {822, 837}, m = "invokeSuspend", n = {"$this$launch", "cacheDir", "effectiveSubUrl", "subUri", "gateKeys", "hashHex", "targetFile", "guessed", "subLangCode", "finalName", "hasGate", "isVtt", "$this$launch", "e"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0", "I$1", "L$0", "L$1"}, v = 1)
    static final class C06751 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $lowerUrl;
        final /* synthetic */ long $myGen;
        final /* synthetic */ Function0<Unit> $onComplete;
        final /* synthetic */ Function1<String, Unit> $onError;
        final /* synthetic */ boolean $showToast;
        final /* synthetic */ IframeVideoExtractor.ExtractedSubtitle $subtitle;
        int I$0;
        int I$1;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06751(IframeVideoExtractor.ExtractedSubtitle extractedSubtitle, String str, long j, boolean z, Function0<Unit> function0, Function1<? super String, Unit> function1, Continuation<? super C06751> continuation) {
            super(2, continuation);
            this.$subtitle = extractedSubtitle;
            this.$lowerUrl = str;
            this.$myGen = j;
            this.$showToast = z;
            this.$onComplete = function0;
            this.$onError = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06751 c06751 = SubtitleManager.this.new C06751(this.$subtitle, this.$lowerUrl, this.$myGen, this.$showToast, this.$onComplete, this.$onError, continuation);
            c06751.L$0 = obj;
            return c06751;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06751) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:101:0x025e  */
        /* JADX WARN: Code duplicated, block: B:102:0x0260  */
        /* JADX WARN: Code duplicated, block: B:105:0x0285 A[Catch: Exception -> 0x0205, TRY_ENTER, TRY_LEAVE, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:112:0x02a8 A[Catch: Exception -> 0x0205, TRY_ENTER, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:120:0x02c3  */
        /* JADX WARN: Code duplicated, block: B:124:0x02f7 A[Catch: all -> 0x0330, TryCatch #9 {all -> 0x0330, blocks: (B:122:0x02e5, B:124:0x02f7, B:127:0x02fe, B:129:0x0306, B:132:0x030d, B:134:0x032b), top: B:371:0x02e5, outer: #6 }] */
        /* JADX WARN: Code duplicated, block: B:133:0x032a  */
        /* JADX WARN: Code duplicated, block: B:140:0x0341  */
        /* JADX WARN: Code duplicated, block: B:143:0x0346 A[Catch: Exception -> 0x0205, TRY_ENTER, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:144:0x035a  */
        /* JADX WARN: Code duplicated, block: B:146:0x035e A[Catch: Exception -> 0x0205, TRY_LEAVE, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:148:0x0372  */
        /* JADX WARN: Code duplicated, block: B:152:0x0392 A[Catch: Exception -> 0x0205, TRY_ENTER, TRY_LEAVE, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:155:0x039d  */
        /* JADX WARN: Code duplicated, block: B:158:0x03a1  */
        /* JADX WARN: Code duplicated, block: B:161:0x03b7 A[Catch: Exception -> 0x0205, TRY_ENTER, TRY_LEAVE, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:164:0x03c2  */
        /* JADX WARN: Code duplicated, block: B:166:0x03c5  */
        /* JADX WARN: Code duplicated, block: B:167:0x03c9  */
        /* JADX WARN: Code duplicated, block: B:170:0x03df A[Catch: Exception -> 0x0205, TRY_ENTER, TRY_LEAVE, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:173:0x03ea  */
        /* JADX WARN: Code duplicated, block: B:176:0x03ee  */
        /* JADX WARN: Code duplicated, block: B:184:0x040f  */
        /* JADX WARN: Code duplicated, block: B:187:0x0413  */
        /* JADX WARN: Code duplicated, block: B:202:0x0446  */
        /* JADX WARN: Code duplicated, block: B:208:0x0459 A[Catch: Exception -> 0x0417, TRY_ENTER, TRY_LEAVE, TryCatch #8 {Exception -> 0x0417, blocks: (B:181:0x0404, B:208:0x0459, B:304:0x05db, B:307:0x05e2, B:308:0x05e5, B:299:0x05c1), top: B:369:0x0404 }] */
        /* JADX WARN: Code duplicated, block: B:216:0x048d A[Catch: Exception -> 0x05a9, TryCatch #5 {Exception -> 0x05a9, blocks: (B:214:0x047e, B:216:0x048d, B:219:0x0494, B:220:0x0497, B:222:0x049c, B:225:0x04a3, B:226:0x04a6, B:228:0x04ab, B:231:0x04b2, B:232:0x04b5, B:234:0x04c7), top: B:363:0x047e }] */
        /* JADX WARN: Code duplicated, block: B:222:0x049c A[Catch: Exception -> 0x05a9, TryCatch #5 {Exception -> 0x05a9, blocks: (B:214:0x047e, B:216:0x048d, B:219:0x0494, B:220:0x0497, B:222:0x049c, B:225:0x04a3, B:226:0x04a6, B:228:0x04ab, B:231:0x04b2, B:232:0x04b5, B:234:0x04c7), top: B:363:0x047e }] */
        /* JADX WARN: Code duplicated, block: B:228:0x04ab A[Catch: Exception -> 0x05a9, TryCatch #5 {Exception -> 0x05a9, blocks: (B:214:0x047e, B:216:0x048d, B:219:0x0494, B:220:0x0497, B:222:0x049c, B:225:0x04a3, B:226:0x04a6, B:228:0x04ab, B:231:0x04b2, B:232:0x04b5, B:234:0x04c7), top: B:363:0x047e }] */
        /* JADX WARN: Code duplicated, block: B:234:0x04c7 A[Catch: Exception -> 0x05a9, TRY_LEAVE, TryCatch #5 {Exception -> 0x05a9, blocks: (B:214:0x047e, B:216:0x048d, B:219:0x0494, B:220:0x0497, B:222:0x049c, B:225:0x04a3, B:226:0x04a6, B:228:0x04ab, B:231:0x04b2, B:232:0x04b5, B:234:0x04c7), top: B:363:0x047e }] */
        /* JADX WARN: Code duplicated, block: B:238:0x04d8  */
        /* JADX WARN: Code duplicated, block: B:239:0x04dc  */
        /* JADX WARN: Code duplicated, block: B:246:0x0509 A[Catch: all -> 0x0558, TryCatch #14 {all -> 0x0558, blocks: (B:244:0x0503, B:246:0x0509, B:249:0x0511, B:254:0x0519, B:256:0x0544, B:267:0x0579), top: B:380:0x0503 }] */
        /* JADX WARN: Code duplicated, block: B:247:0x050e  */
        /* JADX WARN: Code duplicated, block: B:249:0x0511 A[Catch: all -> 0x0558, TryCatch #14 {all -> 0x0558, blocks: (B:244:0x0503, B:246:0x0509, B:249:0x0511, B:254:0x0519, B:256:0x0544, B:267:0x0579), top: B:380:0x0503 }] */
        /* JADX WARN: Code duplicated, block: B:251:0x0514  */
        /* JADX WARN: Code duplicated, block: B:252:0x0516  */
        /* JADX WARN: Code duplicated, block: B:254:0x0519 A[Catch: all -> 0x0558, TryCatch #14 {all -> 0x0558, blocks: (B:244:0x0503, B:246:0x0509, B:249:0x0511, B:254:0x0519, B:256:0x0544, B:267:0x0579), top: B:380:0x0503 }] */
        /* JADX WARN: Code duplicated, block: B:256:0x0544 A[Catch: all -> 0x0558, TryCatch #14 {all -> 0x0558, blocks: (B:244:0x0503, B:246:0x0509, B:249:0x0511, B:254:0x0519, B:256:0x0544, B:267:0x0579), top: B:380:0x0503 }] */
        /* JADX WARN: Code duplicated, block: B:259:0x0552 A[PHI: r23
          0x0552: PHI (r23v9 byte[]) = (r23v4 byte[]), (r23v4 byte[]), (r23v10 byte[]) binds: [B:248:0x050f, B:253:0x0517, B:258:0x0550] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:264:0x055c A[Catch: all -> 0x059c, TRY_ENTER, TRY_LEAVE, TryCatch #19 {all -> 0x059c, blocks: (B:242:0x04fa, B:269:0x057f, B:264:0x055c), top: B:390:0x04fa }] */
        /* JADX WARN: Code duplicated, block: B:267:0x0579 A[Catch: all -> 0x0558, TRY_ENTER, TRY_LEAVE, TryCatch #14 {all -> 0x0558, blocks: (B:244:0x0503, B:246:0x0509, B:249:0x0511, B:254:0x0519, B:256:0x0544, B:267:0x0579), top: B:380:0x0503 }] */
        /* JADX WARN: Code duplicated, block: B:273:0x0587 A[Catch: Exception -> 0x05a7, TRY_LEAVE, TryCatch #15 {Exception -> 0x05a7, blocks: (B:236:0x04d2, B:241:0x04e2, B:271:0x0582, B:273:0x0587), top: B:382:0x04d2 }] */
        /* JADX WARN: Code duplicated, block: B:279:0x0598  */
        /* JADX WARN: Code duplicated, block: B:304:0x05db A[Catch: Exception -> 0x0417, TryCatch #8 {Exception -> 0x0417, blocks: (B:181:0x0404, B:208:0x0459, B:304:0x05db, B:307:0x05e2, B:308:0x05e5, B:299:0x05c1), top: B:369:0x0404 }] */
        /* JADX WARN: Code duplicated, block: B:306:0x05df  */
        /* JADX WARN: Code duplicated, block: B:309:0x05e6 A[Catch: Exception -> 0x0725, TRY_ENTER, TRY_LEAVE, TryCatch #17 {Exception -> 0x0725, blocks: (B:179:0x03fc, B:204:0x044a, B:205:0x0451, B:309:0x05e6, B:312:0x05ff, B:319:0x0617, B:200:0x0440, B:203:0x0447, B:199:0x0436), top: B:386:0x03fc }] */
        /* JADX WARN: Code duplicated, block: B:314:0x060c  */
        /* JADX WARN: Code duplicated, block: B:315:0x060e  */
        /* JADX WARN: Code duplicated, block: B:317:0x0612  */
        /* JADX WARN: Code duplicated, block: B:318:0x0615  */
        /* JADX WARN: Code duplicated, block: B:323:0x0666 A[Catch: Exception -> 0x0205, TRY_ENTER, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:327:0x067c A[Catch: Exception -> 0x0729, TRY_ENTER, TryCatch #6 {Exception -> 0x0729, blocks: (B:89:0x0210, B:98:0x024f, B:103:0x0261, B:321:0x0642, B:328:0x0682, B:335:0x06ab, B:334:0x06a5, B:327:0x067c, B:110:0x0297, B:121:0x02c5, B:138:0x033b, B:141:0x0342, B:150:0x0376, B:159:0x03a3, B:168:0x03cd, B:177:0x03f1, B:137:0x0331, B:122:0x02e5, B:124:0x02f7, B:127:0x02fe, B:129:0x0306, B:132:0x030d, B:134:0x032b), top: B:365:0x0210, inners: #9 }] */
        /* JADX WARN: Code duplicated, block: B:330:0x0692 A[Catch: Exception -> 0x0205, TRY_ENTER, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:334:0x06a5 A[Catch: Exception -> 0x0729, TRY_ENTER, TryCatch #6 {Exception -> 0x0729, blocks: (B:89:0x0210, B:98:0x024f, B:103:0x0261, B:321:0x0642, B:328:0x0682, B:335:0x06ab, B:334:0x06a5, B:327:0x067c, B:110:0x0297, B:121:0x02c5, B:138:0x033b, B:141:0x0342, B:150:0x0376, B:159:0x03a3, B:168:0x03cd, B:177:0x03f1, B:137:0x0331, B:122:0x02e5, B:124:0x02f7, B:127:0x02fe, B:129:0x0306, B:132:0x030d, B:134:0x032b), top: B:365:0x0210, inners: #9 }] */
        /* JADX WARN: Code duplicated, block: B:369:0x0404 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:380:0x0503 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:394:0x0196 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:395:0x019c A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:396:0x05d7 A[EDGE_INSN: B:396:0x05d7->B:302:0x05d7 BREAK  A[LOOP:1: B:205:0x0451->B:300:0x05c5], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:397:0x05d7 A[EDGE_INSN: B:397:0x05d7->B:302:0x05d7 BREAK  A[LOOP:1: B:205:0x0451->B:300:0x05c5], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:399:0x05d1 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:401:0x05c5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:53:0x013e  */
        /* JADX WARN: Code duplicated, block: B:60:0x0155  */
        /* JADX WARN: Code duplicated, block: B:64:0x0166 A[Catch: Exception -> 0x0205, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:66:0x016e A[Catch: Exception -> 0x0205, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:67:0x0179  */
        /* JADX WARN: Code duplicated, block: B:74:0x0191  */
        /* JADX WARN: Code duplicated, block: B:77:0x0197 A[LOOP:0: B:62:0x0160->B:77:0x0197, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:80:0x019f A[Catch: Exception -> 0x0205, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:82:0x01c4  */
        /* JADX WARN: Code duplicated, block: B:83:0x01c7  */
        /* JADX WARN: Code duplicated, block: B:91:0x022f A[Catch: Exception -> 0x0205, TRY_ENTER, TryCatch #18 {Exception -> 0x0205, blocks: (B:47:0x0129, B:58:0x014f, B:61:0x0156, B:62:0x0160, B:64:0x0166, B:66:0x016e, B:68:0x017c, B:70:0x0182, B:73:0x0189, B:80:0x019f, B:84:0x01c9, B:91:0x022f, B:93:0x023d, B:105:0x0285, B:323:0x0666, B:325:0x0675, B:330:0x0692, B:332:0x069e, B:112:0x02a8, B:115:0x02af, B:117:0x02b8, B:143:0x0346, B:146:0x035e, B:152:0x0392, B:161:0x03b7, B:170:0x03df, B:57:0x0145, B:37:0x010a, B:48:0x012b, B:50:0x0137, B:52:0x013b, B:54:0x013f), top: B:388:0x010a, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:97:0x024e  */
        /* JADX WARN: Code restructure failed: missing block: B:337:0x071e, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06751.AnonymousClass2(r1.this$0, r1.$myGen, r29, r30, r31, r1.$showToast, r1.$onComplete, null), r1) == r2) goto L350;
         */
        /* JADX WARN: Code restructure failed: missing block: B:349:0x0771, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06751.AnonymousClass3(r1.this$0, r1.$subtitle, r1.$myGen, r8, r1.$showToast, r1.$onError, null), r1) == r2) goto L350;
         */
        /* JADX WARN: Code restructure failed: missing block: B:350:0x0773, code lost:
        
            return r2;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:143:0x0346, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:146:0x035e, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:264:0x055c, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v100, types: [T, java.io.File] */
        /* JADX WARN: Type inference failed for: r0v14, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v42, types: [T, java.io.File] */
        /* JADX WARN: Type inference failed for: r2v16, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r38) {
            /*
                Method dump skipped, instruction units count: 1928
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.C06751.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$2", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $finalName;
            final /* synthetic */ long $myGen;
            final /* synthetic */ Function0<Unit> $onComplete;
            final /* synthetic */ boolean $showToast;
            final /* synthetic */ String $subLangCode;
            final /* synthetic */ Ref.ObjectRef<File> $targetFile;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(SubtitleManager subtitleManager, long j, Ref.ObjectRef<File> objectRef, String str, String str2, boolean z, Function0<Unit> function0, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$myGen = j;
                this.$targetFile = objectRef;
                this.$subLangCode = str;
                this.$finalName = str2;
                this.$showToast = z;
                this.$onComplete = function0;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$myGen, this.$targetFile, this.$subLangCode, this.$finalName, this.$showToast, this.$onComplete, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.externalSubtitleLoadGen.get() != this.$myGen) {
                    return Unit.INSTANCE;
                }
                SubtitleManager subtitleManager = this.this$0;
                Uri uriFromFile = Uri.fromFile(this.$targetFile.element);
                Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
                subtitleManager.loadExternalSubtitle(uriFromFile, false, this.$subLangCode, this.$finalName, this.$showToast, Boxing.boxLong(this.$myGen));
                Function0<Unit> function0 = this.$onComplete;
                if (function0 != null) {
                    function0.invoke();
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$3", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            final /* synthetic */ long $myGen;
            final /* synthetic */ Function1<String, Unit> $onError;
            final /* synthetic */ boolean $showToast;
            final /* synthetic */ IframeVideoExtractor.ExtractedSubtitle $subtitle;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            AnonymousClass3(SubtitleManager subtitleManager, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle, long j, Exception exc, boolean z, Function1<? super String, Unit> function1, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$subtitle = extractedSubtitle;
                this.$myGen = j;
                this.$e = exc;
                this.$showToast = z;
                this.$onError = function1;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$subtitle, this.$myGen, this.$e, this.$showToast, this.$onError, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (Intrinsics.areEqual(this.this$0.inFlightOrLoadedExternalSubUrl, this.$subtitle.getUrl())) {
                        this.this$0.inFlightOrLoadedExternalSubUrl = null;
                    }
                    if (this.this$0.externalSubtitleLoadGen.get() != this.$myGen) {
                        return Unit.INSTANCE;
                    }
                    Log.e(SubtitleManager.TAG, "Harici altyazı indirme hatası: " + this.$e.getMessage());
                    if (this.$showToast) {
                        Context context = this.this$0.context;
                        String message = this.$e.getMessage();
                        if (message == null) {
                            message = "Bilinmeyen hata";
                        }
                        Toast.makeText(context, "Altyazı indirilemedi: " + message, 0).show();
                    }
                    Function1<String, Unit> function1 = this.$onError;
                    if (function1 != null) {
                        String message2 = this.$e.getMessage();
                        function1.invoke(message2 != null ? message2 : "Bilinmeyen hata");
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final void disableSubtitles() {
        this.aiSubtitleEngine.stop(false);
        this.externalSubtitleLoadGen.incrementAndGet();
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        SubtitleView subtitleView = this.playerView.getSubtitleView();
        if (subtitleView != null) {
            subtitleView.setCues(CollectionsKt.emptyList());
        }
        ExoPlayer exoPlayer = this.player;
        exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().clearOverridesOfType(3).setTrackTypeDisabled(3, true).build());
        Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        function1.invoke(trackSelectionParameters);
        setSubtitleEnabledPreference(false);
        applySubtitleCueOverrides();
        MediaTrackMemoryManager.saveContentSubtitle$default(MediaTrackMemoryManager.INSTANCE, this.context, this.currentContentKey, MediaTrackMemoryManager.SubtitleType.OFF, null, null, null, 0L, 120, null);
    }

    public static /* synthetic */ void enableSubtitle$default(SubtitleManager subtitleManager, TrackGroup trackGroup, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        subtitleManager.enableSubtitle(trackGroup, i);
    }

    public final void enableSubtitle(TrackGroup trackGroup, int trackIndex) {
        Intrinsics.checkNotNullParameter(trackGroup, "trackGroup");
        this.aiSubtitleEngine.stop(false);
        this.externalSubtitleLoadGen.incrementAndGet();
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        ExoPlayer exoPlayer = this.player;
        exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, false).clearOverridesOfType(3).setOverrideForType(new TrackSelectionOverride(trackGroup, trackIndex)).build());
        Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        function1.invoke(trackSelectionParameters);
        setSubtitleEnabledPreference(true);
        applySubtitleCueOverrides();
        Format format = trackGroup.getFormat(trackIndex);
        Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
        String str = format.language;
        if (str == null) {
            str = "und";
        }
        String str2 = str;
        String str3 = format.label;
        MediaTrackMemoryManager.saveContentSubtitle$default(MediaTrackMemoryManager.INSTANCE, this.context, this.currentContentKey, MediaTrackMemoryManager.SubtitleType.EMBEDDED, str2, str3 == null ? str2 : str3, null, 0L, 96, null);
    }

    public final void applyDisabledStateSilent() {
        this.aiSubtitleEngine.stop(false);
        this.externalSubtitleLoadGen.incrementAndGet();
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        ExoPlayer exoPlayer = this.player;
        exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().clearOverridesOfType(3).setTrackTypeDisabled(3, true).build());
        Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        function1.invoke(trackSelectionParameters);
        applySubtitleCueOverrides();
    }

    public final boolean selectPreferredEmbeddedSubtitle(String preferredLang) {
        Object next;
        Intrinsics.checkNotNullParameter(preferredLang, "preferredLang");
        String strNormalizeLanguageCode$default = MediaTrackMemoryManager.normalizeLanguageCode$default(MediaTrackMemoryManager.INSTANCE, preferredLang, null, 2, null);
        if (strNormalizeLanguageCode$default == null) {
            return false;
        }
        List<Tracks.Group> listSupportedTextGroups = supportedTextGroups();
        if (listSupportedTextGroups.isEmpty()) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSupportedTextGroups) {
            Format format = ((Tracks.Group) obj).getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
            if (Intrinsics.areEqual(MediaTrackMemoryManager.INSTANCE.normalizeLanguageCode(format.language, format.label), strNormalizeLanguageCode$default)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            return false;
        }
        Iterator it = arrayList2.iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                Format format2 = ((Tracks.Group) next).getMediaTrackGroup().getFormat(0);
                Intrinsics.checkNotNullExpressionValue(format2, "getFormat(...)");
                int iAutoSelectionScore = autoSelectionScore(format2);
                do {
                    Object next2 = it.next();
                    Format format3 = ((Tracks.Group) next2).getMediaTrackGroup().getFormat(0);
                    Intrinsics.checkNotNullExpressionValue(format3, "getFormat(...)");
                    int iAutoSelectionScore2 = autoSelectionScore(format3);
                    if (iAutoSelectionScore < iAutoSelectionScore2) {
                        next = next2;
                        iAutoSelectionScore = iAutoSelectionScore2;
                    }
                } while (it.hasNext());
            }
        } else {
            next = null;
        }
        Tracks.Group group = (Tracks.Group) next;
        if (group == null) {
            group = (Tracks.Group) CollectionsKt.first((List) arrayList2);
        }
        this.externalSubtitleLoadGen.incrementAndGet();
        this.inFlightOrLoadedExternalSubUrl = null;
        Job job = this.externalCueTickerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.externalCueTickerJob = null;
        this.activeExternalCues = null;
        this.currentSubtitleUri = null;
        ExoPlayer exoPlayer = this.player;
        exoPlayer.setTrackSelectionParameters(exoPlayer.getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(3, false).clearOverridesOfType(3).setOverrideForType(new TrackSelectionOverride(group.getMediaTrackGroup(), 0)).build());
        Function1<TrackSelectionParameters, Unit> function1 = this.onTrackSelectionParametersChanged;
        TrackSelectionParameters trackSelectionParameters = this.player.getTrackSelectionParameters();
        Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        function1.invoke(trackSelectionParameters);
        applySubtitleCueOverrides();
        return true;
    }

    public final boolean restoreContentSubtitle(String contentKey) {
        MediaTrackMemoryManager.SavedSubtitle contentSubtitle;
        Object next;
        Format format;
        boolean zExists;
        String str;
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        this.currentContentKey = contentKey;
        if (!INSTANCE.isSubtitleEnabledPreference$app_release(this.context) || (contentSubtitle = MediaTrackMemoryManager.INSTANCE.getContentSubtitle(this.context, contentKey)) == null || contentSubtitle.getType() == MediaTrackMemoryManager.SubtitleType.OFF) {
            return false;
        }
        String globalSubtitleLanguageOrNull = MediaTrackMemoryManager.INSTANCE.getGlobalSubtitleLanguageOrNull(this.context);
        String strNormalizeLanguageCode = MediaTrackMemoryManager.INSTANCE.normalizeLanguageCode(contentSubtitle.getLanguageCode(), contentSubtitle.getLabel());
        String uriOrUrl = contentSubtitle.getUriOrUrl();
        if ((uriOrUrl == null || (!StringsKt.startsWith(uriOrUrl, "content://", true) && !StringsKt.startsWith(uriOrUrl, "file://", true))) && globalSubtitleLanguageOrNull != null && strNormalizeLanguageCode != null && !Intrinsics.areEqual(strNormalizeLanguageCode, globalSubtitleLanguageOrNull)) {
            return false;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[contentSubtitle.getType().ordinal()];
        if (i == 1) {
            return false;
        }
        if (i == 2) {
            Iterator<T> it = supportedTextGroups().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                format = ((Tracks.Group) next).getMediaTrackGroup().getFormat(0);
                Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
                String strNormalizeLanguageCode2 = MediaTrackMemoryManager.INSTANCE.normalizeLanguageCode(format.language, format.label);
                if ((strNormalizeLanguageCode != null && Intrinsics.areEqual(strNormalizeLanguageCode2, strNormalizeLanguageCode)) || Intrinsics.areEqual(format.language, contentSubtitle.getLanguageCode())) {
                    break;
                }
            } while (!Intrinsics.areEqual(format.label, contentSubtitle.getLabel()));
            Tracks.Group group = (Tracks.Group) next;
            if (group != null) {
                TrackGroup mediaTrackGroup = group.getMediaTrackGroup();
                Intrinsics.checkNotNullExpressionValue(mediaTrackGroup, "getMediaTrackGroup(...)");
                enableSubtitle$default(this, mediaTrackGroup, 0, 2, null);
                return true;
            }
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            String uriOrUrl2 = contentSubtitle.getUriOrUrl();
            if (uriOrUrl2 != null && !StringsKt.isBlank(uriOrUrl2)) {
                Uri uri = Uri.parse(contentSubtitle.getUriOrUrl());
                if (Intrinsics.areEqual(this.currentSubtitleUri, uri) && this.activeExternalCues != null) {
                    this.currentExternalDelayMs = contentSubtitle.getDelayMs();
                    return true;
                }
                if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                    String path = uri.getPath();
                    if (path == null) {
                        path = "";
                    }
                    zExists = new File(path).exists();
                } else {
                    zExists = true;
                }
                if (zExists) {
                    this.currentExternalDelayMs = contentSubtitle.getDelayMs();
                    Intrinsics.checkNotNull(uri);
                    String languageCode = contentSubtitle.getLanguageCode();
                    if (languageCode == null) {
                        if (globalSubtitleLanguageOrNull == null) {
                            globalSubtitleLanguageOrNull = "tr";
                        }
                        str = globalSubtitleLanguageOrNull;
                    } else {
                        str = languageCode;
                    }
                    String label = contentSubtitle.getLabel();
                    if (label == null) {
                        label = "Altyazı";
                    }
                    loadExternalSubtitle$default(this, uri, false, str, label, false, null, 32, null);
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean maybeAutoSelectExternalSubtitle() {
        String globalSubtitleLanguageOrNull;
        if (!INSTANCE.isSubtitleEnabledPreference$app_release(this.context)) {
            return false;
        }
        if (this.activeExternalCues != null) {
            return true;
        }
        if (this.availableExternalSubtitles.isEmpty()) {
            return false;
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list = this.availableExternalSubtitles;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            String lowerCase = ((IframeVideoExtractor.ExtractedSubtitle) obj).getUrl().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty() || (globalSubtitleLanguageOrNull = MediaTrackMemoryManager.INSTANCE.getGlobalSubtitleLanguageOrNull(this.context)) == null) {
            return false;
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : arrayList2) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = (IframeVideoExtractor.ExtractedSubtitle) obj2;
            if (Intrinsics.areEqual(MediaTrackMemoryManager.INSTANCE.normalizeLanguageCode(extractedSubtitle.getLanguage(), extractedSubtitle.getLabel()), globalSubtitleLanguageOrNull)) {
                arrayList3.add(obj2);
            }
        }
        List listReversed = CollectionsKt.reversed(arrayList3);
        if (listReversed.isEmpty()) {
            return false;
        }
        List list2 = listReversed;
        ArrayList arrayList4 = new ArrayList();
        for (Object obj3 : list2) {
            if (!StringsKt.contains((CharSequence) ((IframeVideoExtractor.ExtractedSubtitle) obj3).getLabel(), (CharSequence) "force", true)) {
                arrayList4.add(obj3);
            }
        }
        ArrayList arrayList5 = arrayList4;
        ArrayList arrayList6 = new ArrayList();
        for (Object obj4 : list2) {
            if (StringsKt.contains((CharSequence) ((IframeVideoExtractor.ExtractedSubtitle) obj4).getLabel(), (CharSequence) "force", true)) {
                arrayList6.add(obj4);
            }
        }
        List listPlus = CollectionsKt.plus((Collection) arrayList5, (Iterable) arrayList6);
        HashSet hashSet = new HashSet();
        ArrayList arrayList7 = new ArrayList();
        for (Object obj5 : listPlus) {
            if (hashSet.add(((IframeVideoExtractor.ExtractedSubtitle) obj5).getUrl())) {
                arrayList7.add(obj5);
            }
        }
        ArrayList arrayList8 = arrayList7;
        if (arrayList8.isEmpty()) {
            return false;
        }
        attemptDownloadChain(arrayList8, 0);
        return true;
    }

    private final void attemptDownloadChain(final List<IframeVideoExtractor.ExtractedSubtitle> candidates, final int index) {
        if (index >= candidates.size()) {
            Log.w(TAG, "Tüm harici altyazı adayları denendi ancak hiçbiri yüklenemedi.");
            return;
        }
        final IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = candidates.get(index);
        Log.d(TAG, "Harici altyazı deneniyor (" + (index + 1) + "/" + candidates.size() + "): " + extractedSubtitle.getLabel() + " (" + extractedSubtitle.getLanguage() + ") | URL: " + extractedSubtitle.getUrl());
        downloadAndApplyExternalSubtitle(extractedSubtitle, false, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return SubtitleManager.attemptDownloadChain$lambda$0(extractedSubtitle);
            }
        }, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.attemptDownloadChain$lambda$1(extractedSubtitle, this, candidates, index, (String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit attemptDownloadChain$lambda$0(IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        Log.i(TAG, "✅ Harici altyazı başarıyla yüklendi: " + extractedSubtitle.getLabel());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit attemptDownloadChain$lambda$1(IframeVideoExtractor.ExtractedSubtitle extractedSubtitle, SubtitleManager subtitleManager, List list, int i, String errMsg) {
        Intrinsics.checkNotNullParameter(errMsg, "errMsg");
        Log.w(TAG, "⚠️ Aday altyazı indirilemedi (" + errMsg + "), sıradaki adaya geçiliyor: " + extractedSubtitle.getLabel());
        subtitleManager.attemptDownloadChain(list, i + 1);
        return Unit.INSTANCE;
    }

    public static /* synthetic */ void showCustomSubtitleDialog$default(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            mediaSubtitleMetadata = null;
        }
        subtitleManager.showCustomSubtitleDialog(str, mediaSubtitleMetadata, function0);
    }

    public final void showCustomSubtitleDialog(String channelName, MediaSubtitleMetadata metadata, Function0<Unit> onSelectLocalSubtitle) {
        Intrinsics.checkNotNullParameter(onSelectLocalSubtitle, "onSelectLocalSubtitle");
        if (metadata != null) {
            this.currentMediaMetadata = metadata;
        }
        if (metadata == null) {
            metadata = this.currentMediaMetadata;
        }
        showStructuredSubtitleDialog(channelName, metadata, onSelectLocalSubtitle);
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0012\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0007HÆ\u0003J\u000f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\tHÆ\u0003JC\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u00072\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0011R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "supportingText", "badgeText", "isSelected", "", "onClick", "Lkotlin/Function0;", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V", "getTitle", "()Ljava/lang/String;", "getSupportingText", "getBadgeText", "()Z", "getOnClick", "()Lkotlin/jvm/functions/Function0;", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class UnifiedSubtitleEntry {
        private final String badgeText;
        private final boolean isSelected;
        private final Function0<Unit> onClick;
        private final String supportingText;
        private final String title;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ UnifiedSubtitleEntry copy$default(UnifiedSubtitleEntry unifiedSubtitleEntry, String str, String str2, String str3, boolean z, Function0 function0, int i, Object obj) {
            if ((i & 1) != 0) {
                str = unifiedSubtitleEntry.title;
            }
            if ((i & 2) != 0) {
                str2 = unifiedSubtitleEntry.supportingText;
            }
            if ((i & 4) != 0) {
                str3 = unifiedSubtitleEntry.badgeText;
            }
            if ((i & 8) != 0) {
                z = unifiedSubtitleEntry.isSelected;
            }
            if ((i & 16) != 0) {
                function0 = unifiedSubtitleEntry.onClick;
            }
            Function0 function1 = function0;
            String str4 = str3;
            return unifiedSubtitleEntry.copy(str, str2, str4, z, function1);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSupportingText() {
            return this.supportingText;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getBadgeText() {
            return this.badgeText;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getIsSelected() {
            return this.isSelected;
        }

        public final Function0<Unit> component5() {
            return this.onClick;
        }

        public final UnifiedSubtitleEntry copy(String title, String supportingText, String badgeText, boolean isSelected, Function0<Unit> onClick) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(supportingText, "supportingText");
            Intrinsics.checkNotNullParameter(onClick, "onClick");
            return new UnifiedSubtitleEntry(title, supportingText, badgeText, isSelected, onClick);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof UnifiedSubtitleEntry)) {
                return false;
            }
            UnifiedSubtitleEntry unifiedSubtitleEntry = (UnifiedSubtitleEntry) other;
            return Intrinsics.areEqual(this.title, unifiedSubtitleEntry.title) && Intrinsics.areEqual(this.supportingText, unifiedSubtitleEntry.supportingText) && Intrinsics.areEqual(this.badgeText, unifiedSubtitleEntry.badgeText) && this.isSelected == unifiedSubtitleEntry.isSelected && Intrinsics.areEqual(this.onClick, unifiedSubtitleEntry.onClick);
        }

        public int hashCode() {
            int iHashCode = ((this.title.hashCode() * 31) + this.supportingText.hashCode()) * 31;
            String str = this.badgeText;
            return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + Boolean.hashCode(this.isSelected)) * 31) + this.onClick.hashCode();
        }

        public String toString() {
            return "UnifiedSubtitleEntry(title=" + this.title + ", supportingText=" + this.supportingText + ", badgeText=" + this.badgeText + ", isSelected=" + this.isSelected + ", onClick=" + this.onClick + ")";
        }

        public UnifiedSubtitleEntry(String title, String supportingText, String str, boolean z, Function0<Unit> onClick) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(supportingText, "supportingText");
            Intrinsics.checkNotNullParameter(onClick, "onClick");
            this.title = title;
            this.supportingText = supportingText;
            this.badgeText = str;
            this.isSelected = z;
            this.onClick = onClick;
        }

        public /* synthetic */ UnifiedSubtitleEntry(String str, String str2, String str3, boolean z, Function0 function0, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? null : str3, z, function0);
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSupportingText() {
            return this.supportingText;
        }

        public final String getBadgeText() {
            return this.badgeText;
        }

        public final boolean isSelected() {
            return this.isSelected;
        }

        public final Function0<Unit> getOnClick() {
            return this.onClick;
        }
    }

    static /* synthetic */ void showStructuredSubtitleDialog$default(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            mediaSubtitleMetadata = null;
        }
        subtitleManager.showStructuredSubtitleDialog(str, mediaSubtitleMetadata, function0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:141:0x044d  */
    public final void showStructuredSubtitleDialog(final String channelName, final MediaSubtitleMetadata metadata, final Function0<Unit> onSelectLocalSubtitle) {
        boolean z;
        boolean z2;
        final ListView listView;
        Object next;
        String title;
        String string;
        String string2;
        boolean z3;
        String strSubtitleUnknownLanguageLabel;
        ArrayList arrayList;
        String str;
        String strSubtitleUnknownLanguageLabel2;
        final SubtitleManager subtitleManager = this;
        Tracks currentTracks = subtitleManager.player.getCurrentTracks();
        Intrinsics.checkNotNullExpressionValue(currentTracks, "getCurrentTracks(...)");
        ImmutableList<Tracks.Group> groups = currentTracks.getGroups();
        Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
        ArrayList arrayList2 = new ArrayList();
        for (Tracks.Group group : groups) {
            Tracks.Group group2 = group;
            if (group2.getType() == 3 && group2.isSupported()) {
                arrayList2.add(group);
            }
        }
        ArrayList arrayList3 = arrayList2;
        if ((arrayList3 instanceof Collection) && arrayList3.isEmpty()) {
            z = false;
            break;
        }
        Iterator it = arrayList3.iterator();
        loop6: while (true) {
            if (!it.hasNext()) {
                z = false;
                break;
            }
            Tracks.Group group3 = (Tracks.Group) it.next();
            Iterable iterableUntil = RangesKt.until(0, group3.getMediaTrackGroup().length);
            if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                Iterator it2 = iterableUntil.iterator();
                while (it2.hasNext()) {
                    if (group3.isTrackSelected(((IntIterator) it2).nextInt())) {
                        z = true;
                        break loop6;
                    }
                }
            }
        }
        boolean zIsSubtitleEnabledPreference$app_release = INSTANCE.isSubtitleEnabledPreference$app_release(subtitleManager.context);
        boolean zIsExternalSubtitleActive = subtitleManager.isExternalSubtitleActive();
        boolean z4 = zIsSubtitleEnabledPreference$app_release && (z || zIsExternalSubtitleActive);
        ArrayList arrayList4 = new ArrayList();
        if (subtitleManager.aiSubtitleEngine.isEligibleForCurrentPlayback()) {
            VodLookAheadSubtitleEngine.EngineStatus currentStatus = subtitleManager.aiSubtitleEngine.getCurrentStatus();
            final AiSubtitleSettingsManager.Provider provider = AiSubtitleSettingsManager.INSTANCE.getProvider(subtitleManager.context);
            final AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(subtitleManager.context));
            final AiSubtitleSettingsManager.DisplayMode displayMode = AiSubtitleSettingsManager.INSTANCE.getDisplayMode(subtitleManager.context);
            ArrayList arrayList5 = arrayList4;
            arrayList5.add(new SubtitleOptionItem("🤖 YAPAY ZEKA (AI) SESLİ ALTYAZI & ÇEVİRİ", SubtitleOptionKind.HEADER, null, null, false, null, 60, null));
            if (currentStatus.isActive()) {
                arrayList5.add(new SubtitleOptionItem("⏹️ AI Sesli Altyazıyı Durdur", SubtitleOptionKind.TRACK, currentStatus.getSummaryText(), "AI AKTİF", true, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda34
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return SubtitleManager.showStructuredSubtitleDialog$lambda$2(this.f$0);
                    }
                }));
                z2 = true;
            } else {
                z2 = true;
                arrayList5.add(new SubtitleOptionItem("▶️ Sesi Dinleyip Otomatik Altyazı Üret", SubtitleOptionKind.ACTION, languageOptionFindTargetLanguageOption.getFlag() + " " + languageOptionFindTargetLanguageOption.getNativeName() + " • " + displayMode.getShortBadge() + " • " + provider.getTitle(), provider.getBadge(), false, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda38
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return SubtitleManager.showStructuredSubtitleDialog$lambda$3(provider, subtitleManager, channelName, metadata, onSelectLocalSubtitle, languageOptionFindTargetLanguageOption, displayMode);
                    }
                }));
            }
            subtitleManager = this;
            int i = 16;
            DefaultConstructorMarker defaultConstructorMarker = null;
            boolean z5 = false;
            arrayList5.add(new SubtitleOptionItem("🌍 Çift Dil Görünümü: " + displayMode.getShortBadge(), SubtitleOptionKind.ACTION, displayMode.getTitle(), "DEĞİŞTİR", z5, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda39
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return SubtitleManager.showStructuredSubtitleDialog$lambda$4(displayMode, subtitleManager, channelName, metadata, onSelectLocalSubtitle);
                }
            }, i, defaultConstructorMarker));
            arrayList5.add(new SubtitleOptionItem("⚙️ AI Çeviri Dili, Motor & API Ayarları", SubtitleOptionKind.ACTION, "Hedef: " + languageOptionFindTargetLanguageOption.getFlag() + " " + languageOptionFindTargetLanguageOption.getNativeName() + " • Ücretsiz AI / Gemini / Groq", "STÜDYO", z5, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda40
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return SubtitleManager.showStructuredSubtitleDialog$lambda$5(this.f$0, channelName, metadata, onSelectLocalSubtitle);
                }
            }, i, defaultConstructorMarker));
        } else {
            z2 = true;
        }
        ArrayList arrayList6 = arrayList4;
        String string3 = subtitleManager.context.getString(R.string.subtitle_section_existing);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        arrayList6.add(new SubtitleOptionItem(string3, SubtitleOptionKind.HEADER, null, null, false, null, 60, null));
        String string4 = subtitleManager.context.getString(R.string.common_off);
        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
        arrayList6.add(new SubtitleOptionItem(string4, SubtitleOptionKind.TRACK, subtitleManager.context.getString(R.string.subtitle_track_off_desc), !z4 ? subtitleManager.context.getString(R.string.subtitle_badge_current) : null, !z4, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda41
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return SubtitleManager.showStructuredSubtitleDialog$lambda$6(this.f$0);
            }
        }));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        final LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        Iterator it3 = arrayList3.iterator();
        int i2 = 0;
        while (true) {
            Iterator it4 = it3;
            if (!it3.hasNext()) {
                break;
            }
            Object next2 = it4.next();
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final Tracks.Group group4 = (Tracks.Group) next2;
            Format format = group4.getMediaTrackGroup().getFormat(0);
            boolean z6 = zIsExternalSubtitleActive;
            Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
            boolean z7 = (!group4.isTrackSelected(0) || z6) ? false : z2;
            String str2 = format.language;
            String string5 = str2 != null ? StringsKt.trim((CharSequence) str2).toString() : null;
            if (string5 == null) {
                string5 = "";
            }
            String str3 = format.label;
            String string6 = str3 != null ? StringsKt.trim((CharSequence) str3).toString() : null;
            String str4 = string6 != null ? string6 : "";
            String strNormalizeSubtitleLanguageCode = subtitleManager.normalizeSubtitleLanguageCode(string5);
            if (strNormalizeSubtitleLanguageCode == null) {
                String str5 = str4;
                str = "Türkçe";
                arrayList = arrayList4;
                boolean z8 = z2;
                if (StringsKt.contains(str5, "Türk", z8) || StringsKt.contains(str5, "turk", z8)) {
                    strNormalizeSubtitleLanguageCode = "tr";
                } else if (StringsKt.contains(str5, "English", z8) || StringsKt.contains(str5, "ingiliz", z8)) {
                    strNormalizeSubtitleLanguageCode = "en";
                } else if (subtitleManager.isUndeterminedLanguage(string5)) {
                    strNormalizeSubtitleLanguageCode = "und";
                } else {
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    strNormalizeSubtitleLanguageCode = string5.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(strNormalizeSubtitleLanguageCode, "toLowerCase(...)");
                }
            } else {
                arrayList = arrayList4;
                str = "Türkçe";
            }
            if (Intrinsics.areEqual(strNormalizeSubtitleLanguageCode, "tr")) {
                strSubtitleUnknownLanguageLabel2 = str;
            } else if (Intrinsics.areEqual(strNormalizeSubtitleLanguageCode, "en")) {
                strSubtitleUnknownLanguageLabel2 = "English";
            } else if (Intrinsics.areEqual(strNormalizeSubtitleLanguageCode, "und")) {
                strSubtitleUnknownLanguageLabel2 = (StringsKt.isBlank(str4) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(str4)) ? subtitleManager.subtitleUnknownLanguageLabel(i2) : str4;
            } else {
                strSubtitleUnknownLanguageLabel2 = subtitleManager.subtitleLanguageName(strNormalizeSubtitleLanguageCode);
            }
            String strSubtitleTrackLabel = subtitleManager.subtitleTrackLabel(format, i2);
            String string7 = subtitleManager.context.getString(z7 ? R.string.subtitle_track_embedded_active : R.string.subtitle_track_embedded_desc);
            Intrinsics.checkNotNull(string7);
            UnifiedSubtitleEntry unifiedSubtitleEntry = new UnifiedSubtitleEntry(strSubtitleTrackLabel, string7, z7 ? subtitleManager.context.getString(R.string.subtitle_badge_current) : null, z7, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda42
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return SubtitleManager.showStructuredSubtitleDialog$lambda$7$0(this.f$0, group4);
                }
            });
            Object obj = linkedHashMap.get(strNormalizeSubtitleLanguageCode);
            if (obj == null) {
                obj = (List) new ArrayList();
                linkedHashMap.put(strNormalizeSubtitleLanguageCode, obj);
            }
            ((List) obj).add(unifiedSubtitleEntry);
            linkedHashMap2.put(strNormalizeSubtitleLanguageCode, strSubtitleUnknownLanguageLabel2);
            it3 = it4;
            i2 = i3;
            zIsExternalSubtitleActive = z6;
            arrayList4 = arrayList;
            z2 = true;
        }
        boolean z9 = zIsExternalSubtitleActive;
        final ArrayList arrayList7 = arrayList4;
        List<IframeVideoExtractor.ExtractedSubtitle> list = subtitleManager.availableExternalSubtitles;
        ArrayList arrayList8 = new ArrayList();
        Iterator it5 = list.iterator();
        while (it5.hasNext()) {
            Object next3 = it5.next();
            String lowerCase = ((IframeVideoExtractor.ExtractedSubtitle) next3).getUrl().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            Iterator it6 = it5;
            if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                arrayList8.add(next3);
            }
            it5 = it6;
        }
        int i4 = 0;
        for (Object obj2 : arrayList8) {
            int i5 = i4 + 1;
            if (i4 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final IframeVideoExtractor.ExtractedSubtitle extractedSubtitle = (IframeVideoExtractor.ExtractedSubtitle) obj2;
            if (z9) {
                Uri uri = subtitleManager.currentSubtitleUri;
                if (Intrinsics.areEqual(uri != null ? uri.toString() : null, extractedSubtitle.getUrl()) || Intrinsics.areEqual(subtitleManager.currentSubtitleLanguageName, extractedSubtitle.getLabel())) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            } else {
                z3 = false;
            }
            String string8 = StringsKt.trim((CharSequence) extractedSubtitle.getLanguage()).toString();
            String string9 = StringsKt.trim((CharSequence) extractedSubtitle.getLabel()).toString();
            Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(extractedSubtitle.getUrl(), string9, string8);
            String strComponent1 = pairGuessSubtitleLanguage.component1();
            pairGuessSubtitleLanguage.component2();
            String strNormalizeSubtitleLanguageCode2 = subtitleManager.normalizeSubtitleLanguageCode(strComponent1);
            if (strNormalizeSubtitleLanguageCode2 != null) {
                strComponent1 = strNormalizeSubtitleLanguageCode2;
            } else if (StringsKt.isBlank(strComponent1) || Intrinsics.areEqual(strComponent1, "und")) {
                strComponent1 = "und";
            }
            if (Intrinsics.areEqual(strComponent1, "tr")) {
                strSubtitleUnknownLanguageLabel = "Türkçe";
            } else if (Intrinsics.areEqual(strComponent1, "en")) {
                strSubtitleUnknownLanguageLabel = "English";
            } else if (Intrinsics.areEqual(strComponent1, "und")) {
                strSubtitleUnknownLanguageLabel = (StringsKt.isBlank(string9) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string9)) ? subtitleManager.subtitleUnknownLanguageLabel(i4) : string9;
            } else {
                strSubtitleUnknownLanguageLabel = subtitleManager.subtitleLanguageName(strComponent1);
            }
            if (StringsKt.isBlank(string9) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string9)) {
                string9 = !Intrinsics.areEqual(strComponent1, "und") ? strSubtitleUnknownLanguageLabel + " #" + i5 : subtitleManager.subtitleUnknownLanguageLabel(i4);
            }
            String str6 = string9;
            String string10 = subtitleManager.context.getString(z3 ? R.string.subtitle_track_online_active : R.string.subtitle_track_online_desc);
            Intrinsics.checkNotNull(string10);
            UnifiedSubtitleEntry unifiedSubtitleEntry2 = new UnifiedSubtitleEntry(str6, string10, z3 ? subtitleManager.context.getString(R.string.subtitle_badge_current) : null, z3, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda43
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return SubtitleManager.showStructuredSubtitleDialog$lambda$9$0(this.f$0, extractedSubtitle);
                }
            });
            Object obj3 = linkedHashMap.get(strComponent1);
            if (obj3 == null) {
                obj3 = (List) new ArrayList();
                linkedHashMap.put(strComponent1, obj3);
            }
            ((List) obj3).add(unifiedSubtitleEntry2);
            linkedHashMap2.put(strComponent1, strSubtitleUnknownLanguageLabel);
            i4 = i5;
        }
        Set setEntrySet = linkedHashMap.entrySet();
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.SubtitleManager$showStructuredSubtitleDialog$$inlined$compareBy$1
            /* JADX WARN: Code duplicated, block: B:16:0x0053  */
            /* JADX WARN: Code duplicated, block: B:32:0x0087  */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                Integer num;
                Integer num2;
                String str7 = (String) ((Map.Entry) t).getKey();
                int iHashCode = str7.hashCode();
                if (iHashCode != 3241) {
                    if (iHashCode != 3710) {
                        if (iHashCode == 115947 && str7.equals("und")) {
                            num = (Comparable) 99;
                        } else {
                            num = (Comparable) 10;
                        }
                    } else if (str7.equals("tr")) {
                        num = (Comparable) 0;
                    } else {
                        num = (Comparable) 10;
                    }
                } else if (str7.equals("en")) {
                    num = (Comparable) 1;
                } else {
                    num = (Comparable) 10;
                }
                String str8 = (String) ((Map.Entry) t2).getKey();
                int iHashCode2 = str8.hashCode();
                if (iHashCode2 != 3241) {
                    if (iHashCode2 != 3710) {
                        if (iHashCode2 == 115947 && str8.equals("und")) {
                            num2 = (Comparable) 99;
                        } else {
                            num2 = (Comparable) 10;
                        }
                    } else if (str8.equals("tr")) {
                        num2 = (Comparable) 0;
                    } else {
                        num2 = (Comparable) 10;
                    }
                } else if (str8.equals("en")) {
                    num2 = (Comparable) 1;
                } else {
                    num2 = (Comparable) 10;
                }
                return ComparisonsKt.compareValues(num, num2);
            }
        };
        for (Map.Entry entry : CollectionsKt.sortedWith(setEntrySet, new Comparator() { // from class: com.gunes.tv.SubtitleManager$showStructuredSubtitleDialog$$inlined$thenBy$1
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                Map.Entry entry2 = (Map.Entry) t;
                String str7 = (String) linkedHashMap2.get(entry2.getKey());
                String str8 = str7 != null ? str7 : (Comparable) entry2.getKey();
                Map.Entry entry3 = (Map.Entry) t2;
                Object key = (String) linkedHashMap2.get(entry3.getKey());
                if (key == null) {
                    key = entry3.getKey();
                }
                return ComparisonsKt.compareValues(str8, (Comparable) key);
            }
        })) {
            String str7 = (String) entry.getKey();
            final List list2 = (List) entry.getValue();
            String str8 = (String) linkedHashMap2.get(str7);
            if (str8 != null) {
                str7 = str8;
            }
            Iterator it7 = list2.iterator();
            do {
                if (!it7.hasNext()) {
                    next = null;
                    break;
                }
                next = it7.next();
            } while (!((UnifiedSubtitleEntry) next).isSelected());
            UnifiedSubtitleEntry unifiedSubtitleEntry3 = (UnifiedSubtitleEntry) next;
            boolean z10 = unifiedSubtitleEntry3 != null;
            if (list2.size() == 1) {
                UnifiedSubtitleEntry unifiedSubtitleEntry4 = (UnifiedSubtitleEntry) list2.get(0);
                SubtitleOptionKind subtitleOptionKind = SubtitleOptionKind.TRACK;
                if (unifiedSubtitleEntry4.isSelected()) {
                    title = subtitleManager.context.getString(R.string.subtitle_track_selected_desc);
                } else {
                    title = unifiedSubtitleEntry4.getTitle();
                    if (Intrinsics.areEqual(title, str7)) {
                        title = null;
                    }
                    if (title == null) {
                        title = subtitleManager.context.getString(R.string.subtitle_track_available_desc);
                        Intrinsics.checkNotNullExpressionValue(title, "getString(...)");
                    }
                }
                arrayList6.add(new SubtitleOptionItem(str7, subtitleOptionKind, title, unifiedSubtitleEntry4.isSelected() ? subtitleManager.context.getString(R.string.subtitle_badge_current) : null, unifiedSubtitleEntry4.isSelected(), unifiedSubtitleEntry4.getOnClick()));
            } else {
                final String str9 = str7;
                String str10 = str9 + " (" + list2.size() + ")";
                if (z10) {
                    Context context = subtitleManager.context;
                    int i6 = R.string.subtitle_category_active_format;
                    String title2 = unifiedSubtitleEntry3 != null ? unifiedSubtitleEntry3.getTitle() : null;
                    if (title2 == null) {
                        title2 = "";
                    }
                    string = context.getString(i6, title2);
                } else {
                    string = subtitleManager.context.getString(R.string.subtitle_category_count_format, Integer.valueOf(list2.size()));
                }
                String str11 = string;
                Intrinsics.checkNotNull(str11);
                if (z10) {
                    string2 = subtitleManager.context.getString(R.string.subtitle_badge_current);
                } else {
                    string2 = list2.size() + " >";
                }
                String str12 = string2;
                Intrinsics.checkNotNull(str12);
                final SubtitleManager subtitleManager2 = subtitleManager;
                subtitleManager = subtitleManager2;
                arrayList6.add(new SubtitleOptionItem(str10, SubtitleOptionKind.TRACK, str11, str12, z10, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda45
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return SubtitleManager.showStructuredSubtitleDialog$lambda$12$2(this.f$0, str9, list2, channelName, metadata, onSelectLocalSubtitle);
                    }
                }));
            }
        }
        String string11 = subtitleManager.context.getString(R.string.subtitle_section_tools);
        Intrinsics.checkNotNullExpressionValue(string11, "getString(...)");
        arrayList6.add(new SubtitleOptionItem(string11, SubtitleOptionKind.HEADER, null, null, false, null, 60, null));
        String string12 = subtitleManager.context.getString(R.string.subtitle_action_open_local);
        Intrinsics.checkNotNullExpressionValue(string12, "getString(...)");
        arrayList6.add(new SubtitleOptionItem(string12, SubtitleOptionKind.ACTION, subtitleManager.context.getString(R.string.subtitle_action_open_local_desc), subtitleManager.context.getString(R.string.subtitle_action_badge_device), false, onSelectLocalSubtitle, 16, null));
        String string13 = subtitleManager.context.getString(R.string.subtitle_action_search_online);
        Intrinsics.checkNotNullExpressionValue(string13, "getString(...)");
        int i7 = 16;
        DefaultConstructorMarker defaultConstructorMarker2 = null;
        boolean z11 = false;
        arrayList6.add(new SubtitleOptionItem(string13, SubtitleOptionKind.ACTION, subtitleManager.context.getString(R.string.subtitle_action_search_online_desc), subtitleManager.context.getString(R.string.subtitle_action_badge_online), z11, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return SubtitleManager.showStructuredSubtitleDialog$lambda$13(this.f$0, channelName, metadata);
            }
        }, i7, defaultConstructorMarker2));
        String string14 = subtitleManager.context.getString(R.string.subtitle_action_settings);
        Intrinsics.checkNotNullExpressionValue(string14, "getString(...)");
        arrayList6.add(new SubtitleOptionItem(string14, SubtitleOptionKind.ACTION, subtitleManager.context.getString(R.string.subtitle_action_settings_desc), subtitleManager.context.getString(R.string.subtitle_action_badge_style), z11, new Function0() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda47
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return SubtitleManager.showStructuredSubtitleDialog$lambda$14(this.f$0);
            }
        }, i7, defaultConstructorMarker2));
        final SubtitleOptionAdapter subtitleOptionAdapter = new SubtitleOptionAdapter(subtitleManager, arrayList7);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(subtitleManager.context).setTitle(R.string.dialog_subtitle_selection_title).setAdapter(subtitleOptionAdapter, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda35
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i8) {
                SubtitleManager.showStructuredSubtitleDialog$lambda$15(arrayList7, dialogInterface, i8);
            }
        }).setNegativeButton(R.string.common_close, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda36
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i8) {
                dialogInterface.dismiss();
            }
        }).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        subtitleManager.styleAlertDialog(alertDialogCreate);
        ListView listView2 = alertDialogCreate.getListView();
        if (listView2 != null) {
            listView2.setSelector(new ColorDrawable(0));
            Unit unit = Unit.INSTANCE;
        }
        if (VpnHelperKt.isTvDevice(subtitleManager.context) && (listView = alertDialogCreate.getListView()) != null) {
            listView.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.gunes.tv.SubtitleManager$showStructuredSubtitleDialog$11$1
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                    subtitleOptionAdapter.setSelectedPosition(position);
                    subtitleOptionAdapter.notifyDataSetChanged();
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> parent) {
                    subtitleOptionAdapter.setSelectedPosition(-1);
                    subtitleOptionAdapter.notifyDataSetChanged();
                }
            });
            listView.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda37
                @Override // java.lang.Runnable
                public final void run() {
                    SubtitleManager.showStructuredSubtitleDialog$lambda$17$0(arrayList7, subtitleOptionAdapter, listView);
                }
            });
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 10, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$2(SubtitleManager subtitleManager) {
        subtitleManager.disableSubtitles();
        Toast.makeText(subtitleManager.context, "⏹️ AI Sesli Altyazı durduruldu", 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$3(AiSubtitleSettingsManager.Provider provider, SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0, AiSubtitleSettingsManager.LanguageOption languageOption, AiSubtitleSettingsManager.DisplayMode displayMode) {
        String groqApiKey;
        String geminiApiKey;
        if ((provider == AiSubtitleSettingsManager.Provider.GEMINI_API && ((geminiApiKey = AiSubtitleSettingsManager.INSTANCE.getGeminiApiKey(subtitleManager.context)) == null || StringsKt.isBlank(geminiApiKey))) || (provider == AiSubtitleSettingsManager.Provider.GROQ_WHISPER && ((groqApiKey = AiSubtitleSettingsManager.INSTANCE.getGroqApiKey(subtitleManager.context)) == null || StringsKt.isBlank(groqApiKey)))) {
            if (mediaSubtitleMetadata == null) {
                mediaSubtitleMetadata = subtitleManager.currentMediaMetadata;
            }
            subtitleManager.showAiSubtitleStudioDialog(str, mediaSubtitleMetadata, function0);
        } else if (subtitleManager.aiSubtitleEngine.start()) {
            Toast.makeText(subtitleManager.context, "🤖 AI Sesli Altyazı başlatıldı (" + languageOption.getFlag() + " " + languageOption.getNativeName() + " • " + displayMode.getShortBadge() + ")", 0).show();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$4(AiSubtitleSettingsManager.DisplayMode displayMode, SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0) {
        AiSubtitleSettingsManager.DisplayMode displayMode2;
        int i = WhenMappings.$EnumSwitchMapping$1[displayMode.ordinal()];
        if (i == 1) {
            displayMode2 = AiSubtitleSettingsManager.DisplayMode.TRANSLATED_ONLY;
        } else if (i == 2) {
            displayMode2 = AiSubtitleSettingsManager.DisplayMode.ORIGINAL_ONLY;
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            displayMode2 = AiSubtitleSettingsManager.DisplayMode.DUAL_ORIG_TOP;
        }
        AiSubtitleSettingsManager.INSTANCE.setDisplayMode(subtitleManager.context, displayMode2);
        subtitleManager.aiSubtitleEngine.refreshDisplayModeImmediately();
        Toast.makeText(subtitleManager.context, "🌍 " + displayMode2.getTitle(), 0).show();
        if (mediaSubtitleMetadata == null) {
            mediaSubtitleMetadata = subtitleManager.currentMediaMetadata;
        }
        subtitleManager.showStructuredSubtitleDialog(str, mediaSubtitleMetadata, function0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$5(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0) {
        if (mediaSubtitleMetadata == null) {
            mediaSubtitleMetadata = subtitleManager.currentMediaMetadata;
        }
        subtitleManager.showAiSubtitleStudioDialog(str, mediaSubtitleMetadata, function0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$6(SubtitleManager subtitleManager) {
        subtitleManager.disableSubtitles();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$7$0(SubtitleManager subtitleManager, Tracks.Group group) {
        TrackGroup mediaTrackGroup = group.getMediaTrackGroup();
        Intrinsics.checkNotNullExpressionValue(mediaTrackGroup, "getMediaTrackGroup(...)");
        enableSubtitle$default(subtitleManager, mediaTrackGroup, 0, 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$9$0(SubtitleManager subtitleManager, IframeVideoExtractor.ExtractedSubtitle extractedSubtitle) {
        downloadAndApplyExternalSubtitle$default(subtitleManager, extractedSubtitle, false, null, null, 14, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$12$2(SubtitleManager subtitleManager, String str, List list, String str2, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0) {
        if (mediaSubtitleMetadata == null) {
            mediaSubtitleMetadata = subtitleManager.currentMediaMetadata;
        }
        subtitleManager.showLanguageSubtitlesSubDialog(str, list, str2, mediaSubtitleMetadata, function0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$13(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata) {
        if (mediaSubtitleMetadata == null) {
            mediaSubtitleMetadata = subtitleManager.currentMediaMetadata;
        }
        subtitleManager.showOnlineSubtitleSearchDialog(str, mediaSubtitleMetadata);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStructuredSubtitleDialog$lambda$14(SubtitleManager subtitleManager) {
        subtitleManager.showSubtitleSettingsDialog();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStructuredSubtitleDialog$lambda$15(List list, DialogInterface dialogInterface, int i) {
        Function0<Unit> onClick;
        SubtitleOptionItem subtitleOptionItem = (SubtitleOptionItem) CollectionsKt.getOrNull(list, i);
        if (subtitleOptionItem == null || (onClick = subtitleOptionItem.getOnClick()) == null) {
            return;
        }
        onClick.invoke();
    }

    static /* synthetic */ void showLanguageSubtitlesSubDialog$default(SubtitleManager subtitleManager, String str, List list, String str2, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        if ((i & 8) != 0) {
            mediaSubtitleMetadata = null;
        }
        subtitleManager.showLanguageSubtitlesSubDialog(str, list, str2, mediaSubtitleMetadata, function0);
    }

    private final void showLanguageSubtitlesSubDialog(String languageDisplayName, List<UnifiedSubtitleEntry> entries, final String channelName, final MediaSubtitleMetadata metadata, final Function0<Unit> onSelectLocalSubtitle) {
        final ListView listView;
        final ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = arrayList;
        String string = this.context.getString(R.string.subtitle_subdialog_header_format, languageDisplayName, Integer.valueOf(entries.size()));
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        arrayList2.add(new SubtitleOptionItem(string, SubtitleOptionKind.HEADER, null, null, false, null, 60, null));
        for (UnifiedSubtitleEntry unifiedSubtitleEntry : entries) {
            arrayList2.add(new SubtitleOptionItem(unifiedSubtitleEntry.getTitle(), SubtitleOptionKind.TRACK, unifiedSubtitleEntry.getSupportingText(), unifiedSubtitleEntry.getBadgeText(), unifiedSubtitleEntry.isSelected(), unifiedSubtitleEntry.getOnClick()));
        }
        final SubtitleOptionAdapter subtitleOptionAdapter = new SubtitleOptionAdapter(this, arrayList);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(this.context.getString(R.string.subtitle_subdialog_title_format, languageDisplayName)).setAdapter(subtitleOptionAdapter, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda49
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SubtitleManager.showLanguageSubtitlesSubDialog$lambda$1(arrayList, dialogInterface, i);
            }
        }).setPositiveButton(this.context.getString(R.string.subtitle_btn_back), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda50
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.showStructuredSubtitleDialog(channelName, metadata, onSelectLocalSubtitle);
            }
        }).setNegativeButton(R.string.common_close, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda51
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        }).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        ListView listView2 = alertDialogCreate.getListView();
        if (listView2 != null) {
            listView2.setSelector(new ColorDrawable(0));
        }
        if (VpnHelperKt.isTvDevice(this.context) && (listView = alertDialogCreate.getListView()) != null) {
            listView.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.gunes.tv.SubtitleManager$showLanguageSubtitlesSubDialog$2$1
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                    subtitleOptionAdapter.setSelectedPosition(position);
                    subtitleOptionAdapter.notifyDataSetChanged();
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> parent) {
                    subtitleOptionAdapter.setSelectedPosition(-1);
                    subtitleOptionAdapter.notifyDataSetChanged();
                }
            });
            listView.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda52
                @Override // java.lang.Runnable
                public final void run() {
                    SubtitleManager.showLanguageSubtitlesSubDialog$lambda$4$0(arrayList, subtitleOptionAdapter, listView);
                }
            });
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 8, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLanguageSubtitlesSubDialog$lambda$1(List list, DialogInterface dialogInterface, int i) {
        Function0<Unit> onClick;
        SubtitleOptionItem subtitleOptionItem = (SubtitleOptionItem) CollectionsKt.getOrNull(list, i);
        if (subtitleOptionItem == null || (onClick = subtitleOptionItem.getOnClick()) == null) {
            return;
        }
        onClick.invoke();
    }

    static /* synthetic */ void showCustomSubtitleDialogLegacy$default(SubtitleManager subtitleManager, String str, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        subtitleManager.showCustomSubtitleDialogLegacy(str, function0);
    }

    private final void showCustomSubtitleDialogLegacy(final String channelName, final Function0<Unit> onSelectLocalSubtitle) {
        Tracks currentTracks = this.player.getCurrentTracks();
        Intrinsics.checkNotNullExpressionValue(currentTracks, "getCurrentTracks(...)");
        ImmutableList<Tracks.Group> groups = currentTracks.getGroups();
        Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
        ArrayList arrayList = new ArrayList();
        for (Tracks.Group group : groups) {
            Tracks.Group group2 = group;
            if (group2.getType() == 3 && group2.isSupported()) {
                arrayList.add(group);
            }
        }
        final ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList();
        String string = this.context.getString(R.string.common_off);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        arrayList3.add(string);
        int i = 0;
        for (Object obj : arrayList2) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Format format = ((Tracks.Group) obj).getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
            arrayList3.add(subtitleTrackLabel(format, i));
            i = i2;
        }
        final int size = arrayList3.size();
        String string2 = this.context.getString(R.string.subtitle_action_open_local);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        arrayList3.add(string2);
        final int size2 = arrayList3.size();
        String string3 = this.context.getString(R.string.subtitle_action_search_online);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        arrayList3.add(string3);
        final int size3 = arrayList3.size();
        String string4 = this.context.getString(R.string.subtitle_action_settings);
        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
        arrayList3.add(string4);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(R.string.dialog_subtitle_selection_title).setItems((CharSequence[]) arrayList3.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda53
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                SubtitleManager.showCustomSubtitleDialogLegacy$lambda$2(arrayList2, this, size, onSelectLocalSubtitle, size2, channelName, size3, dialogInterface, i3);
            }
        }).setNegativeButton(R.string.common_close, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda54
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                dialogInterface.dismiss();
            }
        }).create();
        alertDialogCreate.show();
        Button button = alertDialogCreate.getButton(-2);
        if (button != null) {
            button.setTextColor(getAccentColor());
        }
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 10, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCustomSubtitleDialogLegacy$lambda$2(List list, SubtitleManager subtitleManager, int i, Function0 function0, int i2, String str, int i3, DialogInterface dialogInterface, int i4) {
        int size = list.size();
        if (i4 == 0) {
            subtitleManager.disableSubtitles();
            return;
        }
        if (i4 <= size) {
            TrackGroup mediaTrackGroup = ((Tracks.Group) list.get(i4 - 1)).getMediaTrackGroup();
            Intrinsics.checkNotNullExpressionValue(mediaTrackGroup, "getMediaTrackGroup(...)");
            enableSubtitle$default(subtitleManager, mediaTrackGroup, 0, 2, null);
        } else if (i4 == i) {
            function0.invoke();
        } else if (i4 == i2) {
            subtitleManager.showOnlineSubtitleSearchDialog(str, subtitleManager.currentMediaMetadata);
        } else if (i4 == i3) {
            subtitleManager.showSubtitleSettingsDialog();
        }
    }

    public final void applySubtitleSettings() {
        float f;
        SharedPreferences sharedPreferences = this.context.getSharedPreferences(PREF_SUBTITLE, 0);
        SubtitleView subtitleView = this.playerView.getSubtitleView();
        if (subtitleView == null) {
            return;
        }
        subtitleView.setStyle(new CaptionStyleCompat(sharedPreferences.getInt(KEY_SUB_COLOR, AppColors.INSTANCE.text(this.context)), sharedPreferences.getInt(KEY_SUB_BG_COLOR, 0), 0, 1, -16777216, null));
        subtitleView.setFixedTextSize(2, sharedPreferences.getFloat(KEY_SUB_SIZE, 20.0f));
        int i = sharedPreferences.getInt(KEY_SUB_VERTICAL_POS, 1);
        if (i != 0) {
            f = 0.08f;
            if (i != 1) {
                if (i == 2) {
                    f = 0.2f;
                } else if (i == 3) {
                    f = 0.5f;
                } else if (i == 4) {
                    f = 0.85f;
                }
            }
        } else {
            f = 0.02f;
        }
        subtitleView.setBottomPaddingFraction(f);
        applySubtitleCueOverrides();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handlePlayerCues(List<Cue> cues) {
        this.lastPlayerCues = cues;
        applySubtitleCueOverrides();
    }

    private final void applySubtitleCueOverrides() {
        SubtitleView subtitleView = this.playerView.getSubtitleView();
        if (subtitleView == null) {
            return;
        }
        if (!INSTANCE.isSubtitleEnabledPreference$app_release(this.context)) {
            subtitleView.setCues(CollectionsKt.emptyList());
            return;
        }
        List<Cue> list = this.lastPlayerCues;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(applyVerticalPositionOverride((Cue) it.next()));
        }
        subtitleView.setCues(arrayList);
    }

    private final Cue applyVerticalPositionOverride(Cue cue) {
        SubtitleLineOverride subtitleLineOverrideSubtitleLineOverrideForPosition = subtitleLineOverrideForPosition(this.subtitlePrefs.getInt(KEY_SUB_VERTICAL_POS, 1));
        if (subtitleLineOverrideSubtitleLineOverrideForPosition == null) {
            return cue;
        }
        Cue cueBuild = cue.buildUpon().setLine(subtitleLineOverrideSubtitleLineOverrideForPosition.getLineFraction(), 0).setLineAnchor(subtitleLineOverrideSubtitleLineOverrideForPosition.getLineAnchor()).build();
        Intrinsics.checkNotNullExpressionValue(cueBuild, "build(...)");
        return cueBuild;
    }

    private final SubtitleLineOverride subtitleLineOverrideForPosition(int positionIndex) {
        if (positionIndex == 0) {
            return new SubtitleLineOverride(0.96f, 2);
        }
        if (positionIndex == 1) {
            return null;
        }
        if (positionIndex == 2) {
            return new SubtitleLineOverride(0.8f, 2);
        }
        if (positionIndex == 3) {
            return new SubtitleLineOverride(0.5f, 1);
        }
        if (positionIndex != 4) {
            return null;
        }
        return new SubtitleLineOverride(0.08f, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int dp(int value) {
        return (int) (value * this.context.getResources().getDisplayMetrics().density);
    }

    static /* synthetic */ GradientDrawable buildFieldBackground$default(SubtitleManager subtitleManager, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        return subtitleManager.buildFieldBackground(z);
    }

    private final GradientDrawable buildFieldBackground(boolean focused) {
        int alphaComponent;
        if (focused) {
            alphaComponent = getFocusAccentLight();
        } else {
            alphaComponent = ColorUtils.setAlphaComponent(AppColors.INSTANCE.textMuted(this.context), 180);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(10));
        gradientDrawable.setColor(AppColors.INSTANCE.surfaceAlt(this.context));
        gradientDrawable.setStroke(dp(1), alphaComponent);
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int readableTextColor(int backgroundColor) {
        if (Color.alpha(backgroundColor) < 255) {
            backgroundColor = ColorUtils.compositeColors(backgroundColor, AppColors.INSTANCE.surface(this.context));
        }
        int iText = AppColors.INSTANCE.text(this.context);
        if (ColorUtils.calculateContrast(iText, backgroundColor) >= 4.5d) {
            return iText;
        }
        return ColorUtils.calculateContrast(-1, backgroundColor) >= ColorUtils.calculateContrast(-16777216, backgroundColor) ? -1 : -16777216;
    }

    private final int readableMutedTextColor(int backgroundColor) {
        return ColorUtils.setAlphaComponent(readableTextColor(backgroundColor), 200);
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [com.gunes.tv.SubtitleManager$createSpinnerAdapter$1] */
    private final ArrayAdapter<String> createSpinnerAdapter(List<String> items) {
        int iSurfaceAlt = AppColors.INSTANCE.surfaceAlt(this.context);
        int iSurface = AppColors.INSTANCE.surface(this.context);
        final int i = readableTextColor(iSurfaceAlt);
        final int i2 = readableTextColor(iSurface);
        ?? r2 = new ArrayAdapter<String>(items, this.context) { // from class: com.gunes.tv.SubtitleManager.createSpinnerAdapter.1
            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public View getView(int position, View convertView, ViewGroup parent) {
                Intrinsics.checkNotNullParameter(parent, "parent");
                View view = super.getView(position, convertView, parent);
                Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.TextView");
                TextView textView = (TextView) view;
                int i3 = i;
                SubtitleManager subtitleManager = this;
                textView.setTextColor(i3);
                textView.setBackgroundColor(0);
                textView.setPadding(subtitleManager.dp(4), subtitleManager.dp(8), subtitleManager.dp(4), subtitleManager.dp(8));
                return textView;
            }

            @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
            public View getDropDownView(int position, View convertView, ViewGroup parent) {
                Intrinsics.checkNotNullParameter(parent, "parent");
                ListView listView = parent instanceof ListView ? (ListView) parent : null;
                if (listView != null) {
                    listView.setSelector(this.buildSpinnerDropdownItemBackground());
                    listView.setItemsCanFocus(false);
                }
                View dropDownView = super.getDropDownView(position, convertView, parent);
                Intrinsics.checkNotNull(dropDownView, "null cannot be cast to non-null type android.widget.TextView");
                TextView textView = (TextView) dropDownView;
                int i3 = i2;
                SubtitleManager subtitleManager = this;
                textView.setTextColor(i3);
                textView.setBackgroundColor(0);
                textView.setPadding(subtitleManager.dp(16), subtitleManager.dp(12), subtitleManager.dp(16), subtitleManager.dp(12));
                textView.setFocusable(false);
                textView.setClickable(false);
                return textView;
            }
        };
        r2.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        return (ArrayAdapter) r2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final StateListDrawable buildSpinnerDropdownItemBackground() {
        int iSurface = AppColors.INSTANCE.surface(this.context);
        int alphaComponent = ColorUtils.setAlphaComponent(AppColors.INSTANCE.border(this.context), 180);
        int iBlendARGB = ColorUtils.blendARGB(AppColors.INSTANCE.surfaceOverlay(this.context), getAccentColor(), 0.22f);
        int focusAccentLight = getFocusAccentLight();
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, buildSpinnerDropdownItemBackground$item(this, iBlendARGB, focusAccentLight));
        stateListDrawable.addState(new int[]{android.R.attr.state_selected}, buildSpinnerDropdownItemBackground$item(this, iBlendARGB, focusAccentLight));
        stateListDrawable.addState(new int[]{android.R.attr.state_activated}, buildSpinnerDropdownItemBackground$item(this, iBlendARGB, focusAccentLight));
        stateListDrawable.addState(new int[]{android.R.attr.state_focused}, buildSpinnerDropdownItemBackground$item(this, iBlendARGB, focusAccentLight));
        stateListDrawable.addState(new int[0], buildSpinnerDropdownItemBackground$item(this, iSurface, alphaComponent));
        return stateListDrawable;
    }

    private static final GradientDrawable buildSpinnerDropdownItemBackground$item(SubtitleManager subtitleManager, int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(subtitleManager.dp(14));
        gradientDrawable.setColor(i);
        gradientDrawable.setStroke(subtitleManager.dp(2), i2);
        return gradientDrawable;
    }

    private final void styleSpinner(Spinner spinner) {
        spinner.setBackground(buildFieldBackground$default(this, false, 1, null));
        spinner.setPadding(dp(12), dp(8), dp(12), dp(8));
        spinner.setPopupBackgroundDrawable(new ColorDrawable(AppColors.INSTANCE.surface(this.context)));
        boolean zIsTvDevice = VpnHelperKt.isTvDevice(this.context);
        spinner.setFocusable(true);
        spinner.setFocusableInTouchMode(zIsTvDevice);
        spinner.setScaleX(1.0f);
        spinner.setScaleY(1.0f);
        spinner.setTranslationZ(0.0f);
        spinner.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda32
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                SubtitleManager.styleSpinner$lambda$0(this.f$0, view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void styleSpinner$lambda$0(SubtitleManager subtitleManager, View view, boolean z) {
        view.setBackground(subtitleManager.buildFieldBackground(z));
        view.animate().scaleX(z ? 1.03f : 1.0f).scaleY(z ? 1.03f : 1.0f).translationZ(z ? subtitleManager.dp(10) : 0.0f).setDuration(120L).start();
    }

    static /* synthetic */ void styleEditTextField$default(SubtitleManager subtitleManager, EditText editText, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        subtitleManager.styleEditTextField(editText, z);
    }

    private final void styleEditTextField(EditText editText, final boolean hideKeyboardOnBlur) {
        int iSurfaceAlt = AppColors.INSTANCE.surfaceAlt(this.context);
        editText.setTextColor(readableTextColor(iSurfaceAlt));
        editText.setHintTextColor(readableMutedTextColor(iSurfaceAlt));
        editText.setBackground(buildFieldBackground$default(this, false, 1, null));
        editText.setPadding(dp(14), dp(12), dp(14), dp(12));
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda63
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                SubtitleManager.styleEditTextField$lambda$0(this.f$0, hideKeyboardOnBlur, view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void styleEditTextField$lambda$0(SubtitleManager subtitleManager, boolean z, View view, boolean z2) {
        view.setBackground(subtitleManager.buildFieldBackground(z2));
        if (z2 || !z) {
            return;
        }
        Object systemService = subtitleManager.context.getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    static /* synthetic */ GradientDrawable buildActionButtonBackground$default(SubtitleManager subtitleManager, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z2 = false;
        }
        return subtitleManager.buildActionButtonBackground(z, z2);
    }

    private final GradientDrawable buildActionButtonBackground(boolean primary, boolean focused) {
        int iResolveActionButtonFillColor = resolveActionButtonFillColor(primary, focused);
        int iResolveActionButtonStrokeColor = resolveActionButtonStrokeColor(primary, focused);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(12));
        gradientDrawable.setColor(iResolveActionButtonFillColor);
        gradientDrawable.setStroke(dp(focused ? 2 : 1), iResolveActionButtonStrokeColor);
        return gradientDrawable;
    }

    static /* synthetic */ void styleActionButton$default(SubtitleManager subtitleManager, Button button, boolean z, boolean z2, int i, Object obj) {
        if ((i & 4) != 0) {
            z2 = false;
        }
        subtitleManager.styleActionButton(button, z, z2);
    }

    private final void styleActionButton(Button button, final boolean primary, boolean compact) {
        int iDp = compact ? dp(8) : dp(10);
        final float f = compact ? 1.1f : 1.06f;
        final float fDp = dp(compact ? 10 : 6);
        boolean zIsTvDevice = VpnHelperKt.isTvDevice(this.context);
        button.setAllCaps(false);
        button.setFocusable(true);
        button.setFocusableInTouchMode(zIsTvDevice);
        button.setPadding(dp(16), iDp, dp(16), iDp);
        button.setMinHeight(dp(compact ? 40 : 44));
        button.setMinimumHeight(button.getMinHeight());
        button.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda56
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                SubtitleManager.styleActionButton$lambda$0(this.f$0, primary, f, fDp, view, z);
            }
        });
        button.setBackground(buildActionButtonBackground$default(this, primary, false, 2, null));
        button.setTextColor(readableTextColor(resolveActionButtonFillColor(primary, false)));
        button.setScaleX(1.0f);
        button.setScaleY(1.0f);
        button.setTranslationZ(0.0f);
        button.setElevation(0.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void styleActionButton$lambda$0(SubtitleManager subtitleManager, boolean z, float f, float f2, View view, boolean z2) {
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.Button");
        Button button = (Button) view;
        button.setBackground(subtitleManager.buildActionButtonBackground(z, z2));
        button.setTextColor(subtitleManager.readableTextColor(subtitleManager.resolveActionButtonFillColor(z, z2)));
        ViewPropertyAnimator viewPropertyAnimatorScaleX = button.animate().scaleX(z2 ? f : 1.0f);
        if (!z2) {
            f = 1.0f;
        }
        viewPropertyAnimatorScaleX.scaleY(f).translationZ(z2 ? f2 : 0.0f).setDuration(140L).start();
        if (!z2) {
            f2 = 0.0f;
        }
        button.setElevation(f2);
    }

    private final int resolveActionButtonFillColor(boolean primary, boolean focused) {
        if (primary && focused) {
            return getFocusAccentLight();
        }
        if (primary) {
            return getAccentColor();
        }
        if (focused) {
            return ColorUtils.blendARGB(AppColors.INSTANCE.surfaceAlt(this.context), getAccentColor(), 0.18f);
        }
        return AppColors.INSTANCE.surfaceAlt(this.context);
    }

    private final int resolveActionButtonStrokeColor(boolean primary, boolean focused) {
        if (primary && focused) {
            return ColorUtils.setAlphaComponent(-1, 210);
        }
        if (primary) {
            return 0;
        }
        if (focused) {
            return getFocusAccentLight();
        }
        return ColorUtils.setAlphaComponent(AppColors.INSTANCE.textMuted(this.context), 180);
    }

    private final String subtitleLanguageName(String code) {
        String strValueOf;
        String strNormalizeSubtitleLanguageCode = normalizeSubtitleLanguageCode(code);
        if (strNormalizeSubtitleLanguageCode == null) {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String upperCase = code.toUpperCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            return upperCase;
        }
        Locale localeCurrentAppLocale = currentAppLocale();
        Locale localeForLanguageTag = Locale.forLanguageTag(strNormalizeSubtitleLanguageCode);
        String displayLanguage = localeForLanguageTag.getDisplayLanguage(localeCurrentAppLocale);
        if (StringsKt.isBlank(displayLanguage)) {
            displayLanguage = localeForLanguageTag.getDisplayLanguage(Locale.ENGLISH);
        }
        String upperCase2 = displayLanguage;
        if (StringsKt.isBlank(upperCase2)) {
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            upperCase2 = strNormalizeSubtitleLanguageCode.toUpperCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
        }
        String str = upperCase2;
        Intrinsics.checkNotNull(str);
        if (str.length() <= 0) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        char cCharAt = str.charAt(0);
        if (Character.isLowerCase(cCharAt)) {
            strValueOf = CharsKt.titlecase(cCharAt, localeCurrentAppLocale);
        } else {
            strValueOf = String.valueOf(cCharAt);
        }
        sb.append((Object) strValueOf);
        String strSubstring = str.substring(1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        sb.append(strSubstring);
        return sb.toString();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:121:0x0208 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:125:0x0211 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:129:0x021a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:133:0x0223 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:137:0x022c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:141:0x0235 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:145:0x023e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:149:0x0247 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:153:0x0250 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:160:0x0263 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:164:0x026b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:168:0x0273 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:172:0x027b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:176:0x0283 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:200:0x02bd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:201:0x02be A[RETURN] */
    /* JADX WARN: Code restructure failed: missing block: B:180:0x028d, code lost:
    
        return "el";
     */
    /* JADX WARN: Code restructure failed: missing block: B:184:0x0297, code lost:
    
        return "de";
     */
    /* JADX WARN: Code restructure failed: missing block: B:188:0x02a1, code lost:
    
        return com.google.mlkit.nl.translate.TranslateLanguage.CZECH;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x0140, code lost:
    
        if (r0.equals("gre") == false) goto L201;
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x014a, code lost:
    
        if (r0.equals("ger") == false) goto L201;
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x017c, code lost:
    
        if (r0.equals("ell") == false) goto L201;
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x0194, code lost:
    
        if (r0.equals("deu") == false) goto L201;
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x01a2, code lost:
    
        if (r0.equals("cze") == false) goto L201;
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:0x01b6, code lost:
    
        if (r0.equals("ces") == false) goto L201;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final java.lang.String normalizeSubtitleLanguageCode(java.lang.String r22) {
        /*
            Method dump skipped, instruction units count: 926
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.normalizeSubtitleLanguageCode(java.lang.String):java.lang.String");
    }

    private final Locale currentAppLocale() {
        Locale locale = this.context.getResources().getConfiguration().getLocales().get(0);
        if (locale == null) {
            locale = Locale.getDefault();
        }
        Intrinsics.checkNotNull(locale);
        return locale;
    }

    private final List<Tracks.Group> supportedTextGroups() {
        ImmutableList<Tracks.Group> groups = this.player.getCurrentTracks().getGroups();
        Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
        ArrayList arrayList = new ArrayList();
        for (Tracks.Group group : groups) {
            Tracks.Group group2 = group;
            if (group2.getType() == 3 && group2.isSupported()) {
                arrayList.add(group);
            }
        }
        return arrayList;
    }

    private final String subtitleTrackLabel(Format format, int index) {
        String str = format.label;
        if (str != null) {
            if (StringsKt.isBlank(str)) {
                str = null;
            }
            if (str != null) {
                return str;
            }
        }
        String str2 = format.language;
        String string = str2 != null ? StringsKt.trim((CharSequence) str2).toString() : null;
        if (string == null) {
            string = "";
        }
        if (!isUndeterminedLanguage(string)) {
            return subtitleLanguageName(string);
        }
        if (isEmbeddedCaptionMimeType(format.sampleMimeType)) {
            String string2 = this.context.getString(R.string.subtitle_track_embedded_cc_format, Integer.valueOf(index + 1));
            Intrinsics.checkNotNull(string2);
            return string2;
        }
        return subtitleUnknownLanguageLabel(index);
    }

    private final boolean isUndeterminedLanguage(String language) {
        if (language == null) {
            language = "";
        }
        String strNormalizeSubtitleLanguageCode = normalizeSubtitleLanguageCode(StringsKt.trim((CharSequence) language).toString());
        String str = strNormalizeSubtitleLanguageCode != null ? strNormalizeSubtitleLanguageCode : "";
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return StringsKt.isBlank(lowerCase) || Intrinsics.areEqual(lowerCase, "und") || Intrinsics.areEqual(lowerCase, "unk") || Intrinsics.areEqual(lowerCase, "mul") || Intrinsics.areEqual(lowerCase, "zxx");
    }

    private final boolean isEmbeddedCaptionMimeType(String mimeType) {
        String lowerCase;
        if (mimeType != null) {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            lowerCase = mimeType.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str = lowerCase;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "cea-608", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "cea608", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "cea-708", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "cea708", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "eia-608", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "closed-caption", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "closedcaption", false, 2, (Object) null);
    }

    private final int autoSelectionScore(Format format) {
        String lowerCase;
        String str = format.language;
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string == null) {
            string = "";
        }
        String str2 = format.label;
        String string2 = str2 != null ? StringsKt.trim((CharSequence) str2).toString() : null;
        if (string2 == null) {
            string2 = "";
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase2 = string2.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String globalSubtitleLanguageOrNull = MediaTrackMemoryManager.INSTANCE.getGlobalSubtitleLanguageOrNull(this.context);
        String strNormalizeLanguageCode = MediaTrackMemoryManager.INSTANCE.normalizeLanguageCode(string, string2);
        if (strNormalizeLanguageCode == null) {
            strNormalizeLanguageCode = normalizeSubtitleLanguageCode(string);
        }
        String language = currentAppLocale().getLanguage();
        Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
        String strNormalizeSubtitleLanguageCode = normalizeSubtitleLanguageCode(language);
        if (strNormalizeSubtitleLanguageCode == null) {
            strNormalizeSubtitleLanguageCode = "tr";
        }
        String str3 = format.sampleMimeType;
        if (str3 != null) {
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            lowerCase = str3.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        String str4 = lowerCase != null ? lowerCase : "";
        String str5 = string2;
        int i = !StringsKt.isBlank(str5) ? 40 : 0;
        if (strNormalizeLanguageCode != null && !Intrinsics.areEqual(strNormalizeLanguageCode, "und")) {
            int i2 = i + 30;
            if (globalSubtitleLanguageOrNull != null && Intrinsics.areEqual(strNormalizeLanguageCode, globalSubtitleLanguageOrNull)) {
                i2 = i + 130;
            }
            if (Intrinsics.areEqual(strNormalizeLanguageCode, strNormalizeSubtitleLanguageCode)) {
                i2 += 25;
            }
            i = i2;
            if (Intrinsics.areEqual(strNormalizeLanguageCode, "tr")) {
                i += 20;
            }
        }
        String str6 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str6, (CharSequence) "force", false, 2, (Object) null)) {
            i -= 30;
        }
        if ((format.selectionFlags & 1) != 0) {
            i += 15;
        }
        if (StringsKt.contains$default((CharSequence) str6, (CharSequence) "turk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "türk", false, 2, (Object) null)) {
            i += 20;
        }
        if (StringsKt.contains$default((CharSequence) str6, (CharSequence) "english", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "ingiliz", false, 2, (Object) null)) {
            i += 5;
        }
        String str7 = str4;
        if (StringsKt.contains$default((CharSequence) str7, (CharSequence) "vtt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str7, (CharSequence) "subrip", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str7, (CharSequence) "ssa", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str7, (CharSequence) "ttml", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str7, (CharSequence) "tx3g", false, 2, (Object) null)) {
            i += 20;
        }
        if (isEmbeddedCaptionMimeType(format.sampleMimeType)) {
            return i - ((StringsKt.isBlank(str5) && isUndeterminedLanguage(string)) ? 100 : 15);
        }
        return i;
    }

    private final Tracks.Group pickBestAutoTextGroup(List<Tracks.Group> textGroups) {
        Object next;
        List<Tracks.Group> list = textGroups;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (Tracks.Group group : list) {
            Format format = group.getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
            arrayList.add(TuplesKt.to(group, Integer.valueOf(autoSelectionScore(format))));
        }
        ArrayList arrayList2 = arrayList;
        int i = 0;
        for (Object obj : arrayList2) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Pair pair = (Pair) obj;
            Tracks.Group group2 = (Tracks.Group) pair.component1();
            int iIntValue = ((Number) pair.component2()).intValue();
            Format format2 = group2.getMediaTrackGroup().getFormat(0);
            Intrinsics.checkNotNullExpressionValue(format2, "getFormat(...)");
            Log.d(TAG, "Auto-seçim adayı " + i + ": label=" + format2.label + ", language=" + format2.language + ", mimeType=" + format2.sampleMimeType + ", score=" + iIntValue);
            i = i2;
        }
        Iterator it = arrayList2.iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                int iIntValue2 = ((Number) ((Pair) next).getSecond()).intValue();
                do {
                    Object next2 = it.next();
                    int iIntValue3 = ((Number) ((Pair) next2).getSecond()).intValue();
                    if (iIntValue2 < iIntValue3) {
                        next = next2;
                        iIntValue2 = iIntValue3;
                    }
                } while (it.hasNext());
            }
        } else {
            next = null;
        }
        Pair pair2 = (Pair) next;
        if (pair2 != null) {
            if (((Number) pair2.getSecond()).intValue() <= 0) {
                pair2 = null;
            }
            if (pair2 != null) {
                return (Tracks.Group) pair2.getFirst();
            }
        }
        return null;
    }

    private final String subtitleUnknownLanguageLabel(int index) {
        String string = this.context.getString(R.string.subtitle_unknown_language_format, Integer.valueOf(index + 1));
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return string;
    }

    private final String subtitleLanguageOptionLabel(String code) {
        String string = this.context.getString(R.string.subtitle_language_option_format, subtitleLanguageName(code), code);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return string;
    }

    static /* synthetic */ void styleDialogButtons$default(SubtitleManager subtitleManager, AlertDialog alertDialog, boolean z, boolean z2, boolean z3, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            z2 = false;
        }
        if ((i & 8) != 0) {
            z3 = false;
        }
        subtitleManager.styleDialogButtons(alertDialog, z, z2, z3);
    }

    private final void styleDialogButtons(AlertDialog dialog, boolean positivePrimary, boolean negativePrimary, boolean neutralPrimary) {
        Button button = dialog.getButton(-1);
        if (button != null) {
            styleActionButton(button, positivePrimary, true);
        }
        Button button2 = dialog.getButton(-2);
        if (button2 != null) {
            styleActionButton(button2, negativePrimary, true);
        }
        Button button3 = dialog.getButton(-3);
        if (button3 != null) {
            styleActionButton(button3, neutralPrimary, true);
        }
    }

    private final void styleAlertDialog(AlertDialog dialog) {
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(AppColors.INSTANCE.surface(this.context)));
        }
        ListView listView = dialog.getListView();
        if (listView != null) {
            AppColors appColors = AppColors.INSTANCE;
            Context context = listView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            listView.setBackgroundColor(appColors.surface(context));
            listView.setDivider(new ColorDrawable(0));
            listView.setDividerHeight(dp(6));
            listView.setPadding(dp(12), dp(8), dp(12), dp(8));
        }
    }

    private final GradientDrawable buildSectionCardBackground() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(16));
        gradientDrawable.setColor(AppColors.INSTANCE.surfaceAlt(this.context));
        gradientDrawable.setStroke(dp(1), ColorUtils.setAlphaComponent(AppColors.INSTANCE.border(this.context), 180));
        return gradientDrawable;
    }

    static /* synthetic */ LinearLayout createSectionCard$default(SubtitleManager subtitleManager, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 16;
        }
        return subtitleManager.createSectionCard(i);
    }

    private final LinearLayout createSectionCard(int topMarginDp) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(16), dp(14), dp(16), dp(14));
        linearLayout.setBackground(buildSectionCardBackground());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(topMarginDp);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    private final TextView createSectionLabel(String text) {
        TextView textView = new TextView(this.context);
        textView.setText(text);
        textView.setTextSize(13.0f);
        textView.setTypeface(null, 1);
        textView.setTextColor(getAccentColor());
        textView.setPadding(0, 0, 0, dp(12));
        textView.setLetterSpacing(0.04f);
        return textView;
    }

    private final TextView createFieldLabel(String text) {
        TextView textView = new TextView(this.context);
        textView.setText(text);
        textView.setTextSize(12.0f);
        textView.setTypeface(null, 1);
        AppColors appColors = AppColors.INSTANCE;
        Context context = textView.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        textView.setTextColor(appColors.textMuted(context));
        textView.setPadding(0, 0, 0, dp(8));
        return textView;
    }

    static /* synthetic */ GradientDrawable buildOptionRowBackground$default(SubtitleManager subtitleManager, SubtitleOptionKind subtitleOptionKind, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            z2 = false;
        }
        return subtitleManager.buildOptionRowBackground(subtitleOptionKind, z, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final GradientDrawable buildOptionRowBackground(SubtitleOptionKind kind, boolean focused, boolean selected) {
        int iSurfaceAlt;
        int alphaComponent;
        float f;
        int iDp;
        int i = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i == 1) {
            iSurfaceAlt = 0;
        } else if (i != 2) {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            if (focused) {
                iSurfaceAlt = ColorUtils.blendARGB(AppColors.INSTANCE.surfaceOverlay(this.context), getAccentColor(), 0.2f);
            } else {
                iSurfaceAlt = AppColors.INSTANCE.surfaceOverlay(this.context);
            }
        } else if (selected && focused) {
            iSurfaceAlt = ColorUtils.blendARGB(AppColors.INSTANCE.surfaceAlt(this.context), getAccentColor(), 0.28f);
        } else if (selected) {
            iSurfaceAlt = ColorUtils.blendARGB(AppColors.INSTANCE.surfaceAlt(this.context), getAccentColor(), 0.18f);
        } else if (focused) {
            iSurfaceAlt = AppColors.INSTANCE.surfaceOverlay(this.context);
        } else {
            iSurfaceAlt = AppColors.INSTANCE.surfaceAlt(this.context);
        }
        int i2 = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i2 == 1) {
            alphaComponent = 0;
        } else if (i2 != 2) {
            if (i2 != 3) {
                throw new NoWhenBranchMatchedException();
            }
            if (focused) {
                alphaComponent = getFocusAccentLight();
            } else {
                alphaComponent = ColorUtils.setAlphaComponent(getAccentColor(), 200);
            }
        } else if (focused) {
            alphaComponent = getFocusAccentLight();
        } else if (selected) {
            alphaComponent = ColorUtils.setAlphaComponent(getAccentColor(), 220);
        } else {
            alphaComponent = ColorUtils.setAlphaComponent(AppColors.INSTANCE.border(this.context), 180);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        int i3 = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i3 != 1) {
            if (i3 == 2) {
                iDp = dp(14);
            } else {
                if (i3 != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                iDp = dp(18);
            }
            f = iDp;
        } else {
            f = 0.0f;
        }
        gradientDrawable.setCornerRadius(f);
        gradientDrawable.setColor(iSurfaceAlt);
        if (alphaComponent != 0) {
            gradientDrawable.setStroke(dp(kind != SubtitleOptionKind.ACTION ? 1 : 2), alphaComponent);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int buildOptionRowTextColor(SubtitleOptionKind kind, boolean selected) {
        int i = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i == 1) {
            return AppColors.INSTANCE.textMuted(this.context);
        }
        if (i == 2) {
            AppColors appColors = AppColors.INSTANCE;
            return selected ? readableTextColor(ColorUtils.blendARGB(appColors.surfaceAlt(this.context), getAccentColor(), 0.18f)) : appColors.text(this.context);
        }
        if (i != 3) {
            throw new NoWhenBranchMatchedException();
        }
        return AppColors.INSTANCE.text(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int buildOptionSupportingTextColor(SubtitleOptionKind kind, boolean selected) {
        int i = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i == 1) {
            return AppColors.INSTANCE.textMuted(this.context);
        }
        if (i != 2) {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            return ColorUtils.setAlphaComponent(AppColors.INSTANCE.text(this.context), 190);
        }
        if (selected) {
            return ColorUtils.setAlphaComponent(buildOptionRowTextColor(kind, true), 210);
        }
        return AppColors.INSTANCE.textMuted(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:23:0x0065  */
    public final GradientDrawable buildOptionBadgeBackground(SubtitleOptionKind kind, boolean selected) {
        int accentColor;
        int alphaComponent;
        int i = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i == 1) {
            accentColor = 0;
        } else if (i == 2) {
            accentColor = selected ? getAccentColor() : AppColors.INSTANCE.surfaceOverlay(this.context);
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            accentColor = ColorUtils.setAlphaComponent(getAccentColor(), 38);
        }
        int i2 = WhenMappings.$EnumSwitchMapping$2[kind.ordinal()];
        if (i2 == 1) {
            alphaComponent = 0;
        } else if (i2 != 2) {
            if (i2 != 3) {
                throw new NoWhenBranchMatchedException();
            }
            alphaComponent = ColorUtils.setAlphaComponent(getAccentColor(), 200);
        } else if (selected) {
            alphaComponent = 0;
        } else {
            alphaComponent = ColorUtils.setAlphaComponent(AppColors.INSTANCE.border(this.context), 180);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(999));
        gradientDrawable.setColor(accentColor);
        if (alphaComponent != 0) {
            gradientDrawable.setStroke(dp(1), alphaComponent);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0082\u0004\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0015\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004¢\u0006\u0004\b\u0005\u0010\u0006J\b\u0010\r\u001a\u00020\u000eH\u0016J\u0010\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\bH\u0016J\"\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\b2\b\u0010\u0013\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0014\u001a\u00020\u0015H\u0016R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\f¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;", "Landroid/widget/ArrayAdapter;", "Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;", FirebaseAnalytics.Param.ITEMS, "", "<init>", "(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V", "selectedPosition", "", "getSelectedPosition", "()I", "setSelectedPosition", "(I)V", "areAllItemsEnabled", "", "isEnabled", "position", "getView", "Landroid/view/View;", "convertView", "parent", "Landroid/view/ViewGroup;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class SubtitleOptionAdapter extends ArrayAdapter<SubtitleOptionItem> {
        private final List<SubtitleOptionItem> items;
        private int selectedPosition;
        final /* synthetic */ SubtitleManager this$0;

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public boolean areAllItemsEnabled() {
            return false;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SubtitleOptionAdapter(SubtitleManager subtitleManager, List<SubtitleOptionItem> items) {
            super(subtitleManager.context, android.R.layout.simple_list_item_1, items);
            Intrinsics.checkNotNullParameter(items, "items");
            this.this$0 = subtitleManager;
            this.items = items;
            this.selectedPosition = -1;
        }

        public final int getSelectedPosition() {
            return this.selectedPosition;
        }

        public final void setSelectedPosition(int i) {
            this.selectedPosition = i;
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public boolean isEnabled(int position) {
            return this.items.get(position).getOnClick() != null;
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public View getView(int position, View convertView, ViewGroup parent) {
            int iTextMuted;
            Intrinsics.checkNotNullParameter(parent, "parent");
            SubtitleOptionItem subtitleOptionItem = this.items.get(position);
            boolean z = position == this.selectedPosition && subtitleOptionItem.getOnClick() != null;
            if (subtitleOptionItem.getKind() != SubtitleOptionKind.HEADER) {
                int iBuildOptionRowTextColor = this.this$0.buildOptionRowTextColor(subtitleOptionItem.getKind(), subtitleOptionItem.isSelected());
                int iBuildOptionSupportingTextColor = this.this$0.buildOptionSupportingTextColor(subtitleOptionItem.getKind(), subtitleOptionItem.isSelected());
                if (subtitleOptionItem.getKind() == SubtitleOptionKind.TRACK && subtitleOptionItem.isSelected()) {
                    SubtitleManager subtitleManager = this.this$0;
                    iTextMuted = subtitleManager.readableTextColor(subtitleManager.getAccentColor());
                } else if (subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION) {
                    iTextMuted = this.this$0.getAccentColor();
                } else {
                    AppColors appColors = AppColors.INSTANCE;
                    Context context = getContext();
                    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
                    iTextMuted = appColors.textMuted(context);
                }
                LinearLayout linearLayout = new LinearLayout(getContext());
                SubtitleManager subtitleManager2 = this.this$0;
                int iDp = subtitleManager2.dp(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 74 : 64);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setBackground(subtitleManager2.buildOptionRowBackground(subtitleOptionItem.getKind(), z, subtitleOptionItem.isSelected()));
                linearLayout.setMinimumHeight(iDp);
                linearLayout.setPadding(subtitleManager2.dp(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 20 : 18), subtitleManager2.dp(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 16 : 14), subtitleManager2.dp(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 20 : 18), subtitleManager2.dp(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 16 : 14));
                linearLayout.setTranslationZ(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? subtitleManager2.dp(1) : 0.0f);
                linearLayout.setScaleX(z ? 1.02f : 1.0f);
                linearLayout.setScaleY(z ? 1.02f : 1.0f);
                linearLayout.setFocusable(false);
                linearLayout.setClickable(false);
                LinearLayout linearLayout2 = new LinearLayout(linearLayout.getContext());
                linearLayout2.setOrientation(1);
                linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView = new TextView(linearLayout.getContext());
                textView.setText(subtitleOptionItem.getLabel());
                textView.setTextSize(subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION ? 16.0f : 15.0f);
                textView.setTypeface(null, (subtitleOptionItem.isSelected() || subtitleOptionItem.getKind() == SubtitleOptionKind.ACTION) ? 1 : 0);
                textView.setTextColor(iBuildOptionRowTextColor);
                linearLayout2.addView(textView);
                String supportingText = subtitleOptionItem.getSupportingText();
                if (supportingText != null) {
                    TextView textView2 = new TextView(linearLayout.getContext());
                    textView2.setText(supportingText);
                    textView2.setTextSize(11.5f);
                    textView2.setTextColor(iBuildOptionSupportingTextColor);
                    textView2.setPadding(0, subtitleManager2.dp(5), 0, 0);
                    linearLayout2.addView(textView2);
                }
                linearLayout.addView(linearLayout2);
                String badgeText = subtitleOptionItem.getBadgeText();
                if (badgeText != null) {
                    TextView textView3 = new TextView(linearLayout.getContext());
                    textView3.setText(badgeText);
                    textView3.setTextSize(10.0f);
                    textView3.setTypeface(null, 1);
                    textView3.setTextColor(iTextMuted);
                    textView3.setBackground(subtitleManager2.buildOptionBadgeBackground(subtitleOptionItem.getKind(), subtitleOptionItem.isSelected()));
                    textView3.setPadding(subtitleManager2.dp(10), subtitleManager2.dp(6), subtitleManager2.dp(10), subtitleManager2.dp(6));
                    linearLayout.addView(textView3);
                }
                return linearLayout;
            }
            TextView textView4 = new TextView(getContext());
            SubtitleManager subtitleManager3 = this.this$0;
            textView4.setText(subtitleOptionItem.getLabel());
            textView4.setTextSize(12.0f);
            textView4.setTypeface(null, 1);
            textView4.setTextColor(subtitleManager3.buildOptionRowTextColor(subtitleOptionItem.getKind(), subtitleOptionItem.isSelected()));
            textView4.setLetterSpacing(0.05f);
            textView4.setPadding(0, subtitleManager3.dp(position == 0 ? 4 : 24), 0, subtitleManager3.dp(10));
            textView4.setFocusable(false);
            textView4.setClickable(false);
            return textView4;
        }
    }

    public final Float getVideoFps() {
        try {
            Format videoFormat = this.player.getVideoFormat();
            if (videoFormat == null) {
                return null;
            }
            return Float.valueOf(videoFormat.frameRate);
        } catch (Exception e) {
            Log.e(TAG, "FPS alınamadı: " + e.getMessage());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String cleanMediaId(String rawId) throws IOException {
        String strSubstring;
        String string = StringsKt.trim((CharSequence) rawId).toString();
        int i = 0;
        if (StringsKt.startsWith(string, "tt", true)) {
            String strSubstring2 = string.substring(2);
            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
            String str = strSubstring2;
            StringBuilder sb = new StringBuilder();
            int length = str.length();
            while (i < length) {
                char cCharAt = str.charAt(i);
                if (Character.isDigit(cCharAt)) {
                    sb.append(cCharAt);
                }
                i++;
            }
            String string2 = sb.toString();
            if (string2.length() <= 0) {
                return string;
            }
            return "tt" + string2;
        }
        if (StringsKt.startsWith(string, "tmdb_tv_", true)) {
            strSubstring = string.substring(8);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "tmdb-tv-", true)) {
            strSubstring = string.substring(8);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "tmdb_movie_", true)) {
            strSubstring = string.substring(11);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "tmdb-movie-", true)) {
            strSubstring = string.substring(11);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "tmdb_", true)) {
            strSubstring = string.substring(5);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "tmdb-", true)) {
            strSubstring = string.substring(5);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "mh_m_", true)) {
            strSubstring = string.substring(5);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else if (StringsKt.startsWith(string, "mh_s_", true)) {
            strSubstring = string.substring(5);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        } else {
            strSubstring = string;
        }
        String str2 = strSubstring;
        StringBuilder sb2 = new StringBuilder();
        int length2 = str2.length();
        while (i < length2) {
            char cCharAt2 = str2.charAt(i);
            if (Character.isDigit(cCharAt2)) {
                sb2.append(cCharAt2);
            }
            i++;
        }
        String string3 = sb2.toString();
        return string3.length() > 0 ? string3 : string;
    }

    private final String cleanMediaTitle(String channelName) {
        String string = StringsKt.trim((CharSequence) channelName).toString();
        if (StringsKt.isBlank(string)) {
            return "";
        }
        return StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("[-–|:_.]+").replace(new Regex("\\(.*?\\)").replace(new Regex("\\[.*?\\]").replace(new Regex("\\b(1080p|720p|2160p|4k|uhd|fhd|hd|hevc|x264|x265|web-dl|webrip|bluray|brrip|dvdrip|aac|ddp5\\.1)\\b", RegexOption.IGNORE_CASE).replace(new Regex("\\b(türkçe dublaj|türkçe altyazı(lı)?|tek parça|full hd|izle)\\b", RegexOption.IGNORE_CASE).replace(new Regex("[-–|]\\s*[sS]eason\\s*\\d+.*", RegexOption.IGNORE_CASE).replace(new Regex("\\b[sS]\\d+[eE]\\d+.*", RegexOption.IGNORE_CASE).replace(new Regex("[-–|]\\s*[sS]\\d+[eE]\\d+.*", RegexOption.IGNORE_CASE).replace(new Regex("\\b\\d+\\.\\s*[sS]ezon.*", RegexOption.IGNORE_CASE).replace(new Regex("[-–|]\\s*\\d+\\.\\s*[sS]ezon.*", RegexOption.IGNORE_CASE).replace(string, ""), ""), ""), ""), ""), ""), ""), ""), ""), " "), " ")).toString();
    }

    public static /* synthetic */ void showOnlineSubtitleSearchDialog$default(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            mediaSubtitleMetadata = null;
        }
        subtitleManager.showOnlineSubtitleSearchDialog(str, mediaSubtitleMetadata);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0058 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x005a  */
    /* JADX WARN: Code duplicated, block: B:26:0x005c  */
    /* JADX WARN: Code duplicated, block: B:36:0x0077  */
    /* JADX WARN: Code duplicated, block: B:42:0x0089  */
    /* JADX WARN: Code duplicated, block: B:44:0x008c  */
    public final void showOnlineSubtitleSearchDialog(final String channelName, MediaSubtitleMetadata metadata) {
        String str;
        String strCleanMediaTitle;
        String imdbId;
        String strValueOf;
        String strValueOf2;
        Context context;
        int i;
        String string;
        MediaSubtitleMetadata mediaSubtitleMetadata = metadata;
        if (mediaSubtitleMetadata != null) {
            this.currentMediaMetadata = mediaSubtitleMetadata;
        }
        if (mediaSubtitleMetadata == null) {
            mediaSubtitleMetadata = this.currentMediaMetadata;
        }
        final MediaSubtitleMetadata mediaSubtitleMetadata2 = mediaSubtitleMetadata;
        final SharedPreferences sharedPreferences = this.subtitlePrefs;
        final String savedOpenSubtitlesToken = getSavedOpenSubtitlesToken();
        boolean z = savedOpenSubtitlesToken != null;
        String string2 = sharedPreferences.getString(KEY_OS_SEARCH_LANGS, "tr");
        String str2 = string2 == null ? "tr" : string2;
        final Float videoFps = getVideoFps();
        Log.d(TAG, "Video FPS: " + videoFps);
        if (mediaSubtitleMetadata2 == null || (strCleanMediaTitle = mediaSubtitleMetadata2.getTitle()) == null) {
            if (channelName == null) {
                str = "";
            } else {
                str = channelName;
            }
            strCleanMediaTitle = cleanMediaTitle(str);
        } else {
            if (StringsKt.isBlank(strCleanMediaTitle)) {
                strCleanMediaTitle = null;
            }
            if (strCleanMediaTitle == null) {
                if (channelName == null) {
                    str = "";
                } else {
                    str = channelName;
                }
                strCleanMediaTitle = cleanMediaTitle(str);
            }
        }
        if (mediaSubtitleMetadata2 == null || (imdbId = mediaSubtitleMetadata2.getTmdbId()) == null) {
            if (mediaSubtitleMetadata2 != null || (imdbId = mediaSubtitleMetadata2.getImdbId()) == null || StringsKt.isBlank(imdbId)) {
                imdbId = null;
            }
            if (imdbId == null) {
                imdbId = "";
            }
        } else {
            if (StringsKt.isBlank(imdbId)) {
                imdbId = null;
            }
            if (imdbId == null) {
                if (mediaSubtitleMetadata2 != null) {
                    imdbId = null;
                } else {
                    imdbId = null;
                }
                if (imdbId == null) {
                    imdbId = "";
                }
            }
        }
        Integer seasonNumber = mediaSubtitleMetadata2 != null ? mediaSubtitleMetadata2.getSeasonNumber() : null;
        Integer episodeNumber = mediaSubtitleMetadata2 != null ? mediaSubtitleMetadata2.getEpisodeNumber() : null;
        boolean z2 = ((mediaSubtitleMetadata2 == null || !mediaSubtitleMetadata2.isSeries()) && seasonNumber == null && episodeNumber == null) ? false : true;
        final ScrollView scrollView = new ScrollView(this.context);
        scrollView.setLayoutParams(new ViewGroup.LayoutParams(-1, -2));
        scrollView.setFillViewport(true);
        scrollView.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda14
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$lambda$3$0(scrollView, view, motionEvent);
            }
        });
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        String str3 = strCleanMediaTitle;
        linearLayout.setPadding(dp(16), dp(16), dp(16), dp(16));
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        AppColors appColors = AppColors.INSTANCE;
        Context context2 = linearLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        linearLayout.setBackgroundColor(appColors.surface(context2));
        scrollView.addView(linearLayout);
        if (videoFps != null) {
            TextView textView = new TextView(this.context);
            Context context3 = textView.getContext();
            int i2 = R.string.subtitle_video_fps_format;
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str4 = String.format(Locale.US, "%.3f", Arrays.copyOf(new Object[]{videoFps}, 1));
            Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
            textView.setText(context3.getString(i2, str4));
            textView.setTextSize(13.0f);
            textView.setTextColor(-16711936);
            textView.setPadding(0, 0, 0, dp(6));
            textView.setTypeface(null, 1);
            linearLayout.addView(textView);
        }
        TextView textView2 = new TextView(this.context);
        textView2.setText(textView2.getContext().getString(R.string.subtitle_search_label_name));
        textView2.setTextSize(12.0f);
        AppColors appColors2 = AppColors.INSTANCE;
        Context context4 = textView2.getContext();
        Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
        textView2.setTextColor(appColors2.textMuted(context4));
        textView2.setPadding(0, dp(2), 0, dp(2));
        linearLayout.addView(textView2);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setWeightSum(1.0f);
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        final EditText editText = new EditText(this.context);
        editText.setHint(editText.getContext().getString(R.string.subtitle_search_hint));
        String str5 = str3;
        editText.setText(str5);
        Integer num = seasonNumber;
        editText.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 0.65f));
        AppColors appColors3 = AppColors.INSTANCE;
        Context context5 = editText.getContext();
        Intrinsics.checkNotNullExpressionValue(context5, "getContext(...)");
        editText.setTextColor(appColors3.text(context5));
        editText.setHintTextColor(-3355444);
        editText.setSingleLine(true);
        editText.setImeOptions(3);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda18
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z3) {
                SubtitleManager.showOnlineSubtitleSearchDialog$lambda$8$0(editText, view, z3);
            }
        });
        styleEditTextField$default(this, editText, false, 2, null);
        Button button = new Button(this.context);
        button.setText(button.getContext().getString(R.string.subtitle_search_by_name));
        button.setTextSize(12.0f);
        Integer num2 = episodeNumber;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 0.35f);
        layoutParams.setMarginStart(dp(8));
        button.setLayoutParams(layoutParams);
        AppColors appColors4 = AppColors.INSTANCE;
        Context context6 = button.getContext();
        Intrinsics.checkNotNullExpressionValue(context6, "getContext(...)");
        button.setTextColor(appColors4.text(context6));
        button.setFocusable(true);
        styleActionButton(button, false, true);
        linearLayout2.addView(editText);
        linearLayout2.addView(button);
        linearLayout.addView(linearLayout2);
        TextView textView3 = new TextView(this.context);
        textView3.setText(textView3.getContext().getString(R.string.subtitle_search_label_id));
        textView3.setTextSize(12.0f);
        AppColors appColors5 = AppColors.INSTANCE;
        Context context7 = textView3.getContext();
        Intrinsics.checkNotNullExpressionValue(context7, "getContext(...)");
        textView3.setTextColor(appColors5.textMuted(context7));
        textView3.setPadding(0, dp(8), 0, dp(2));
        linearLayout.addView(textView3);
        LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setWeightSum(1.0f);
        linearLayout3.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        final EditText editText2 = new EditText(this.context);
        editText2.setHint(editText2.getContext().getString(R.string.subtitle_search_id_hint));
        String str6 = imdbId;
        editText2.setText(str6);
        final boolean z3 = z2;
        editText2.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 0.65f));
        AppColors appColors6 = AppColors.INSTANCE;
        Context context8 = editText2.getContext();
        Intrinsics.checkNotNullExpressionValue(context8, "getContext(...)");
        editText2.setTextColor(appColors6.text(context8));
        editText2.setHintTextColor(-3355444);
        editText2.setSingleLine(true);
        editText2.setImeOptions(3);
        editText2.setFocusable(true);
        editText2.setFocusableInTouchMode(true);
        editText2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda19
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z4) {
                SubtitleManager.showOnlineSubtitleSearchDialog$lambda$12$0(editText2, view, z4);
            }
        });
        styleEditTextField$default(this, editText2, false, 2, null);
        final Button button2 = new Button(this.context);
        button2.setText(button2.getContext().getString(R.string.subtitle_search_by_id));
        button2.setTextSize(12.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 0.35f);
        layoutParams2.setMarginStart(dp(8));
        button2.setLayoutParams(layoutParams2);
        AppColors appColors7 = AppColors.INSTANCE;
        Context context9 = button2.getContext();
        Intrinsics.checkNotNullExpressionValue(context9, "getContext(...)");
        button2.setTextColor(appColors7.text(context9));
        button2.setFocusable(true);
        styleActionButton(button2, true, true);
        linearLayout3.addView(editText2);
        linearLayout3.addView(button2);
        linearLayout.addView(linearLayout3);
        LinearLayout linearLayout4 = new LinearLayout(this.context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(0, dp(6), 0, dp(4));
        TextView textView4 = new TextView(this.context);
        textView4.setText(textView4.getContext().getString(R.string.subtitle_search_season_hint) + ": ");
        textView4.setTextSize(12.0f);
        AppColors appColors8 = AppColors.INSTANCE;
        Context context10 = textView4.getContext();
        Intrinsics.checkNotNullExpressionValue(context10, "getContext(...)");
        textView4.setTextColor(appColors8.textMuted(context10));
        final EditText editText3 = new EditText(this.context);
        editText3.setHint("1");
        editText3.setInputType(2);
        if (num == null || (strValueOf = String.valueOf(num.intValue())) == null) {
            strValueOf = "";
        }
        editText3.setText(strValueOf);
        final String str7 = str2;
        editText3.setLayoutParams(new LinearLayout.LayoutParams(dp(50), -2));
        AppColors appColors9 = AppColors.INSTANCE;
        Context context11 = editText3.getContext();
        Intrinsics.checkNotNullExpressionValue(context11, "getContext(...)");
        editText3.setTextColor(appColors9.text(context11));
        editText3.setHintTextColor(-3355444);
        editText3.setSingleLine(true);
        editText3.setFocusable(true);
        editText3.setFocusableInTouchMode(true);
        styleEditTextField$default(this, editText3, false, 2, null);
        TextView textView5 = new TextView(this.context);
        textView5.setText("  " + textView5.getContext().getString(R.string.subtitle_search_episode_hint) + ": ");
        textView5.setTextSize(12.0f);
        AppColors appColors10 = AppColors.INSTANCE;
        Context context12 = textView5.getContext();
        Intrinsics.checkNotNullExpressionValue(context12, "getContext(...)");
        textView5.setTextColor(appColors10.textMuted(context12));
        final EditText editText4 = new EditText(this.context);
        editText4.setHint("1");
        editText4.setInputType(2);
        if (num2 == null || (strValueOf2 = String.valueOf(num2.intValue())) == null) {
            strValueOf2 = "";
        }
        editText4.setText(strValueOf2);
        editText4.setLayoutParams(new LinearLayout.LayoutParams(dp(50), -2));
        AppColors appColors11 = AppColors.INSTANCE;
        Context context13 = editText4.getContext();
        Intrinsics.checkNotNullExpressionValue(context13, "getContext(...)");
        editText4.setTextColor(appColors11.text(context13));
        editText4.setHintTextColor(-3355444);
        editText4.setSingleLine(true);
        editText4.setFocusable(true);
        editText4.setFocusableInTouchMode(true);
        styleEditTextField$default(this, editText4, false, 2, null);
        TextView textView6 = new TextView(this.context);
        textView6.setText("  " + textView6.getContext().getString(R.string.subtitle_search_series_hint));
        textView6.setTextSize(11.0f);
        AppColors appColors12 = AppColors.INSTANCE;
        Context context14 = textView6.getContext();
        Intrinsics.checkNotNullExpressionValue(context14, "getContext(...)");
        textView6.setTextColor(appColors12.textMuted(context14));
        linearLayout4.addView(textView4);
        linearLayout4.addView(editText3);
        linearLayout4.addView(textView5);
        linearLayout4.addView(editText4);
        linearLayout4.addView(textView6);
        linearLayout.addView(linearLayout4);
        LinearLayout linearLayout5 = new LinearLayout(this.context);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setPadding(0, dp(6), 0, dp(4));
        final Button button3 = new Button(this.context);
        button3.setText(button3.getContext().getString(R.string.subtitle_search_languages_button_format, str7));
        button3.setTextSize(12.0f);
        button3.setFocusable(true);
        styleActionButton(button3, false, true);
        int iSurfaceAlt = z ? AppColors.INSTANCE.surfaceAlt(this.context) : getAccentColor();
        Button button4 = new Button(this.context);
        if (z) {
            context = button4.getContext();
            i = R.string.common_logout;
        } else {
            context = button4.getContext();
            i = R.string.common_login;
        }
        button4.setText(context.getString(i));
        button4.setTextSize(12.0f);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.setMarginStart(dp(10));
        button4.setLayoutParams(layoutParams3);
        button4.setBackgroundColor(iSurfaceAlt);
        AppColors appColors13 = AppColors.INSTANCE;
        Context context15 = button4.getContext();
        Intrinsics.checkNotNullExpressionValue(context15, "getContext(...)");
        button4.setTextColor(appColors13.text(context15));
        button4.setFocusable(true);
        styleActionButton(button4, !z, true);
        linearLayout5.addView(button3);
        linearLayout5.addView(button4);
        linearLayout.addView(linearLayout5);
        TextView textView7 = new TextView(this.context);
        if (z) {
            string = textView7.getContext().getString(R.string.subtitle_search_status_logged_in);
        } else {
            string = textView7.getContext().getString(R.string.subtitle_search_status_logged_out);
        }
        textView7.setText(string);
        textView7.setTextSize(11.0f);
        textView7.setTextColor(z ? -16711936 : -7829368);
        textView7.setPadding(0, dp(2), 0, dp(4));
        linearLayout.addView(textView7);
        final TextView textView8 = new TextView(this.context);
        textView8.setText("");
        textView8.setTextSize(13.0f);
        AppColors appColors14 = AppColors.INSTANCE;
        Context context16 = textView8.getContext();
        Intrinsics.checkNotNullExpressionValue(context16, "getContext(...)");
        textView8.setTextColor(appColors14.accent(context16));
        textView8.setPadding(0, dp(4), 0, dp(4));
        textView8.setVisibility(8);
        linearLayout.addView(textView8);
        final ProgressBar progressBar = new ProgressBar(this.context);
        progressBar.setVisibility(8);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.gravity = 17;
        layoutParams4.topMargin = dp(16);
        layoutParams4.bottomMargin = dp(16);
        progressBar.setLayoutParams(layoutParams4);
        linearLayout.addView(progressBar);
        final RecyclerView recyclerView = new RecyclerView(this.context);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, dp(220));
        layoutParams5.topMargin = dp(6);
        recyclerView.setLayoutParams(layoutParams5);
        linearLayout.addView(recyclerView);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(R.string.dialog_online_subtitle_finder_title).setView(scrollView).setNegativeButton(R.string.common_close, (DialogInterface.OnClickListener) null).create();
        final OnlineSubtitleAdapter onlineSubtitleAdapter = new OnlineSubtitleAdapter(this, CollectionsKt.emptyList(), videoFps, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$lambda$27(alertDialogCreate, this, savedOpenSubtitlesToken, (SubtitleManager.OnlineSubtitle) obj);
            }
        });
        recyclerView.setAdapter(onlineSubtitleAdapter);
        editText.setId(View.generateViewId());
        button.setId(View.generateViewId());
        editText2.setId(View.generateViewId());
        button2.setId(View.generateViewId());
        editText3.setId(View.generateViewId());
        editText4.setId(View.generateViewId());
        button3.setId(View.generateViewId());
        button4.setId(View.generateViewId());
        recyclerView.setId(View.generateViewId());
        editText.setNextFocusRightId(button.getId());
        editText.setNextFocusDownId(editText2.getId());
        button.setNextFocusLeftId(editText.getId());
        button.setNextFocusDownId(button2.getId());
        editText2.setNextFocusUpId(editText.getId());
        editText2.setNextFocusRightId(button2.getId());
        editText2.setNextFocusDownId(editText3.getId());
        button2.setNextFocusUpId(button.getId());
        button2.setNextFocusLeftId(editText2.getId());
        button2.setNextFocusDownId(editText4.getId());
        editText3.setNextFocusUpId(editText2.getId());
        editText3.setNextFocusRightId(editText4.getId());
        editText3.setNextFocusDownId(button3.getId());
        editText4.setNextFocusUpId(button2.getId());
        editText4.setNextFocusLeftId(editText3.getId());
        editText4.setNextFocusDownId(button3.getId());
        button3.setNextFocusUpId(editText3.getId());
        button3.setNextFocusRightId(button4.getId());
        button3.setNextFocusDownId(recyclerView.getId());
        button4.setNextFocusUpId(editText4.getId());
        button4.setNextFocusLeftId(button3.getId());
        button4.setNextFocusDownId(recyclerView.getId());
        recyclerView.setNextFocusUpId(button3.getId());
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showOnlineSubtitleSearchDialog$doSearchByName(editText, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, editText2, onlineSubtitleAdapter);
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showOnlineSubtitleSearchDialog$doSearchById(editText2, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, onlineSubtitleAdapter);
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda24
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView9, int i3, KeyEvent keyEvent) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$lambda$33(editText, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, editText2, onlineSubtitleAdapter, textView9, i3, keyEvent);
            }
        });
        editText2.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda25
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView9, int i3, KeyEvent keyEvent) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$lambda$34(editText2, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, onlineSubtitleAdapter, textView9, i3, keyEvent);
            }
        });
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showOnlineSubtitleSearchDialog$lambda$35(this.f$0, str7, sharedPreferences, button3, editText2, editText, editText3, editText4, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, onlineSubtitleAdapter, view);
            }
        });
        final boolean z4 = z;
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showOnlineSubtitleSearchDialog$lambda$36(alertDialogCreate, z4, this, channelName, mediaSubtitleMetadata2, view);
            }
        });
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setSoftInputMode(18);
            Unit unit = Unit.INSTANCE;
        }
        Button button5 = alertDialogCreate.getButton(-2);
        if (button5 != null) {
            button5.setTextColor(getAccentColor());
            Unit unit2 = Unit.INSTANCE;
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 10, null);
        if (!StringsKt.isBlank(str6)) {
            button2.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() {
                    button2.requestFocus();
                }
            });
            showOnlineSubtitleSearchDialog$doSearchById(editText2, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, onlineSubtitleAdapter);
            Unit unit3 = Unit.INSTANCE;
        } else {
            if (!StringsKt.isBlank(str5)) {
                editText.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda16
                    @Override // java.lang.Runnable
                    public final void run() {
                        SubtitleManager.showOnlineSubtitleSearchDialog$lambda$38(editText);
                    }
                });
                BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new AnonymousClass12(str3, z3, editText2, null), 2, null);
                showOnlineSubtitleSearchDialog$doSearchByName(editText, this, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView8, z3, savedOpenSubtitlesToken, videoFps, editText2, onlineSubtitleAdapter);
                Unit unit4 = Unit.INSTANCE;
                return;
            }
            Boolean.valueOf(editText.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda17
                @Override // java.lang.Runnable
                public final void run() {
                    editText.requestFocus();
                }
            }));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean showOnlineSubtitleSearchDialog$lambda$3$0(ScrollView scrollView, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            Object systemService = scrollView.getContext().getSystemService("input_method");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
            InputMethodManager inputMethodManager = (InputMethodManager) systemService;
            Context context = scrollView.getContext();
            Activity activity = context instanceof Activity ? (Activity) context : null;
            View currentFocus = activity != null ? activity.getCurrentFocus() : null;
            if (currentFocus instanceof EditText) {
                EditText editText = (EditText) currentFocus;
                inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
                editText.clearFocus();
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$lambda$8$0(EditText editText, View view, boolean z) {
        if (z) {
            return;
        }
        Object systemService = editText.getContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$lambda$12$0(EditText editText, View view, boolean z) {
        if (z) {
            return;
        }
        Object systemService = editText.getContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showOnlineSubtitleSearchDialog$lambda$27(AlertDialog alertDialog, SubtitleManager subtitleManager, String str, OnlineSubtitle item) {
        Intrinsics.checkNotNullParameter(item, "item");
        alertDialog.dismiss();
        subtitleManager.downloadOnlineSubtitle(item, str);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$doSearchByName(EditText editText, final SubtitleManager subtitleManager, EditText editText2, EditText editText3, SharedPreferences sharedPreferences, final ProgressBar progressBar, final RecyclerView recyclerView, final TextView textView, boolean z, String str, Float f, final EditText editText4, final OnlineSubtitleAdapter onlineSubtitleAdapter) {
        final String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        if (string.length() == 0) {
            Context context = subtitleManager.context;
            Toast.makeText(context, context.getString(R.string.subtitle_search_hint), 0).show();
            return;
        }
        Integer intOrNull = StringsKt.toIntOrNull(editText2.getText().toString());
        Integer intOrNull2 = StringsKt.toIntOrNull(editText3.getText().toString());
        String string2 = sharedPreferences.getString(KEY_OS_SEARCH_LANGS, "tr");
        final String str2 = string2 == null ? "tr" : string2;
        progressBar.setVisibility(0);
        recyclerView.setVisibility(8);
        textView.setVisibility(0);
        textView.setText("\"" + string + "\" için altyazı aranıyor...");
        subtitleManager.searchOnlineSubtitles(string, null, intOrNull, intOrNull2, (!z && intOrNull == null && intOrNull2 == null) ? false : true, str, str2, f, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda30
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$doSearchByName$lambda$28(this.f$0, editText4, (String) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda31
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$doSearchByName$lambda$29(this.f$0, progressBar, recyclerView, onlineSubtitleAdapter, textView, str2, string, (List) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showOnlineSubtitleSearchDialog$doSearchByName$lambda$28(SubtitleManager subtitleManager, EditText editText, String discoveredId) {
        Intrinsics.checkNotNullParameter(discoveredId, "discoveredId");
        BuildersKt__Builders_commonKt.launch$default(subtitleManager.lifecycleScope, Dispatchers.getMain(), null, new SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$1$1(editText, discoveredId, null), 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showOnlineSubtitleSearchDialog$doSearchByName$lambda$29(SubtitleManager subtitleManager, ProgressBar progressBar, RecyclerView recyclerView, OnlineSubtitleAdapter onlineSubtitleAdapter, TextView textView, String str, String str2, List results) {
        Intrinsics.checkNotNullParameter(results, "results");
        BuildersKt__Builders_commonKt.launch$default(subtitleManager.lifecycleScope, Dispatchers.getMain(), null, new SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1(progressBar, recyclerView, onlineSubtitleAdapter, results, textView, subtitleManager, str, str2, null), 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$doSearchById(EditText editText, final SubtitleManager subtitleManager, EditText editText2, EditText editText3, SharedPreferences sharedPreferences, final ProgressBar progressBar, final RecyclerView recyclerView, final TextView textView, boolean z, String str, Float f, final OnlineSubtitleAdapter onlineSubtitleAdapter) {
        final String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        if (string.length() == 0) {
            Context context = subtitleManager.context;
            Toast.makeText(context, context.getString(R.string.subtitle_search_id_hint), 0).show();
            return;
        }
        Integer intOrNull = StringsKt.toIntOrNull(editText2.getText().toString());
        Integer intOrNull2 = StringsKt.toIntOrNull(editText3.getText().toString());
        String string2 = sharedPreferences.getString(KEY_OS_SEARCH_LANGS, "tr");
        String str2 = string2 == null ? "tr" : string2;
        progressBar.setVisibility(0);
        recyclerView.setVisibility(8);
        textView.setVisibility(0);
        textView.setText("ID (" + string + ") ile altyazı aranıyor...");
        subtitleManager.searchOnlineSubtitles(null, string, intOrNull, intOrNull2, (!z && intOrNull == null && intOrNull2 == null) ? false : true, str, str2, f, null, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda57
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$doSearchById$lambda$30(this.f$0, progressBar, recyclerView, onlineSubtitleAdapter, textView, string, (List) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showOnlineSubtitleSearchDialog$doSearchById$lambda$30(SubtitleManager subtitleManager, ProgressBar progressBar, RecyclerView recyclerView, OnlineSubtitleAdapter onlineSubtitleAdapter, TextView textView, String str, List results) {
        Intrinsics.checkNotNullParameter(results, "results");
        BuildersKt__Builders_commonKt.launch$default(subtitleManager.lifecycleScope, Dispatchers.getMain(), null, new SubtitleManager$showOnlineSubtitleSearchDialog$doSearchById$1$1(progressBar, recyclerView, onlineSubtitleAdapter, results, textView, subtitleManager, str, null), 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean showOnlineSubtitleSearchDialog$lambda$33(EditText editText, SubtitleManager subtitleManager, EditText editText2, EditText editText3, SharedPreferences sharedPreferences, ProgressBar progressBar, RecyclerView recyclerView, TextView textView, boolean z, String str, Float f, EditText editText4, OnlineSubtitleAdapter onlineSubtitleAdapter, TextView textView2, int i, KeyEvent keyEvent) {
        if (i != 3 && i != 6) {
            return false;
        }
        showOnlineSubtitleSearchDialog$doSearchByName(editText, subtitleManager, editText2, editText3, sharedPreferences, progressBar, recyclerView, textView, z, str, f, editText4, onlineSubtitleAdapter);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean showOnlineSubtitleSearchDialog$lambda$34(EditText editText, SubtitleManager subtitleManager, EditText editText2, EditText editText3, SharedPreferences sharedPreferences, ProgressBar progressBar, RecyclerView recyclerView, TextView textView, boolean z, String str, Float f, OnlineSubtitleAdapter onlineSubtitleAdapter, TextView textView2, int i, KeyEvent keyEvent) {
        if (i != 3 && i != 6) {
            return false;
        }
        showOnlineSubtitleSearchDialog$doSearchById(editText, subtitleManager, editText2, editText3, sharedPreferences, progressBar, recyclerView, textView, z, str, f, onlineSubtitleAdapter);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$lambda$35(final SubtitleManager subtitleManager, String str, final SharedPreferences sharedPreferences, final Button button, final EditText editText, final EditText editText2, final EditText editText3, final EditText editText4, final ProgressBar progressBar, final RecyclerView recyclerView, final TextView textView, final boolean z, final String str2, final Float f, final OnlineSubtitleAdapter onlineSubtitleAdapter, View view) {
        subtitleManager.showLanguageSelectorDialog(str, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda64
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SubtitleManager.showOnlineSubtitleSearchDialog$lambda$35$0(sharedPreferences, button, subtitleManager, editText, editText2, editText3, editText4, progressBar, recyclerView, textView, z, str2, f, onlineSubtitleAdapter, (String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showOnlineSubtitleSearchDialog$lambda$35$0(SharedPreferences sharedPreferences, Button button, SubtitleManager subtitleManager, EditText editText, EditText editText2, EditText editText3, EditText editText4, ProgressBar progressBar, RecyclerView recyclerView, TextView textView, boolean z, String str, Float f, OnlineSubtitleAdapter onlineSubtitleAdapter, String newLangs) {
        Intrinsics.checkNotNullParameter(newLangs, "newLangs");
        sharedPreferences.edit().putString(KEY_OS_SEARCH_LANGS, newLangs).apply();
        button.setText(subtitleManager.context.getString(R.string.subtitle_search_languages_button_format, newLangs));
        Context context = subtitleManager.context;
        Toast.makeText(context, context.getString(R.string.toast_languages_saved_format, newLangs), 0).show();
        Editable text = editText.getText();
        Intrinsics.checkNotNullExpressionValue(text, "getText(...)");
        if (!StringsKt.isBlank(text)) {
            showOnlineSubtitleSearchDialog$doSearchById(editText, subtitleManager, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView, z, str, f, onlineSubtitleAdapter);
        } else {
            Editable text2 = editText2.getText();
            Intrinsics.checkNotNullExpressionValue(text2, "getText(...)");
            if (!StringsKt.isBlank(text2)) {
                showOnlineSubtitleSearchDialog$doSearchByName(editText2, subtitleManager, editText3, editText4, sharedPreferences, progressBar, recyclerView, textView, z, str, f, editText, onlineSubtitleAdapter);
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$lambda$36(AlertDialog alertDialog, boolean z, SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, View view) {
        alertDialog.dismiss();
        if (z) {
            subtitleManager.clearOpenSubtitlesSession();
            Context context = subtitleManager.context;
            Toast.makeText(context, context.getString(R.string.toast_logged_out), 0).show();
            subtitleManager.showOnlineSubtitleSearchDialog(str, mediaSubtitleMetadata);
            return;
        }
        subtitleManager.showOpenSubtitlesLoginDialog(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOnlineSubtitleSearchDialog$lambda$38(EditText editText) {
        editText.requestFocus();
        editText.setSelection(editText.getText().length());
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12, reason: invalid class name */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12", f = "SubtitleManager.kt", i = {1, 1}, l = {2770, 2773}, m = "invokeSuspend", n = {"tmdbResult", "discoveredId"}, s = {"L$0", "L$1"}, v = 1)
    static final class AnonymousClass12 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $initialName;
        final /* synthetic */ boolean $isSeries;
        final /* synthetic */ EditText $searchIdBox;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass12(String str, boolean z, EditText editText, Continuation<? super AnonymousClass12> continuation) {
            super(2, continuation);
            this.$initialName = str;
            this.$isSeries = z;
            this.$searchIdBox = editText;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass12(this.$initialName, this.$isSeries, this.$searchIdBox, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass12) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:32:0x0097, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.AnonymousClass12.AnonymousClass1(r8.$searchIdBox, r2, null), r8) == r1) goto L33;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                r8 = this;
                java.lang.String r0 = "tmdb_"
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r2 = r8.label
                r3 = 2
                r4 = 0
                r5 = 1
                if (r2 == 0) goto L2b
                if (r2 == r5) goto L27
                if (r2 != r3) goto L1f
                java.lang.Object r0 = r8.L$1
                java.lang.String r0 = (java.lang.String) r0
                java.lang.Object r0 = r8.L$0
                com.gunes.tv.TmdbMetadataFetcher$TmdbResult r0 = (com.gunes.tv.TmdbMetadataFetcher.TmdbResult) r0
                kotlin.ResultKt.throwOnFailure(r9)     // Catch: java.lang.Exception -> L9a
                goto L9a
            L1f:
                java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r9.<init>(r0)
                throw r9
            L27:
                kotlin.ResultKt.throwOnFailure(r9)     // Catch: java.lang.Exception -> L9a
                goto L41
            L2b:
                kotlin.ResultKt.throwOnFailure(r9)
                com.gunes.tv.TmdbMetadataFetcher r9 = com.gunes.tv.TmdbMetadataFetcher.INSTANCE     // Catch: java.lang.Exception -> L9a
                java.lang.String r2 = r8.$initialName     // Catch: java.lang.Exception -> L9a
                boolean r6 = r8.$isSeries     // Catch: java.lang.Exception -> L9a
                r6 = r6 ^ r5
                r7 = r8
                kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7     // Catch: java.lang.Exception -> L9a
                r8.label = r5     // Catch: java.lang.Exception -> L9a
                java.lang.Object r9 = r9.fetchMetadataBySearch(r2, r4, r6, r7)     // Catch: java.lang.Exception -> L9a
                if (r9 != r1) goto L41
                goto L99
            L41:
                com.gunes.tv.TmdbMetadataFetcher$TmdbResult r9 = (com.gunes.tv.TmdbMetadataFetcher.TmdbResult) r9     // Catch: java.lang.Exception -> L9a
                if (r9 == 0) goto L4b
                java.lang.String r2 = r9.getImdbId()     // Catch: java.lang.Exception -> L9a
                if (r2 != 0) goto L67
            L4b:
                if (r9 == 0) goto L66
                java.lang.Integer r2 = r9.getTmdbId()     // Catch: java.lang.Exception -> L9a
                if (r2 == 0) goto L66
                java.lang.Number r2 = (java.lang.Number) r2     // Catch: java.lang.Exception -> L9a
                int r2 = r2.intValue()     // Catch: java.lang.Exception -> L9a
                java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L9a
                r5.<init>(r0)     // Catch: java.lang.Exception -> L9a
                r5.append(r2)     // Catch: java.lang.Exception -> L9a
                java.lang.String r2 = r5.toString()     // Catch: java.lang.Exception -> L9a
                goto L67
            L66:
                r2 = r4
            L67:
                r0 = r2
                java.lang.CharSequence r0 = (java.lang.CharSequence) r0     // Catch: java.lang.Exception -> L9a
                if (r0 == 0) goto L9a
                boolean r0 = kotlin.text.StringsKt.isBlank(r0)     // Catch: java.lang.Exception -> L9a
                if (r0 == 0) goto L73
                goto L9a
            L73:
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L9a
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0     // Catch: java.lang.Exception -> L9a
                com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12$1 r5 = new com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12$1     // Catch: java.lang.Exception -> L9a
                android.widget.EditText r6 = r8.$searchIdBox     // Catch: java.lang.Exception -> L9a
                r5.<init>(r6, r2, r4)     // Catch: java.lang.Exception -> L9a
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5     // Catch: java.lang.Exception -> L9a
                r4 = r8
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4     // Catch: java.lang.Exception -> L9a
                java.lang.Object r9 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r9)     // Catch: java.lang.Exception -> L9a
                r8.L$0 = r9     // Catch: java.lang.Exception -> L9a
                java.lang.Object r9 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r2)     // Catch: java.lang.Exception -> L9a
                r8.L$1 = r9     // Catch: java.lang.Exception -> L9a
                r8.label = r3     // Catch: java.lang.Exception -> L9a
                java.lang.Object r9 = kotlinx.coroutines.BuildersKt.withContext(r0, r5, r4)     // Catch: java.lang.Exception -> L9a
                if (r9 != r1) goto L9a
            L99:
                return r1
            L9a:
                kotlin.Unit r9 = kotlin.Unit.INSTANCE
                return r9
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.AnonymousClass12.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12$1, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12$1", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $discoveredId;
            final /* synthetic */ EditText $searchIdBox;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(EditText editText, String str, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$searchIdBox = editText;
                this.$discoveredId = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$searchIdBox, this.$discoveredId, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Editable text = this.$searchIdBox.getText();
                Intrinsics.checkNotNullExpressionValue(text, "getText(...)");
                if (StringsKt.isBlank(text)) {
                    this.$searchIdBox.setText(this.$discoveredId);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1", f = "SubtitleManager.kt", i = {0, 0, 0, 1, 1, 1, 1, 2, 2}, l = {2825, 2880, 2906}, m = "invokeSuspend", n = {"results", "cleanId", "numericImdb", "results", "cleanId", "cleanTmdbStr", "cleanTmdbInt", "results", "foundExactFromTmdb"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "I$0"}, v = 1)
    static final class C06801 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $apiKey;
        final /* synthetic */ Function1<List<OnlineSubtitle>, Unit> $callback;
        final /* synthetic */ Integer $episodeNumber;
        final /* synthetic */ boolean $isSeries;
        final /* synthetic */ String $languages;
        final /* synthetic */ Function1<String, Unit> $onIdDiscovered;
        final /* synthetic */ String $query;
        final /* synthetic */ String $rawId;
        final /* synthetic */ Integer $seasonNumber;
        final /* synthetic */ String $token;
        final /* synthetic */ Float $videoFps;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        final /* synthetic */ SubtitleManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06801(String str, SubtitleManager subtitleManager, String str2, String str3, Integer num, Integer num2, String str4, Float f, boolean z, String str5, Function1<? super String, Unit> function1, Function1<? super List<OnlineSubtitle>, Unit> function2, Continuation<? super C06801> continuation) {
            super(2, continuation);
            this.$rawId = str;
            this.this$0 = subtitleManager;
            this.$apiKey = str2;
            this.$languages = str3;
            this.$seasonNumber = num;
            this.$episodeNumber = num2;
            this.$token = str4;
            this.$videoFps = f;
            this.$isSeries = z;
            this.$query = str5;
            this.$onIdDiscovered = function1;
            this.$callback = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06801(this.$rawId, this.this$0, this.$apiKey, this.$languages, this.$seasonNumber, this.$episodeNumber, this.$token, this.$videoFps, this.$isSeries, this.$query, this.$onIdDiscovered, this.$callback, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06801) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:113:0x03cc A[Catch: Exception -> 0x058d, TRY_LEAVE, TryCatch #0 {Exception -> 0x058d, blocks: (B:111:0x03c8, B:113:0x03cc, B:120:0x03df, B:127:0x03f7, B:135:0x040c, B:137:0x0411, B:140:0x0418), top: B:236:0x03c8 }] */
        /* JADX WARN: Code duplicated, block: B:119:0x03de  */
        /* JADX WARN: Code duplicated, block: B:122:0x03e5 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:123:0x03e7 A[Catch: Exception -> 0x03db, TRY_ENTER, TRY_LEAVE, TryCatch #2 {Exception -> 0x03db, blocks: (B:115:0x03d2, B:123:0x03e7, B:129:0x03fc, B:132:0x0403, B:134:0x0407), top: B:239:0x03d2 }] */
        /* JADX WARN: Code duplicated, block: B:125:0x03f4  */
        /* JADX WARN: Code duplicated, block: B:126:0x03f6  */
        /* JADX WARN: Code duplicated, block: B:143:0x042c  */
        /* JADX WARN: Code duplicated, block: B:146:0x0432 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:147:0x0434 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:149:0x0461 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:152:0x0483 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:154:0x0499 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:155:0x049b A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:157:0x04b0 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:160:0x04d3 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:162:0x04d7 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:164:0x04f1 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:165:0x051c A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:167:0x0536 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:169:0x0562 A[Catch: Exception -> 0x0581, TryCatch #9 {Exception -> 0x0581, blocks: (B:142:0x0420, B:144:0x042e, B:147:0x0434, B:149:0x0461, B:151:0x0465, B:153:0x0486, B:152:0x0483, B:155:0x049b, B:157:0x04b0, B:159:0x04b4, B:160:0x04d3, B:162:0x04d7, B:164:0x04f1, B:165:0x051c, B:167:0x0536, B:169:0x0562, B:170:0x0573), top: B:253:0x0420 }] */
        /* JADX WARN: Code duplicated, block: B:172:0x057c  */
        /* JADX WARN: Code duplicated, block: B:175:0x0585  */
        /* JADX WARN: Code duplicated, block: B:191:0x05c1 A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:193:0x05c5 A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:195:0x05e7 A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:198:0x05f6 A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:208:0x064a A[Catch: Exception -> 0x0719, TRY_ENTER, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:213:0x069c A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:215:0x06aa A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:226:0x06eb A[Catch: Exception -> 0x0719, TryCatch #4 {Exception -> 0x0719, blocks: (B:191:0x05c1, B:193:0x05c5, B:195:0x05e7, B:196:0x05f2, B:198:0x05f6, B:199:0x0601, B:200:0x0612, B:204:0x062d, B:205:0x063f, B:208:0x064a, B:210:0x0694, B:211:0x0698, B:213:0x069c, B:215:0x06aa, B:217:0x06ba, B:218:0x06c7, B:220:0x06cd, B:222:0x06db, B:224:0x06e4, B:225:0x06e8, B:227:0x06ef, B:226:0x06eb, B:189:0x05bc), top: B:243:0x05bc }] */
        /* JADX WARN: Code duplicated, block: B:239:0x03d2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:255:0x0694 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:258:0x063f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:46:0x0150 A[Catch: Exception -> 0x071b, TryCatch #1 {Exception -> 0x071b, blocks: (B:17:0x0065, B:82:0x0303, B:84:0x030a, B:87:0x0312, B:89:0x0331, B:91:0x0345, B:93:0x0349, B:95:0x036a, B:94:0x0367, B:96:0x037b, B:20:0x007d, B:44:0x014c, B:46:0x0150, B:48:0x0173, B:50:0x0188, B:52:0x018c, B:54:0x01ad, B:53:0x01aa, B:23:0x008f, B:25:0x0095, B:28:0x009d, B:30:0x00b0, B:32:0x00cd, B:34:0x00e1, B:36:0x00e5, B:38:0x0106, B:37:0x0103, B:39:0x0117, B:41:0x012e, B:56:0x01c1, B:58:0x01e5, B:60:0x01fa, B:62:0x01fe, B:63:0x0232, B:65:0x0236, B:67:0x0250, B:68:0x027a, B:69:0x027d, B:71:0x0297, B:72:0x02c1, B:73:0x02c3, B:75:0x02c9, B:77:0x02cf, B:79:0x02d5, B:98:0x0393, B:100:0x039d), top: B:238:0x0027 }] */
        /* JADX WARN: Code duplicated, block: B:48:0x0173 A[Catch: Exception -> 0x071b, TryCatch #1 {Exception -> 0x071b, blocks: (B:17:0x0065, B:82:0x0303, B:84:0x030a, B:87:0x0312, B:89:0x0331, B:91:0x0345, B:93:0x0349, B:95:0x036a, B:94:0x0367, B:96:0x037b, B:20:0x007d, B:44:0x014c, B:46:0x0150, B:48:0x0173, B:50:0x0188, B:52:0x018c, B:54:0x01ad, B:53:0x01aa, B:23:0x008f, B:25:0x0095, B:28:0x009d, B:30:0x00b0, B:32:0x00cd, B:34:0x00e1, B:36:0x00e5, B:38:0x0106, B:37:0x0103, B:39:0x0117, B:41:0x012e, B:56:0x01c1, B:58:0x01e5, B:60:0x01fa, B:62:0x01fe, B:63:0x0232, B:65:0x0236, B:67:0x0250, B:68:0x027a, B:69:0x027d, B:71:0x0297, B:72:0x02c1, B:73:0x02c3, B:75:0x02c9, B:77:0x02cf, B:79:0x02d5, B:98:0x0393, B:100:0x039d), top: B:238:0x0027 }] */
        /* JADX WARN: Code duplicated, block: B:53:0x01aa A[Catch: Exception -> 0x071b, TryCatch #1 {Exception -> 0x071b, blocks: (B:17:0x0065, B:82:0x0303, B:84:0x030a, B:87:0x0312, B:89:0x0331, B:91:0x0345, B:93:0x0349, B:95:0x036a, B:94:0x0367, B:96:0x037b, B:20:0x007d, B:44:0x014c, B:46:0x0150, B:48:0x0173, B:50:0x0188, B:52:0x018c, B:54:0x01ad, B:53:0x01aa, B:23:0x008f, B:25:0x0095, B:28:0x009d, B:30:0x00b0, B:32:0x00cd, B:34:0x00e1, B:36:0x00e5, B:38:0x0106, B:37:0x0103, B:39:0x0117, B:41:0x012e, B:56:0x01c1, B:58:0x01e5, B:60:0x01fa, B:62:0x01fe, B:63:0x0232, B:65:0x0236, B:67:0x0250, B:68:0x027a, B:69:0x027d, B:71:0x0297, B:72:0x02c1, B:73:0x02c3, B:75:0x02c9, B:77:0x02cf, B:79:0x02d5, B:98:0x0393, B:100:0x039d), top: B:238:0x0027 }] */
        /* JADX WARN: Code duplicated, block: B:89:0x0331 A[Catch: Exception -> 0x071b, TryCatch #1 {Exception -> 0x071b, blocks: (B:17:0x0065, B:82:0x0303, B:84:0x030a, B:87:0x0312, B:89:0x0331, B:91:0x0345, B:93:0x0349, B:95:0x036a, B:94:0x0367, B:96:0x037b, B:20:0x007d, B:44:0x014c, B:46:0x0150, B:48:0x0173, B:50:0x0188, B:52:0x018c, B:54:0x01ad, B:53:0x01aa, B:23:0x008f, B:25:0x0095, B:28:0x009d, B:30:0x00b0, B:32:0x00cd, B:34:0x00e1, B:36:0x00e5, B:38:0x0106, B:37:0x0103, B:39:0x0117, B:41:0x012e, B:56:0x01c1, B:58:0x01e5, B:60:0x01fa, B:62:0x01fe, B:63:0x0232, B:65:0x0236, B:67:0x0250, B:68:0x027a, B:69:0x027d, B:71:0x0297, B:72:0x02c1, B:73:0x02c3, B:75:0x02c9, B:77:0x02cf, B:79:0x02d5, B:98:0x0393, B:100:0x039d), top: B:238:0x0027 }] */
        /* JADX WARN: Code duplicated, block: B:94:0x0367 A[Catch: Exception -> 0x071b, TryCatch #1 {Exception -> 0x071b, blocks: (B:17:0x0065, B:82:0x0303, B:84:0x030a, B:87:0x0312, B:89:0x0331, B:91:0x0345, B:93:0x0349, B:95:0x036a, B:94:0x0367, B:96:0x037b, B:20:0x007d, B:44:0x014c, B:46:0x0150, B:48:0x0173, B:50:0x0188, B:52:0x018c, B:54:0x01ad, B:53:0x01aa, B:23:0x008f, B:25:0x0095, B:28:0x009d, B:30:0x00b0, B:32:0x00cd, B:34:0x00e1, B:36:0x00e5, B:38:0x0106, B:37:0x0103, B:39:0x0117, B:41:0x012e, B:56:0x01c1, B:58:0x01e5, B:60:0x01fa, B:62:0x01fe, B:63:0x0232, B:65:0x0236, B:67:0x0250, B:68:0x027a, B:69:0x027d, B:71:0x0297, B:72:0x02c1, B:73:0x02c3, B:75:0x02c9, B:77:0x02cf, B:79:0x02d5, B:98:0x0393, B:100:0x039d), top: B:238:0x0027 }] */
        /* JADX WARN: Code duplicated, block: B:97:0x038e  */
        /* JADX WARN: Instruction removed from duplicated block: B:123:0x03e7, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:208:0x064a, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            List<OnlineSubtitle> arrayList;
            String str2;
            int i;
            String str3;
            Object objFetchMetadataBySearch;
            List list;
            CharSequence charSequence;
            Integer intOrNull;
            Object objResolveImdbIdForTmdb;
            Object objResolveTmdbIdForImdb;
            Pair pair;
            String strValueOf;
            Map mapMutableMapOf;
            String str4;
            String str5;
            String strTrimStart;
            Map mapMutableMapOf2;
            ArrayList arrayList2;
            LinkedHashSet linkedHashSet;
            String str6;
            final ArrayList arrayListEmptyList;
            String lowerCase;
            List<String> listSplit;
            String lowerCase2;
            String lowerCase3;
            Map mapMutableMapOf3;
            Integer num;
            Integer num2;
            TmdbMetadataFetcher.TmdbResult tmdbResult;
            int i2;
            Integer tmdbId;
            String strValueOf2;
            String imdbId;
            String str7;
            String str8;
            String str9;
            Map mapMutableMapOf4;
            String strTrimStart2;
            Map mapMutableMapOf5;
            Function1<String, Unit> function1;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i3 = this.label;
            try {
                if (i3 == 0) {
                    ResultKt.throwOnFailure(obj);
                    arrayList = new ArrayList();
                    String str10 = this.$rawId;
                    if (str10 == null || StringsKt.isBlank(str10)) {
                        String str11 = this.$query;
                        if (str11 == null || StringsKt.isBlank(str11)) {
                            str = SubtitleManager.TAG;
                            arrayList = arrayList;
                        } else {
                            try {
                                TmdbMetadataFetcher tmdbMetadataFetcher = TmdbMetadataFetcher.INSTANCE;
                                String str12 = this.$query;
                                boolean z = !this.$isSeries;
                                str2 = SubtitleManager.TAG;
                                try {
                                    C06801 c06801 = this;
                                    this.L$0 = arrayList;
                                    try {
                                        this.I$0 = 0;
                                        this.label = 3;
                                        str3 = null;
                                        objFetchMetadataBySearch = tmdbMetadataFetcher.fetchMetadataBySearch(str12, null, z, c06801);
                                        if (objFetchMetadataBySearch != coroutine_suspended) {
                                            list = arrayList;
                                            i = 0;
                                            tmdbResult = (TmdbMetadataFetcher.TmdbResult) objFetchMetadataBySearch;
                                            if (tmdbResult != null) {
                                                tmdbId = tmdbResult.getTmdbId();
                                                if (tmdbId != null) {
                                                    strValueOf2 = String.valueOf(tmdbId.intValue());
                                                } else {
                                                    strValueOf2 = str3;
                                                }
                                                imdbId = tmdbResult.getImdbId();
                                                if (imdbId == null) {
                                                    str7 = imdbId;
                                                } else if (strValueOf2 != null) {
                                                    str7 = "tmdb_" + strValueOf2;
                                                } else {
                                                    str7 = str3;
                                                }
                                                str8 = str7;
                                                if (str8 != null) {
                                                    function1.invoke(str7);
                                                    Unit unit = Unit.INSTANCE;
                                                }
                                                str9 = strValueOf2;
                                                if (str9 != null) {
                                                    i2 = i;
                                                    if (this.$apiKey != null) {
                                                        if (imdbId != null) {
                                                            strTrimStart2 = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(imdbId, (CharSequence) "tt"), (CharSequence) "TT"), '0');
                                                            mapMutableMapOf5 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                                            if (this.$seasonNumber != null) {
                                                                mapMutableMapOf5.put("imdb_id", strTrimStart2);
                                                            } else {
                                                                mapMutableMapOf5.put("imdb_id", strTrimStart2);
                                                            }
                                                            list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf5, this.$apiKey, this.$token, this.$videoFps));
                                                        } else if (strValueOf2 != null) {
                                                            mapMutableMapOf4 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                                            if (this.$seasonNumber == null) {
                                                                if (this.$isSeries) {
                                                                    mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                    if (list.isEmpty()) {
                                                                        list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                    }
                                                                } else {
                                                                    mapMutableMapOf4.put("tmdb_id", strValueOf2);
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                    if (list.isEmpty()) {
                                                                        list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                    }
                                                                }
                                                            } else if (this.$isSeries) {
                                                                mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                                                list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                if (list.isEmpty()) {
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                }
                                                            } else {
                                                                mapMutableMapOf4.put("tmdb_id", strValueOf2);
                                                                list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                if (list.isEmpty()) {
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                }
                                                            }
                                                        }
                                                    }
                                                    if (imdbId != null) {
                                                        list.addAll(this.this$0.searchOpenSubtitlesRest(imdbId, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                                    }
                                                    if (!list.isEmpty()) {
                                                        arrayList = list;
                                                        str = str2;
                                                        i = 1;
                                                    }
                                                    if (i == 0) {
                                                        if (this.$apiKey != null) {
                                                            mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                                            num = this.$seasonNumber;
                                                            if (num != null) {
                                                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                                            }
                                                            num2 = this.$episodeNumber;
                                                            if (num2 != null) {
                                                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                                            }
                                                            arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                                        }
                                                        arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                                    }
                                                } else {
                                                    i2 = i;
                                                    if (this.$apiKey != null) {
                                                        if (imdbId != null) {
                                                            strTrimStart2 = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(imdbId, (CharSequence) "tt"), (CharSequence) "TT"), '0');
                                                            mapMutableMapOf5 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                                            if (this.$seasonNumber != null) {
                                                                mapMutableMapOf5.put("imdb_id", strTrimStart2);
                                                            } else {
                                                                mapMutableMapOf5.put("imdb_id", strTrimStart2);
                                                            }
                                                            list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf5, this.$apiKey, this.$token, this.$videoFps));
                                                        } else if (strValueOf2 != null) {
                                                            mapMutableMapOf4 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                                            if (this.$seasonNumber == null) {
                                                                if (this.$isSeries) {
                                                                    mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                    if (list.isEmpty()) {
                                                                        list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                    }
                                                                } else {
                                                                    mapMutableMapOf4.put("tmdb_id", strValueOf2);
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                    if (list.isEmpty()) {
                                                                        list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                    }
                                                                }
                                                            } else if (this.$isSeries) {
                                                                mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                                                list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                if (list.isEmpty()) {
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                }
                                                            } else {
                                                                mapMutableMapOf4.put("tmdb_id", strValueOf2);
                                                                list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                                                if (list.isEmpty()) {
                                                                    list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                                                }
                                                            }
                                                        }
                                                    }
                                                    if (imdbId != null) {
                                                        list.addAll(this.this$0.searchOpenSubtitlesRest(imdbId, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                                    }
                                                    if (!list.isEmpty()) {
                                                        arrayList = list;
                                                        str = str2;
                                                        i = 1;
                                                    }
                                                    if (i == 0) {
                                                        if (this.$apiKey != null) {
                                                            mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                                            num = this.$seasonNumber;
                                                            if (num != null) {
                                                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                                            }
                                                            num2 = this.$episodeNumber;
                                                            if (num2 != null) {
                                                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                                            }
                                                            arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                                        }
                                                        arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                                    }
                                                }
                                                return Unit.INSTANCE;
                                            }
                                            i2 = i;
                                            i = i2;
                                            arrayList = list;
                                            str = str2;
                                            if (i == 0) {
                                                if (this.$apiKey != null) {
                                                    mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                                    num = this.$seasonNumber;
                                                    if (num != null) {
                                                        mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                                    }
                                                    num2 = this.$episodeNumber;
                                                    if (num2 != null) {
                                                        mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                                    }
                                                    arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                                }
                                                arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                            }
                                        }
                                        return coroutine_suspended;
                                    } catch (Exception e) {
                                        e = e;
                                        arrayList = arrayList;
                                        i = 0;
                                        str = str2;
                                        Log.w(str, "Smart TMDb bridge error for query '" + this.$query + "': " + e.getMessage());
                                        if (i == 0) {
                                            if (this.$apiKey != null) {
                                                mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                                num = this.$seasonNumber;
                                                if (num != null) {
                                                    mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                                }
                                                num2 = this.$episodeNumber;
                                                if (num2 != null) {
                                                    mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                                }
                                                arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                            }
                                            arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                        }
                                        arrayList2 = new ArrayList();
                                        linkedHashSet = new LinkedHashSet();
                                        for (OnlineSubtitle onlineSubtitle : arrayList) {
                                            String string = StringsKt.trim((CharSequence) onlineSubtitle.getName()).toString();
                                            Locale ROOT = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                            lowerCase2 = string.toLowerCase(ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                            String language = onlineSubtitle.getLanguage();
                                            Locale ROOT2 = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                                            lowerCase3 = language.toLowerCase(ROOT2);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                            if (linkedHashSet.add(lowerCase2 + "_" + lowerCase3)) {
                                                arrayList2.add(onlineSubtitle);
                                            }
                                        }
                                        str6 = this.$query;
                                        if (str6 != null) {
                                            Locale ROOT3 = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                                            lowerCase = str6.toLowerCase(ROOT3);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            if (lowerCase != null) {
                                                arrayListEmptyList = CollectionsKt.emptyList();
                                            } else {
                                                arrayListEmptyList = CollectionsKt.emptyList();
                                            }
                                        } else {
                                            arrayListEmptyList = CollectionsKt.emptyList();
                                        }
                                        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1
                                            /* JADX WARN: Multi-variable type inference failed */
                                            @Override // java.util.Comparator
                                            public final int compare(T t, T t2) {
                                                return ComparisonsKt.compareValues(Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t2).getHashMatch()), Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t).getHashMatch()));
                                            }
                                        };
                                        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1
                                            /* JADX WARN: Multi-variable type inference failed */
                                            @Override // java.util.Comparator
                                            public final int compare(T t, T t2) {
                                                int iCompare = comparator.compare(t, t2);
                                                if (iCompare != 0) {
                                                    return iCompare;
                                                }
                                                String language2 = ((SubtitleManager.OnlineSubtitle) t2).getLanguage();
                                                Locale ROOT4 = Locale.ROOT;
                                                Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                                                String lowerCase4 = language2.toLowerCase(ROOT4);
                                                Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                                Boolean boolValueOf = Boolean.valueOf(Intrinsics.areEqual(lowerCase4, "tr"));
                                                String language3 = ((SubtitleManager.OnlineSubtitle) t).getLanguage();
                                                Locale ROOT5 = Locale.ROOT;
                                                Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                                                String lowerCase5 = language3.toLowerCase(ROOT5);
                                                Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                                return ComparisonsKt.compareValues(boolValueOf, Boolean.valueOf(Intrinsics.areEqual(lowerCase5, "tr")));
                                            }
                                        };
                                        final Comparator comparator3 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2
                                            /* JADX WARN: Multi-variable type inference failed */
                                            @Override // java.util.Comparator
                                            public final int compare(T t, T t2) {
                                                Integer numValueOf;
                                                Integer numValueOf2;
                                                int i4;
                                                int iCompare = comparator2.compare(t, t2);
                                                if (iCompare != 0) {
                                                    return iCompare;
                                                }
                                                SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t2;
                                                int i5 = 0;
                                                if (arrayListEmptyList.isEmpty()) {
                                                    numValueOf = (Comparable) 0;
                                                } else {
                                                    String name = onlineSubtitle2.getName();
                                                    Locale ROOT4 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                                                    String lowerCase4 = name.toLowerCase(ROOT4);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                                    List list2 = arrayListEmptyList;
                                                    if ((list2 instanceof Collection) && list2.isEmpty()) {
                                                        i4 = 0;
                                                    } else {
                                                        Iterator<T> it = list2.iterator();
                                                        i4 = 0;
                                                        while (it.hasNext()) {
                                                            if (StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) it.next(), false, 2, (Object) null) && (i4 = i4 + 1) < 0) {
                                                                CollectionsKt.throwCountOverflow();
                                                            }
                                                        }
                                                    }
                                                    numValueOf = Integer.valueOf(i4);
                                                }
                                                SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t;
                                                if (arrayListEmptyList.isEmpty()) {
                                                    numValueOf2 = (Comparable) 0;
                                                } else {
                                                    String name2 = onlineSubtitle3.getName();
                                                    Locale ROOT5 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                                                    String lowerCase5 = name2.toLowerCase(ROOT5);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                                    List list3 = arrayListEmptyList;
                                                    if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                                                        Iterator<T> it2 = list3.iterator();
                                                        int i6 = 0;
                                                        while (it2.hasNext()) {
                                                            if (StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) it2.next(), false, 2, (Object) null) && (i6 = i6 + 1) < 0) {
                                                                CollectionsKt.throwCountOverflow();
                                                            }
                                                        }
                                                        i5 = i6;
                                                    }
                                                    numValueOf2 = Integer.valueOf(i5);
                                                }
                                                return ComparisonsKt.compareValues(numValueOf, numValueOf2);
                                            }
                                        };
                                        final Float f = this.$videoFps;
                                        this.$callback.invoke(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1
                                            /* JADX WARN: Multi-variable type inference failed */
                                            @Override // java.util.Comparator
                                            public final int compare(T t, T t2) {
                                                Float fValueOf;
                                                Float fValueOf2;
                                                int iCompare = comparator3.compare(t, t2);
                                                if (iCompare != 0) {
                                                    return iCompare;
                                                }
                                                SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t;
                                                if (onlineSubtitle2.getFps() != null && f != null) {
                                                    fValueOf = Float.valueOf(Math.abs(onlineSubtitle2.getFps().floatValue() - f.floatValue()));
                                                } else {
                                                    fValueOf = Float.valueOf(999.0f);
                                                }
                                                SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t2;
                                                if (onlineSubtitle3.getFps() != null && f != null) {
                                                    fValueOf2 = Float.valueOf(Math.abs(onlineSubtitle3.getFps().floatValue() - f.floatValue()));
                                                } else {
                                                    fValueOf2 = Float.valueOf(999.0f);
                                                }
                                                return ComparisonsKt.compareValues(fValueOf, fValueOf2);
                                            }
                                        }));
                                        return Unit.INSTANCE;
                                    }
                                } catch (Exception e2) {
                                    e = e2;
                                }
                            } catch (Exception e3) {
                                e = e3;
                                str2 = SubtitleManager.TAG;
                            }
                        }
                    } else {
                        String strCleanMediaId = this.this$0.cleanMediaId(this.$rawId);
                        charSequence = "TT";
                        if (StringsKt.startsWith$default(strCleanMediaId, "tt", false, 2, (Object) null)) {
                            String strTrimStart3 = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(strCleanMediaId, (CharSequence) "tt"), charSequence), '0');
                            if (this.$apiKey != null) {
                                Map mapMutableMapOf6 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                if (this.$seasonNumber == null || this.$episodeNumber == null) {
                                    mapMutableMapOf6.put("imdb_id", strTrimStart3);
                                } else {
                                    mapMutableMapOf6.put("parent_imdb_id", strTrimStart3);
                                    mapMutableMapOf6.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                    mapMutableMapOf6.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                                }
                                arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf6, this.$apiKey, this.$token, this.$videoFps));
                            }
                            arrayList.addAll(this.this$0.searchOpenSubtitlesRest(strCleanMediaId, this.$seasonNumber, this.$episodeNumber, this.$languages));
                            if (arrayList.isEmpty()) {
                                this.L$0 = arrayList;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(strCleanMediaId);
                                this.L$2 = SpillingKt.nullOutSpilledVariable(strTrimStart3);
                                this.label = 1;
                                objResolveTmdbIdForImdb = TmdbMetadataFetcher.INSTANCE.resolveTmdbIdForImdb(strCleanMediaId, this);
                                if (objResolveTmdbIdForImdb == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                pair = (Pair) objResolveTmdbIdForImdb;
                                if (pair != null) {
                                    strValueOf = String.valueOf(((Number) pair.component1()).intValue());
                                    arrayList.addAll(this.this$0.searchVdrkSubtitles(strValueOf, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                    if (this.$apiKey != null) {
                                        mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                        if (this.$seasonNumber != null) {
                                            mapMutableMapOf.put("tmdb_id", strValueOf);
                                        } else {
                                            mapMutableMapOf.put("tmdb_id", strValueOf);
                                        }
                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf, this.$apiKey, this.$token, this.$videoFps));
                                    }
                                }
                                str = SubtitleManager.TAG;
                            } else {
                                str = SubtitleManager.TAG;
                                arrayList = arrayList;
                            }
                        } else {
                            String strTrimStart4 = StringsKt.trimStart(strCleanMediaId, '0');
                            arrayList.addAll(this.this$0.searchVdrkSubtitles(strTrimStart4, this.$seasonNumber, this.$episodeNumber, this.$languages));
                            if (this.$apiKey != null) {
                                Map mapMutableMapOf7 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                if (this.$seasonNumber != null && this.$episodeNumber != null) {
                                    mapMutableMapOf7.put("parent_tmdb_id", strTrimStart4);
                                    mapMutableMapOf7.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                    mapMutableMapOf7.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                                    Boxing.boxBoolean(arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf7, this.$apiKey, this.$token, this.$videoFps)));
                                } else if (this.$isSeries) {
                                    mapMutableMapOf7.put("parent_tmdb_id", strTrimStart4);
                                    arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf7, this.$apiKey, this.$token, this.$videoFps));
                                    if (arrayList.isEmpty()) {
                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strTrimStart4)), this.$apiKey, this.$token, this.$videoFps));
                                    }
                                    Unit unit2 = Unit.INSTANCE;
                                } else {
                                    mapMutableMapOf7.put("tmdb_id", strTrimStart4);
                                    arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf7, this.$apiKey, this.$token, this.$videoFps));
                                    if (arrayList.isEmpty()) {
                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strTrimStart4)), this.$apiKey, this.$token, this.$videoFps));
                                    }
                                    Unit unit3 = Unit.INSTANCE;
                                }
                            }
                            if (!arrayList.isEmpty() || (intOrNull = StringsKt.toIntOrNull(strTrimStart4)) == null || intOrNull.intValue() <= 0) {
                                str = SubtitleManager.TAG;
                                arrayList = arrayList;
                            } else {
                                this.L$0 = arrayList;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(strCleanMediaId);
                                this.L$2 = SpillingKt.nullOutSpilledVariable(strTrimStart4);
                                this.L$3 = SpillingKt.nullOutSpilledVariable(intOrNull);
                                this.label = 2;
                                objResolveImdbIdForTmdb = TmdbMetadataFetcher.INSTANCE.resolveImdbIdForTmdb(intOrNull.intValue(), !this.$isSeries, this);
                                if (objResolveImdbIdForTmdb == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                str4 = (String) objResolveImdbIdForTmdb;
                                str5 = str4;
                                if (str5 != null) {
                                    strTrimStart = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(str4, (CharSequence) "tt"), charSequence), '0');
                                    if (this.$apiKey != null) {
                                        mapMutableMapOf2 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                        if (this.$seasonNumber != null) {
                                            mapMutableMapOf2.put("imdb_id", strTrimStart);
                                        } else {
                                            mapMutableMapOf2.put("imdb_id", strTrimStart);
                                        }
                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf2, this.$apiKey, this.$token, this.$videoFps));
                                    }
                                    arrayList.addAll(this.this$0.searchOpenSubtitlesRest(str4, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                }
                                str = SubtitleManager.TAG;
                            }
                        }
                    }
                } else if (i3 == 1) {
                    List list2 = (List) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    arrayList = list2;
                    objResolveTmdbIdForImdb = obj;
                    pair = (Pair) objResolveTmdbIdForImdb;
                    if (pair != null) {
                        strValueOf = String.valueOf(((Number) pair.component1()).intValue());
                        arrayList.addAll(this.this$0.searchVdrkSubtitles(strValueOf, this.$seasonNumber, this.$episodeNumber, this.$languages));
                        if (this.$apiKey != null) {
                            mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                            if (this.$seasonNumber != null || this.$episodeNumber == null) {
                                mapMutableMapOf.put("tmdb_id", strValueOf);
                            } else {
                                mapMutableMapOf.put("parent_tmdb_id", strValueOf);
                                mapMutableMapOf.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                mapMutableMapOf.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                            }
                            arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf, this.$apiKey, this.$token, this.$videoFps));
                        }
                    }
                    str = SubtitleManager.TAG;
                } else if (i3 == 2) {
                    List list3 = (List) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    arrayList = list3;
                    charSequence = "TT";
                    objResolveImdbIdForTmdb = obj;
                    str4 = (String) objResolveImdbIdForTmdb;
                    str5 = str4;
                    if (str5 != null && !StringsKt.isBlank(str5)) {
                        strTrimStart = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(str4, (CharSequence) "tt"), charSequence), '0');
                        if (this.$apiKey != null) {
                            mapMutableMapOf2 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                            if (this.$seasonNumber != null || this.$episodeNumber == null) {
                                mapMutableMapOf2.put("imdb_id", strTrimStart);
                            } else {
                                mapMutableMapOf2.put("parent_imdb_id", strTrimStart);
                                mapMutableMapOf2.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                mapMutableMapOf2.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                            }
                            arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf2, this.$apiKey, this.$token, this.$videoFps));
                        }
                        arrayList.addAll(this.this$0.searchOpenSubtitlesRest(str4, this.$seasonNumber, this.$episodeNumber, this.$languages));
                    }
                    str = SubtitleManager.TAG;
                } else {
                    if (i3 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    int i4 = this.I$0;
                    arrayList = (List) this.L$0;
                    try {
                        ResultKt.throwOnFailure(obj);
                        str2 = SubtitleManager.TAG;
                        objFetchMetadataBySearch = obj;
                        i = i4;
                        list = arrayList;
                        str3 = null;
                        try {
                            tmdbResult = (TmdbMetadataFetcher.TmdbResult) objFetchMetadataBySearch;
                            if (tmdbResult != null) {
                                tmdbId = tmdbResult.getTmdbId();
                                if (tmdbId != null) {
                                    try {
                                        strValueOf2 = String.valueOf(tmdbId.intValue());
                                    } catch (Exception e4) {
                                        e = e4;
                                        arrayList = list;
                                        try {
                                            str = str2;
                                            try {
                                                Log.w(str, "Smart TMDb bridge error for query '" + this.$query + "': " + e.getMessage());
                                                if (i == 0) {
                                                    if (this.$apiKey != null) {
                                                        mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                                        num = this.$seasonNumber;
                                                        if (num != null) {
                                                            mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                                        }
                                                        num2 = this.$episodeNumber;
                                                        if (num2 != null) {
                                                            mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                                        }
                                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                                    }
                                                    arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                                }
                                                arrayList2 = new ArrayList();
                                                linkedHashSet = new LinkedHashSet();
                                                while (r4.hasNext()) {
                                                    String string2 = StringsKt.trim((CharSequence) onlineSubtitle.getName()).toString();
                                                    Locale ROOT4 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                                                    lowerCase2 = string2.toLowerCase(ROOT4);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                                    String language2 = onlineSubtitle.getLanguage();
                                                    Locale ROOT5 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                                                    lowerCase3 = language2.toLowerCase(ROOT5);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                                    if (linkedHashSet.add(lowerCase2 + "_" + lowerCase3)) {
                                                        arrayList2.add(onlineSubtitle);
                                                    }
                                                }
                                                str6 = this.$query;
                                                if (str6 != null) {
                                                    Locale ROOT6 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT6, "ROOT");
                                                    lowerCase = str6.toLowerCase(ROOT6);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                    if (lowerCase != null) {
                                                        arrayListEmptyList = CollectionsKt.emptyList();
                                                    } else {
                                                        arrayListEmptyList = CollectionsKt.emptyList();
                                                    }
                                                } else {
                                                    arrayListEmptyList = CollectionsKt.emptyList();
                                                }
                                                final Comparator comparator4 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1
                                                    /* JADX WARN: Multi-variable type inference failed */
                                                    @Override // java.util.Comparator
                                                    public final int compare(T t, T t2) {
                                                        return ComparisonsKt.compareValues(Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t2).getHashMatch()), Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t).getHashMatch()));
                                                    }
                                                };
                                                final Comparator comparator5 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1
                                                    /* JADX WARN: Multi-variable type inference failed */
                                                    @Override // java.util.Comparator
                                                    public final int compare(T t, T t2) {
                                                        int iCompare = comparator4.compare(t, t2);
                                                        if (iCompare != 0) {
                                                            return iCompare;
                                                        }
                                                        String language3 = ((SubtitleManager.OnlineSubtitle) t2).getLanguage();
                                                        Locale ROOT7 = Locale.ROOT;
                                                        Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                                                        String lowerCase4 = language3.toLowerCase(ROOT7);
                                                        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                                        Boolean boolValueOf = Boolean.valueOf(Intrinsics.areEqual(lowerCase4, "tr"));
                                                        String language4 = ((SubtitleManager.OnlineSubtitle) t).getLanguage();
                                                        Locale ROOT8 = Locale.ROOT;
                                                        Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                                                        String lowerCase5 = language4.toLowerCase(ROOT8);
                                                        Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                                        return ComparisonsKt.compareValues(boolValueOf, Boolean.valueOf(Intrinsics.areEqual(lowerCase5, "tr")));
                                                    }
                                                };
                                                final Comparator comparator6 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2
                                                    /* JADX WARN: Multi-variable type inference failed */
                                                    @Override // java.util.Comparator
                                                    public final int compare(T t, T t2) {
                                                        Integer numValueOf;
                                                        Integer numValueOf2;
                                                        int i5;
                                                        int iCompare = comparator5.compare(t, t2);
                                                        if (iCompare != 0) {
                                                            return iCompare;
                                                        }
                                                        SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t2;
                                                        int i6 = 0;
                                                        if (arrayListEmptyList.isEmpty()) {
                                                            numValueOf = (Comparable) 0;
                                                        } else {
                                                            String name = onlineSubtitle2.getName();
                                                            Locale ROOT7 = Locale.ROOT;
                                                            Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                                                            String lowerCase4 = name.toLowerCase(ROOT7);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                                            List list4 = arrayListEmptyList;
                                                            if ((list4 instanceof Collection) && list4.isEmpty()) {
                                                                i5 = 0;
                                                            } else {
                                                                Iterator<T> it = list4.iterator();
                                                                i5 = 0;
                                                                while (it.hasNext()) {
                                                                    if (StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) it.next(), false, 2, (Object) null) && (i5 = i5 + 1) < 0) {
                                                                        CollectionsKt.throwCountOverflow();
                                                                    }
                                                                }
                                                            }
                                                            numValueOf = Integer.valueOf(i5);
                                                        }
                                                        SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t;
                                                        if (arrayListEmptyList.isEmpty()) {
                                                            numValueOf2 = (Comparable) 0;
                                                        } else {
                                                            String name2 = onlineSubtitle3.getName();
                                                            Locale ROOT8 = Locale.ROOT;
                                                            Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                                                            String lowerCase5 = name2.toLowerCase(ROOT8);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                                            List list5 = arrayListEmptyList;
                                                            if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                                                                Iterator<T> it2 = list5.iterator();
                                                                int i7 = 0;
                                                                while (it2.hasNext()) {
                                                                    if (StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) it2.next(), false, 2, (Object) null) && (i7 = i7 + 1) < 0) {
                                                                        CollectionsKt.throwCountOverflow();
                                                                    }
                                                                }
                                                                i6 = i7;
                                                            }
                                                            numValueOf2 = Integer.valueOf(i6);
                                                        }
                                                        return ComparisonsKt.compareValues(numValueOf, numValueOf2);
                                                    }
                                                };
                                                final Float f2 = this.$videoFps;
                                                this.$callback.invoke(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1
                                                    /* JADX WARN: Multi-variable type inference failed */
                                                    @Override // java.util.Comparator
                                                    public final int compare(T t, T t2) {
                                                        Float fValueOf;
                                                        Float fValueOf2;
                                                        int iCompare = comparator6.compare(t, t2);
                                                        if (iCompare != 0) {
                                                            return iCompare;
                                                        }
                                                        SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t;
                                                        if (onlineSubtitle2.getFps() != null && f2 != null) {
                                                            fValueOf = Float.valueOf(Math.abs(onlineSubtitle2.getFps().floatValue() - f2.floatValue()));
                                                        } else {
                                                            fValueOf = Float.valueOf(999.0f);
                                                        }
                                                        SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t2;
                                                        if (onlineSubtitle3.getFps() != null && f2 != null) {
                                                            fValueOf2 = Float.valueOf(Math.abs(onlineSubtitle3.getFps().floatValue() - f2.floatValue()));
                                                        } else {
                                                            fValueOf2 = Float.valueOf(999.0f);
                                                        }
                                                        return ComparisonsKt.compareValues(fValueOf, fValueOf2);
                                                    }
                                                }));
                                            } catch (Exception e5) {
                                                e = e5;
                                                Log.e(str, "searchOnlineSubtitles error: " + e.getMessage());
                                                this.$callback.invoke(CollectionsKt.emptyList());
                                            }
                                        } catch (Exception e6) {
                                            e = e6;
                                            str = str2;
                                            Log.e(str, "searchOnlineSubtitles error: " + e.getMessage());
                                            this.$callback.invoke(CollectionsKt.emptyList());
                                        }
                                        return Unit.INSTANCE;
                                    }
                                } else {
                                    strValueOf2 = str3;
                                }
                                imdbId = tmdbResult.getImdbId();
                                if (imdbId == null) {
                                    str7 = imdbId;
                                } else if (strValueOf2 != null) {
                                    str7 = "tmdb_" + strValueOf2;
                                } else {
                                    str7 = str3;
                                }
                                str8 = str7;
                                if (str8 != null && !StringsKt.isBlank(str8) && (function1 = this.$onIdDiscovered) != null) {
                                    function1.invoke(str7);
                                    Unit unit4 = Unit.INSTANCE;
                                }
                                str9 = strValueOf2;
                                if (str9 != null || StringsKt.isBlank(str9)) {
                                    i2 = i;
                                } else {
                                    i2 = i;
                                    try {
                                        list.addAll(this.this$0.searchVdrkSubtitles(strValueOf2, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                    } catch (Exception e7) {
                                        e = e7;
                                        i = i2;
                                        arrayList = list;
                                        str = str2;
                                        Log.w(str, "Smart TMDb bridge error for query '" + this.$query + "': " + e.getMessage());
                                    }
                                }
                                if (this.$apiKey != null) {
                                    if (imdbId != null) {
                                        strTrimStart2 = StringsKt.trimStart(StringsKt.removePrefix(StringsKt.removePrefix(imdbId, (CharSequence) "tt"), (CharSequence) "TT"), '0');
                                        mapMutableMapOf5 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                        if (this.$seasonNumber != null || this.$episodeNumber == null) {
                                            mapMutableMapOf5.put("imdb_id", strTrimStart2);
                                        } else {
                                            mapMutableMapOf5.put("parent_imdb_id", strTrimStart2);
                                            mapMutableMapOf5.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                            mapMutableMapOf5.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                                        }
                                        list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf5, this.$apiKey, this.$token, this.$videoFps));
                                    } else if (strValueOf2 != null) {
                                        mapMutableMapOf4 = MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages));
                                        if (this.$seasonNumber == null && this.$episodeNumber != null) {
                                            mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                            mapMutableMapOf4.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(this.$seasonNumber.intValue()));
                                            mapMutableMapOf4.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(this.$episodeNumber.intValue()));
                                        } else if (this.$isSeries) {
                                            mapMutableMapOf4.put("parent_tmdb_id", strValueOf2);
                                            list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                            if (list.isEmpty()) {
                                                list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                            }
                                        } else {
                                            mapMutableMapOf4.put("tmdb_id", strValueOf2);
                                            list.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf4, this.$apiKey, this.$token, this.$videoFps));
                                            if (list.isEmpty()) {
                                                list.addAll(this.this$0.searchOpenSubtitlesV1(MapsKt.mutableMapOf(TuplesKt.to("languages", this.$languages), TuplesKt.to("parent_tmdb_id", strValueOf2)), this.$apiKey, this.$token, this.$videoFps));
                                            }
                                        }
                                    }
                                }
                                if (imdbId != null) {
                                    list.addAll(this.this$0.searchOpenSubtitlesRest(imdbId, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                }
                                if (!list.isEmpty()) {
                                    arrayList = list;
                                    str = str2;
                                    i = 1;
                                }
                                if (i == 0) {
                                    if (this.$apiKey != null) {
                                        mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                        num = this.$seasonNumber;
                                        if (num != null) {
                                            mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                        }
                                        num2 = this.$episodeNumber;
                                        if (num2 != null) {
                                            mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                        }
                                        arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                                    }
                                    arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                                }
                            } else {
                                i2 = i;
                            }
                            i = i2;
                            arrayList = list;
                            str = str2;
                        } catch (Exception e8) {
                            e = e8;
                        }
                    } catch (Exception e9) {
                        e = e9;
                        i = i4;
                        str2 = SubtitleManager.TAG;
                        str = str2;
                        Log.w(str, "Smart TMDb bridge error for query '" + this.$query + "': " + e.getMessage());
                        if (i == 0) {
                            if (this.$apiKey != null) {
                                mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                                num = this.$seasonNumber;
                                if (num != null) {
                                    mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                                }
                                num2 = this.$episodeNumber;
                                if (num2 != null) {
                                    mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                                }
                                arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                            }
                            arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                        }
                        arrayList2 = new ArrayList();
                        linkedHashSet = new LinkedHashSet();
                        while (r4.hasNext()) {
                            String string3 = StringsKt.trim((CharSequence) onlineSubtitle.getName()).toString();
                            Locale ROOT7 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                            lowerCase2 = string3.toLowerCase(ROOT7);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            String language3 = onlineSubtitle.getLanguage();
                            Locale ROOT8 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                            lowerCase3 = language3.toLowerCase(ROOT8);
                            Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                            if (linkedHashSet.add(lowerCase2 + "_" + lowerCase3)) {
                                arrayList2.add(onlineSubtitle);
                            }
                        }
                        str6 = this.$query;
                        if (str6 != null) {
                            Locale ROOT9 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT9, "ROOT");
                            lowerCase = str6.toLowerCase(ROOT9);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (lowerCase != null) {
                                arrayListEmptyList = CollectionsKt.emptyList();
                            } else {
                                arrayListEmptyList = CollectionsKt.emptyList();
                            }
                        } else {
                            arrayListEmptyList = CollectionsKt.emptyList();
                        }
                        final Comparator comparator7 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                return ComparisonsKt.compareValues(Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t2).getHashMatch()), Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t).getHashMatch()));
                            }
                        };
                        final Comparator comparator8 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                int iCompare = comparator7.compare(t, t2);
                                if (iCompare != 0) {
                                    return iCompare;
                                }
                                String language4 = ((SubtitleManager.OnlineSubtitle) t2).getLanguage();
                                Locale ROOT10 = Locale.ROOT;
                                Intrinsics.checkNotNullExpressionValue(ROOT10, "ROOT");
                                String lowerCase4 = language4.toLowerCase(ROOT10);
                                Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                Boolean boolValueOf = Boolean.valueOf(Intrinsics.areEqual(lowerCase4, "tr"));
                                String language5 = ((SubtitleManager.OnlineSubtitle) t).getLanguage();
                                Locale ROOT11 = Locale.ROOT;
                                Intrinsics.checkNotNullExpressionValue(ROOT11, "ROOT");
                                String lowerCase5 = language5.toLowerCase(ROOT11);
                                Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                return ComparisonsKt.compareValues(boolValueOf, Boolean.valueOf(Intrinsics.areEqual(lowerCase5, "tr")));
                            }
                        };
                        final Comparator comparator9 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                Integer numValueOf;
                                Integer numValueOf2;
                                int i5;
                                int iCompare = comparator8.compare(t, t2);
                                if (iCompare != 0) {
                                    return iCompare;
                                }
                                SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t2;
                                int i6 = 0;
                                if (arrayListEmptyList.isEmpty()) {
                                    numValueOf = (Comparable) 0;
                                } else {
                                    String name = onlineSubtitle2.getName();
                                    Locale ROOT10 = Locale.ROOT;
                                    Intrinsics.checkNotNullExpressionValue(ROOT10, "ROOT");
                                    String lowerCase4 = name.toLowerCase(ROOT10);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                    List list4 = arrayListEmptyList;
                                    if ((list4 instanceof Collection) && list4.isEmpty()) {
                                        i5 = 0;
                                    } else {
                                        Iterator<T> it = list4.iterator();
                                        i5 = 0;
                                        while (it.hasNext()) {
                                            if (StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) it.next(), false, 2, (Object) null) && (i5 = i5 + 1) < 0) {
                                                CollectionsKt.throwCountOverflow();
                                            }
                                        }
                                    }
                                    numValueOf = Integer.valueOf(i5);
                                }
                                SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t;
                                if (arrayListEmptyList.isEmpty()) {
                                    numValueOf2 = (Comparable) 0;
                                } else {
                                    String name2 = onlineSubtitle3.getName();
                                    Locale ROOT11 = Locale.ROOT;
                                    Intrinsics.checkNotNullExpressionValue(ROOT11, "ROOT");
                                    String lowerCase5 = name2.toLowerCase(ROOT11);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                    List list5 = arrayListEmptyList;
                                    if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                                        Iterator<T> it2 = list5.iterator();
                                        int i7 = 0;
                                        while (it2.hasNext()) {
                                            if (StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) it2.next(), false, 2, (Object) null) && (i7 = i7 + 1) < 0) {
                                                CollectionsKt.throwCountOverflow();
                                            }
                                        }
                                        i6 = i7;
                                    }
                                    numValueOf2 = Integer.valueOf(i6);
                                }
                                return ComparisonsKt.compareValues(numValueOf, numValueOf2);
                            }
                        };
                        final Float f3 = this.$videoFps;
                        this.$callback.invoke(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                Float fValueOf;
                                Float fValueOf2;
                                int iCompare = comparator9.compare(t, t2);
                                if (iCompare != 0) {
                                    return iCompare;
                                }
                                SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t;
                                if (onlineSubtitle2.getFps() != null && f3 != null) {
                                    fValueOf = Float.valueOf(Math.abs(onlineSubtitle2.getFps().floatValue() - f3.floatValue()));
                                } else {
                                    fValueOf = Float.valueOf(999.0f);
                                }
                                SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t2;
                                if (onlineSubtitle3.getFps() != null && f3 != null) {
                                    fValueOf2 = Float.valueOf(Math.abs(onlineSubtitle3.getFps().floatValue() - f3.floatValue()));
                                } else {
                                    fValueOf2 = Float.valueOf(999.0f);
                                }
                                return ComparisonsKt.compareValues(fValueOf, fValueOf2);
                            }
                        }));
                        return Unit.INSTANCE;
                    }
                    if (i == 0) {
                        if (this.$apiKey != null) {
                            mapMutableMapOf3 = MapsKt.mutableMapOf(TuplesKt.to(SearchIntents.EXTRA_QUERY, this.$query), TuplesKt.to("languages", this.$languages));
                            num = this.$seasonNumber;
                            if (num != null) {
                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_SEASON_NUMBER, String.valueOf(num.intValue()));
                            }
                            num2 = this.$episodeNumber;
                            if (num2 != null) {
                                mapMutableMapOf3.put(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, String.valueOf(num2.intValue()));
                            }
                            arrayList.addAll(this.this$0.searchOpenSubtitlesV1(mapMutableMapOf3, this.$apiKey, this.$token, this.$videoFps));
                        }
                        arrayList.addAll(this.this$0.searchOpenSubtitlesRestByQuery(this.$query, this.$seasonNumber, this.$episodeNumber, this.$languages));
                    }
                }
                arrayList2 = new ArrayList();
                linkedHashSet = new LinkedHashSet();
                while (r4.hasNext()) {
                    String string4 = StringsKt.trim((CharSequence) onlineSubtitle.getName()).toString();
                    Locale ROOT10 = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT10, "ROOT");
                    lowerCase2 = string4.toLowerCase(ROOT10);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    String language4 = onlineSubtitle.getLanguage();
                    Locale ROOT11 = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT11, "ROOT");
                    lowerCase3 = language4.toLowerCase(ROOT11);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    if (linkedHashSet.add(lowerCase2 + "_" + lowerCase3)) {
                        arrayList2.add(onlineSubtitle);
                    }
                }
                str6 = this.$query;
                if (str6 != null) {
                    Locale ROOT12 = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT12, "ROOT");
                    lowerCase = str6.toLowerCase(ROOT12);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (lowerCase != null || (listSplit = new Regex("\\s+").split(lowerCase, 0)) == null) {
                        arrayListEmptyList = CollectionsKt.emptyList();
                    } else {
                        ArrayList arrayList3 = new ArrayList();
                        for (Object obj2 : listSplit) {
                            String str13 = (String) obj2;
                            if (str13.length() > 2 && !Intrinsics.areEqual(str13, "the")) {
                                arrayList3.add(obj2);
                            }
                        }
                        arrayListEmptyList = arrayList3;
                    }
                } else {
                    arrayListEmptyList = CollectionsKt.emptyList();
                }
                final Comparator comparator10 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$compareByDescending$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t2).getHashMatch()), Boolean.valueOf(((SubtitleManager.OnlineSubtitle) t).getHashMatch()));
                    }
                };
                final Comparator comparator11 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        int iCompare = comparator10.compare(t, t2);
                        if (iCompare != 0) {
                            return iCompare;
                        }
                        String language5 = ((SubtitleManager.OnlineSubtitle) t2).getLanguage();
                        Locale ROOT13 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT13, "ROOT");
                        String lowerCase4 = language5.toLowerCase(ROOT13);
                        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                        Boolean boolValueOf = Boolean.valueOf(Intrinsics.areEqual(lowerCase4, "tr"));
                        String language6 = ((SubtitleManager.OnlineSubtitle) t).getLanguage();
                        Locale ROOT14 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT14, "ROOT");
                        String lowerCase5 = language6.toLowerCase(ROOT14);
                        Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                        return ComparisonsKt.compareValues(boolValueOf, Boolean.valueOf(Intrinsics.areEqual(lowerCase5, "tr")));
                    }
                };
                final Comparator comparator12 = new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenByDescending$2
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Integer numValueOf;
                        Integer numValueOf2;
                        int i5;
                        int iCompare = comparator11.compare(t, t2);
                        if (iCompare != 0) {
                            return iCompare;
                        }
                        SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t2;
                        int i6 = 0;
                        if (arrayListEmptyList.isEmpty()) {
                            numValueOf = (Comparable) 0;
                        } else {
                            String name = onlineSubtitle2.getName();
                            Locale ROOT13 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT13, "ROOT");
                            String lowerCase4 = name.toLowerCase(ROOT13);
                            Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                            List list4 = arrayListEmptyList;
                            if ((list4 instanceof Collection) && list4.isEmpty()) {
                                i5 = 0;
                            } else {
                                Iterator<T> it = list4.iterator();
                                i5 = 0;
                                while (it.hasNext()) {
                                    if (StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) it.next(), false, 2, (Object) null) && (i5 = i5 + 1) < 0) {
                                        CollectionsKt.throwCountOverflow();
                                    }
                                }
                            }
                            numValueOf = Integer.valueOf(i5);
                        }
                        SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t;
                        if (arrayListEmptyList.isEmpty()) {
                            numValueOf2 = (Comparable) 0;
                        } else {
                            String name2 = onlineSubtitle3.getName();
                            Locale ROOT14 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT14, "ROOT");
                            String lowerCase5 = name2.toLowerCase(ROOT14);
                            Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                            List list5 = arrayListEmptyList;
                            if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                                Iterator<T> it2 = list5.iterator();
                                int i7 = 0;
                                while (it2.hasNext()) {
                                    if (StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) it2.next(), false, 2, (Object) null) && (i7 = i7 + 1) < 0) {
                                        CollectionsKt.throwCountOverflow();
                                    }
                                }
                                i6 = i7;
                            }
                            numValueOf2 = Integer.valueOf(i6);
                        }
                        return ComparisonsKt.compareValues(numValueOf, numValueOf2);
                    }
                };
                final Float f4 = this.$videoFps;
                this.$callback.invoke(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOnlineSubtitles$1$invokeSuspend$$inlined$thenBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Float fValueOf;
                        Float fValueOf2;
                        int iCompare = comparator12.compare(t, t2);
                        if (iCompare != 0) {
                            return iCompare;
                        }
                        SubtitleManager.OnlineSubtitle onlineSubtitle2 = (SubtitleManager.OnlineSubtitle) t;
                        if (onlineSubtitle2.getFps() != null && f4 != null) {
                            fValueOf = Float.valueOf(Math.abs(onlineSubtitle2.getFps().floatValue() - f4.floatValue()));
                        } else {
                            fValueOf = Float.valueOf(999.0f);
                        }
                        SubtitleManager.OnlineSubtitle onlineSubtitle3 = (SubtitleManager.OnlineSubtitle) t2;
                        if (onlineSubtitle3.getFps() != null && f4 != null) {
                            fValueOf2 = Float.valueOf(Math.abs(onlineSubtitle3.getFps().floatValue() - f4.floatValue()));
                        } else {
                            fValueOf2 = Float.valueOf(999.0f);
                        }
                        return ComparisonsKt.compareValues(fValueOf, fValueOf2);
                    }
                }));
            } catch (Exception e10) {
                e = e10;
                str = SubtitleManager.TAG;
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void searchOnlineSubtitles(String query, String rawId, Integer seasonNumber, Integer episodeNumber, boolean isSeries, String token, String languages, Float videoFps, Function1<? super String, Unit> onIdDiscovered, Function1<? super List<OnlineSubtitle>, Unit> callback) {
        BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06801(rawId, this, getOpenSubtitlesApiKey(false), languages, seasonNumber, episodeNumber, token, videoFps, isSeries, query, onIdDiscovered, callback, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<OnlineSubtitle> searchOpenSubtitlesV1(Map<String, String> params, String apiKey, String token, Float videoFps) {
        HttpURLConnection httpURLConnection;
        try {
            String str = "https://api.opensubtitles.com/api/v1/subtitles?" + CollectionsKt.joinToString$default(CollectionsKt.sortedWith(params.entrySet(), new Comparator() { // from class: com.gunes.tv.SubtitleManager$searchOpenSubtitlesV1$$inlined$sortedBy$1
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues((String) ((Map.Entry) t).getKey(), (String) ((Map.Entry) t2).getKey());
                }
            }), "&", null, null, 0, null, new Function1() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda28
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return SubtitleManager.searchOpenSubtitlesV1$lambda$1((Map.Entry) obj);
                }
            }, 30, null);
            int i = 0;
            while (true) {
                httpURLConnection = null;
                if (i >= 3) {
                    break;
                }
                i++;
                URLConnection uRLConnectionOpenConnection = new URL(str).openConnection();
                Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                HttpURLConnection httpURLConnection2 = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection2.setInstanceFollowRedirects(false);
                httpURLConnection2.setRequestMethod(ShareTarget.METHOD_GET);
                httpURLConnection2.setRequestProperty("Api-Key", apiKey);
                httpURLConnection2.setRequestProperty("Content-Type", "application/json");
                httpURLConnection2.setRequestProperty("User-Agent", "GunesTV");
                if (token != null) {
                    httpURLConnection2.setRequestProperty("Authorization", "Bearer " + token);
                }
                httpURLConnection2.setConnectTimeout(8000);
                httpURLConnection2.setReadTimeout(10000);
                if (CollectionsKt.listOf((Object[]) new Integer[]{301, 302, 303, 307, 308}).contains(Integer.valueOf(httpURLConnection2.getResponseCode()))) {
                    String headerField = httpURLConnection2.getHeaderField("Location");
                    httpURLConnection2.disconnect();
                    String str2 = headerField;
                    if (str2 != null && !StringsKt.isBlank(str2)) {
                        if (StringsKt.startsWith$default(headerField, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(headerField, "https://", false, 2, (Object) null)) {
                            str = headerField;
                        } else if (StringsKt.startsWith$default(headerField, "/", false, 2, (Object) null)) {
                            str = "https://api.opensubtitles.com" + headerField;
                        } else {
                            str = "https://api.opensubtitles.com/api/v1/" + headerField;
                        }
                    }
                }
                httpURLConnection = httpURLConnection2;
                break;
            }
            if (httpURLConnection != null && httpURLConnection.getResponseCode() == 200) {
                OsSearchResponse osSearchResponse = (OsSearchResponse) new Gson().fromJson(TextStreamsKt.readText(new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()))), OsSearchResponse.class);
                ArrayList arrayList = new ArrayList();
                List<OsData> data = osSearchResponse.getData();
                if (data != null) {
                    for (OsData osData : data) {
                        OsFile osFile = (OsFile) CollectionsKt.firstOrNull((List) osData.getAttributes().getFiles());
                        if (osFile != null) {
                            Float fps = osData.getAttributes().getFps();
                            Boolean hashMatch = osData.getAttributes().getHashMatch();
                            boolean zBooleanValue = hashMatch != null ? hashMatch.booleanValue() : false;
                            String strValueOf = String.valueOf(osFile.getFileId());
                            String releaseName = osData.getAttributes().getReleaseName();
                            if (releaseName == null) {
                                releaseName = osFile.getFileName();
                            }
                            arrayList.add(new OnlineSubtitle(strValueOf, releaseName, osData.getAttributes().getLanguage(), "", token != null ? "OpenSubtitles (VIP)" : "OpenSubtitles", fps, zBooleanValue, 0, 128, null));
                        }
                    }
                }
                return arrayList;
            }
            return CollectionsKt.emptyList();
        } catch (Exception e) {
            Log.w(TAG, "searchOpenSubtitlesV1 error: " + e.getMessage());
            return CollectionsKt.emptyList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence searchOpenSubtitlesV1$lambda$1(Map.Entry entry) throws UnsupportedEncodingException {
        Intrinsics.checkNotNullParameter(entry, "<destruct>");
        String str = (String) entry.getKey();
        String str2 = (String) entry.getValue();
        return URLEncoder.encode(str, "UTF-8") + "=" + URLEncoder.encode(str2, "UTF-8");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<OnlineSubtitle> searchVdrkSubtitles(String tmdbId, Integer season, Integer episode, String languages) {
        try {
            URLConnection uRLConnectionOpenConnection = new URL((season == null || episode == null) ? "https://sub.vdrk.site/v1/movie/" + tmdbId : "https://sub.vdrk.site/v1/tv/" + tmdbId + "/" + season + "/" + episode).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setRequestMethod(ShareTarget.METHOD_GET);
            httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)");
            httpURLConnection.setRequestProperty(HttpHeaders.REFERER, "https://zstream.mov/");
            httpURLConnection.setConnectTimeout(7000);
            httpURLConnection.setReadTimeout(8000);
            if (httpURLConnection.getResponseCode() != 200) {
                return CollectionsKt.emptyList();
            }
            JSONArray jSONArray = new JSONArray(TextStreamsKt.readText(new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()))));
            ArrayList arrayList = new ArrayList();
            List listSplit$default = StringsKt.split$default((CharSequence) languages, new String[]{","}, false, 0, 6, (Object) null);
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
            Iterator it = listSplit$default.iterator();
            while (it.hasNext()) {
                String string = StringsKt.trim((CharSequence) it.next()).toString();
                Locale ROOT = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                String lowerCase = string.toLowerCase(ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                arrayList2.add(lowerCase);
            }
            ArrayList arrayList3 = arrayList2;
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString("file", "");
                    String strOptString2 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL, "");
                    Intrinsics.checkNotNull(strOptString);
                    if (!StringsKt.isBlank(strOptString)) {
                        Intrinsics.checkNotNull(strOptString2);
                        String str = (StringsKt.contains((CharSequence) strOptString2, (CharSequence) "turk", true) || StringsKt.contains((CharSequence) strOptString2, (CharSequence) "türk", true) || StringsKt.equals(strOptString2, "tr", true) || !(StringsKt.contains((CharSequence) strOptString2, (CharSequence) "eng", true) || StringsKt.equals(strOptString2, "en", true))) ? "tr" : "en";
                        if (arrayList3.isEmpty() || arrayList3.contains("all") || arrayList3.contains(str)) {
                            arrayList.add(new OnlineSubtitle("vdrk_" + strOptString.hashCode(), StringsKt.isBlank(strOptString2) ? "VDRK Altyazı" : "VDRK - " + strOptString2, str, strOptString, "VDRK (TMDb)", null, true, 0, 128, null));
                        }
                    }
                }
            }
            return arrayList;
        } catch (Exception e) {
            Log.w(TAG, "searchVdrkSubtitles error: " + e.getMessage());
            return CollectionsKt.emptyList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<OnlineSubtitle> searchOpenSubtitlesRest(String imdbId, Integer season, Integer episode, String languages) {
        String str;
        try {
            String strRemovePrefix = StringsKt.removePrefix(StringsKt.removePrefix(imdbId, (CharSequence) "tt"), (CharSequence) "TT");
            if (season != null && episode != null) {
                str = "https://rest.opensubtitles.org/search/episode-" + episode + "/imdbid-" + strRemovePrefix + "/season-" + season;
            } else {
                str = "https://rest.opensubtitles.org/search/imdbid-" + strRemovePrefix;
            }
            return executeOpenSubtitlesRestRequest(str, languages);
        } catch (Exception e) {
            Log.w(TAG, "searchOpenSubtitlesRest error: " + e.getMessage());
            return CollectionsKt.emptyList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<OnlineSubtitle> searchOpenSubtitlesRestByQuery(String query, Integer season, Integer episode, String languages) {
        String str;
        try {
            String strEncode = URLEncoder.encode(query, "UTF-8");
            if (season != null && episode != null) {
                str = "https://rest.opensubtitles.org/search/episode-" + episode + "/query-" + strEncode + "/season-" + season;
            } else {
                str = "https://rest.opensubtitles.org/search/query-" + strEncode;
            }
            return executeOpenSubtitlesRestRequest(str, languages);
        } catch (Exception e) {
            Log.w(TAG, "searchOpenSubtitlesRestByQuery error: " + e.getMessage());
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:47:0x01a9 A[Catch: Exception -> 0x01ef, TryCatch #0 {Exception -> 0x01ef, blocks: (B:3:0x0002, B:5:0x0035, B:7:0x0054, B:9:0x0059, B:10:0x008a, B:13:0x0095, B:14:0x00b5, B:16:0x00bf, B:56:0x01e5, B:19:0x00c7, B:21:0x00e1, B:22:0x00e7, B:27:0x010b, B:29:0x0119, B:31:0x0125, B:33:0x013d, B:35:0x0145, B:37:0x014c, B:40:0x0157, B:41:0x015b, B:43:0x0161, B:45:0x0173, B:47:0x01a9, B:50:0x01b3, B:51:0x01b7, B:55:0x01cf, B:58:0x01ea), top: B:62:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:49:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:53:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:54:0x01cc  */
    private final List<OnlineSubtitle> executeOpenSubtitlesRestRequest(String urlString, String languages) {
        String str;
        String str2;
        try {
            URLConnection uRLConnectionOpenConnection = new URL(urlString).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setRequestMethod(ShareTarget.METHOD_GET);
            httpURLConnection.setRequestProperty("User-Agent", "VLSub 0.10.2");
            httpURLConnection.setRequestProperty("X-User-Agent", "VLSub 0.10.2");
            httpURLConnection.setConnectTimeout(7000);
            httpURLConnection.setReadTimeout(8000);
            if (httpURLConnection.getResponseCode() == 200) {
                String text = TextStreamsKt.readText(new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream())));
                if (StringsKt.isBlank(text)) {
                    return CollectionsKt.emptyList();
                }
                JSONArray jSONArray = new JSONArray(text);
                ArrayList arrayList = new ArrayList();
                List listSplit$default = StringsKt.split$default((CharSequence) languages, new String[]{","}, false, 0, 6, (Object) null);
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
                Iterator it = listSplit$default.iterator();
                while (it.hasNext()) {
                    String string = StringsKt.trim((CharSequence) it.next()).toString();
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    String lowerCase = string.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    arrayList2.add(lowerCase);
                }
                ArrayList arrayList3 = arrayList2;
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        String strOptString = jSONObjectOptJSONObject.optString("SubDownloadLink");
                        String strOptString2 = jSONObjectOptJSONObject.optString("LanguageName");
                        String strOptString3 = jSONObjectOptJSONObject.optString("ISO639");
                        if (StringsKt.isBlank(strOptString3)) {
                            strOptString3 = jSONObjectOptJSONObject.optString("SubLanguageID");
                        }
                        String str3 = strOptString3;
                        String strOptString4 = jSONObjectOptJSONObject.optString("SubFileName");
                        Double dValueOf = Double.valueOf(jSONObjectOptJSONObject.optDouble("MovieFPS"));
                        if (dValueOf.doubleValue() <= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                            dValueOf = null;
                        }
                        Float fValueOf = dValueOf != null ? Float.valueOf((float) dValueOf.doubleValue()) : null;
                        Intrinsics.checkNotNull(strOptString);
                        if (!StringsKt.isBlank(strOptString)) {
                            Intrinsics.checkNotNull(str3);
                            Locale ROOT2 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                            String lowerCase2 = str3.toLowerCase(ROOT2);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (arrayList3.isEmpty() || arrayList3.contains("all")) {
                                String strReplace$default = StringsKt.replace$default(StringsKt.replace$default(strOptString, ".gz", "", false, 4, (Object) null), "download/", "download/subencoding-utf8/", false, 4, (Object) null);
                                String str4 = "os_rest_" + strReplace$default.hashCode();
                                str = strOptString4;
                                if (StringsKt.isBlank(str)) {
                                    str2 = strOptString2;
                                    if (StringsKt.isBlank(str2)) {
                                        str2 = "OpenSubtitles";
                                    }
                                    str = str2;
                                }
                                String str5 = str;
                                Intrinsics.checkNotNullExpressionValue(str5, "ifBlank(...)");
                                String str6 = str5;
                                if (!StringsKt.isBlank(lowerCase2)) {
                                    lowerCase2 = "tr";
                                }
                                arrayList.add(new OnlineSubtitle(str4, str6, lowerCase2, strReplace$default, "OpenSubtitles (REST)", fValueOf, false, 0, 128, null));
                            } else {
                                ArrayList arrayList4 = arrayList3;
                                if (!(arrayList4 instanceof Collection) || !arrayList4.isEmpty()) {
                                    Iterator it2 = arrayList4.iterator();
                                    while (true) {
                                        if (it2.hasNext()) {
                                            if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) it2.next(), false, 2, (Object) null)) {
                                                String strReplace$default2 = StringsKt.replace$default(StringsKt.replace$default(strOptString, ".gz", "", false, 4, (Object) null), "download/", "download/subencoding-utf8/", false, 4, (Object) null);
                                                String str7 = "os_rest_" + strReplace$default2.hashCode();
                                                str = strOptString4;
                                                if (StringsKt.isBlank(str)) {
                                                    str2 = strOptString2;
                                                    if (StringsKt.isBlank(str2)) {
                                                        str2 = "OpenSubtitles";
                                                    }
                                                    str = str2;
                                                }
                                                String str8 = str;
                                                Intrinsics.checkNotNullExpressionValue(str8, "ifBlank(...)");
                                                String str9 = str8;
                                                if (!StringsKt.isBlank(lowerCase2)) {
                                                    lowerCase2 = "tr";
                                                }
                                                arrayList.add(new OnlineSubtitle(str7, str9, lowerCase2, strReplace$default2, "OpenSubtitles (REST)", fValueOf, false, 0, 128, null));
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return arrayList;
            }
            return CollectionsKt.emptyList();
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    private final void downloadOnlineSubtitle(OnlineSubtitle item, String token) {
        String language = item.getLanguage();
        String strSubtitleLanguageName = subtitleLanguageName(item.getLanguage());
        if (!StringsKt.isBlank(item.getUrl())) {
            Context context = this.context;
            Toast.makeText(context, context.getString(R.string.toast_file_downloading), 0).show();
            BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06761(item, this, language, strSubtitleLanguageName, null), 2, null);
            return;
        }
        downloadRealSubtitle(item.getId(), token, language, strSubtitleLanguageName);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1", f = "SubtitleManager.kt", i = {0, 0, 0, 0, 0, 1, 2}, l = {3287, 3296, 3301}, m = "invokeSuspend", n = {"connection", "bytes", "ext", "file", "isVtt", "connection", "e"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$0"}, v = 1)
    static final class C06761 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ OnlineSubtitle $item;
        final /* synthetic */ String $languageCode;
        final /* synthetic */ String $languageName;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        final /* synthetic */ SubtitleManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06761(OnlineSubtitle onlineSubtitle, SubtitleManager subtitleManager, String str, String str2, Continuation<? super C06761> continuation) {
            super(2, continuation);
            this.$item = onlineSubtitle;
            this.this$0 = subtitleManager;
            this.$languageCode = str;
            this.$languageName = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06761(this.$item, this.this$0, this.$languageCode, this.$languageName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06761) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:40:0x017e, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06761.AnonymousClass3(r17.this$0, r13, r17.$languageCode, r17.$languageName, null), r17) == r2) goto L54;
         */
        /* JADX WARN: Code restructure failed: missing block: B:49:0x01a7, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06761.AnonymousClass4(r17.this$0, r3, null), r17) == r2) goto L54;
         */
        /* JADX WARN: Code restructure failed: missing block: B:53:0x01cf, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06761.AnonymousClass5(r17.this$0, r0, null), r17) == r2) goto L54;
         */
        /* JADX WARN: Code restructure failed: missing block: B:54:0x01d1, code lost:
        
            return r2;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r5v24, types: [T, byte[]] */
        /* JADX WARN: Type inference failed for: r9v4, types: [T, byte[]] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 469
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.C06761.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$3", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ File $file;
            final /* synthetic */ String $languageCode;
            final /* synthetic */ String $languageName;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(SubtitleManager subtitleManager, File file, String str, String str2, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$file = file;
                this.$languageCode = str;
                this.$languageName = str2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$file, this.$languageCode, this.$languageName, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                SubtitleManager subtitleManager = this.this$0;
                Uri uriFromFile = Uri.fromFile(this.$file);
                Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
                SubtitleManager.loadExternalSubtitle$default(subtitleManager, uriFromFile, false, this.$languageCode, this.$languageName, false, null, 48, null);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$4", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ HttpURLConnection $connection;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(SubtitleManager subtitleManager, HttpURLConnection httpURLConnection, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$connection = httpURLConnection;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$connection, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_error_code_format, Boxing.boxInt(this.$connection.getResponseCode())), 0).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1$5", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(SubtitleManager subtitleManager, Exception exc, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Context context = this.this$0.context;
                    Context context2 = this.this$0.context;
                    int i = R.string.toast_generic_error_with_message;
                    String message = this.$e.getMessage();
                    if (message == null) {
                        message = "";
                    }
                    Toast.makeText(context, context2.getString(i, message), 0).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void downloadRealSubtitle(String fileId, String token, String languageCode, String languageName) {
        String openSubtitlesApiKey$default = getOpenSubtitlesApiKey$default(this, false, 1, null);
        if (openSubtitlesApiKey$default == null) {
            return;
        }
        Context context = this.context;
        Toast.makeText(context, context.getString(R.string.toast_download_link_fetching), 0).show();
        BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06771(openSubtitlesApiKey$default, token, fileId, this, languageCode, languageName, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadRealSubtitle$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1", f = "SubtitleManager.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 3}, l = {3339, 3347, 3356, 3365}, m = "invokeSuspend", n = {"connection", "jsonBody", "downloadUrl", "connection", "jsonBody", "downloadUrl", "bytes", "file", "connection", "jsonBody", "e"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$0"}, v = 1)
    static final class C06771 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $apiKey;
        final /* synthetic */ String $fileId;
        final /* synthetic */ String $languageCode;
        final /* synthetic */ String $languageName;
        final /* synthetic */ String $token;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        final /* synthetic */ SubtitleManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06771(String str, String str2, String str3, SubtitleManager subtitleManager, String str4, String str5, Continuation<? super C06771> continuation) {
            super(2, continuation);
            this.$apiKey = str;
            this.$token = str2;
            this.$fileId = str3;
            this.this$0 = subtitleManager;
            this.$languageCode = str4;
            this.$languageName = str5;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06771(this.$apiKey, this.$token, this.$fileId, this.this$0, this.$languageCode, this.$languageName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06771) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:30:0x01aa, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06771.AnonymousClass3(r17.this$0, r13, r17.$languageCode, r17.$languageName, null), r17) == r4) goto L44;
         */
        /* JADX WARN: Code restructure failed: missing block: B:39:0x01d9, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06771.AnonymousClass4(r17.this$0, r5, null), r17) == r4) goto L44;
         */
        /* JADX WARN: Code restructure failed: missing block: B:43:0x0203, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06771.AnonymousClass5(r17.this$0, r0, null), r17) == r4) goto L44;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 521
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.C06771.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$1", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01661 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01661(SubtitleManager subtitleManager, Continuation<? super C01661> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01661(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01661) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_file_downloading), 0).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$3", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ File $file;
            final /* synthetic */ String $languageCode;
            final /* synthetic */ String $languageName;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(SubtitleManager subtitleManager, File file, String str, String str2, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$file = file;
                this.$languageCode = str;
                this.$languageName = str2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$file, this.$languageCode, this.$languageName, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                SubtitleManager subtitleManager = this.this$0;
                Uri uriFromFile = Uri.fromFile(this.$file);
                Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
                SubtitleManager.loadExternalSubtitle$default(subtitleManager, uriFromFile, false, this.$languageCode, this.$languageName, false, null, 48, null);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$4", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ HttpURLConnection $connection;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(SubtitleManager subtitleManager, HttpURLConnection httpURLConnection, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$connection = httpURLConnection;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$connection, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_error_code_format, Boxing.boxInt(this.$connection.getResponseCode())), 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1$5", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(SubtitleManager subtitleManager, Exception exc, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Context context = this.this$0.context;
                    Context context2 = this.this$0.context;
                    int i = R.string.toast_generic_error_with_message;
                    String message = this.$e.getMessage();
                    if (message == null) {
                        message = this.this$0.context.getString(R.string.common_unknown);
                        Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
                    }
                    Toast.makeText(context, context2.getString(i, message), 0).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    static /* synthetic */ void showOpenSubtitlesLoginDialog$default(SubtitleManager subtitleManager, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        subtitleManager.showOpenSubtitlesLoginDialog(str);
    }

    private final void showOpenSubtitlesLoginDialog(final String channelName) {
        if (getOpenSubtitlesApiKey$default(this, false, 1, null) == null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(50, 50, 50, 50);
        AppColors appColors = AppColors.INSTANCE;
        Context context = linearLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        linearLayout.setBackgroundColor(appColors.surface(context));
        final EditText editText = new EditText(this.context);
        editText.setHint(editText.getContext().getString(R.string.subtitle_login_username_hint));
        AppColors appColors2 = AppColors.INSTANCE;
        Context context2 = editText.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        editText.setTextColor(appColors2.text(context2));
        editText.setHintTextColor(-3355444);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda58
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                SubtitleManager.showOpenSubtitlesLoginDialog$lambda$1$0(editText, view, z);
            }
        });
        final EditText editText2 = new EditText(this.context);
        editText2.setHint(editText2.getContext().getString(R.string.subtitle_login_password_hint));
        editText2.setInputType(129);
        AppColors appColors3 = AppColors.INSTANCE;
        Context context3 = editText2.getContext();
        Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
        editText2.setTextColor(appColors3.text(context3));
        editText2.setHintTextColor(-3355444);
        editText2.setFocusable(true);
        editText2.setFocusableInTouchMode(true);
        editText2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda59
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                SubtitleManager.showOpenSubtitlesLoginDialog$lambda$2$0(editText2, view, z);
            }
        });
        TextView textView = new TextView(this.context);
        textView.setText(textView.getContext().getString(R.string.subtitle_login_description));
        textView.setTextSize(14.0f);
        AppColors appColors4 = AppColors.INSTANCE;
        Context context4 = textView.getContext();
        Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
        textView.setTextColor(appColors4.text(context4));
        textView.setPadding(0, 0, 0, 30);
        linearLayout.addView(textView);
        styleEditTextField$default(this, editText, false, 2, null);
        styleEditTextField$default(this, editText2, false, 2, null);
        linearLayout.addView(editText);
        linearLayout.addView(editText2);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(R.string.dialog_opensubtitles_login_title).setView(linearLayout).setPositiveButton(R.string.common_login, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda60
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SubtitleManager.showOpenSubtitlesLoginDialog$lambda$4(editText, editText2, this, channelName, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda61
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SubtitleManager.showOnlineSubtitleSearchDialog$default(this.f$0, channelName, null, 2, null);
            }
        }).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        Button button = alertDialogCreate.getButton(-1);
        if (button != null) {
            button.setTextColor(getAccentColor());
        }
        Button button2 = alertDialogCreate.getButton(-2);
        if (button2 != null) {
            button2.setTextColor(getAccentColor());
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 8, null);
        editText.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                editText.requestFocus();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOpenSubtitlesLoginDialog$lambda$1$0(EditText editText, View view, boolean z) {
        if (z) {
            return;
        }
        Object systemService = editText.getContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOpenSubtitlesLoginDialog$lambda$2$0(EditText editText, View view, boolean z) {
        if (z) {
            return;
        }
        Object systemService = editText.getContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showOpenSubtitlesLoginDialog$lambda$4(EditText editText, EditText editText2, SubtitleManager subtitleManager, String str, DialogInterface dialogInterface, int i) {
        String string = editText.getText().toString();
        String string2 = editText2.getText().toString();
        if (string.length() <= 0 || string2.length() <= 0) {
            return;
        }
        subtitleManager.performLogin(string, string2, str);
    }

    static /* synthetic */ void performLogin$default(SubtitleManager subtitleManager, String str, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = null;
        }
        subtitleManager.performLogin(str, str2, str3);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$performLogin$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SubtitleManager$performLogin$1", f = "SubtitleManager.kt", i = {0, 0, 0, 1, 1, 2}, l = {3478, 3483, 3488}, m = "invokeSuspend", n = {"connection", "jsonBody", "resp", "connection", "jsonBody", "e"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$0"}, v = 1)
    static final class C06791 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $apiKey;
        final /* synthetic */ String $channelName;
        final /* synthetic */ String $pass;
        final /* synthetic */ String $user;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        final /* synthetic */ SubtitleManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06791(String str, String str2, String str3, SubtitleManager subtitleManager, String str4, Continuation<? super C06791> continuation) {
            super(2, continuation);
            this.$apiKey = str;
            this.$user = str2;
            this.$pass = str3;
            this.this$0 = subtitleManager;
            this.$channelName = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06791(this.$apiKey, this.$user, this.$pass, this.this$0, this.$channelName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06791) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:21:0x011e, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06791.AnonymousClass2(r10.this$0, null), r10) == r0) goto L26;
         */
        /* JADX WARN: Code restructure failed: missing block: B:25:0x0144, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.SubtitleManager.C06791.AnonymousClass3(r10.this$0, r11, null), r10) == r0) goto L26;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                Method dump skipped, instruction units count: 330
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SubtitleManager.C06791.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$performLogin$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$performLogin$1$1", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01681 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $channelName;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01681(SubtitleManager subtitleManager, String str, Continuation<? super C01681> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$channelName = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01681(this.this$0, this.$channelName, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01681) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_login_success), 0).show();
                    SubtitleManager.showOnlineSubtitleSearchDialog$default(this.this$0, this.$channelName, null, 2, null);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$performLogin$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$performLogin$1$2", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(SubtitleManager subtitleManager, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, continuation);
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
                    Toast.makeText(this.this$0.context, this.this$0.context.getString(R.string.toast_login_failed), 1).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.SubtitleManager$performLogin$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SubtitleManager$performLogin$1$3", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ SubtitleManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(SubtitleManager subtitleManager, Exception exc, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = subtitleManager;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Context context = this.this$0.context;
                    Context context2 = this.this$0.context;
                    int i = R.string.toast_connection_error_with_message;
                    String message = this.$e.getMessage();
                    if (message == null) {
                        message = this.this$0.context.getString(R.string.common_unknown);
                        Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
                    }
                    Toast.makeText(context, context2.getString(i, message), 0).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void performLogin(String user, String pass, String channelName) {
        String openSubtitlesApiKey$default = getOpenSubtitlesApiKey$default(this, false, 1, null);
        if (openSubtitlesApiKey$default == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getIO(), null, new C06791(openSubtitlesApiKey$default, user, pass, this, channelName, null), 2, null);
    }

    private final void showLanguageSelectorDialog(String currentSelection, final Function1<? super String, Unit> onSelected) {
        final String[] strArr = {"tr", "en", "de", "fr", "es", "it", "ru", TranslateLanguage.ARABIC};
        ArrayList arrayList = new ArrayList(8);
        for (int i = 0; i < 8; i++) {
            arrayList.add(subtitleLanguageOptionLabel(strArr[i]));
        }
        String[] strArr2 = (String[]) arrayList.toArray(new String[0]);
        int length = strArr2.length;
        final boolean[] zArr = new boolean[length];
        for (int i2 = 0; i2 < length; i2++) {
            zArr[i2] = StringsKt.split$default((CharSequence) currentSelection, new String[]{","}, false, 0, 6, (Object) null).contains(strArr[i2]);
        }
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(R.string.dialog_search_languages_title).setMultiChoiceItems(strArr2, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda65
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(DialogInterface dialogInterface, int i3, boolean z) {
                SubtitleManager.showLanguageSelectorDialog$lambda$1(zArr, dialogInterface, i3, z);
            }
        }).setPositiveButton(R.string.common_ok, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda66
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                SubtitleManager.showLanguageSelectorDialog$lambda$2(strArr, onSelected, zArr, dialogInterface, i3);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        Button button = alertDialogCreate.getButton(-1);
        if (button != null) {
            button.setTextColor(getAccentColor());
        }
        Button button2 = alertDialogCreate.getButton(-2);
        if (button2 != null) {
            button2.setTextColor(getAccentColor());
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 8, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLanguageSelectorDialog$lambda$1(boolean[] zArr, DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    private final void showSubtitleSettingsDialog() {
        showSubtitleSettingsDialogLegacy();
    }

    private static final void showSubtitleSettingsDialog$lambda$15$0(Ref.LongRef longRef, TextView textView, View view) {
        longRef.element -= (long) 100;
        textView.setText(longRef.element + TranslateLanguage.MALAY);
    }

    private static final void showSubtitleSettingsDialog$lambda$16$0(Ref.LongRef longRef, TextView textView, View view) {
        longRef.element += (long) 100;
        textView.setText(longRef.element + TranslateLanguage.MALAY);
    }

    private static final void showSubtitleSettingsDialog$lambda$19(SharedPreferences sharedPreferences, List list, Spinner spinner, List list2, Spinner spinner2, List list3, Spinner spinner3, Spinner spinner4, Ref.LongRef longRef, SubtitleManager subtitleManager, DialogInterface dialogInterface, int i) {
        long j = sharedPreferences.getLong(KEY_SUB_DELAY, 0L);
        sharedPreferences.edit().putInt(KEY_SUB_COLOR, ((Number) list.get(spinner.getSelectedItemPosition())).intValue()).putInt(KEY_SUB_BG_COLOR, ((Number) list2.get(spinner2.getSelectedItemPosition())).intValue()).putFloat(KEY_SUB_SIZE, ((Number) list3.get(spinner3.getSelectedItemPosition())).floatValue()).putInt(KEY_SUB_VERTICAL_POS, spinner4.getSelectedItemPosition()).putLong(KEY_SUB_DELAY, longRef.element).apply();
        subtitleManager.applySubtitleSettings();
        if (longRef.element != j && longRef.element != 0) {
            subtitleManager.applyDelayAndReload(longRef.element);
        } else {
            Context context = subtitleManager.context;
            Toast.makeText(context, context.getString(R.string.toast_settings_saved), 0).show();
        }
    }

    private final void showSubtitleSettingsDialogLegacy() {
        final SharedPreferences sharedPreferences = this.context.getSharedPreferences(PREF_SUBTITLE, 0);
        List<String> listListOf = CollectionsKt.listOf((Object[]) new String[]{this.context.getString(R.string.subtitle_color_white), this.context.getString(R.string.subtitle_color_yellow), this.context.getString(R.string.subtitle_color_green), this.context.getString(R.string.subtitle_color_blue), this.context.getString(R.string.subtitle_color_red)});
        final List listListOf2 = CollectionsKt.listOf((Object[]) new Integer[]{-1, Integer.valueOf(InputDeviceCompat.SOURCE_ANY), -16711936, -16711681, Integer.valueOf(SupportMenu.CATEGORY_MASK)});
        List<String> listListOf3 = CollectionsKt.listOf((Object[]) new String[]{this.context.getString(R.string.subtitle_background_none_transparent), this.context.getString(R.string.subtitle_background_black_opaque), this.context.getString(R.string.subtitle_background_black_semitransparent), this.context.getString(R.string.subtitle_background_gray_semitransparent)});
        final List listListOf4 = CollectionsKt.listOf((Object[]) new Integer[]{0, -16777216, Integer.valueOf(Color.parseColor("#80000000")), Integer.valueOf(Color.parseColor("#80808080"))});
        IntProgression intProgressionStep = RangesKt.step(new IntRange(10, 40), 2);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intProgressionStep, 10));
        Iterator<Integer> it = intProgressionStep.iterator();
        while (it.hasNext()) {
            arrayList.add(Float.valueOf(((IntIterator) it).nextInt()));
        }
        final ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        Iterator it2 = arrayList3.iterator();
        while (it2.hasNext()) {
            arrayList4.add(this.context.getString(R.string.subtitle_size_sp_format, Integer.valueOf((int) ((Number) it2.next()).floatValue())));
        }
        ArrayList arrayList5 = arrayList4;
        List<String> listListOf5 = CollectionsKt.listOf((Object[]) new String[]{this.context.getString(R.string.subtitle_position_bottom), this.context.getString(R.string.subtitle_position_normal_bottom), this.context.getString(R.string.subtitle_position_slightly_up), this.context.getString(R.string.subtitle_position_middle), this.context.getString(R.string.subtitle_position_top)});
        int i = sharedPreferences.getInt(KEY_SUB_COLOR, AppColors.INSTANCE.text(this.context));
        int i2 = sharedPreferences.getInt(KEY_SUB_BG_COLOR, 0);
        float f = sharedPreferences.getFloat(KEY_SUB_SIZE, 20.0f);
        final Ref.LongRef longRef = new Ref.LongRef();
        longRef.element = sharedPreferences.getLong(KEY_SUB_DELAY, 0L);
        int i3 = sharedPreferences.getInt(KEY_SUB_VERTICAL_POS, 1);
        ScrollView scrollView = new ScrollView(this.context);
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(40, 20, 40, 20);
        AppColors appColors = AppColors.INSTANCE;
        Context context = linearLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        linearLayout.setBackgroundColor(appColors.surface(context));
        scrollView.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(0);
        linearLayout2.setWeightSum(2.0f);
        LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(1);
        linearLayout3.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        final Spinner spinner = new Spinner(this.context);
        spinner.setAdapter((SpinnerAdapter) createSpinnerAdapter(listListOf));
        Integer numValueOf = Integer.valueOf(listListOf2.indexOf(Integer.valueOf(i)));
        boolean z = numValueOf.intValue() != -1;
        Boolean.valueOf(z).getClass();
        if (!z) {
            numValueOf = null;
        }
        spinner.setSelection(numValueOf != null ? numValueOf.intValue() : 0);
        spinner.setBackgroundColor(-3355444);
        spinner.setFocusable(true);
        spinner.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda2
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z2) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$5$1(this.f$0, view, z2);
            }
        });
        styleSpinner(spinner);
        TextView textView = new TextView(this.context);
        textView.setText(textView.getContext().getString(R.string.subtitle_field_color));
        textView.setTypeface(null, 1);
        textView.setTextColor(getAccentColor());
        linearLayout3.addView(textView);
        linearLayout3.addView(spinner);
        LinearLayout linearLayout4 = new LinearLayout(this.context);
        linearLayout4.setOrientation(1);
        linearLayout4.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        final Spinner spinner2 = new Spinner(this.context);
        spinner2.setAdapter((SpinnerAdapter) createSpinnerAdapter(listListOf3));
        Integer numValueOf2 = Integer.valueOf(listListOf4.indexOf(Integer.valueOf(i2)));
        boolean z2 = numValueOf2.intValue() != -1;
        Boolean.valueOf(z2).getClass();
        if (!z2) {
            numValueOf2 = null;
        }
        spinner2.setSelection(numValueOf2 != null ? numValueOf2.intValue() : 0);
        spinner2.setBackgroundColor(-3355444);
        spinner2.setFocusable(true);
        spinner2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda3
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z3) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$8$1(this.f$0, view, z3);
            }
        });
        styleSpinner(spinner2);
        TextView textView2 = new TextView(this.context);
        textView2.setText(textView2.getContext().getString(R.string.subtitle_field_background));
        textView2.setTypeface(null, 1);
        textView2.setTextColor(getAccentColor());
        linearLayout4.addView(textView2);
        linearLayout4.addView(spinner2);
        linearLayout2.addView(linearLayout3);
        linearLayout2.addView(linearLayout4);
        LinearLayout linearLayoutCreateSectionCard = createSectionCard(0);
        String string = this.context.getString(R.string.subtitle_section_color_background);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        linearLayoutCreateSectionCard.addView(createSectionLabel(string));
        linearLayoutCreateSectionCard.addView(linearLayout2);
        linearLayout.addView(linearLayoutCreateSectionCard);
        final Spinner spinner3 = new Spinner(this.context);
        spinner3.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList5));
        Iterator it3 = arrayList2.iterator();
        int i4 = 0;
        while (true) {
            if (!it3.hasNext()) {
                i4 = -1;
                break;
            } else if (((Number) it3.next()).floatValue() == f) {
                break;
            } else {
                i4++;
            }
        }
        Integer numValueOf3 = Integer.valueOf(i4);
        boolean z3 = numValueOf3.intValue() != -1;
        Boolean.valueOf(z3).getClass();
        if (!z3) {
            numValueOf3 = null;
        }
        spinner3.setSelection(numValueOf3 != null ? numValueOf3.intValue() : 5);
        spinner3.setBackgroundColor(-3355444);
        spinner3.setFocusable(true);
        spinner3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda4
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z4) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$10$2(this.f$0, view, z4);
            }
        });
        styleSpinner(spinner3);
        TextView textView3 = new TextView(this.context);
        textView3.setText(textView3.getContext().getString(R.string.subtitle_field_text_size));
        textView3.setTypeface(null, 1);
        textView3.setPadding(0, 30, 0, 10);
        AppColors appColors2 = AppColors.INSTANCE;
        Context context2 = textView3.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        textView3.setTextColor(appColors2.text(context2));
        linearLayout.addView(textView3);
        linearLayout.addView(spinner3);
        final Spinner spinner4 = new Spinner(this.context);
        spinner4.setAdapter((SpinnerAdapter) createSpinnerAdapter(listListOf5));
        spinner4.setSelection(i3);
        spinner4.setBackgroundColor(-3355444);
        spinner4.setFocusable(true);
        spinner4.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda5
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z4) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$12$0(this.f$0, view, z4);
            }
        });
        styleSpinner(spinner4);
        TextView textView4 = new TextView(this.context);
        textView4.setText(textView4.getContext().getString(R.string.subtitle_section_position));
        textView4.setTypeface(null, 1);
        textView4.setPadding(0, 30, 0, 10);
        AppColors appColors3 = AppColors.INSTANCE;
        Context context3 = textView4.getContext();
        Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
        textView4.setTextColor(appColors3.text(context3));
        linearLayout.addView(textView4);
        linearLayout.addView(spinner4);
        LinearLayout linearLayout5 = new LinearLayout(this.context);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setPadding(0, 10, 0, 10);
        final TextView textView5 = new TextView(this.context);
        textView5.setText(longRef.element + TranslateLanguage.MALAY);
        textView5.setTextSize(16.0f);
        textView5.setGravity(17);
        textView5.setLayoutParams(new LinearLayout.LayoutParams(200, -2));
        AppColors appColors4 = AppColors.INSTANCE;
        Context context4 = textView5.getContext();
        Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
        textView5.setTextColor(appColors4.text(context4));
        textView5.setBackground(buildFieldBackground$default(this, false, 1, null));
        textView5.setPadding(dp(12), dp(8), dp(12), dp(8));
        Button button = new Button(this.context);
        button.setText("- 100ms");
        button.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        button.setFocusable(true);
        button.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda6
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z4) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$16$0(this.f$0, view, z4);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$16$1(longRef, textView5, view);
            }
        });
        styleActionButton(button, false, true);
        Button button2 = new Button(this.context);
        button2.setText("+ 100ms");
        button2.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        button2.setFocusable(true);
        button2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda8
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z4) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$17$0(this.f$0, view, z4);
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$17$1(longRef, textView5, view);
            }
        });
        styleActionButton(button2, false, true);
        linearLayout5.addView(button);
        linearLayout5.addView(textView5);
        linearLayout5.addView(button2);
        TextView textView6 = new TextView(this.context);
        textView6.setText(textView6.getContext().getString(R.string.subtitle_section_sync_delay));
        textView6.setTypeface(null, 1);
        textView6.setPadding(0, 30, 0, 10);
        AppColors appColors5 = AppColors.INSTANCE;
        Context context5 = textView6.getContext();
        Intrinsics.checkNotNullExpressionValue(context5, "getContext(...)");
        textView6.setTextColor(appColors5.text(context5));
        linearLayout.addView(textView6);
        linearLayout.addView(linearLayout5);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle(R.string.dialog_subtitle_settings_title).setView(scrollView).setPositiveButton(R.string.common_save, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda10
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                SubtitleManager.showSubtitleSettingsDialogLegacy$lambda$19(sharedPreferences, listListOf2, spinner, listListOf4, spinner2, arrayList2, spinner3, spinner4, longRef, this, dialogInterface, i5);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        Button button3 = alertDialogCreate.getButton(-1);
        if (button3 != null) {
            button3.setTextColor(getAccentColor());
            Unit unit = Unit.INSTANCE;
        }
        Button button4 = alertDialogCreate.getButton(-2);
        if (button4 != null) {
            button4.setTextColor(getAccentColor());
            Unit unit2 = Unit.INSTANCE;
        }
        styleDialogButtons$default(this, alertDialogCreate, false, false, false, 8, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$5$1(SubtitleManager subtitleManager, View view, boolean z) {
        view.setBackgroundColor(z ? subtitleManager.getFocusAccentLight() : -3355444);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$8$1(SubtitleManager subtitleManager, View view, boolean z) {
        view.setBackgroundColor(z ? subtitleManager.getFocusAccentLight() : -3355444);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$10$2(SubtitleManager subtitleManager, View view, boolean z) {
        view.setBackgroundColor(z ? subtitleManager.getFocusAccentLight() : -3355444);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$12$0(SubtitleManager subtitleManager, View view, boolean z) {
        view.setBackgroundColor(z ? subtitleManager.getFocusAccentLight() : -3355444);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$16$0(SubtitleManager subtitleManager, View view, boolean z) {
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.Button");
        ((Button) view).setBackgroundColor(z ? subtitleManager.getFocusColor() : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$16$1(Ref.LongRef longRef, TextView textView, View view) {
        longRef.element -= (long) 100;
        textView.setText(longRef.element + TranslateLanguage.MALAY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$17$0(SubtitleManager subtitleManager, View view, boolean z) {
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.Button");
        ((Button) view).setBackgroundColor(z ? subtitleManager.getFocusColor() : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$17$1(Ref.LongRef longRef, TextView textView, View view) {
        longRef.element += (long) 100;
        textView.setText(longRef.element + TranslateLanguage.MALAY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSubtitleSettingsDialogLegacy$lambda$19(SharedPreferences sharedPreferences, List list, Spinner spinner, List list2, Spinner spinner2, List list3, Spinner spinner3, Spinner spinner4, Ref.LongRef longRef, SubtitleManager subtitleManager, DialogInterface dialogInterface, int i) {
        long j = sharedPreferences.getLong(KEY_SUB_DELAY, 0L);
        sharedPreferences.edit().putInt(KEY_SUB_COLOR, ((Number) list.get(spinner.getSelectedItemPosition())).intValue()).putInt(KEY_SUB_BG_COLOR, ((Number) list2.get(spinner2.getSelectedItemPosition())).intValue()).putFloat(KEY_SUB_SIZE, ((Number) list3.get(spinner3.getSelectedItemPosition())).floatValue()).putInt(KEY_SUB_VERTICAL_POS, spinner4.getSelectedItemPosition()).putLong(KEY_SUB_DELAY, longRef.element).apply();
        subtitleManager.applySubtitleSettings();
        if (longRef.element != j && longRef.element != 0) {
            subtitleManager.applyDelayAndReload(longRef.element);
        } else {
            Context context = subtitleManager.context;
            Toast.makeText(context, context.getString(R.string.toast_settings_saved), 0).show();
        }
    }

    public final void setSubtitleDelayMs(long delayMs) {
        this.currentExternalDelayMs = delayMs;
        this.subtitlePrefs.edit().putLong(KEY_SUB_DELAY, delayMs).apply();
        MediaTrackMemoryManager.INSTANCE.saveContentSubtitleDelay(this.context, this.currentContentKey, delayMs);
        updateExternalCuesAtCurrentPosition();
        Context context = this.context;
        Toast.makeText(context, context.getString(R.string.toast_delay_applied_ms_format, Long.valueOf(delayMs)), 0).show();
    }

    private final void applyDelayAndReload(long delayMs) {
        setSubtitleDelayMs(delayMs);
    }

    private final long parseTimestamp(String timestamp) {
        try {
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.replace$default(timestamp, ",", ":", false, 4, (Object) null), new String[]{":"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() != 4) {
                return 0L;
            }
            return (Long.parseLong((String) listSplit$default.get(0)) * ((long) 3600000)) + (Long.parseLong((String) listSplit$default.get(1)) * ((long) 60000)) + (Long.parseLong((String) listSplit$default.get(2)) * ((long) 1000)) + Long.parseLong((String) listSplit$default.get(3));
        } catch (Exception unused) {
            return 0L;
        }
    }

    private final String formatTimestamp(long timeMs) {
        long j = 3600000;
        long j2 = timeMs / j;
        long j3 = 60000;
        long j4 = (timeMs % j) / j3;
        long j5 = 1000;
        long j6 = (timeMs % j3) / j5;
        long j7 = timeMs % j5;
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format("%02d:%02d:%02d,%03d", Arrays.copyOf(new Object[]{Long.valueOf(j2), Long.valueOf(j4), Long.valueOf(j6), Long.valueOf(j7)}, 4));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    /* JADX INFO: compiled from: SubtitleManager.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\b\b\u0086\u0004\u0018\u00002\u0010\u0012\f\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u001aB3\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\u0004\b\f\u0010\rJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\u000b2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\b\u0010\u0017\u001a\u00020\u0013H\u0016J\u0014\u0010\u0018\u001a\u00020\u000b2\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000eR\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;", "Lcom/gunes/tv/SubtitleManager;", "subtitles", "", "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;", "videoFps", "", "onClick", "Lkotlin/Function1;", "", "<init>", "(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;)V", "Ljava/lang/Float;", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "updateList", "newList", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class OnlineSubtitleAdapter extends RecyclerView.Adapter<ViewHolder> {
        private final Function1<OnlineSubtitle, Unit> onClick;
        private List<OnlineSubtitle> subtitles;
        final /* synthetic */ SubtitleManager this$0;
        private final Float videoFps;

        /* JADX WARN: Multi-variable type inference failed */
        public OnlineSubtitleAdapter(SubtitleManager subtitleManager, List<OnlineSubtitle> subtitles, Float f, Function1<? super OnlineSubtitle, Unit> onClick) {
            Intrinsics.checkNotNullParameter(subtitles, "subtitles");
            Intrinsics.checkNotNullParameter(onClick, "onClick");
            this.this$0 = subtitleManager;
            this.subtitles = subtitles;
            this.videoFps = f;
            this.onClick = onClick;
        }

        /* JADX INFO: compiled from: SubtitleManager.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V", "txtName", "Landroid/widget/TextView;", "getTxtName", "()Landroid/widget/TextView;", "txtInfo", "getTxtInfo", "bind", "", "item", "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public final class ViewHolder extends RecyclerView.ViewHolder {
            final /* synthetic */ OnlineSubtitleAdapter this$0;
            private final TextView txtInfo;
            private final TextView txtName;
            private final View view;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ViewHolder(OnlineSubtitleAdapter onlineSubtitleAdapter, View view) {
                super(view.getRootView());
                Intrinsics.checkNotNullParameter(view, "view");
                this.this$0 = onlineSubtitleAdapter;
                this.view = view;
                View viewFindViewById = view.findViewById(android.R.id.text1);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.txtName = (TextView) viewFindViewById;
                View viewFindViewById2 = view.findViewById(android.R.id.text2);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.txtInfo = (TextView) viewFindViewById2;
            }

            public final TextView getTxtName() {
                return this.txtName;
            }

            public final TextView getTxtInfo() {
                return this.txtInfo;
            }

            public final void bind(final OnlineSubtitle item) {
                String str;
                Intrinsics.checkNotNullParameter(item, "item");
                this.txtName.setText(item.getName());
                this.txtName.setTextColor(AppColors.INSTANCE.text(this.this$0.this$0.context));
                this.txtName.setTextSize(16.0f);
                if (item.getHashMatch()) {
                    str = "🎯 HASH MATCH";
                } else if (item.getFps() != null && this.this$0.videoFps != null) {
                    float fAbs = Math.abs(item.getFps().floatValue() - this.this$0.videoFps.floatValue());
                    if (fAbs < 0.01f) {
                        str = "✅ FPS: " + item.getFps() + " (Tam Uyumlu)";
                    } else if (fAbs < 1.0f) {
                        Float fps = item.getFps();
                        String str2 = String.format("%.2f", Arrays.copyOf(new Object[]{Float.valueOf(fAbs)}, 1));
                        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                        str = "⚠️ FPS: " + fps + " (Yakın: " + str2 + " fark)";
                    } else {
                        Float fps2 = item.getFps();
                        String str3 = String.format("%.2f", Arrays.copyOf(new Object[]{Float.valueOf(fAbs)}, 1));
                        Intrinsics.checkNotNullExpressionValue(str3, "format(...)");
                        str = "❌ FPS: " + fps2 + " (Uyumsuz: " + str3 + " fark)";
                    }
                } else if (item.getFps() != null) {
                    str = "FPS: " + item.getFps();
                } else {
                    str = "FPS: Bilinmiyor";
                }
                this.txtInfo.setText(item.getLanguage() + " | " + item.getSource() + " | " + str);
                TextView textView = this.txtInfo;
                int i = -16711936;
                if (!item.getHashMatch() && (item.getFps() == null || this.this$0.videoFps == null || Math.abs(item.getFps().floatValue() - this.this$0.videoFps.floatValue()) >= 0.01f)) {
                    i = (item.getFps() == null || this.this$0.videoFps == null || Math.abs(item.getFps().floatValue() - this.this$0.videoFps.floatValue()) >= 1.0f) ? -3355444 : InputDeviceCompat.SOURCE_ANY;
                }
                textView.setTextColor(i);
                this.txtInfo.setTextSize(12.0f);
                this.itemView.setFocusable(true);
                TypedValue typedValue = new TypedValue();
                this.itemView.getContext().getTheme().resolveAttribute(android.R.attr.selectableItemBackground, typedValue, true);
                this.itemView.setBackgroundResource(typedValue.resourceId);
                View view = this.itemView;
                final SubtitleManager subtitleManager = this.this$0.this$0;
                view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnFocusChangeListener
                    public final void onFocusChange(View view2, boolean z) {
                        SubtitleManager.OnlineSubtitleAdapter.ViewHolder.bind$lambda$0(subtitleManager, view2, z);
                    }
                });
                View view2 = this.itemView;
                final OnlineSubtitleAdapter onlineSubtitleAdapter = this.this$0;
                view2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view3) {
                        SubtitleManager.OnlineSubtitleAdapter.ViewHolder.bind$lambda$1(onlineSubtitleAdapter, item, view3);
                    }
                });
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void bind$lambda$0(SubtitleManager subtitleManager, View view, boolean z) {
                view.setBackgroundColor(z ? subtitleManager.getFocusColor() : 0);
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void bind$lambda$1(OnlineSubtitleAdapter onlineSubtitleAdapter, OnlineSubtitle onlineSubtitle, View view) {
                onlineSubtitleAdapter.onClick.invoke(onlineSubtitle);
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(android.R.layout.simple_list_item_2, parent, false);
            Intrinsics.checkNotNullExpressionValue(viewInflate, "inflate(...)");
            return new ViewHolder(this, viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(ViewHolder holder, int position) {
            Intrinsics.checkNotNullParameter(holder, "holder");
            holder.bind(this.subtitles.get(position));
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.subtitles.size();
        }

        public final void updateList(List<OnlineSubtitle> newList) {
            Intrinsics.checkNotNullParameter(newList, "newList");
            this.subtitles = newList;
            notifyDataSetChanged();
        }
    }

    static /* synthetic */ void showAiSubtitleStudioDialog$default(SubtitleManager subtitleManager, String str, MediaSubtitleMetadata mediaSubtitleMetadata, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            mediaSubtitleMetadata = null;
        }
        subtitleManager.showAiSubtitleStudioDialog(str, mediaSubtitleMetadata, function0);
    }

    private final void showAiSubtitleStudioDialog(final String channelName, final MediaSubtitleMetadata metadata, final Function0<Unit> onSelectLocalSubtitle) {
        String summaryText;
        ScrollView scrollView = new ScrollView(this.context);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(22), dp(16), dp(22), dp(16));
        AppColors appColors = AppColors.INSTANCE;
        Context context = linearLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        linearLayout.setBackgroundColor(appColors.surface(context));
        scrollView.addView(linearLayout);
        int i = readableTextColor(AppColors.INSTANCE.surface(this.context));
        int alphaComponent = ColorUtils.setAlphaComponent(i, 185);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(14), dp(12), dp(14), dp(12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(12));
        AppColors appColors2 = AppColors.INSTANCE;
        Context context2 = linearLayout2.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        gradientDrawable.setColor(appColors2.surfaceAlt(context2));
        gradientDrawable.setStroke(dp(1), ColorUtils.setAlphaComponent(getAccentColor(), ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA));
        linearLayout2.setBackground(gradientDrawable);
        TextView textView = new TextView(this.context);
        VodLookAheadSubtitleEngine.EngineStatus currentStatus = this.aiSubtitleEngine.getCurrentStatus();
        if (currentStatus.isActive()) {
            summaryText = currentStatus.getSummaryText();
        }
        textView.setText(summaryText);
        textView.setTextSize(13.0f);
        textView.setTextColor(i);
        linearLayout2.addView(textView);
        linearLayout.addView(linearLayout2);
        final List<AiSubtitleSettingsManager.LanguageOption> target_languages = AiSubtitleSettingsManager.INSTANCE.getTARGET_LANGUAGES();
        String targetLanguage = AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(this.context);
        showAiSubtitleStudioDialog$addFieldHeader(linearLayout, this, "🌐 Hangi Dile Çevrilsin? (Hedef Altyazı Dili)");
        final Spinner spinner = new Spinner(this.context);
        List<AiSubtitleSettingsManager.LanguageOption> list = target_languages;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((AiSubtitleSettingsManager.LanguageOption) it.next()).getDisplayLabel());
        }
        spinner.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList));
        Iterator<AiSubtitleSettingsManager.LanguageOption> it2 = target_languages.iterator();
        int i2 = 0;
        while (true) {
            if (!it2.hasNext()) {
                i2 = -1;
                break;
            } else if (Intrinsics.areEqual(it2.next().getCode(), targetLanguage)) {
                break;
            } else {
                i2++;
            }
        }
        spinner.setSelection(RangesKt.coerceAtLeast(i2, 0));
        styleSpinner(spinner);
        linearLayout.addView(spinner);
        final EnumEntries<AiSubtitleSettingsManager.DisplayMode> entries = AiSubtitleSettingsManager.DisplayMode.getEntries();
        AiSubtitleSettingsManager.DisplayMode displayMode = AiSubtitleSettingsManager.INSTANCE.getDisplayMode(this.context);
        showAiSubtitleStudioDialog$addFieldHeader(linearLayout, this, "🌍 Çift Dil Görünümü");
        final Spinner spinner2 = new Spinner(this.context);
        EnumEntries<AiSubtitleSettingsManager.DisplayMode> enumEntries = entries;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(enumEntries, 10));
        Iterator<AiSubtitleSettingsManager.DisplayMode> it3 = enumEntries.iterator();
        while (it3.hasNext()) {
            arrayList2.add(it3.next().getTitle());
        }
        spinner2.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList2));
        spinner2.setSelection(RangesKt.coerceAtLeast(entries.indexOf(displayMode), 0));
        styleSpinner(spinner2);
        linearLayout.addView(spinner2);
        final List<AiSubtitleSettingsManager.LanguageOption> source_languages = AiSubtitleSettingsManager.INSTANCE.getSOURCE_LANGUAGES();
        String sourceLanguage = AiSubtitleSettingsManager.INSTANCE.getSourceLanguage(this.context);
        showAiSubtitleStudioDialog$addFieldHeader(linearLayout, this, "🎙️ Filmde Konuşulan Dil");
        final Spinner spinner3 = new Spinner(this.context);
        List<AiSubtitleSettingsManager.LanguageOption> list2 = source_languages;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        Iterator<T> it4 = list2.iterator();
        while (it4.hasNext()) {
            arrayList3.add(((AiSubtitleSettingsManager.LanguageOption) it4.next()).getDisplayLabel());
        }
        spinner3.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList3));
        Iterator<AiSubtitleSettingsManager.LanguageOption> it5 = source_languages.iterator();
        int i3 = 0;
        while (true) {
            if (!it5.hasNext()) {
                i3 = -1;
                break;
            } else if (Intrinsics.areEqual(it5.next().getCode(), sourceLanguage)) {
                break;
            } else {
                i3++;
            }
        }
        spinner3.setSelection(RangesKt.coerceAtLeast(i3, 0));
        styleSpinner(spinner3);
        linearLayout.addView(spinner3);
        final EnumEntries<AiSubtitleSettingsManager.Provider> entries2 = AiSubtitleSettingsManager.Provider.getEntries();
        AiSubtitleSettingsManager.Provider provider = AiSubtitleSettingsManager.INSTANCE.getProvider(this.context);
        showAiSubtitleStudioDialog$addFieldHeader(linearLayout, this, "🤖 Yapay Zeka Motoru");
        final Spinner spinner4 = new Spinner(this.context);
        EnumEntries<AiSubtitleSettingsManager.Provider> enumEntries2 = entries2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(enumEntries2, 10));
        Iterator<AiSubtitleSettingsManager.Provider> it6 = enumEntries2.iterator();
        while (it6.hasNext()) {
            arrayList4.add(it6.next().getTitle());
        }
        spinner4.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList4));
        spinner4.setSelection(RangesKt.coerceAtLeast(entries2.indexOf(provider), 0));
        styleSpinner(spinner4);
        linearLayout.addView(spinner4);
        final TextView textView2 = new TextView(this.context);
        textView2.setTextSize(12.0f);
        textView2.setTextColor(alphaComponent);
        textView2.setPadding(dp(2), dp(6), dp(2), 0);
        textView2.setText(provider.getDescription());
        linearLayout.addView(textView2);
        final LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(1);
        linearLayout.addView(linearLayout3);
        final EnumEntries<AiSubtitleSettingsManager.GeminiModel> entries3 = AiSubtitleSettingsManager.GeminiModel.getEntries();
        AiSubtitleSettingsManager.GeminiModel geminiModel = AiSubtitleSettingsManager.INSTANCE.getGeminiModel(this.context);
        final TextView textView3 = new TextView(this.context);
        textView3.setText("✨ Gemini Modeli");
        textView3.setTypeface(null, 1);
        textView3.setTextSize(13.0f);
        textView3.setTextColor(i);
        textView3.setPadding(0, dp(12), 0, dp(6));
        final Spinner spinner5 = new Spinner(this.context);
        EnumEntries<AiSubtitleSettingsManager.GeminiModel> enumEntries3 = entries3;
        ArrayList arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(enumEntries3, 10));
        Iterator<AiSubtitleSettingsManager.GeminiModel> it7 = enumEntries3.iterator();
        while (it7.hasNext()) {
            arrayList5.add(it7.next().getLabel());
        }
        spinner5.setAdapter((SpinnerAdapter) createSpinnerAdapter(arrayList5));
        spinner5.setSelection(RangesKt.coerceAtLeast(entries3.indexOf(geminiModel), 0));
        styleSpinner(spinner5);
        final TextView textView4 = new TextView(this.context);
        textView4.setText("🔑 API Anahtarı (Cihazda AES-GCM Şifreli Saklanır)");
        textView4.setTypeface(null, 1);
        textView4.setTextSize(13.0f);
        textView4.setTextColor(i);
        textView4.setPadding(0, dp(12), 0, dp(6));
        final EditText editText = new EditText(this.context);
        editText.setInputType(145);
        editText.setImeOptions(6);
        editText.setSingleLine(true);
        styleEditTextField$default(this, editText, false, 2, null);
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        final TextView textView5 = new TextView(this.context);
        textView5.setTextSize(12.0f);
        textView5.setTextColor(Color.parseColor("#10B981"));
        textView5.setPadding(dp(4), dp(6), dp(4), 0);
        textView5.setVisibility(8);
        final Button button = new Button(this.context);
        button.setText("📱 Telefondan Wi-Fi ile Kolay Anahtar Gönder");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(10);
        button.setLayoutParams(layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$16$1(objectRef, button, textView5, view);
            }
        });
        styleActionButton(button, false, true);
        linearLayout3.addView(textView3);
        linearLayout3.addView(spinner5);
        linearLayout3.addView(textView4);
        linearLayout3.addView(editText);
        linearLayout3.addView(button);
        linearLayout3.addView(textView5);
        showAiSubtitleStudioDialog$syncProviderFields(textView2, linearLayout3, textView3, spinner5, textView4, this, editText, provider);
        spinner4.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.gunes.tv.SubtitleManager.showAiSubtitleStudioDialog.1
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> parent) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                SubtitleManager.showAiSubtitleStudioDialog$syncProviderFields(textView2, linearLayout3, textView3, spinner5, textView4, this, editText, entries2.get(position));
            }
        });
        final AiSubtitleSettingsManager.ApiKeyUpdatedListener apiKeyUpdatedListener = new AiSubtitleSettingsManager.ApiKeyUpdatedListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda11
            @Override // com.gunes.tv.AiSubtitleSettingsManager.ApiKeyUpdatedListener
            public final void onApiKeyUpdated(AiSubtitleSettingsManager.Provider provider2) {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$17(this.f$0, entries2, spinner4, editText, provider2);
            }
        };
        AiSubtitleSettingsManager.INSTANCE.addApiKeyListener(apiKeyUpdatedListener);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle("🤖 Yapay Zeka (AI) Sesli Altyazı Stüdyosu").setView(scrollView).setPositiveButton("▶️ Kaydet & Başlat", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i4) {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$18(this.f$0, target_languages, spinner, entries, spinner2, entries2, spinner4, source_languages, spinner3, entries3, spinner5, editText, dialogInterface, i4);
            }
        }).setNeutralButton("Sadece Kaydet", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i4) {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$19(this.f$0, entries2, spinner4, target_languages, spinner, source_languages, spinner3, entries, spinner2, entries3, spinner5, editText, dialogInterface, i4);
            }
        }).setNegativeButton(this.context.getString(R.string.subtitle_btn_back), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda44
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i4) {
                this.f$0.showStructuredSubtitleDialog(channelName, metadata, onSelectLocalSubtitle);
            }
        }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda55
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$21(apiKeyUpdatedListener, objectRef, dialogInterface);
            }
        }).create();
        alertDialogCreate.show();
        Intrinsics.checkNotNull(alertDialogCreate);
        styleAlertDialog(alertDialogCreate);
        styleDialogButtons$default(this, alertDialogCreate, true, false, false, 8, null);
    }

    private static final void showAiSubtitleStudioDialog$addFieldHeader(LinearLayout linearLayout, SubtitleManager subtitleManager, String str) {
        TextView textView = new TextView(subtitleManager.context);
        textView.setText(str);
        textView.setTypeface(null, 1);
        textView.setTextSize(13.5f);
        textView.setTextColor(subtitleManager.getAccentColor());
        textView.setPadding(0, subtitleManager.dp(14), 0, subtitleManager.dp(6));
        linearLayout.addView(textView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r6v2, types: [T, com.gunes.tv.WifiTransferManager] */
    public static final void showAiSubtitleStudioDialog$lambda$16$1(Ref.ObjectRef objectRef, Button button, TextView textView, View view) {
        if (objectRef.element == 0) {
            Context context = button.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            ?? wifiTransferManager = new WifiTransferManager(context);
            if (WifiTransferManager.startReceiverMode$default(wifiTransferManager, 0, 1, null)) {
                objectRef.element = wifiTransferManager;
                String localIpAddress = wifiTransferManager.getLocalIpAddress();
                if (localIpAddress == null) {
                    localIpAddress = "192.168.x.x";
                }
                textView.setText("🌐 Telefon tarayıcısından http://" + localIpAddress + ":8888 adresine girip '🤖 AI Anahtar' sekmesinden yapıştırın! (Kod: " + wifiTransferManager.getPairingCode() + ")");
                textView.setVisibility(0);
                StringBuilder sb = new StringBuilder("✅ Wi-Fi Alıcı Açık (http://");
                sb.append(localIpAddress);
                sb.append(":8888)");
                button.setText(sb.toString());
                return;
            }
            Toast.makeText(button.getContext(), "Wi-Fi sunucusu başlatılamadı.", 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAiSubtitleStudioDialog$syncProviderFields(TextView textView, LinearLayout linearLayout, TextView textView2, Spinner spinner, TextView textView3, SubtitleManager subtitleManager, EditText editText, AiSubtitleSettingsManager.Provider provider) {
        textView.setText(provider.getDescription());
        int i = WhenMappings.$EnumSwitchMapping$3[provider.ordinal()];
        if (i == 1) {
            linearLayout.setVisibility(8);
            return;
        }
        if (i == 2) {
            linearLayout.setVisibility(0);
            textView2.setVisibility(0);
            spinner.setVisibility(0);
            textView3.setText("🔑 Google Gemini API Anahtarı (Ücretsiz: aistudio.google.com/apikey)");
            String geminiApiKey = AiSubtitleSettingsManager.INSTANCE.getGeminiApiKey(subtitleManager.context);
            editText.setText(geminiApiKey != null ? geminiApiKey : "");
            editText.setHint("AIzaSy... anahtarınızı buraya yapıştırın");
            return;
        }
        if (i != 3) {
            throw new NoWhenBranchMatchedException();
        }
        linearLayout.setVisibility(0);
        textView2.setVisibility(8);
        spinner.setVisibility(8);
        textView3.setText("🔑 Groq Cloud API Anahtarı (Ücretsiz: console.groq.com/keys)");
        String groqApiKey = AiSubtitleSettingsManager.INSTANCE.getGroqApiKey(subtitleManager.context);
        editText.setText(groqApiKey != null ? groqApiKey : "");
        editText.setHint("gsk_... anahtarınızı buraya yapıştırın");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAiSubtitleStudioDialog$lambda$17(final SubtitleManager subtitleManager, final EnumEntries enumEntries, final Spinner spinner, final EditText editText, final AiSubtitleSettingsManager.Provider updatedProvider) {
        Intrinsics.checkNotNullParameter(updatedProvider, "updatedProvider");
        subtitleManager.playerView.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                SubtitleManager.showAiSubtitleStudioDialog$lambda$17$0(enumEntries, spinner, updatedProvider, subtitleManager, editText);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void showAiSubtitleStudioDialog$lambda$17$0(EnumEntries enumEntries, Spinner spinner, AiSubtitleSettingsManager.Provider provider, SubtitleManager subtitleManager, EditText editText) {
        String groqApiKey;
        if (((AiSubtitleSettingsManager.Provider) enumEntries.get(spinner.getSelectedItemPosition())) == provider) {
            if (provider == AiSubtitleSettingsManager.Provider.GEMINI_API) {
                groqApiKey = AiSubtitleSettingsManager.INSTANCE.getGeminiApiKey(subtitleManager.context);
            } else {
                groqApiKey = AiSubtitleSettingsManager.INSTANCE.getGroqApiKey(subtitleManager.context);
            }
            String str = groqApiKey;
            if (str == null || StringsKt.isBlank(str)) {
                return;
            }
            editText.setText(str);
        }
    }

    private static final boolean showAiSubtitleStudioDialog$persistSelections(EnumEntries<AiSubtitleSettingsManager.Provider> enumEntries, Spinner spinner, List<AiSubtitleSettingsManager.LanguageOption> list, Spinner spinner2, List<AiSubtitleSettingsManager.LanguageOption> list2, Spinner spinner3, EnumEntries<AiSubtitleSettingsManager.DisplayMode> enumEntries2, Spinner spinner4, EnumEntries<AiSubtitleSettingsManager.GeminiModel> enumEntries3, Spinner spinner5, SubtitleManager subtitleManager, EditText editText) {
        String string;
        AiSubtitleSettingsManager.Provider provider = enumEntries.get(spinner.getSelectedItemPosition());
        AiSubtitleSettingsManager.LanguageOption languageOption = list.get(spinner2.getSelectedItemPosition());
        AiSubtitleSettingsManager.LanguageOption languageOption2 = list2.get(spinner3.getSelectedItemPosition());
        AiSubtitleSettingsManager.DisplayMode displayMode = enumEntries2.get(spinner4.getSelectedItemPosition());
        AiSubtitleSettingsManager.GeminiModel geminiModel = enumEntries3.get(spinner5.getSelectedItemPosition());
        AiSubtitleSettingsManager.INSTANCE.setProvider(subtitleManager.context, provider);
        AiSubtitleSettingsManager.INSTANCE.setTargetLanguage(subtitleManager.context, languageOption.getCode());
        AiSubtitleSettingsManager.INSTANCE.setSourceLanguage(subtitleManager.context, languageOption2.getCode());
        AiSubtitleSettingsManager.INSTANCE.setDisplayMode(subtitleManager.context, displayMode);
        AiSubtitleSettingsManager.INSTANCE.setGeminiModel(subtitleManager.context, geminiModel);
        Editable text = editText.getText();
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        if (string2 == null) {
            string2 = "";
        }
        if (provider == AiSubtitleSettingsManager.Provider.GEMINI_API) {
            AiSubtitleSettingsManager.INSTANCE.saveGeminiApiKey(subtitleManager.context, string2);
            if (string2.length() == 0) {
                Toast.makeText(subtitleManager.context, "Lütfen Gemini API anahtarınızı girin veya '🆓 Ücretsiz Yerleşik AI' motorunu seçin.", 1).show();
                return false;
            }
        } else if (provider == AiSubtitleSettingsManager.Provider.GROQ_WHISPER) {
            AiSubtitleSettingsManager.INSTANCE.saveGroqApiKey(subtitleManager.context, string2);
            if (string2.length() == 0) {
                Toast.makeText(subtitleManager.context, "Lütfen Groq API anahtarınızı girin veya '🆓 Ücretsiz Yerleşik AI' motorunu seçin.", 1).show();
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void showAiSubtitleStudioDialog$lambda$18(SubtitleManager subtitleManager, List list, Spinner spinner, EnumEntries enumEntries, Spinner spinner2, EnumEntries enumEntries2, Spinner spinner3, List list2, Spinner spinner4, EnumEntries enumEntries3, Spinner spinner5, EditText editText, DialogInterface dialogInterface, int i) {
        if (showAiSubtitleStudioDialog$persistSelections(enumEntries2, spinner3, list, spinner, list2, spinner4, enumEntries, spinner2, enumEntries3, spinner5, subtitleManager, editText) && subtitleManager.aiSubtitleEngine.start()) {
            AiSubtitleSettingsManager.LanguageOption languageOption = (AiSubtitleSettingsManager.LanguageOption) list.get(spinner.getSelectedItemPosition());
            AiSubtitleSettingsManager.DisplayMode displayMode = (AiSubtitleSettingsManager.DisplayMode) enumEntries.get(spinner2.getSelectedItemPosition());
            Toast.makeText(subtitleManager.context, "🤖 AI Altyazı başlatıldı: " + languageOption.getFlag() + " " + languageOption.getNativeName() + " (" + displayMode.getShortBadge() + ")", 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAiSubtitleStudioDialog$lambda$19(SubtitleManager subtitleManager, EnumEntries enumEntries, Spinner spinner, List list, Spinner spinner2, List list2, Spinner spinner3, EnumEntries enumEntries2, Spinner spinner4, EnumEntries enumEntries3, Spinner spinner5, EditText editText, DialogInterface dialogInterface, int i) {
        if (showAiSubtitleStudioDialog$persistSelections(enumEntries, spinner, list, spinner2, list2, spinner3, enumEntries2, spinner4, enumEntries3, spinner5, subtitleManager, editText)) {
            if (subtitleManager.aiSubtitleEngine.getIsRunning()) {
                subtitleManager.aiSubtitleEngine.start();
            }
            Toast.makeText(subtitleManager.context, "✅ AI Altyazı ayarları kaydedildi", 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void showAiSubtitleStudioDialog$lambda$21(AiSubtitleSettingsManager.ApiKeyUpdatedListener apiKeyUpdatedListener, Ref.ObjectRef objectRef, DialogInterface dialogInterface) {
        AiSubtitleSettingsManager.INSTANCE.removeApiKeyListener(apiKeyUpdatedListener);
        WifiTransferManager wifiTransferManager = (WifiTransferManager) objectRef.element;
        if (wifiTransferManager != null) {
            wifiTransferManager.stopAll();
        }
        objectRef.element = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStructuredSubtitleDialog$lambda$17$0(List list, SubtitleOptionAdapter subtitleOptionAdapter, ListView listView) {
        Iterator it = list.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (((SubtitleOptionItem) it.next()).getOnClick() != null) {
                int iCoerceAtLeast = RangesKt.coerceAtLeast(i, 0);
                subtitleOptionAdapter.setSelectedPosition(iCoerceAtLeast);
                subtitleOptionAdapter.notifyDataSetChanged();
                listView.setSelection(iCoerceAtLeast);
                listView.requestFocus();
            }
            i++;
        }
        i = -1;
        int iCoerceAtLeast2 = RangesKt.coerceAtLeast(i, 0);
        subtitleOptionAdapter.setSelectedPosition(iCoerceAtLeast2);
        subtitleOptionAdapter.notifyDataSetChanged();
        listView.setSelection(iCoerceAtLeast2);
        listView.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLanguageSubtitlesSubDialog$lambda$4$0(List list, SubtitleOptionAdapter subtitleOptionAdapter, ListView listView) {
        Iterator it = list.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (((SubtitleOptionItem) it.next()).getOnClick() != null) {
                int iCoerceAtLeast = RangesKt.coerceAtLeast(i, 0);
                subtitleOptionAdapter.setSelectedPosition(iCoerceAtLeast);
                subtitleOptionAdapter.notifyDataSetChanged();
                listView.setSelection(iCoerceAtLeast);
                listView.requestFocus();
            }
            i++;
        }
        i = -1;
        int iCoerceAtLeast2 = RangesKt.coerceAtLeast(i, 0);
        subtitleOptionAdapter.setSelectedPosition(iCoerceAtLeast2);
        subtitleOptionAdapter.notifyDataSetChanged();
        listView.setSelection(iCoerceAtLeast2);
        listView.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLanguageSelectorDialog$lambda$2(String[] strArr, Function1 function1, boolean[] zArr, DialogInterface dialogInterface, int i) {
        ArrayList arrayList = new ArrayList();
        int length = strArr.length;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            String str = strArr[i2];
            int i4 = i3 + 1;
            if (zArr[i3]) {
                arrayList.add(str);
            }
            i2++;
            i3 = i4;
        }
        String strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ",", null, null, 0, null, null, 62, null);
        if (strJoinToString$default.length() == 0) {
            strJoinToString$default = "tr";
        }
        function1.invoke(strJoinToString$default);
    }
}
